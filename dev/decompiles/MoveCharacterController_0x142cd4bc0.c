
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Normalises the entry quaternion and publishes the new velocity

void MoveCharacterController(float *param_1,longlong param_2,float *param_3)

{
  float fVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  undefined8 uVar9;
  uint uVar10;
  int iVar11;
  longlong lVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  undefined1 auStack_78 [32];
  float local_58;
  float fStack_54;
  float fStack_50;
  undefined4 uStack_4c;
  float local_48;
  float fStack_44;
  float fStack_40;
  undefined4 uStack_3c;
  float local_38;
  float fStack_34;
  float fStack_30;
  undefined4 uStack_2c;
  float local_28;
  float fStack_24;
  float fStack_20;
  float fStack_1c;
  ulonglong local_18;
  
  local_18 = _DAT_143ac5f40 ^ (ulonglong)auStack_78;
  fVar5 = param_3[4];
  fVar6 = param_3[5];
  fVar7 = param_3[6];
  fVar8 = param_3[7];
  auVar2._4_4_ = -(uint)(param_3[1] == param_1[5]);
  auVar2._0_4_ = -(uint)(*param_3 == param_1[4]);
  auVar2._8_4_ = -(uint)(param_3[2] == param_1[6]);
  auVar2._12_4_ = -(uint)(param_3[3] == param_1[7]);
  uVar10 = movmskps((int)local_18,auVar2);
  fVar13 = 1.0 / SQRT(fVar8 * fVar8 + fVar7 * fVar7 + fVar6 * fVar6 + fVar5 * fVar5);
  if ((char)(uVar10 & 7) == '\a') {
    auVar3._4_4_ = -(uint)(param_1[1] == fVar6);
    auVar3._0_4_ = -(uint)(*param_1 == fVar5);
    auVar3._8_4_ = -(uint)(param_1[2] == fVar7);
    auVar3._12_4_ = -(uint)(param_1[3] == fVar8);
    iVar11 = movmskps(uVar10 & 7,auVar3);
    if ((iVar11 == 0xf) ||
       (auVar4._4_4_ = -(uint)(param_1[1] == fVar13 * fVar6),
       auVar4._0_4_ = -(uint)(*param_1 == fVar13 * fVar5),
       auVar4._8_4_ = -(uint)(param_1[2] == fVar13 * fVar7),
       auVar4._12_4_ = -(uint)(param_1[3] == fVar13 * fVar8), iVar11 = movmskps(iVar11,auVar4),
       iVar11 == 0xf)) goto LAB_142cd4d7d;
  }
  fVar1 = param_1[9];
  *param_1 = fVar13 * fVar5;
  param_1[1] = fVar13 * fVar6;
  param_1[2] = fVar13 * fVar7;
  param_1[3] = fVar13 * fVar8;
  uVar9 = *(undefined8 *)(param_3 + 2);
  *(undefined8 *)(param_1 + 4) = *(undefined8 *)param_3;
  *(undefined8 *)(param_1 + 6) = uVar9;
  fVar5 = param_3[4];
  fVar6 = param_3[5];
  fVar7 = param_3[6];
  fVar8 = param_3[7];
  fVar14 = fVar6 + fVar6;
  fVar15 = fVar7 + fVar7;
  fVar13 = (fVar5 + fVar5) * fVar5;
  local_58 = (1.0 - fVar14 * fVar6) - fVar15 * fVar7;
  fStack_44 = (1.0 - fVar13) - fVar15 * fVar7;
  fStack_30 = (1.0 - fVar13) - fVar14 * fVar6;
  uStack_4c = 0;
  fStack_34 = (fVar5 + fVar5) * fVar8;
  local_38 = fVar14 * fVar8 + fVar15 * fVar5;
  fStack_54 = fVar15 * fVar8 + fVar14 * fVar5;
  fStack_40 = fStack_34 + fVar15 * fVar6;
  fStack_50 = fVar15 * fVar5 - fVar14 * fVar8;
  local_48 = fVar14 * fVar5 - fVar15 * fVar8;
  fStack_34 = fVar15 * fVar6 - fStack_34;
  local_28 = *param_3;
  fStack_24 = param_3[1];
  fStack_20 = param_3[2];
  fStack_1c = param_3[3];
  uStack_3c = uStack_4c;
  uStack_2c = uStack_4c;
  for (; fVar1 != -NAN;
      fVar1 = *(float *)(*(longlong *)(param_2 + 0x2b8) + 0x54 + (longlong)(int)fVar1 * 0xc0)) {
    lVar12 = *(longlong *)(param_2 + 0x2b8) + (longlong)(int)fVar1 * 0xc0;
    ShapeBoundsDispatch(lVar12,param_2,&local_58);
    if (*(int *)(lVar12 + 0xa4) != -1) {
      FUN_142cf32d0(param_2 + 0x1b0,*(int *)(lVar12 + 0xa4),lVar12,*(undefined4 *)(lVar12 + 0x88));
    }
  }
  *(undefined1 *)(param_2 + 400) = 1;
LAB_142cd4d7d:
  FUN_1426c3d40(local_18 ^ (ulonglong)auStack_78);
  return;
}

