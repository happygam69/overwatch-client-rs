
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Resolves a requested range against a key state's resident intervals

void DynamicIndexResolveRange
               (undefined8 *param_1,undefined8 param_2,ulonglong *param_3,longlong *param_4,
               undefined4 *param_5)

{
  ulonglong uVar1;
  char cVar2;
  uint uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  uint uVar6;
  undefined4 uVar7;
  undefined1 auStack_1b8 [32];
  undefined8 local_198;
  undefined1 local_188 [16];
  undefined1 local_178 [16];
  char local_168;
  undefined1 local_160 [16];
  ulonglong local_38;
  
  local_38 = _DAT_143ac5f40 ^ (ulonglong)auStack_1b8;
  DynamicIndexFindContextInit(local_178,*param_1,param_1[1]);
  local_198 = 0;
  DynamicIndexFindEntry(param_1,param_2,local_178,0);
  if (local_168 != '\0') {
    uVar6 = local_160._8_4_;
    uVar1 = *param_3;
    local_188 = local_160;
    if (uVar1 <= uVar6) {
      uVar3 = (uint)param_3[1];
      if (uVar3 == 0xffffffff) {
        uVar3 = uVar6 - (int)uVar1;
      }
      if (uVar3 + uVar1 <= (ulonglong)uVar6) {
        *(uint *)(param_4 + 1) = uVar3;
        *param_4 = uVar1 + local_160._0_8_;
        uVar4 = local_160._0_4_;
        uVar5 = local_160._4_4_;
        uVar7 = local_160._12_4_;
        if (uVar3 != 0) {
          cVar2 = DynamicIndexRangeIsResident(local_178,param_4,CONCAT71((uint7)local_160._9_3_,1));
          if (cVar2 == '\0') goto LAB_1425116c0;
          uVar4 = local_188._0_4_;
          uVar5 = local_188._4_4_;
          uVar6 = local_188._8_4_;
          uVar7 = local_188._12_4_;
        }
        if (param_5 != (undefined4 *)0x0) {
          *param_5 = uVar4;
          param_5[1] = uVar5;
          param_5[2] = uVar6;
          param_5[3] = uVar7;
        }
      }
    }
  }
LAB_1425116c0:
  DynamicIndexFindContextFree(local_178);
  FUN_1426c3d40(local_38 ^ (ulonglong)auStack_1b8);
  return;
}

