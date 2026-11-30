## evidence_id

ev_477bf8d06fd41619d27c514f744d369d65e8360903ebb17c22f0c2c933518648

## subject.name

module_offline_pe.bin

## subject.digest

| Key    | Value                                                            |
|--------|------------------------------------------------------------------|
| sha256 | 8fcec99488de4eaff578446faf29d9e8ad84898f0ff1cb956399917125f0fced |

## subject.format

pe

## subject.architecture

x86_64

## subject.local_path

E:\overwatch-client-rs\dev\data\offline_recover\analysis\rea\module_offline_pe.bin

## provider

| Key     | Value  |
|---------|--------|
| id      | ghidra |
| name    | Ghidra |
| version | 12.1.4 |

## analysis_profile.provider

| Key     | Value  |
|---------|--------|
| id      | ghidra |
| name    | Ghidra |
| version | 12.1.4 |

## analysis_profile.parameters.target_kind

executable

## analysis_profile.parameters.target_format

pe

## analysis_profile.parameters.executable_role

application

## analysis_profile.parameters.managed

false

## analysis_profile.parameters.native_aot_metadata

| Key                  | Value                       |
|----------------------|-----------------------------|
| contract_revision    | rtr-9.1-x64-pe-read-only-v3 |
| source_bytes         | 134217728                   |
| work_units           | 67108864                    |
| working_memory_bytes | 67108864                    |
| report_bytes         | 4194304                     |

## analysis_profile.parameters.architecture

x86_64

## analysis_profile.parameters.available_architectures

x86_64

## analysis_profile.parameters.import_mode

ephemeral-source-immutable

## analysis_profile.parameters.annotation_policy

atomic-function-entry-metadata-v1

## analysis_profile.parameters.load_image_observations

source-mappings-entry-context-v2

## analysis_profile.parameters.function_body_evidence

complete-inclusive-ranges-v1

## analysis_profile.parameters.function_references

complete-body-and-entry-reference-manager-v2

## analysis_profile.parameters.call_relationship_coverage

resolved-call-reference-diagnostics-v1

## analysis_profile.parameters.string_inventory_evidence

defined-data-coverage-v1

## analysis_profile.parameters.location_resolution

explicit-address-exact-entry-symbol-first-v3

## analysis_profile.parameters.instruction_flow_evidence

decoded-return-pcode-v1

## analysis_profile.parameters.instruction_references

exact-address-incoming-v1

## analysis_profile.parameters.function_boundary_observations

ghidra-terminal-call-limitations-v1

## analysis_profile.parameters.no_return_repair

disabled-windows-p0

## analysis_profile.parameters.process_launch

official-headless-script-v1

## analysis_profile.parameters.jump_table_evidence

typed-case-default-blocks-v1

## analysis_profile.parameters.decompiler_jump_loads

true

## analysis_profile.parameters.loader

auto-from-header

## analysis_profile.parameters.language_id

auto-from-header

## analysis_profile.parameters.compiler_spec_id

auto-default

## analysis_profile.parameters.analyzer_preset

ghidra-default+disabled:Decompiler Parameter ID,Decompiler Switch Analysis,Non-Returning Functions - Discovered

## analysis_profile.parameters.analysis_options.disabled_analyzers

Decompiler Parameter ID,Decompiler Switch Analysis,Non-Returning Functions - Discovered

## analysis_profile.digest

16a5154326b6b235fd889760c190ddc57232f1bc196b6614b636962d1138d4b4

## predicate_type

rea.analysis

## operation

analyze_function

## parameters

| Key       | Value       |
|-----------|-------------|
| procedure | 0x140037320 |

## raw_result.value.procedure.address

0x140037320

## raw_result.value.procedure.name

FUN_140037320

## raw_result.value.procedure.classification

| Key          | Value                   |
|--------------|-------------------------|
| external     | false                   |
| thunk        | false                   |
| thunk_target | null                    |
| provenance   | ghidra-function-manager |

## raw_result.value.procedure.body.available

true

## raw_result.value.procedure.body.provenance

ghidra-function-body-address-set

## raw_result.value.procedure.body.ranges

| start       | end         |
|-------------|-------------|
| 0x140037320 | 0x140037499 |

## raw_result.value.procedure.body.total_bytes

378

## raw_result.value.procedure.body.span_bytes

378

## raw_result.value.procedure.body.non_contiguous

false

## raw_result.value.procedure.body.contains_entry

true

## raw_result.value.procedure.signature

undefined FUN_140037320()

## raw_result.value.procedure.locals

| description                          | provenance               |
|--------------------------------------|--------------------------|
| undefined8 local_res8 @ Stack[0x8]:8 | ghidra-function-database |

## raw_result.value.pseudocode


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_140037320(undefined8 param_1,int param_2,int param_3)

{
  int iVar1;
  
  if (param_2 != 0) goto LAB_140037479;
  DAT_14429d8e8 = (code *)(*(code *)0x3842b6c)(param_1,"nvapi_QueryInterface");
  _DAT_14429d8f0 = (undefined1 *)(*(code *)0x3842b6c)(param_1,"nvapi_Direct_GetMethod");
  if (DAT_14429d8e8 == (code *)0x0) {
    return -1;
  }
  if (_DAT_14429d8f0 == (undefined1 *)0x0) {
[truncated: showing tokens 0–1500 of 29363]
