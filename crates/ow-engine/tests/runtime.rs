//! The runtime layer over the schedule, registry and interface map.
//!
//! The slot facts come from `SUBSYSTEMS` (a read decode of
//! `ConstructEngineSubsystems`, `0x140554220`); the registry facts come from
//! `RegisterWorldInterface` (`0x141c52d10`) and `WorldInterfaceInsert`
//! (`0x141c56fb0`). These tests pin the counts, the refused empty offsets, the
//! synthetic-id registration set, the class resolution, the exact role table,
//! and the registry's round trip and map growth.

use std::collections::HashSet;

use ow_engine::classes::{class_of, CLASSES};
use ow_engine::codec::INTERFACE_ARRAY;
use ow_engine::interface_map::{InterfaceMap, UNSET_VALUE};
use ow_engine::runtime::{role_of_slot, EngineRuntime, InterfaceRegistry, SubsystemInstance};
use ow_engine::subsystems::{subsystem, EMPTY_SLOTS, MEMBERS, SLOT_WINDOW, STUB_CTOR, SUBSYSTEMS};
use ow_engine::world::World;

const OBJECT_ID_BASE: u64 = 0x1_0000_0000;
const OBJECT_ID_STRIDE: u64 = 0x100;

#[test]
fn runtime_new_has_sixty_five_slots_in_store_order() {
    let runtime = EngineRuntime::new();
    assert_eq!(runtime.slot_count(), 65);
    assert_eq!(runtime.slot_count(), MEMBERS);
    assert_eq!(runtime.slot_count(), SUBSYSTEMS.len());
    assert_eq!(runtime.members().len(), runtime.slot_count());
    assert_eq!(runtime.slot_count() + EMPTY_SLOTS.len(), SLOT_WINDOW);

    for (row, instance) in SUBSYSTEMS.iter().zip(runtime.members()) {
        assert_eq!(instance.slot, row.slot);
        assert_eq!(instance.producer, row.producer);
        assert_eq!(instance.source, row.source);
        assert_eq!(instance.vtable, row.vtable);
        assert_eq!(instance.allocation_size, row.allocation());
        assert_eq!(instance.registered, row.register_site != 0);
        assert_eq!(
            instance.object_id,
            OBJECT_ID_BASE + row.slot as u64 * OBJECT_ID_STRIDE
        );
        assert_eq!(instance.role, role_of_slot(row.slot));
        assert_eq!(runtime.subsystem(row.slot), Some(instance));
    }

    // Store order is not slot order: both ends are pinned by the schedule.
    assert_eq!(runtime.members()[0].slot, 0x408);
    assert_eq!(runtime.members()[MEMBERS - 1].slot, 0x438);
}

#[test]
fn runtime_refuses_the_five_empty_offsets_and_non_members() {
    let runtime = EngineRuntime::new();
    for slot in EMPTY_SLOTS {
        assert!(runtime.subsystem(slot).is_none(), "empty slot {slot:#x}");
        assert!(runtime.role(slot).is_none(), "empty slot {slot:#x}");
        assert!(role_of_slot(slot).is_none(), "empty slot {slot:#x}");
        assert!(subsystem(slot).is_none(), "empty slot {slot:#x}");
    }
    for bad in [0x000, 0x218, 0x224, 0x450, 0x46c] {
        assert!(runtime.subsystem(bad).is_none(), "non-member {bad:#x}");
        assert!(runtime.role(bad).is_none(), "non-member {bad:#x}");
        assert!(role_of_slot(bad).is_none(), "non-member {bad:#x}");
    }
}

#[test]
fn runtime_registers_sixty_four_slots_and_leaves_0x220_out() {
    let runtime = EngineRuntime::new();
    assert_eq!(runtime.registered_count(), 64);
    assert_eq!(runtime.registry().objects().len(), 64);
    assert_eq!(runtime.registry().interfaces_map().used(), 64);

    let unregistered: Vec<u32> = runtime
        .members()
        .iter()
        .filter(|instance| !instance.registered)
        .map(|instance| instance.slot)
        .collect();
    assert_eq!(unregistered, vec![0x220]);

    let decoded = runtime.subsystem(0x220).expect("slot 0x220");
    assert!(!decoded.registered);
    assert!(runtime
        .registry()
        .lookup_interface(decoded.object_id)
        .is_none());

    for (index, instance) in runtime
        .members()
        .iter()
        .filter(|instance| instance.registered)
        .enumerate()
    {
        // Synthetic object id is the primary interface id.
        assert_eq!(
            runtime.registry().lookup_interface(instance.object_id),
            Some(instance.object_id),
            "slot {:#x}",
            instance.slot
        );
        // The array holds every registered object in schedule order.
        assert_eq!(
            runtime.registry().objects().get(index as u32),
            Some(instance.object_id)
        );
    }
}

#[test]
fn runtime_world_stays_the_layout_model_and_gets_no_synthetic_pointers() {
    let runtime = EngineRuntime::new();
    // `World::new` leaves +0x220 as the encoded world id; every other member
    // slot is null. Runtime registration must not write into any of them.
    assert_eq!(
        runtime.world().subsystem_slot(0x220).map(|p| p as u64),
        Some(runtime.world().enc_world_id)
    );
    for instance in runtime.members() {
        if instance.slot == 0x220 {
            continue;
        }
        assert!(
            runtime
                .world()
                .subsystem_slot(instance.slot)
                .is_some_and(|p| p.is_null()),
            "slot {:#x} was written in World",
            instance.slot
        );
    }
    // `world()` is the same layout type, not a runtime-owned pointer table.
    let _: &World = runtime.world();
}

#[test]
fn runtime_has_thirty_one_stub_slots() {
    let runtime = EngineRuntime::new();
    let stubs: Vec<&SubsystemInstance> = runtime
        .members()
        .iter()
        .filter(|instance| instance.producer == STUB_CTOR)
        .collect();
    assert_eq!(stubs.len(), 31);
    for instance in stubs {
        assert_eq!(instance.producer, 0x1_41c5_78c0);
        assert!(instance.registered, "slot {:#x}", instance.slot);
        assert_ne!(instance.vtable, 0, "slot {:#x}", instance.slot);
    }
}

#[test]
fn runtime_producers_resolve_to_the_thirty_five_classes() {
    let runtime = EngineRuntime::new();
    let producers: HashSet<u64> = runtime
        .members()
        .iter()
        .map(|instance| instance.producer)
        .collect();
    assert_eq!(producers.len(), 35);
    assert_eq!(CLASSES.len(), 35);
    for instance in runtime.members() {
        assert!(
            class_of(instance.producer).is_some(),
            "slot {:#x}: producer {:#x} has no class",
            instance.slot,
            instance.producer
        );
    }
}

#[test]
fn role_of_slot_pins_the_flood_identified_slots_and_leaves_unnamed_none() {
    const NAMED: [(u32, &str); 18] = [
        (0x238, "lobby/event-bus service"),
        (0x240, "chat-channel"),
        (0x258, "bitset-indexed event-callback registry"),
        (0x260, "JSON parse context"),
        (0x290, "JSON-document object"),
        (0x2d8, "JSON-row event forwarder"),
        (0x2e0, "social object"),
        (0x2e8, "lobby/connection service"),
        (0x2f0, "StoreSystem_C store object"),
        (0x2f8, "HTTP/request lifecycle glue"),
        (0x330, "graphics-device query service"),
        (0x338, "viewer/presenter object"),
        (0x360, "telemetry JSON collector"),
        (0x378, "small chat/party object"),
        (0x380, "telemetry service lifecycle"),
        (0x3b0, "small chat/party object"),
        (0x408, "match/lobby message dispatch object"),
        (0x448, "store callback object"),
    ];
    const UNNAMED: [u32; 15] = [
        0x248, 0x268, 0x288, 0x2b0, 0x2d0, 0x308, 0x310, 0x320, 0x340, 0x358, 0x368, 0x370, 0x3a0,
        0x3a8, 0x3e0,
    ];

    let runtime = EngineRuntime::new();
    for (slot, role) in NAMED {
        assert_eq!(role_of_slot(slot), Some(role), "slot {slot:#x}");
        assert_eq!(runtime.role(slot), Some(role), "slot {slot:#x}");
        assert_eq!(
            runtime.subsystem(slot).and_then(|instance| instance.role),
            Some(role),
            "slot {slot:#x}"
        );
    }
    for slot in UNNAMED {
        assert!(
            subsystem(slot).is_some(),
            "unnamed slot {slot:#x} must still be a member"
        );
        assert_eq!(role_of_slot(slot), None, "unnamed slot {slot:#x}");
        assert_eq!(runtime.role(slot), None, "unnamed slot {slot:#x}");
    }
    // Every member not named above is also None.
    for instance in runtime.members() {
        if !NAMED.iter().any(|(slot, _)| *slot == instance.slot) {
            assert_eq!(
                role_of_slot(instance.slot),
                None,
                "slot {:#x}",
                instance.slot
            );
            assert_eq!(instance.role, None, "slot {:#x}", instance.slot);
        }
    }
}

#[test]
fn registry_round_trips_each_interface_to_its_object() {
    let mut registry = InterfaceRegistry::new();
    assert!(registry.objects().is_empty());
    assert!(!registry.interfaces_map().is_allocated());

    let object_a = 0x1_0000_0000u64;
    let object_b = 0x1_0000_1000u64;
    let interfaces_a = [0x10u64, 0x18];
    let interfaces_b = [0x20u64];

    assert_eq!(registry.register_object(object_a, &interfaces_a), 0);
    assert_eq!(registry.register_object(object_b, &interfaces_b), 1);

    assert_eq!(registry.objects().len(), 2);
    assert_eq!(registry.objects().get(0), Some(object_a));
    assert_eq!(registry.objects().get(1), Some(object_b));
    assert_eq!(
        registry.objects().stored(0),
        Some(INTERFACE_ARRAY.apply(object_a))
    );
    assert_eq!(
        registry.objects().stored(1),
        Some(INTERFACE_ARRAY.apply(object_b))
    );

    for interface_id in interfaces_a {
        assert_eq!(registry.lookup_interface(interface_id), Some(object_a));
        let slot = registry
            .interfaces_map()
            .find(interface_id)
            .expect("interface inserted");
        assert_ne!(registry.interfaces_map().value(slot), UNSET_VALUE);
        assert_eq!(
            registry.interfaces_map().value(slot),
            INTERFACE_ARRAY.apply(object_a)
        );
    }
    assert_eq!(registry.lookup_interface(0x20), Some(object_b));
    assert_eq!(registry.lookup_interface(0x99), None);
    assert_eq!(registry.interfaces_map().used(), 3);
}

#[test]
#[should_panic(expected = "inserted a key twice")]
fn duplicate_interface_panics_like_the_client_assertion() {
    let mut registry = InterfaceRegistry::new();
    registry.register_object(0x1_0000_0000, &[0x1_0000_0000]);
    registry.register_object(0x1_0000_1000, &[0x1_0000_0000]);
}

#[test]
fn registry_map_counts_and_bucket_growth_follow_the_interface_map() {
    let mut registry = InterfaceRegistry::new();
    let mut reference = InterfaceMap::new();
    let mut growth = Vec::new();
    let mut last_buckets = 0;

    for i in 0..70u64 {
        let object_id = OBJECT_ID_BASE + i * OBJECT_ID_STRIDE;
        let interface_id = 0x2000_0000 + i * 0x10;

        assert_eq!(
            registry.register_object(object_id, &[interface_id]),
            i as u32
        );
        let slot = reference.insert(interface_id);
        reference.set_value(slot, INTERFACE_ARRAY.apply(object_id));

        let map = registry.interfaces_map();
        assert_eq!(map.used(), reference.used(), "used at insert {i}");
        assert_eq!(map.bucket_count(), reference.bucket_count(), "buckets");
        assert_eq!(map.free_count(), reference.free_count());
        assert_eq!(map.find(interface_id), reference.find(interface_id));
        assert_eq!(map.value(slot), reference.value(slot));
        assert_eq!(registry.objects().len(), i as u32 + 1);

        if map.bucket_count() != last_buckets {
            last_buckets = map.bucket_count();
            growth.push((i, last_buckets));
        }
    }

    // First insert allocates 4; grows on the 5th, 9th, 17th, 33rd and 65th.
    assert_eq!(
        growth,
        vec![(0, 4), (4, 8), (8, 16), (16, 32), (32, 64), (64, 128)]
    );
    assert_eq!(registry.interfaces_map().used(), 70);
    assert_eq!(registry.interfaces_map().bucket_count(), 128);

    for i in 0..70u64 {
        let object_id = OBJECT_ID_BASE + i * OBJECT_ID_STRIDE;
        let interface_id = 0x2000_0000 + i * 0x10;
        assert_eq!(registry.lookup_interface(interface_id), Some(object_id));
    }
}
