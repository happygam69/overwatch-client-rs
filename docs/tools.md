# Tools

Every tool in the project in one place: the question it answers and where it
lives. This is the **only** tool list; `AGENTS.md`, `docs/README.md` and
[`provenance.md`](provenance.md) point here instead of keeping a copy.

All analysis tools are **read-only against the game**: they open the install and
never write to it. The Ghidra project is the working copy, so
`dev/gh_apply_names.py` and `dev/gh_apply_types.py` do modify it;
`dev/patch_clean_pe.py` writes a patched analysis copy under the git-ignored
`dev/data/offline_recover/` and never touches the install. Everything a tool
produces — decompiles, hex dumps, corpora, fixtures — also stays outside the
repository.

Run Python tools from the repository root: `python dev/<tool>.py …`. Tables
marked *generated* come from each tool's own first docstring line via
`python dev/make_index.py`; the gate runs it with `--check` and fails when a
table is stale, so edit the tool's header and regenerate instead of editing a
table by hand.

| I want to … | read |
|---|---|
| check that the tree is healthy | [The gate](#the-gate-cargo-xtask) |
| prove a Rust function equals the client's bytes | [Differential verification](#differential-verification-devverify_harness) |
| read or decompile one client function, search the whole image, find a config name or an error string | [Analysis scripts](#analysis-scripts-dev) |
| ask a question of the install | [Data probes](#data-probes-cratesow-tank) |
| look at the running client | [The client](#the-client-cratesow-client) |
| work in the decompiler | [Ghidra](#decompilation-ghidra) |

## The gate: `cargo xtask`

`crates/xtask` is the project's own command runner (`cargo xtask` is a cargo
alias in `.cargo/config.toml`, so it works on a fresh clone).

**One command, no flags, ~5 s warm.** `verify` runs fmt, the four doc checks,
clippy over every target and the library tests. It does **not** run the
integration suites that read the install — those are
`cargo test --release --workspace --tests` (~2 m 23 s) — and there is no cheaper
second gate: the old `--fast`/`-p`/`--skip` switches are gone.

| command | what it does |
|---|---|
| `cargo xtask verify` | the gate: `cargo fmt --check`, the four doc checks, clippy with `-D warnings`, the library tests |
| `cargo xtask dev-index` | the generated tables in this file match the tools on disk |
| `cargo xtask deviation-check` | `docs/deviations.md` and the code agree |
| `cargo xtask frame-check` | docs cite only the one address frame; the name table and function entries are sane |
| `cargo xtask pe-layout` | each checked address is install bytes, zero-fill or unmapped, as classified |
| `cargo xtask help` | the same list, printed by the binary |

`clippy --all-targets` is what keeps the integration suites honest: the gate
does not run them, it compiles them, so a target that no longer builds fails
`verify`. Run them on their own (`87` targets, each re-opening the install);
`cargo test --release -p ow-casc -p ow-stu -p ow-tank -p ow-scene` narrows that
to the data layer, the map resolver and the scene. `cargo test` gives a test
binary the crate directory as its working directory; `Sources::discover` walks to
the filesystem root, so a checkout one level above the repository is still found.

## Differential verification: `dev/verify_harness/`

The harness proves that a Rust function is the client's function: the oracle is
the client's own bytes emulated offline, the candidate is Ghidra C (tier 1) or a
Rust probe (tier 2). Five stages — load, determinism, differential, coverage,
mutation — bind each verdict to a ledger entry. `selftest` proves the verifier
still detects injected defects.

| command | what it does |
|---|---|
| `python dev/queue.py --stale` | which verdicts are out of date and why (`stale`, `open: <status>`, `never verified`); runs nothing |
| `python dev/verify_harness/cli.py casc` | the verified CASC subset — the green CASC gate |
| `python dev/verify_harness/cli.py fn/<Name>` | one unit, always re-run: naming it is the request to re-prove it |
| `python dev/verify_harness/cli.py fn/A fn/B fn/C` | a batch of units, verified in parallel |
| `python dev/verify_harness/cli.py list` | the unit names and their recorded verdicts |
| `python dev/verify_harness/cli.py selftest` | the verifier's own proof that it catches a defect |
| `python dev/verify_harness/cli.py fn/A fn/B --unit-jobs N` | units verified at once (default 1: each process compiles; a unit is never split) |
| `python dev/verify_harness/cli.py fn/X --force` | re-prove instead of replaying a matching ledger entry |
| `python dev/verify_harness/cli.py fn/X --jobs N` | mutant probes at once per unit (default 4) |
| `python dev/verify_harness/cli.py fn/X --slots N` | cargo build slots per crate (default 4; env `VERIFY_MUTANT_SLOTS`) |
| `python dev/verify_harness/cli.py fn/X --mutation-timeout S` | per-call budget for a mutant probe (default 10 s; the baseline candidate keeps 300 s) |
| `python dev/verify_harness/scaffold_unit.py <address> --name <Name>` | a scaffold for a new client function (autoCorpus on; a hand-written fixture is needed only for linked structures) |

`casc` and a named batch replay a ledger entry whose every bound digest still
matches (oracle window, candidate, options, surfaces, harness version, declared
equivalent mutants) and report it as `(cached)`; anything else, and every unit
under `--force`, runs the full ladder. `cli.py all` does not exist: verifying
every unit at once was banned (2026-11-20) because its cost followed the unit
count rather than the change. None of the knobs skips a stage or weakens a gate;
they change *when* work runs. A unit without an `argFactory` can set
`options.autoCorpus` and the runner grows the seeded corpus until the
branch-coverage gate is met or the cap (default 1200 cases) is reached. A mutant
the harness cannot build, start or drive is retried once; a second infrastructure
failure makes the unit `inconclusive` rather than counting an unobserved mutant
as killed, and a mutant that overruns the doubled budget on the retry is
non-terminating and is killed. The unit format and the five stages are in
`dev/verify_harness/runner.py`; the mutation stage's measured wall time and its
quality proof are in `dev/verify_harness/PERFORMANCE.md`.

### Harness machinery (generated)

<!-- harness-tools:begin -->
| tool | what it answers |
|---|---|
| `dev/verify_harness/batch.py` | One build for a unit's whole mutant set. |
| `dev/verify_harness/candidate_c.py` | Tier-1 candidate: compile a Ghidra decompile, call it through ctypes. |
| `dev/verify_harness/candidate_rust.py` | Tier-2 candidate: run a Rust implementation through a subprocess. |
| `dev/verify_harness/cli.py` | Run verification units. Exit code is the gate. |
| `dev/verify_harness/coverage.py` | Basic-block / branch coverage of the oracle, measured on the very runs |
| `dev/verify_harness/emu_oracle.py` | Unicorn oracle: run one captured client function on one input. |
| `dev/verify_harness/gen.py` | Deterministic input generation for one unit. |
| `dev/verify_harness/ledger.py` | Digest-bound verification records. |
| `dev/verify_harness/mutate.py` | Behaviour-changing mutations of a C candidate, for measuring whether the |
| `dev/verify_harness/runner.py` | The five-stage verification ladder, native edition. |
| `dev/verify_harness/scaffold_unit.py` | Scaffold a verification unit from an address. |
| `dev/verify_harness/selftest.py` | The harness's own gate: inject known defects, require detection. |
| `dev/verify_harness/test_auto_corpus.py` | Auto-corpus growth tests: the autoCorpus option, on synthetic bytes. |
| `dev/verify_harness/test_batch.py` | The batch build: one crate build for a unit's whole mutant set. |
| `dev/verify_harness/test_cache_and_parallel.py` | Fresh-verdict cache, unit-level parallelism, and the ledger lock. |
| `dev/verify_harness/test_cargo_mutant_builds.py` | The cargo candidate path: real crate builds, mutant slots, no staleness. |
| `dev/verify_harness/test_finite_operands.py` | The `finiteOperands` option: the fixture-free corpus for flat float units. |
| `dev/verify_harness/test_harness_smoke.py` | Smoke tests for the verify_harness fixes. |
| `dev/verify_harness/test_run_unit_e2e.py` | End-to-end test: run the full five-stage ladder on synthetic bytes. |
<!-- harness-tools:end -->

### Unit fixtures (generated)

<!-- harness-fixtures:begin -->
| tool | what it answers |
|---|---|
| `dev/verify_harness/anim_time_wrap_fixture.py` | Structured input factory for fn/AnimTimeWrap. |
| `dev/verify_harness/apply_character_move_fixture.py` | Inputs for the `fn/ApplyCharacterControllerMove` unit (no-shape path). |
| `dev/verify_harness/apply_character_move_steps_fixture.py` | `ApplyCharacterControllerMove` (`0x142cd5370`) as a **steps** trace: the |
| `dev/verify_harness/archive_set_contains_fixture.py` | Deterministic (reader, archive) cases for `fn/ArchiveSetContains`. |
| `dev/verify_harness/arena_append_fixture.py` | Inputs for the four arena appends (`0x141946ac0`, `b40`, `bc0`, `c40`). |
| `dev/verify_harness/bit_scan_fixture.py` | Inputs for `fn/BitScan` (`0x141b621a0`). |
| `dev/verify_harness/bitstream_fixture.py` | Inputs for `fn/ReadBits` (`0x1406232f0`). |
| `dev/verify_harness/blte_block_read_stored_fixture.py` | Deterministic cases for `fn/BlteBlockReadStored`. |
| `dev/verify_harness/bounded_copy_fixture.py` | Inputs for `fn/BoundedCopy` (`0x141bb83c0`). |
| `dev/verify_harness/box_triangle_fixture.py` | Inputs for the `box_triangle_overlap` unit (`0x142cd58a0`). |
| `dev/verify_harness/build_info_select_row_fixture.py` | Deterministic (rows, flavor) cases for `fn/BuildInfoSelectRow`. |
| `dev/verify_harness/bundle_directory_fixture.py` | Deterministic synthetic bundle directories for the `fn/BundleDirectoryLookup` |
| `dev/verify_harness/bundle_lookup_fixture.py` | Deterministic synthetic bundle payloads for the `fn/BundleLookup` unit. |
| `dev/verify_harness/bvh_fixture.py` | Inputs for the BVH builder unit (`0x142ccb1b0`). |
| `dev/verify_harness/byte_fill_fixture.py` | Inputs for `fn/ByteFill` (`0x141c233c0`). |
| `dev/verify_harness/camera_chain_fixture.py` | Inputs for `fn/CameraChainScale` (`0x141ffe590`), and its snapshot. |
| `dev/verify_harness/cdn_index_file_parse_fixture.py` | Deterministic (key, file, len, out) cases for `fn/CdnIndexFileParse`. |
| `dev/verify_harness/cdn_index_footer_fixture.py` | Deterministic inputs for the `fn/CdnIndexFooterParse` unit. |
| `dev/verify_harness/cdn_page_checksums_fixture.py` | Deterministic (file, len, descriptor) cases for `fn/CdnIndexPageChecksums`. |
| `dev/verify_harness/cdn_page_select_batch_fixture.py` | Deterministic (index, keys, keyLen, count, outFound, outLocations) cases |
| `dev/verify_harness/cdn_page_select_fixture.py` | Deterministic inputs for the `fn/CdnIndexPageSelect` unit. |
| `dev/verify_harness/cell_bytes_fixture.py` | Inputs for the `cell_bytes_fixup` unit (`0x141ff51a0`). |
| `dev/verify_harness/character_position_fixture.py` | Inputs for the `fn/CharacterPosition` unit. |
| `dev/verify_harness/chunk_guid_fixture.py` | Deterministic table-slot inputs for the `fn/ChunkGuid` unit. |
| `dev/verify_harness/client_memcmp_fixture.py` | Deterministic (a, b, count) cases for `fn/Memcmp`. |
| `dev/verify_harness/client_strlen_fixture.py` | Deterministic NUL-terminated string cases for `fn/ClientStrlen`. |
| `dev/verify_harness/cmf_iv_154504_fixture.py` | Deterministic inputs for the `fn/CmfIv154504` unit. |
| `dev/verify_harness/cmf_key_154504_fixture.py` | Deterministic inputs for the `fn/CmfKey154504` unit. |
| `dev/verify_harness/collision_capsule_fixture.py` | Inputs for the `collision_capsule` unit (`0x142ccd7b0`, type 1). |
| `dev/verify_harness/collision_capsule_narrowphase_fixture.py` | Inputs for the `collision_capsule_narrowphase` unit (`0x142cfc090`). |
| `dev/verify_harness/collision_filter_fixture.py` | Inputs for the `collision_filter` unit (`0x142cbb350`). |
| `dev/verify_harness/collision_mesh_triangle_fixture.py` | Inputs for the `collision_mesh_triangle` unit (`0x142cae760`). |
| `dev/verify_harness/collision_narrowphase_fixture.py` | Inputs for the `collision_narrowphase` unit (`0x142cc1610`). |
| `dev/verify_harness/collision_runtime_triangle_fixture.py` | Inputs for the `collision_runtime_triangle` unit (`0x142ccf540`). |
| `dev/verify_harness/collision_shape_box_fixture.py` | Inputs for the `collision_shape_box` unit (`0x142cd5c80`). |
| `dev/verify_harness/collision_shape_head_fixture.py` | Inputs for the `collision_shape_head` unit (`0x142cb8950`). |
| `dev/verify_harness/collision_sphere_fixture.py` | Inputs for the `collision_sphere` unit (`0x142ccdf40`, type 0). |
| `dev/verify_harness/collision_sweep_bounds_fixture.py` | Inputs for the `collision_sweep_bounds` unit (`0x142cd5540`). |
| `dev/verify_harness/collision_transform_fixture.py` | Inputs for the `collision_transform` unit (`0x142cb8b80`). |
| `dev/verify_harness/component_scale_fixture.py` | Inputs for `fn/ComponentScale` (`0x1420b3520`). |
| `dev/verify_harness/component_vec3_fixture.py` | Inputs for `fn/ReadComponentVec3` (`0x140cade80`). |
| `dev/verify_harness/config_key_entry_parse_fixture.py` | Deterministic (key span, value span, vector) cases for |
| `dev/verify_harness/copy_bytes_fixture.py` | Inputs for `fn/CopyBytes` (`0x142efe2a0`). |
| `dev/verify_harness/crc32_fixture.py` | Deterministic byte/initial inputs for `fn/Crc32NameHash`. |
| `dev/verify_harness/curve_fixture.py` | Structured input factory for fn/CurveKeySampleDual. |
| `dev/verify_harness/descriptor_visit_fixture.py` | Inputs for `fn/DescriptorVisitFields` (`0x1421cdfd0`). |
| `dev/verify_harness/dynamic_index_append_interval_fixture.py` | Deterministic (object, events, entry, resident) cases for |
| `dev/verify_harness/dynamic_index_decode_entries_fixture.py` | Deterministic (entries, indirect, contiguous, initial state) cases for |
| `dev/verify_harness/dynamic_index_entry_sink_fixture.py` | Deterministic (kind, found, chosen, entry, existing events) cases for |
| `dev/verify_harness/dynamic_index_find_entry_fixture.py` | Deterministic (entries, pages, query) cases for `fn/DynamicIndexFindEntry`. |
| `dev/verify_harness/dynamic_index_hash_fixture.py` | Deterministic data/state inputs for the `fn/DynamicIndexHash` unit. |
| `dev/verify_harness/dynamic_index_key_hash_fixture.py` | Deterministic inputs for the `fn/DynamicIndexKeyHash` unit. |
| `dev/verify_harness/dynamic_index_normalize_fixture.py` | Deterministic (object, events) cases for `fn/DynamicIndexNormalizeIntervals`. |
| `dev/verify_harness/dynamic_index_resolve_range_fixture.py` | Deterministic (entries, pages, key, request) cases for |
| `dev/verify_harness/encoding_find_ckey_fixture.py` | Deterministic inputs for the `fn/EncodingFindCKey` unit. |
| `dev/verify_harness/encoding_find_ekey_fixture.py` | Deterministic inputs for the `fn/EncodingFindEKey` unit. |
| `dev/verify_harness/encoding_header_parse_fixture.py` | Deterministic inputs for the `fn/EncodingHeaderParse` unit. |
| `dev/verify_harness/encoding_page_index_search_fixture.py` | Deterministic inputs for the `fn/EncodingPageIndexSearch` unit. |
| `dev/verify_harness/encoding_unnamed_498a70_fixture.py` | Deterministic inputs for the `fn/EncodingEspecStringIndex` unit. |
| `dev/verify_harness/fill_bit_arrays_fixture.py` | Inputs for `fn/FillBitArrays` (`0x141b46f70`). |
| `dev/verify_harness/fill_fixture.py` | Inputs for `fn/FillBytes` (`0x141c233c0`) and `fn/FillRaw` (`0x142efe940`). |
| `dev/verify_harness/gjk_closest_fixture.py` | Inputs for the `closest_point` unit (`0x142cc9460`). |
| `dev/verify_harness/hex_pair_decode_fixture.py` | Deterministic (out, count, text, len) cases for `fn/HexPairDecode`. |
| `dev/verify_harness/insert_fixup_fixture.py` | Inputs for `fn/InsertFixup` (`0x142d167e0`). |
| `dev/verify_harness/is_descendant_fixture.py` | Inputs for `fn/IsDescendant` (`0x141ffa420`); the trees live in |
| `dev/verify_harness/keytable_find_fixture.py` | Inputs for the `fn/KeyTableFind` unit (`0x141b331f0`). |
| `dev/verify_harness/keytable_mask_fixture.py` | Inputs for `fn/KeyTableFindMask` (`0x141b330c0`). |
| `dev/verify_harness/kind_value_fixture.py` | Inputs for `fn/NodeAsF32` (`0x14193e940`) and `fn/NodeAsI32` (`0x14193ef80`). |
| `dev/verify_harness/kind_vec4_fixture.py` | Inputs for `fn/KindVec4` (`0x141ceade0`). |
| `dev/verify_harness/layer_mask_fixture.py` | Inputs for `fn/LayerMaskFold` (`0x141c69090`). |
| `dev/verify_harness/linkage_fixture.py` | Inputs for `fn/RelinkFc` (`0x142d19910`) and `fn/RelinkF8` (`0x142d19990`). |
| `dev/verify_harness/map_chunk_header_fixup_fixture.py` | `MapChunkHeaderFixup` (`0x142e49360`) inputs: a pathing chunk's header |
| `dev/verify_harness/md5_final_fixture.py` | Deterministic context inputs for the `fn/Md5Final` unit. |
| `dev/verify_harness/md5_init_fixture.py` | Deterministic context inputs for the `fn/Md5Init` unit. |
| `dev/verify_harness/md5_transform_fixture.py` | Deterministic block/state inputs for the `fn/Md5Transform` unit. |
| `dev/verify_harness/md5_update_fixture.py` | Deterministic context/input pairs for the `fn/Md5Update` unit. |
| `dev/verify_harness/mesh_fixture.py` | Inputs for the `mesh_sweep` unit (`0x142caed30`, type 3). |
| `dev/verify_harness/mesh_gather_fixture.py` | Inputs for the `mesh_gather` unit (`0x142caea70`). |
| `dev/verify_harness/mesh_shape_fill_fixture.py` | `MeshShapeFill` (`0x142cae540`) inputs: the 0x30-byte source buffer the |
| `dev/verify_harness/move_character_fixture.py` | Inputs for the `fn/MoveCharacterController` unit (no-shape path). |
| `dev/verify_harness/move_character_shape_fixture.py` | Inputs for the `fn/MoveCharacterControllerShape` unit. |
| `dev/verify_harness/mover_apply_modifiers_fixture.py` | Inputs for the `fn/ApplyStateModifiers` unit. |
| `dev/verify_harness/mover_apply_settings_fixture.py` | Inputs for the `fn/ApplyMoverSettings` unit. |
| `dev/verify_harness/mover_command_fixture.py` | Deterministic body inputs for the `fn/BuildMoverPhysicsCommand` unit. |
| `dev/verify_harness/mover_default_settings_fixture.py` | Inputs for the `fn/DefaultMoverSettings` unit. |
| `dev/verify_harness/mover_enter_air_fixture.py` | Inputs for the `mover_enter_air` unit (`0x140ca9150`). |
| `dev/verify_harness/mover_gate_fixture.py` | Inputs for the `fn/MoverGate` unit. |
| `dev/verify_harness/mover_on_ground_fixture.py` | Inputs for the `mover_on_ground` unit (`0x140ca91e0`). |
| `dev/verify_harness/mover_on_landing_fixture.py` | Inputs for the `mover_on_landing` unit (`0x140ca9120`). |
| `dev/verify_harness/mover_on_takeoff_fixture.py` | Inputs for the `mover_on_takeoff` unit (`0x140ca9190`). |
| `dev/verify_harness/mover_property_fixture.py` | Inputs for the `fn/MoverPropertyRecords` unit (`0x140cb3990`). |
| `dev/verify_harness/mover_ramp_fixture.py` | Deterministic inputs for the `fn/MoverRampVector` unit. |
| `dev/verify_harness/mover_ramp_scalar_fixture.py` | Inputs for the `fn/MoverRampScalar` unit. |
| `dev/verify_harness/mover_ramp_scalar_offset_fixture.py` | Inputs for the `fn/MoverRampScalarOffset` unit. |
| `dev/verify_harness/mover_resolve_fixture.py` | Inputs for the `mover_resolve_vector` unit (`0x140cb2220`). |
| `dev/verify_harness/mover_state_fixture.py` | Inputs for the `fn/StateTransform` unit. |
| `dev/verify_harness/mover_state_vector_fixture.py` | Inputs for the `fn/MoverStateVector` unit. |
| `dev/verify_harness/mover_vector_fixture.py` | Inputs for the `fn/MoverVectorRecords` unit (`0x140cb3b10`). |
| `dev/verify_harness/mover_wish_copy_fixture.py` | Inputs for the `fn/MoverWishCopy` unit. |
| `dev/verify_harness/mover_wish_forward_fixture.py` | Inputs for the `fn/MoverWishForward` unit. |
| `dev/verify_harness/mover_wish_inverse_fixture.py` | Inputs for the `fn/MoverWishInverse` unit. |
| `dev/verify_harness/mover_wish_spring_fixture.py` | Inputs for the `fn/MoverWishSpring` unit. |
| `dev/verify_harness/mrnm_fixture.py` | Synthetic `MRNM` payloads for the three model-mesh units. |
| `dev/verify_harness/mrnm_fixup_fixture.py` | `MrnmFixup` (`0x141b893e0`) inputs: a structurally valid MRNM payload with |
| `dev/verify_harness/mrnm_load_fixture.py` | `MrnmHandler` (`0x141b88f10`) inputs: payload (with its relocation slots |
| `dev/verify_harness/mrnm_size_fixture.py` | `MrnmRuntimeSize` (`0x141b89390`) inputs: the same synthetic payloads the |
| `dev/verify_harness/node_as_f32_fixture.py` | Inputs for `fn/NodeAsF32` (`0x14193e940`). |
| `dev/verify_harness/node_as_i32_fixture.py` | Inputs for `fn/NodeAsI32` (`0x14193ef80`). |
| `dev/verify_harness/node_gate_fixture.py` | Inputs for `fn/NodeGate` (`0x14203e290`). |
| `dev/verify_harness/node_type_mark_fixture.py` | Inputs for `fn/NodeTypeMarkVisited` (`0x141c57ba0`). |
| `dev/verify_harness/orthonormalize_basis_fixture.py` | Structured input factory for fn/OrthonormalizeCameraBasis. |
| `dev/verify_harness/orthonormalize_state_fixture.py` | State-mode fixture for fn/OrthonormalizeCameraBasis-state. |
| `dev/verify_harness/page_slot_find_fixture.py` | Deterministic (slots, clock, query) cases for `fn/PageSlotFind`. |
| `dev/verify_harness/parse_bool_string_fixture.py` | Deterministic (text, len, flag) cases for `fn/ParseBoolString`. |
| `dev/verify_harness/parse_hex_key_fixture.py` | Deterministic (text, len, out, flag) cases for `fn/ParseHexKey`. |
| `dev/verify_harness/parse_hex_key_id_fixture.py` | Deterministic (text, len, out, flag) cases for `fn/ParseHexKeyId`. |
| `dev/verify_harness/perspective_matrix_fixture.py` | Structured input factory for fn/BuildPerspectiveMatrix. |
| `dev/verify_harness/promote_fixture.py` | Inputs for `fn/Promote` (`0x142d19690`), the promote loop. |
| `dev/verify_harness/q12_fixture.py` | Inputs for the Q12 scaler unit (`0x141c6c830`). |
| `dev/verify_harness/quant_float_fixture.py` | Inputs for `fn/ReadQuantizedFloat` (`0x140cadba0`). |
| `dev/verify_harness/quant_vec3_fixture.py` | Inputs for `fn/ReadQuantizedVec3` (`0x140cadd80`). |
| `dev/verify_harness/query_driver_fixture.py` | Inputs for the `query_driver` unit (`0x142cbd510`). |
| `dev/verify_harness/rigid_position_fixture.py` | Inputs for the `fn/RigidPosition` unit. |
| `dev/verify_harness/salsa20_fixture.py` | Deterministic Salsa20 inputs for the `fn/Salsa20Xor` unit. |
| `dev/verify_harness/salsa20_state_fixture.py` | Deterministic key/nonce/counter inputs for the `fn/Salsa20StateInit` unit. |
| `dev/verify_harness/scale_chain_fixture.py` | Inputs for `fn/ScaleAccumulate` (`0x140eb05b0`) and `fn/ScaleProduct` |
| `dev/verify_harness/scope_pop_steps_fixture.py` | Inputs for the `fn/ScopePop-steps` unit (`0x142cee300`), and its snapshot. |
| `dev/verify_harness/segment_aabb_fixture.py` | Inputs for the `fn/SegmentAabbTransform` unit (`0x142697ac0`). |
| `dev/verify_harness/set_depth_fixture.py` | Inputs for `fn/SetDepth` (`0x142005ec0`); the trees live in |
| `dev/verify_harness/set_velocity_fixture.py` | Inputs for the `fn/SetCharacterControllerVelocity` unit (character path). |
| `dev/verify_harness/shape_box_bounds_fixture.py` | Inputs for the `fn/ShapeBoxBounds` unit (`0x142ccf460`). |
| `dev/verify_harness/shape_box_fixture.py` | Inputs for the `shape_box` shape-bounds unit. |
| `dev/verify_harness/shape_capsule_bounds_fixture.py` | Inputs for the `fn/ShapeCapsuleBounds` unit (`0x142ccd380`). |
| `dev/verify_harness/shape_capsule_fixture.py` | Inputs for the `shape_capsule` shape-bounds unit. |
| `dev/verify_harness/shape_dispatch_fixture.py` | Inputs for the `fn/ShapeDispatch` unit. |
| `dev/verify_harness/shape_points_fixture.py` | Inputs for the `shape_points` shape-bounds unit. |
| `dev/verify_harness/shape_pool_alloc_fixture.py` | `ShapePoolAlloc` (`0x142cb00c0`) inputs: a shape pool's record and its |
| `dev/verify_harness/shape_pool_alloc_steps_fixture.py` | `ShapePoolAlloc` (`0x142cb00c0`) as a **steps** trace: the free list walked |
| `dev/verify_harness/shape_sphere_fixture.py` | Inputs for the `shape_sphere` shape-bounds unit. |
| `dev/verify_harness/sibling_tree_fixture.py` | Inputs for `fn/SetDepth` (`0x142005ec0`) and `fn/IsDescendant` (`0x141ffa420`). |
| `dev/verify_harness/step_stage_fixture.py` | Inputs for the `controller_step_stage` unit (`0x142cf5020`). |
| `dev/verify_harness/texture_count_bits_fixture.py` | Structured inputs for fn/TextureCountBitsShifted. |
| `dev/verify_harness/texture_descriptor_fixture.py` | Structured inputs for fn/TextureDescriptor. |
| `dev/verify_harness/texture_descriptor_size_fixture.py` | Structured inputs for fn/TextureDescriptorSizeWalk. |
| `dev/verify_harness/texture_format_fixture.py` | Structured inputs for fn/TextureFormatFamilyBpp. |
| `dev/verify_harness/texture_payload_fixture.py` | Structured inputs for fn/TexturePayloadGuid. |
| `dev/verify_harness/texture_request_fixture.py` | Structured inputs for fn/TextureRequestCount. |
| `dev/verify_harness/tree_node_fixture.py` | Inputs for `fn/TreeReset` (`0x141c2ff20`) and `fn/TreeStamp` |
| `dev/verify_harness/triangle_fixture.py` | Inputs for the `triangle_degenerate` unit (`0x142cd56e0`). |
| `dev/verify_harness/variant_position_fixture.py` | Inputs for the `fn/VariantPosition` unit. |
| `dev/verify_harness/world_position_fixture.py` | Inputs for the `fn/WorldPosition` unit. |
| `dev/verify_harness/zero_fill_fixture.py` | Inputs for `fn/ZeroFill` (`0x141c23430`). |
<!-- harness-fixtures:end -->

## Analysis scripts: `dev/`

One Python script per question, all read-only. The generated table below is the
complete list; the rules at the bottom keep it honest. The reading commands are:

- **`dev/fn.py`** — `read <addr>` prints the name and role
  ([`function-names.csv`](function-names.csv)), the differential unit and its
  verdict, every `docs/` line that already cites it, the true extent (chain-root
  union, `opaque` when the linear listing desyncs), whole-image callers and
  callees, and the disassembly decoded from the image — including bodies no
  `.pdata` entry describes (`MrnmFixup` `0x141b893e0`), by running the window to
  the next known function. `--decompile` runs `McpDecompile.java` against the
  merged working copy (`GHIDRA_HEADLESS`, `GHIDRA_SCRIPTS`, `GHIDRA_PROJECT`
  override the defaults; when it cannot run it says **why**). `packet <addr>` is
  one reading session in a single command: extent and `.pdata` chain pieces,
  named callers/callees, instruction shape, immediates ranked (branch targets
  excluded), bounds/tags in `2..0x200`, **switch tables whose entries all land
  inside the body**, every rip-relative reference with its string, and whether
  the client's C is cached. `find <query>` searches by name, 4CC tag (`MRNM`),
  string, immediate or asset type; a tag is compared by the client as a
  **big-endian** u32, so the tool searches the immediate and confirms each
  candidate by decoding the function that holds it. `callers`, `callees`, `scope`
  (the transitive cluster) and `slots` (who dispatches through a vtable slot)
  query the index `dev/corpus.py index` builds. `surface <crate>` reports the
  named client functions reachable from what a crate cites but not anchored by
  it. `jobs` prints the asset-type registry (type -> loader job) **and** the
  loader behind each job; `names` decodes the client's **own** asset names (the
  XOR loop [`formats/chunk-kinds.md`](formats/chunk-kinds.md) documents) and ties
  each to its type id, job and loader.
- **`dev/strscan.py`** — the image's obfuscated strings. Config-variable names,
  their descriptions and the `AnimGameData ...` errors are XOR-encrypted with a
  **per-record** key, so `fn.py find` cannot see them and neither can a byte
  scan. It decodes every record of the shape `[8-byte key][length |
  flag][ciphertext]` whose plaintext is printable — **55,420** of them, in about
  four seconds — and dumps them to the git-ignored `dev/data/strings.txt` or
  prints the regex matches. The address it prints is the ciphertext, a stable
  citation: feed it to `dev/rip_refs.py` to reach the registrar. This is how
  `anim.EnableProxyRetarget` (`0x1439a82ac`) and the three bind-pose error
  strings were located.
- **`dev/corpus.py`** — the standing corpus at `dev/data/corpus` (ignored).
  **The unit is a function, not a `.pdata` entry**: entries are grouped by their
  transitive `UNW_FLAG_CHAININFO` root (`dev/fn_extent.py` is the one chain
  walker), giving 119,802 functions over 201,246 entries — chains reach 8 deep
  and every union in this image is contiguous, so one `begin end` pair is exact.
  `verify` pins the counts (201,246 / 119,802 / 81,444 / 25,649 roots) and the
  zero-gap property, and re-checks three census facts: the chunk assembler's
  caller at `0x1420251f5` -> `0x14209fc90`, the 485 register-slot `+0x40` sites,
  and `ShapeAddToBody`'s 27 sites in 12 functions. A body whose branch lands
  inside its own instruction desyncs, so those are read in the decompiler
  (`show <addr> --window` disassembles around any interior address, including a
  cold half; `show`/`grep` flag a hit whose function is `opaque`). `build` is
  incremental (`--force` re-fetches decompiles, `--asm-only` skips the bridge);
  storage is shared (`asm/<function>.asm`, `c/<entry>.c`) and tag membership
  lives in the `tagged` table. `make-args` emits unions only and refuses a
  chained start, because `McpDecompile.java` creates a function at any entry
  Ghidra lacks and creating one at a cold half trims its parent. `index` builds
  the relationship index from image bytes alone (no Ghidra, works while the GUI
  holds the lock): `fn` (the 119,802-function register, `opaque` on the 915
  functions whose listing desyncs), `edges` (1.87M `call`/`jmp`/`jcc` plus the
  rip-relative `FF 15`/`FF 25` form, with site, containing function, raw target
  and form) and `slot_sites` (35,835 `call`/`jmp [reg+disp]` sites with the base
  register). Attribution is by union span, so a call into a cold half or into
  `.pdata`-less code keeps its raw target, and a transfer outside `.text` is
  dropped and marks its function `opaque`. `triage` writes the scope and state
  per function (3,864: 238 `entry` + 1,303 `unit` + 2,312 `inline` + 6 `thunk` +
  5 `trivial`); `proto` writes a candidate argument count from the callee's
  entry reads (agrees with 28 of the 44 stated unit signatures; a reading aid,
  never a name-table row).

The rest, one line each: `field_index.py` (struct-aware field-access index,
separating the mover component, character body and `dmBody`), `pdata_lookup.py`
(`.pdata` bounds for an RVA), `audit_image.py` (the ground-truth audit, and
`--registry` for the full function-registry sweep), `frame_check.py` (the
address-frame gate), `gh.py` (the MCP bridge client), `gh_apply_names.py` and
`gh_apply_types.py` (apply the CSVs to the Ghidra program; `--addr <address>`
for one row, `--check` to only read), `imm_scan.py` and `xref_rva.py` (immediate
and reference searches), `crate_coverage.py` (counts an address in the `0x14...`
or the `FUN_...` form; the second was hidden before and hid 16 of `ow-tank`'s
citations and 13 of `ow-casc`'s).

### Every analysis script (generated)

<!-- dev-tools:begin -->
| tool | what it answers |
|---|---|
| `dev/anim_chain_args.py` | Collect the animation-chain function list (main module) for headless. |
| `dev/audit_image.py` | Audit the ground-truth image's function bookkeeping: `.pdata` facts, bridge counts and the name table. |
| `dev/brush_mesh_oracle.py` | Oracle for stage 1 of the brush tree -> mesh conversion. |
| `dev/brush_vertex_oracle.py` | Oracle for the brush's vertex decode, and a probe of the brush builder. |
| `dev/call_slot_scan.py` | Find every `call qword ptr [reg + disp]` site for a set of slot offsets. |
| `dev/callers.py` | Find every static reference to a set of addresses, and name the function it sits in. |
| `dev/chain_placement.py` | Where do `UNW_FLAG_CHAININFO` fragments live, and how far from their parent? |
| `dev/chunk11_probe.py` | Read windows of a chunk asset through `ow-tank-look --hex` and decode them. |
| `dev/clip_dump.py` | Look at a clip section as bytes, in every cheap reading at once. |
| `dev/clip_fp.py` | Byte-level orientation probes for the first-person clip family 0x00020400. |
| `dev/clip_fp_lanes.py` | Column-consistency scanner over the FP-family clip value area. |
| `dev/clip_kinds.py` | Census record kinds across extracted type-0x006 animation clips. |
| `dev/clip_lab.py` | Analysis workbench for the animation clip chunk (asset type 0x006). |
| `dev/clip_layout.py` | Map a clip's reference graph and solve for the element size of each block. |
| `dev/clip_structure.py` | Dump the entire file structure to find pose data. |
| `dev/cluster.py` | Pick and screen a cluster for §9: leaves first, then the head. |
| `dev/codec_scan.py` | Enumerate the client's out-of-line 64-bit obfuscation primitives. |
| `dev/corpus.py` | Build and query a standing corpus for the current image. |
| `dev/crate_coverage.py` | Which client functions does a crate implement, and in what state. |
| `dev/deviation_check.py` | Check that the legacy deviations and the code agree. |
| `dev/disp_scan.py` | Every instruction in `.text` whose memory operand has a given displacement. |
| `dev/eng_build.py` | Build the engine-slot table by walking the disassembly block by block. |
| `dev/eng_bytescan.py` | Byte-level scan of ConstructEngineSubsystems for 64-bit stores with a |
| `dev/eng_class_profile.py` | Profile every subsystem class: its constructor and its vtables. |
| `dev/eng_csv.py` | Produce the engine-slot table from the linear-sweep disassembly. |
| `dev/eng_csv2.py` | Emit dev/engine_subsystems.csv from dev/eng_tab.json plus tail/attach facts. |
| `dev/eng_dump.py` | Linear-sweep disassemble a VA range of the offline image, skipping bad bytes. |
| `dev/eng_filter.py` | Filtered view of the engine dump: keep only decision-relevant instructions. |
| `dev/eng_gen_classes.py` | Write `crates/ow-engine/src/classes.rs` from the constructor/vtable profile. |
| `dev/eng_gen_subsystems.py` | Generate `crates/ow-engine/src/subsystems.rs` from the verified census. |
| `dev/eng_rip.py` | Resolve every rip-relative memory operand in the engine dump and report |
| `dev/eng_tab.py` | Per-block reconstruction of ConstructEngineSubsystems (0x140554220). |
| `dev/eng_table.py` | Reconstruct the engine-slot table of ConstructEngineSubsystems (0x140554220). |
| `dev/eng_verify_schedule.py` | Re-derive ConstructEngineSubsystems' schedule from the instruction stream. |
| `dev/eng_win.py` | Print raw disassembly windows (multiple ranges) from the engine dump. |
| `dev/engine_ref_scan.py` | Find every RIP-relative reference to one or more data addresses in .text. |
| `dev/engine_slot_consumers.py` | Which functions consume which `[engine + slot]`, and what they do with it. |
| `dev/field_index.py` | Field-access index over the complete client image. |
| `dev/find_anim_decoder.py` | Find code that reads the animation clip header, by the loads it must make. |
| `dev/find_field_writes.py` | Find the code that reads or writes one struct-field offset. |
| `dev/find_tables.py` | Find large arrays of code pointers (jump/dispatch tables) in the module image. |
| `dev/fn.py` | Find and read the client's functions in the current image. |
| `dev/fn_extent.py` | Recover a function's TRUE extent when the image stores it as `.pdata` fragments. |
| `dev/fp_table.py` | Decode the client's config-var name table and read each var's default value. |
| `dev/frame_check.py` | Check cited addresses and function-name entries against the one address frame. |
| `dev/gh.py` | Call the Ghidra bridge over HTTP. |
| `dev/gh_apply_names.py` | Name the client's functions in the Ghidra project, and carry the written findings with them. |
| `dev/gh_apply_types.py` | Apply the understood struct layouts and function prototypes to the Ghidra program. |
| `dev/gh_decompile.py` | Decompile one client function by address and write it under dev/decompiles. |
| `dev/gjk_closest_diff.py` | Differential probe: the closest-point GJK, client vs `ow-sim`. |
| `dev/gjk_simplex_diff.py` | Differential probe: the closest-point sub-simplex bodies, client vs `ow-sim`. |
| `dev/gjk_simplex_probe.py` | Oracle probe for the closest-point sub-simplex routines. |
| `dev/gjk_trace.py` | Trace the type-3 triangle test's closest-point GJK over the diff corpus. |
| `dev/gjk_trace_one.py` | Trace the client's closest-point GJK one descriptor at a time. |
| `dev/imm_scan.py` | Scan warm .text pages for 4/8-byte little-endian immediate constants. |
| `dev/ks_hash_test.py` | Test hash-based keystream constructions against the known page stream. |
| `dev/ks_key_test.py` | Test candidate keys/counters against the known page keystream. |
| `dev/ks_linear.py` | Berlekamp-Massey linear-complexity test on the page keystream. |
| `dev/loader_imports.py` | (no header) |
| `dev/make_index.py` | Build the tool tables in docs/tools.md from the tools' own headers. |
| `dev/mesh_support_diff.py` | Differential probe: the type-3 support-point walk, client vs `ow-sim`. |
| `dev/model_class_search.py` | Search the reference STU class definitions for a class whose declared field |
| `dev/model_registry.py` | Enumerate the client's registered class descriptors by their call sites. |
| `dev/offline_page_recover.py` | Recover Overwatch.exe `.text` / `.pdata` offline with the known page cipher. |
| `dev/patch_clean_pe.py` | Build a clean analysis PE: the install's headers plus the recovered .text. |
| `dev/pdata_lookup.py` | Lookup .pdata function ranges containing given rvas. |
| `dev/pe_layout.py` | Classify an address in the install's PE: raw-backed, zero-fill (BSS), or unmapped. |
| `dev/pool_lea_args.py` | Which function collects a given object offset and hands it to a helper. |
| `dev/pool_scan.py` | Verified store/load census for the Domino world's pool-table fields. |
| `dev/probe_candidate_evaluator.py` | Run the fan's candidate evaluator `0x1420328c0` offline with a built world. |
| `dev/probe_cellbytes.py` | Diagnostic: settle MapChunkCellBytesFixup's array/record indirection. |
| `dev/probe_evaluator.py` | Trace one call of an obfuscated function, to map its executed blocks. |
| `dev/probe_node_types.py` | Recover the node-type registry table from the image. |
| `dev/probe_policy_blocks.py` | Recover a function's block graph from the image bytes, and tell a computed |
| `dev/queue.py` | The work queue and the progress number, by tier (`docs/provenance.md`). |
| `dev/rd.py` | Disassemble or hex-dump a virtual-address range of the local image. |
| `dev/rdc.py` | Disassemble a VA range, resolving RIP-relative operands to their float quads. |
| `dev/rea_session.py` | A persistent REA session, so a 65 MB image is analysed once, not per question. |
| `dev/reach.py` | Which client functions a unit's differential actually executes. |
| `dev/read.py` | One command that prepares a reading session: the evidence pack for a function. |
| `dev/remove_fns.py` | Remove a named set of functions from Rust files. |
| `dev/rip_refs.py` | Find RIP-relative references (lea/mov/cmp, any opcode) to a set of addresses. |
| `dev/slot_call_backscan.py` | Count every register-indirect dispatch that consumes a vtable slot value. |
| `dev/slot_reg_scan.py` | Find vtable-slot dispatches that go through a **register**, not a memory operand. |
| `dev/static_field_scan.py` | Where the client's own code compares an STU field hash or class hash. |
| `dev/static_mesh_consumers.py` | Who builds a Domino shape, and does the builder read a stored mesh? |
| `dev/static_model_schema.py` | Decode a class's field table from its field-table installer function. |
| `dev/static_rva_tables.py` | The image-base-relative 4-byte RVA dispatch tables, and what they select. |
| `dev/static_slots.py` | What a set of client functions read and call, by displacement. |
| `dev/strscan.py` | Decode the image's XOR-obfuscated strings, and search them by regex. |
| `dev/tex_oracle.py` | Cross-check our texture decoders against an independent implementation. |
| `dev/throughput.py` | How much verified behaviour one unit buys, and what it costs per function. |
| `dev/vtable_census.py` | The vtable census: every run of code pointers in `.rdata`/`.data`, as a table. |
| `dev/vtable_dispatch_probe.py` | Can the oracle execute a virtual dispatch? |
| `dev/xref_rva.py` | Scan a session image for code references to given rvas. |
<!-- dev-tools:end -->

## Data probes: `crates/ow-tank`

Read-only probes over the operator's installation. Each row is a cargo binary:
`cargo run --release -p ow-tank --bin <binary> -- …` (its own usage line names it
`ow-tank-<binary>`). Examples are `cargo run --release -p ow-tank --example
<name> -- …`.

| binary | answers |
|---|---|
| `hero` | a hero's asset and entity STU fields, GUID-typed fields resolved to their target type (`--from 0x…` for any asset, `--fields` for every field) |
| `model` | a model asset: meshes, extents, texcoords, vertex attributes |
| `skel` | which chunk of a model carries the skeleton |
| `modelanim` | model → animation linkage, read from OWLib's own class table |
| `anim` | the clip hunt: `--census` installed assets per type, `--scan` assets naming a target instance type, `--walk` asset references from a GUID, `--bones` a clip body's bone tables and float regions |
| `combo` | asset associations at **component** granularity |
| `assoc` | asset-level associations OWLib-style, optional JSON export |
| `look` | follow a map placement's `look` reference and see whether it reaches a texture |
| `light` | lighting manifests (type `0x0BD`): header and chunk list |
| `tex` | textures from the install to PNG, a format census, and the BC6H self-test |
| `shader` | shader assets: the `0x085` group, `0x087` code, `0x086` instance (`0x086` is empty in this build's registry) |
| `sound` | the sound layer: a census of every sound type, the Wwise RIFF header walk on real payloads |
| `replay` | a highlight replay: the `prp` block and the `phl` container around it |
| `content` | the content surface: unlocks, cosmetics, loot boxes, achievements, seasons, conversations |
| `stu` | the typed STU layer: class registry and per-instance decoding |
| `combat` | a per-hero combat table: pools, weapon graphs, every volley literal |
| `params` | statescript graph parameters, by hero or by asset |
| `refwalk` | transitive asset references from a hero or asset, with the graphs and damage nodes reached |
| `verify_probe` | the harness's tier-2 line protocol (internal, not a user tool) |

| example | answers |
|---|---|
| `blendset_probe [hero]` | the first-person blend-tree set: items, clips, slots, weights, retarget params, posed arm/weapon positions |
| `blendtree_probe [hero] [item] [tree]` | one blend tree's instances with class/field names and typed values |
| `retarget_probe [hero]` | character vs view-model bind and hierarchy deltas |
| `refskel_probe` | the animation reference skeleton among the install's models |
| `refclip_probe` | a `0x00020400`-family ("first-person") clip through the reference decoder |
| `clip_chan_probe [clip]` | a clip's sampled rotation/position channels against the rig bind |
| `posecheck` | gate: does a decoded clip produce a coherent pose |
| `fpcomp_probe [hero]` | the first-person component and the model component of a hero's view model |
| `hardpoint_probe` | the first-person weapon hardpoints and the bone each resolves to |
| `bonemap_probe [-- --all]` | a mesh's bone indices against the skeleton `Lookup`: the permutation, the size fit, and the bind-distance test that picks the right rule |
| `stu_probe <guid> <instances>` | raw STU payload bytes and the resolved layout of chosen instances |
| `mover_fields_probe` | the mover component's declared field table (offset, hash, …) |
| `collision_chunk_scan` | what the practice range's `MAP_CHUNK_COLLISION` payload holds |
| `holder_census` | what the practice range's models carry for collision, by shape mode |
| `map_entity_probe` | the practice range's entity placeables and their component ids |
| `mesh_world_dump` | the range's assembled mesh world, for `dev/probe_candidate_evaluator.py` |

| other crate | answers |
|---|---|
| `ow-casc` bin `census` | a read-only byte census of the install's CASC store |
| `ow-casc` example `cdn_fetch` | a live CDN probe for the read-only verification protocol |
| `ow-scene` bin `ground_probe` | the map's ground height sampled along a straight path |
| `ow-render` example `d3d11_smoke` | create the client's D3D11 device and swap chain on a hidden window and run the step list |

## The client: `crates/ow-client`

The one launchable client: practice range by default, assembled through
`ow-scene` and `ow-tank::mapresolve`. A terminal launch asks for a hero; every
non-interactive path takes a flag.

| command | what it does |
|---|---|
| `cargo run --release -p ow-client` | the practice-range eye-check |
| `cargo run --release -p ow-client -- --list-maps` | map headers and variation modes |
| `cargo run --release -p ow-client -- --list-heroes` | the practice mode's roster: names and forward speeds |
| `cargo run --release -p ow-client -- --hero tracer` | spawn with a hero of the mode's roster (name or asset index) |
| `cargo run --release -p ow-client -- --no-hero` | skip the hero prompt |
| `cargo run --release -p ow-client -- --renderer d3d11` | the client's production backend (default is the wgpu viewer) |
| `cargo run --release -p ow-client -- --shot out.png --width 1280 --height 720` | one screenshot, then exit |
| `cargo run --release -p ow-client -- --tour [dir] --count 16` | many viewpoints from one load (three yaws each), then exit |
| `cargo run --release -p ow-client -- --collision level\|models\|both` | which collision world the walker uses (default `level`) |
| `cargo run --release -p ow-client -- --speed 5.5` | the walk's input magnitude in m/s (default: the picked hero's forward speed, else the install-wide 5.5) |
| `cargo run --release -p ow-client -- --spawn X Y Z` | spawn position override |
| `cargo run --release -p ow-client -- --walk-log` | log the live walk's positions |
| `cargo run --release -p ow-client -- --wall-audit` | the wall audit over the collision world, then exit |
| `cargo run --release -p ow-client -- --walk-test` | the walk test over the collision world, then exit |
| `cargo run --release -p ow-client -- --walk-column X Z` | walk a column at `(X, Z)`; add `--render-column` to render it too |
| `cargo run --release -p ow-client -- --frames N` | exit after N rendered frames, printing the frame count and the walker position |
| `cargo run --release -p ow-client -- --d3d11-frames N` | the same limit on the D3D11 backend (presented frames) |
| `cargo run --release -p ow-client -- --chunks` | an explicit chunk diagnostic (a chunk list is not a map, so the view does not move) |

`cargo test --release -p ow-tank --test hero_select_real` checks the roster,
names, marker and movement rows against the install.

## Decompilation: Ghidra

The working project is `dev/ghidra_run/owmod_clean` (git-ignored); its only
program is `Overwatch.exe`, and [`ghidra-project.md`](ghidra-project.md) gives the
base, the address rule, the census and the workflow. A clean analysis PE (the
install's headers plus the recovered `.text`) is built with `python
dev/patch_clean_pe.py` under the git-ignored `dev/data/offline_recover/`.

### The `ghidra` MCP entry is a bridge, not an analyzer

The `ghidra` server in `~/.pi/agent/mcp.json` forwards to `GHIDRA_MCP_URL`
(`127.0.0.1:8089`) and otherwise scans ports 8089-8104. Something must host
GhidraMCP there: the GUI with the plugin, or the standalone
`com.xebyte.headless.GhidraMCPHeadlessServer --port 8089` from
`E:/ghidra/ghidra-mcp/build/libs/GhidraMCP-7.0.0.jar`. With neither running the
bridge still answers, but every tool says `No instance connected` (measured
2026-11-16).

### REA's own Ghidra provider (`rea`, `npx rea-agents`)

REA drives a **second, independent** analysis of the same bytes, useful where the
working project's bodies are cut ([`ghidra-project.md`](ghidra-project.md),
chained continuations). It reads environment variables from **its own process**
only — there is no config file:

| variable | value on this machine |
|---|---|
| `GHIDRA_INSTALL_DIR` | `E:/ghidra/ghidra_12.1.4_PUBLIC` |
| `JAVA_HOME` | `E:/ghidra/jdk-21` |
| `REA_GHIDRA_STARTUP_TIMEOUT_MS` | `10800000` (3 h; default 330 000) |
| `GHIDRA_HEADLESS_MAXMEM` | `12G` (Ghidra's default is `-Xmx2G`) |
| `REA_GHIDRA_DISABLED_ANALYZERS` | the ten names below |

Without `JAVA_HOME` REA finds the machine's runtime-only Java 8 and refuses: it
needs a 64-bit full **JDK 21 or newer**, the JDK Ghidra ships with. All are
persisted at user level (the last three in `~/.pi/agent/mcp.json` under
`mcpServers.rea`) — but **a running MCP server keeps the environment it was
started with**, so an already-running `rea` keeps reporting `not_configured`, or
the 330 s deadline, until it restarts.

```sh
rea doctor                                   # readiness, per check
rea decompile <exe> --procedure 0x140d42fd0 \
    --snapshot dev/data/rea/ow_clean.snapshot # caches this one answer
```

`rea doctor` verifies the install, the headless launcher, the native decompiler,
the JDK and the Windows native-authority controls.

#### The startup failures and the settings that answer them

**Measured 2026-11-15** on `Overwatch_clean.exe` (65 MB, 119,976 procedures,
10.7 M instructions).

| symptom | cause | setting |
|---|---|---|
| `provider_timeout` after 330 s; `Ghidra startup deadline elapsed` | the deadline covers **import + full auto-analysis**, not a handshake | `REA_GHIDRA_STARTUP_TIMEOUT_MS=10800000` |
| pi cuts the call long before REA's deadline | pi's MCP `timeout` is 60 s per request | `"timeout": 10800` in the `rea` entry |
| a 1 h deadline still did not finish | `analyzeHeadless` defaults to `-Xmx2G` (the run wanted 5.4 GB), and Ghidra's default analyzers spend hours inventing function starts the `.pdata` map already has | `GHIDRA_HEADLESS_MAXMEM=12G` and `REA_GHIDRA_DISABLED_ANALYZERS` |

`REA_GHIDRA_DISABLED_ANALYZERS` takes **analyzer names**, comma-separated, applied
from a pre-script; a name Ghidra does not have makes that script fail while
headless keeps analysing with the defaults, so a typo shows up as the same
hours-long run, not as an error. The check is the log: with this list the
`ClearFlowAndRepairCmd` pass never starts. Checked against Ghidra 12.1.4; it is
the function-start/repair set of
[`ghidra/ConfigureQualityAnalysis.java`](ghidra/ConfigureQualityAnalysis.java):

```text
Function Start Search, Aggressive Instruction Finder, Call-Fixup Installer,
Shared Return Calls, Subroutine References, Decompiler Parameter ID,
Non-Returning Functions - Discovered, Non-Returning Functions - Known,
PDB Universal, x86 Constant Reference Analyzer
```

With those, one open of the clean PE is **48 min 11 s** end to end, peak heap
5.4 GB, `analyzer_preset: ghidra-default+disabled:<the ten names>`; that session
then serves many queries until the MCP server exits or `close_binary` is called.
**Measured 2026-11-21:** `rea decompile` on a 230 KB single-section PE took
**6 min 20 s** and returned full Evidence (`ev_d7dd...`, ghidra `12.1.4`,
sha256-matched subject) with `function_body_evidence:
complete-inclusive-ranges-v1` — the whole-body property the working project loses
to chained continuations. Cost is per session (`import_mode:
ephemeral-source-immutable`, database deleted on close).

**The snapshot is a query cache, not an analysis database**: `operation +
parameters` -> result, bound to the target digest and the analysis profile. A
repeated identical call returns from the file without starting Ghidra (measured
0.5 s); a *new* procedure, or any profile change, pays the full 48 minutes again.

#### A session that survives the wait: `dev/rea_session.py`

`open_binary` is **lazy** (measured `ok` in **145 ms**, starting nothing) and the
*first query* after it pays the whole 48 minutes **inside one tool call**: an
agent that blocks on it can do nothing meanwhile, and a call the client abandons
does not stop the analysis. So REA is driven through files:

```sh
python dev/rea_session.py start        # one MCP server, detached, 3 h deadline
python dev/rea_session.py status       # phase, pid, pending requests
python dev/rea_session.py call function '{"procedure":"0x142153b0"}' --timeout 3600
python dev/rea_session.py call binary_overview '{}' --timeout 7200 --no-wait
python dev/rea_session.py stop
```

`--no-wait` is the point: the request is queued at once, the answer is written to
`res/<id>.json` for a later read, and the session stays warm, so REA becomes a
per-question tool instead of a dedicated job. State lives in
`dev/data/rea/session/` (`state.json`, `req/`, `res/`, `server.log`). The stored
`dev/data/rea/ow_clean.snapshot` no longer matches the current profile, so
importing it fails with `evidence_integrity_mismatch` (`profile_mismatch`) —
harmless, but its cached answers are not reachable from a differently-configured
server.

**Measured 2026-11-15, warm session:** `analyze_function` on `0x1421551E0`
answered in **0.64 s** with full Evidence (`ev_2b3e24...`, 106 KB,
sha256-matched). Two limits: the tool names are REA's own (`analyze_function`,
`procedure_pseudo_code`, `read_function_instructions`, `binary_overview`), not
`function`/`decompile` — `python dev/rea_session.py call __tools_list__ '{}'`
prints all 186; and **a body with no `.pdata` entry does not exist for REA
either** — `0x1417ADE10` returns `No procedure exists at the requested address`.
`complete-inclusive-ranges-v1` is bounded by the client's own unwind table, the
same bound the working project has, so a no-`.pdata` blob is confirmable by
neither instrument: that gap is closed as a negative.

Canonical scripts are tracked in [`ghidra/`](ghidra/) and deployed to
`C:/Users/Happy/ghidra_scripts/` (Ghidra only loads scripts from there):

| script | what it does |
|---|---|
| `McpDecompile.java <args-file> <out-file> [timeout-sec]` | the one parameterised decompiler: whitespace-separated `start end` pairs, `#` comments allowed, functions created if Ghidra has none |
| `McpCallers.java <args-file> <out-file>` | callers of each target, with call-site context |
| `FunctionCensus.java` | read-only `.pdata`/function census, for checking a clean import against the live project |
| `DisassemblePdataFunctions.java` | fill the real `.pdata` bodies after a `-noanalysis` clean import |
| `ExportAnnotations.java`, `ApplyAnnotations.java` | move annotations from the pre-clean project to the clean one |
| `CreateMissingNames.java`, `CheckNames.java` | create the no-`.pdata` leaf names, then verify the CSV landed |
| `ImportStructs.java` | apply [`struct-layouts.csv`](struct-layouts.csv) to the program |
| `ConfigureQualityAnalysis.java` | reference/data/string analysis without function-start or body-repair heuristics |

The `.pdata`/`.text` repair pipeline of
[`ghidra-image-audit.md`](ghidra-image-audit.md) and
[`ghidra-migration.md`](ghidra-migration.md) is one script per repair:
`BodySnapshot`, `ChainConflicts`, `FixFragmentedPdataFunctions`,
`FixOuterBodies`, `FixOverlapNeighbours`, `MergeChainBodies`,
`RecoverPdataFunctions`, `RecoverPointerFunctions`, `RecoverRealPdataFunctions`,
`PdataRepairList`, `RecoveryAudit`, `ResizePdataFunction`, `DumpFunctionRanges`,
`ProbeFlow`, `ClearFalseNoReturn`, `NoReturnImpact`, `NoReturnList`,
`NoReturnProof`, `DisableNoisyAnalyzers`, `ImageAudit`, `ImageWorklist`,
`DecompScope`, `ApplyMoverLabels`, `RenameProgram`.

```text
analyzeHeadless.bat E:/overwatch-client-rs/dev/ghidra_run/owmod_clean Overwatch.exe \
  -noanalysis -scriptPath C:/Users/Happy/ghidra_scripts \
  -postScript McpDecompile.java E:/overwatch-client-rs/dev/data/corpus/args.txt E:/overwatch-client-rs/dev/data/corpus/out.c
```

## Housekeeping rules

1. A tool stays only if this page lists it (the table is generated from the
   tools themselves) and it still answers a question someone will ask again.
   One-off probes whose answer is already in `docs/formats/` are deleted, not
   parked.
2. A tool that is a superset of another is deleted, and the surviving one's
   header says what it replaced.
3. Every tool's header says what question it answers, in one line. That line is
   the table entry: edit the header and run `python dev/make_index.py`.
4. Outputs larger than about 1 MB go outside the repo.
5. The tools must run from the repository root (`python dev/<tool>.py`).
