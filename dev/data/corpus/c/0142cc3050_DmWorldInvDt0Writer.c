
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// The writer of dmWorld.m_inv_dt0 (+0x198)

void DmWorldInvDt0Writer(longlong param_1,undefined1 (*param_2) [16],undefined4 param_3,
                        undefined4 param_4,undefined1 param_5)

{
  int iVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  undefined1 local_res8 [8];
  undefined1 local_res10 [8];
  undefined1 local_68 [8];
  float fStack_60;
  float fStack_5c;
  uint local_58;
  uint uStack_54;
  uint uStack_50;
  uint uStack_4c;
  float local_48;
  float fStack_44;
  float fStack_40;
  float fStack_3c;
  undefined4 local_38;
  undefined4 local_34;
  undefined1 local_30;
  undefined1 local_2f;
  undefined1 local_2e;
  
  FUN_142cfd1c0(local_res10);
  if (*(char *)(param_1 + 400) != '\0') {
    FUN_142cfd1c0(local_res8);
    FUN_142caf970(param_1 + 0x1b0,param_1);
    *(undefined1 *)(param_1 + 400) = 0;
  }
  _local_68 = *param_2;
  fVar5 = local_68._0_4_;
  fVar6 = local_68._4_4_;
  fVar7 = local_68._8_4_;
  fVar8 = local_68._12_4_;
  auVar2 = divps(_DAT_142fa62f0,_local_68);
  local_2e = param_5;
  local_30 = *(undefined1 *)(param_1 + 0x4c5);
  local_2f = 0;
  local_58 = auVar2._0_4_ & -(uint)(1.17549435e-35 < ABS(fVar5));
  uStack_54 = auVar2._4_4_ & -(uint)(1.17549435e-35 < ABS(fVar6));
  uStack_50 = auVar2._8_4_ & -(uint)(1.17549435e-35 < ABS(fVar7));
  uStack_4c = auVar2._12_4_ & -(uint)(1.17549435e-35 < ABS(fVar8));
  fStack_3c = *(float *)(param_1 + 0x198);
  local_48 = fStack_3c * fVar5;
  fStack_44 = fStack_3c * fVar6;
  fStack_40 = fStack_3c * fVar7;
  fStack_3c = fStack_3c * fVar8;
  local_38 = param_3;
  local_34 = param_4;
  FUN_142cfd1c0(local_res8);
  FUN_142cbe9a0(param_1);
  iVar1 = FUN_142cfd1e0(local_res8);
  if ((*(char *)(param_1 + 0x192) != '\0') &&
     (auVar2._4_4_ = -(uint)(0.0 < fVar6), auVar2._0_4_ = -(uint)(0.0 < fVar5),
     auVar2._8_4_ = -(uint)(0.0 < fVar7), auVar2._12_4_ = -(uint)(0.0 < fVar8),
     iVar1 = movmskps(iVar1,auVar2), iVar1 == 0xf)) {
    FUN_142cfd1c0(local_res8);
    FUN_142cc18c0(param_1,local_68);
    iVar1 = FUN_142cfd1e0(local_res8);
    fVar5 = (float)local_68._0_4_;
    fVar6 = (float)local_68._4_4_;
    fVar7 = fStack_60;
    fVar8 = fStack_5c;
  }
  if ((*(char *)(param_1 + 0x4c6) != '\0') &&
     (auVar3._4_4_ = -(uint)(0.0 < fVar6), auVar3._0_4_ = -(uint)(0.0 < fVar5),
     auVar3._8_4_ = -(uint)(0.0 < fVar7), auVar3._12_4_ = -(uint)(0.0 < fVar8),
     iVar1 = movmskps(iVar1,auVar3), iVar1 == 0xf)) {
    FUN_142cfd1c0(local_res8);
    FUN_142cc2ae0(param_1,local_68);
    iVar1 = FUN_142cfd1e0(local_res8);
    fVar5 = (float)local_68._0_4_;
    fVar6 = (float)local_68._4_4_;
    fVar7 = fStack_60;
    fVar8 = fStack_5c;
  }
  auVar4._4_4_ = -(uint)(0.0 < fVar6);
  auVar4._0_4_ = -(uint)(0.0 < fVar5);
  auVar4._8_4_ = -(uint)(0.0 < fVar7);
  auVar4._12_4_ = -(uint)(0.0 < fVar8);
  iVar1 = movmskps(iVar1,auVar4);
  if (iVar1 == 0xf) {
    *(uint *)(param_1 + 0x198) = local_58;
  }
  FUN_142cf3330(param_1 + 0x1b0);
  return;
}

