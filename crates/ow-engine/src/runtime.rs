//! The runtime view over the engine object's subsystems.
//!
//! This module wires together the models that `docs/formats/engine.md` records:
//! the layout in [`world`](crate::world), the `RegisterWorldInterface` array in
//! [`registry`](crate::registry), the `+0x198` pointer→index map in
//! [`interface_map`](crate::interface_map) and the `ConstructEngineSubsystems`
//! schedule in [`subsystems`](crate::subsystems). All addresses, slots,
//! producers and vtable values below are **read** from the image through those
//! generated tables.
//!
//! [`EngineRuntime::new`] builds one [`SubsystemInstance`] per member row of
//! [`SUBSYSTEMS`](crate::subsystems::SUBSYSTEMS), in store order, and
//! registers the 64 registered rows into an [`InterfaceRegistry`]. The runtime
//! owns the schedule state; [`EngineRuntime::world`] remains the `0x470`-byte
//! layout model and is left exactly as `World::new` constructs it. No synthetic
//! object address is stored into a `World` slot.
//!
//! ## Simplifications
//!
//! * Real `RegisterWorldInterface` resolves an object's interface id through
//!   `vtable[0] + iface + 0x90`; this model takes the interface ids explicitly
//!   (see [`InterfaceRegistry::register_object`]).
//! * Runtime object ids are synthetic and stable: `0x1_0000_0000 +
//!   slot * 0x100`. They are identifiers, not addresses. For each registered
//!   row the primary interface id is the object id itself.
//!
//! ## Slot roles
//!
//! [`role_of_slot`] carries only the roles the flood passes identified. Every
//! entry cites the member slot's producer from `SUBSYSTEMS`; slots the flood
//! passes left unnamed return `None`, as does every slot not in the table.

use crate::codec::INTERFACE_ARRAY;
use crate::interface_map::InterfaceMap;
use crate::registry::EncodedPtrArray;
use crate::subsystems::{slot_index, Source, Subsystem, MEMBERS, SUBSYSTEMS};
use crate::world::World;

/// Base of the synthetic object ids: `0x1_0000_0000 + slot * 0x100`.
const OBJECT_ID_BASE: u64 = 0x1_0000_0000;

/// Stride between synthetic object ids.
const OBJECT_ID_STRIDE: u64 = 0x100;

/// The world-interface array and its pointer→index map, owned together.
///
/// The client keeps the array at `world+0x188` and the map at `world+0x198`;
/// both are filled by `RegisterWorldInterface` (`0x141c52d10`) and
/// `WorldInterfaceInsert` (`0x141c56fb0`). This struct owns the same two
/// models and keeps their values consistent: every interface key inserted into
/// [`InterfaceRegistry::interfaces_map`] carries
/// `INTERFACE_ARRAY.apply(object_id)`.
///
/// **Simplification:** the real `RegisterWorldInterface` uses the object's
/// `vtable[0]` and the `iface + 0x90` chain to obtain an interface id. This
/// model takes the explicit interface ids from [`InterfaceRegistry::register_object`].
#[derive(Debug, Default)]
pub struct InterfaceRegistry {
    objects: EncodedPtrArray,
    interfaces: InterfaceMap,
}

impl InterfaceRegistry {
    /// An empty registry: an unallocated array and an unallocated map, the
    /// state `WorldBaseCtor` leaves `+0x188`/`+0x198` in.
    #[must_use]
    pub fn new() -> Self {
        Self::default()
    }

    /// Register `object_id` with each interface id in `interfaces`.
    ///
    /// The array at `+0x188` gets one transformed `object_id` (the
    /// `0x141c52d44..0x141c52d59` codec); each interface id is inserted as a
    /// key into the map at `+0x198` and its value is set to
    /// `INTERFACE_ARRAY.apply(object_id)`. Returns the index appended to the
    /// array.
    ///
    /// This is the model's replacement for the client's vtable resolution:
    /// `interfaces` are taken explicitly instead of being read from
    /// `vtable[0] + iface + 0x90`.
    ///
    /// # Panics
    ///
    /// If an interface id is already present in the map. The client's
    /// `WorldInterfaceInsert` (`0x141c56fb0`) asserts at line 1668 and traps;
    /// [`InterfaceMap::insert`] panics with the same condition.
    pub fn register_object(&mut self, object_id: u64, interfaces: &[u64]) -> u32 {
        assert!(
            self.objects.push(object_id),
            "RegisterWorldInterface could not append the interface pointer"
        );
        let encoded = INTERFACE_ARRAY.apply(object_id);
        for &interface_id in interfaces {
            let slot = self.interfaces.insert(interface_id);
            self.interfaces.set_value(slot, encoded);
        }
        self.objects.len() - 1
    }

    /// Decode the object registered for `interface_id`, if any.
    ///
    /// Looks the key up in the `+0x198` map, reads the encoded value and applies
    /// the inverse of `INTERFACE_ARRAY`.
    #[must_use]
    pub fn lookup_interface(&self, interface_id: u64) -> Option<u64> {
        let slot = self.interfaces.find(interface_id)?;
        let stored = self.interfaces.value(slot);
        INTERFACE_ARRAY.revert(stored).ok()
    }

    /// The transformed-pointer array at `world+0x188`.
    #[must_use]
    pub fn objects(&self) -> &EncodedPtrArray {
        &self.objects
    }

    /// The pointer→index map at `world+0x198`.
    #[must_use]
    pub fn interfaces_map(&self) -> &InterfaceMap {
        &self.interfaces
    }
}

/// One member of the runtime subsystem schedule.
///
/// Built from one row of [`SUBSYSTEMS`](crate::subsystems::SUBSYSTEMS) in store
/// order. `slot`, `producer`, `source`, `vtable`, `allocation_size` and
/// `registered` copy that row's **read** facts; `object_id` is the synthetic
/// runtime identifier and `role` comes from [`role_of_slot`].
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct SubsystemInstance {
    /// Byte offset in the engine object (`+0x220..+0x448`).
    pub slot: u32,
    /// Constructor, factory or decoder that produced the subsystem.
    pub producer: u64,
    /// Where the stored pointer came from.
    pub source: Source,
    /// Primary vtable the block stores at `+0x00`, or `0` when the block stores
    /// none inline (the producer may install its own; see `docs/formats/engine.md`).
    pub vtable: u64,
    /// Inline `Alloc` size, when the row has one.
    pub allocation_size: Option<u32>,
    /// Whether `RegisterWorldInterface` was called with this slot's object.
    pub registered: bool,
    /// Stable synthetic runtime identifier, not a real address:
    /// `0x1_0000_0000 + slot * 0x100`.
    pub object_id: u64,
    /// Flood-identified role of the slot, or `None` when unnamed.
    pub role: Option<&'static str>,
}

impl SubsystemInstance {
    /// Build the runtime row from a schedule row.
    fn from_subsystem(row: &Subsystem) -> Self {
        Self {
            slot: row.slot,
            producer: row.producer,
            source: row.source,
            vtable: row.vtable,
            allocation_size: row.allocation(),
            registered: row.is_registered(),
            object_id: OBJECT_ID_BASE + row.slot as u64 * OBJECT_ID_STRIDE,
            role: role_of_slot(row.slot),
        }
    }
}

/// The flood-identified role of a member slot, or `None` when unnamed.
///
/// The slot→producer pairs below are read facts from
/// [`SUBSYSTEMS`](crate::subsystems::SUBSYSTEMS) (the table generated by
/// `dev/eng_gen_subsystems.py` from the verified instruction decode); the role
/// names are the flood-pass identifications (`pass 28`/`pass 29` and later).
///
/// | slot | producer | source | role |
/// |---|---|---|---|
/// | `0x238` | `0x14064f080` | `Alloc(0x7d0)` | lobby/event-bus service |
/// | `0x240` | `0x1406c0580` | `Alloc(0x88)` | chat-channel |
/// | `0x248` | `0x14055cc60` | `Alloc(0xc0)` | unnamed |
/// | `0x258` | `0x14073fc00` | `Alloc(0x70)` | bitset-indexed event-callback registry |
/// | `0x260` | `0x1406735c0` | `Alloc(0x40)` | JSON parse context |
/// | `0x268` | `0x1405dac00` | `Alloc(0x58)` | unnamed |
/// | `0x288` | `0x1405bc5c0` | `Alloc(0x18)` | unnamed |
/// | `0x290` | `0x14060fd30` | `Alloc(0x90)` | JSON-document object |
/// | `0x2b0` | `0x1406b58d0` | `Alloc(0x18)` | unnamed |
/// | `0x2d0` | `0x1407493c0` | `Alloc(0x10)` | unnamed |
/// | `0x2d8` | `0x1406b5000` | `Alloc(0x18)` | JSON-row event forwarder |
/// | `0x2e0` | `0x1406a4de0` | `Alloc(0x58)` | social object |
/// | `0x2e8` | `0x140651630` | `Alloc(0x2f8)` | lobby/connection service |
/// | `0x2f0` | `0x14072c560` | `Alloc(0x390)` | `StoreSystem_C` store object |
/// | `0x2f8` | `0x140598900` | `Alloc(0x88)` | HTTP/request lifecycle glue |
/// | `0x308` | `0x140bdf740` | `Alloc(0x30)` | unnamed |
/// | `0x310` | `0x140657b40` | `Alloc(0x68)` | unnamed |
/// | `0x320` | `0x1406928b0` | `Alloc(0x10)` | unnamed |
/// | `0x330` | `0x14074c5a0` | `Alloc(0x68)` | graphics-device query service |
/// | `0x338` | `0x14074a300` | `Alloc(0xd0)` | viewer/presenter object |
/// | `0x340` | `0x140594090` | factory | unnamed factory object |
/// | `0x358` | `0x1406cc990` | factory | unnamed factory object |
/// | `0x360` | `0x14066b100` | `Alloc(0x1b8)` | telemetry JSON collector |
/// | `0x368` | `0x14061c0a0` | `Alloc(0x40)` | unnamed |
/// | `0x370` | `0x1406b4570` | `Alloc(0x28)` | unnamed |
/// | `0x378` | `0x1406c5380` | `Alloc(0x10)` | small chat/party object |
/// | `0x380` | `0x140741560` | `Alloc(0x10)` | telemetry service lifecycle |
/// | `0x3a0` | `0x14061d1e0` | `Alloc(0x18)` | unnamed |
/// | `0x3a8` | `0x1405cf4f0` | `Alloc(0x10)` | unnamed |
/// | `0x3b0` | `0x1406c6d10` | `Alloc(0x18)` | small chat/party object |
/// | `0x3e0` | `0x14061c4c0` | `Alloc(0x30)` | unnamed |
/// | `0x408` | `0x140662760` | `Alloc(0x100)` | match/lobby message dispatch object |
/// | `0x448` | `0x140723890` | adjustor `0x68` | store callback object |
///
/// The unnamed slots above (`0x248`, `0x268`, `0x288`, `0x2b0`, `0x2d0`,
/// `0x308`, `0x310`, `0x320`, `0x340`, `0x358`, `0x368`, `0x370`, `0x3a0`,
/// `0x3a8`, `0x3e0`) return `None`, as does every member slot not listed here
/// and every offset outside the window.
#[must_use]
pub fn role_of_slot(slot: u32) -> Option<&'static str> {
    match slot {
        // producer 0x14064f080, Alloc(0x7d0)
        0x238 => Some("lobby/event-bus service"),
        // producer 0x1406c0580, Alloc(0x88)
        0x240 => Some("chat-channel"),
        // producer 0x14073fc00, Alloc(0x70)
        0x258 => Some("bitset-indexed event-callback registry"),
        // producer 0x1406735c0, Alloc(0x40)
        0x260 => Some("JSON parse context"),
        // producer 0x14060fd30, Alloc(0x90)
        0x290 => Some("JSON-document object"),
        // producer 0x1406b5000, Alloc(0x18)
        0x2d8 => Some("JSON-row event forwarder"),
        // producer 0x1406a4de0, Alloc(0x58)
        0x2e0 => Some("social object"),
        // producer 0x140651630, Alloc(0x2f8)
        0x2e8 => Some("lobby/connection service"),
        // producer 0x14072c560, Alloc(0x390)
        0x2f0 => Some("StoreSystem_C store object"),
        // producer 0x140598900, Alloc(0x88)
        0x2f8 => Some("HTTP/request lifecycle glue"),
        // producer 0x14074c5a0, Alloc(0x68)
        0x330 => Some("graphics-device query service"),
        // producer 0x14074a300, Alloc(0xd0)
        0x338 => Some("viewer/presenter object"),
        // producer 0x14066b100, Alloc(0x1b8)
        0x360 => Some("telemetry JSON collector"),
        // producer 0x1406c5380, Alloc(0x10)
        0x378 => Some("small chat/party object"),
        // producer 0x140741560, Alloc(0x10)
        0x380 => Some("telemetry service lifecycle"),
        // producer 0x1406c6d10, Alloc(0x18)
        0x3b0 => Some("small chat/party object"),
        // producer 0x140662760, Alloc(0x100)
        0x408 => Some("match/lobby message dispatch object"),
        // producer 0x140723890, Adjustor { object_size: 0x68 }
        0x448 => Some("store callback object"),
        _ => None,
    }
}

/// The runtime owner of the engine object's subsystem state.
///
/// `world` is the [`World`] layout model in the state `World::new` leaves it:
/// the `+0x220` slot still holds the encoded world id and the other member
/// slots are zero. The schedule lives in `slots`, and `registry` holds the 64
/// registered member objects. Synthetic [`SubsystemInstance::object_id`] values
/// are never written into `world`.
pub struct EngineRuntime {
    world: World,
    slots: Vec<SubsystemInstance>,
    registry: InterfaceRegistry,
}

impl Default for EngineRuntime {
    fn default() -> Self {
        Self::new()
    }
}

impl EngineRuntime {
    /// Build the 65 member slots in [`SUBSYSTEMS`] store order and register
    /// every row whose `register_site != 0`.
    ///
    /// Each registration uses the row's synthetic `object_id` as its primary
    /// interface id: the model's documented simplification for the client's
    /// `vtable[0] + iface + 0x90` chain. The one unregistered member,
    /// `+0x220` (`Decoded` from `[[world+0x330]+0x60]`), is still present in
    /// `slots` with `registered == false`.
    #[must_use]
    pub fn new() -> Self {
        let mut registry = InterfaceRegistry::new();
        let mut slots = Vec::with_capacity(MEMBERS);
        for row in &SUBSYSTEMS {
            let instance = SubsystemInstance::from_subsystem(row);
            if instance.registered {
                registry.register_object(instance.object_id, &[instance.object_id]);
            }
            slots.push(instance);
        }
        Self {
            world: World::new(),
            slots,
            registry,
        }
    }

    /// The `0x470`-byte engine layout model, untouched by runtime registration.
    #[must_use]
    pub fn world(&self) -> &World {
        &self.world
    }

    /// The member row for `slot`, or `None` for the five empty offsets and
    /// anything outside the window.
    #[must_use]
    pub fn subsystem(&self, slot: u32) -> Option<&SubsystemInstance> {
        slot_index(slot).map(|index| &self.slots[index])
    }

    /// All 65 member rows, in [`SUBSYSTEMS`] store order.
    #[must_use]
    pub fn members(&self) -> &[SubsystemInstance] {
        &self.slots
    }

    /// The array and map filled by runtime registration.
    #[must_use]
    pub fn registry(&self) -> &InterfaceRegistry {
        &self.registry
    }

    /// Number of member rows with `registered == true` (64 after `new()`).
    #[must_use]
    pub fn registered_count(&self) -> usize {
        self.slots.iter().filter(|slot| slot.registered).count()
    }

    /// Number of member rows (65 after `new()`).
    #[must_use]
    pub fn slot_count(&self) -> usize {
        self.slots.len()
    }

    /// The flood-identified role of `slot`, or `None` when unnamed or absent.
    #[must_use]
    pub fn role(&self, slot: u32) -> Option<&'static str> {
        self.subsystem(slot).and_then(|instance| instance.role)
    }
}
