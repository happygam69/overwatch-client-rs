
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142ce1a60(undefined8 *param_1,undefined8 *param_2,longlong param_3)

{
  float fVar1;
  undefined4 uVar2;
  undefined8 uVar3;
  undefined2 uVar4;
  float fVar5;
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  float fVar8;
  float fVar9;
  float fVar10;
  
  auVar7 = _DAT_142f844e0;
  param_1[4] = 0;
  param_1[5] = 0;
  param_1[6] = 0;
  param_1[7] = 0x3f80000000000000;
  param_1[8] = 0x3f8000003f800000;
  param_1[9] = 0x3f8000003f800000;
  param_1[10] = 0;
  param_1[0xb] = 0;
  param_1[0xc] = 0;
  param_1[0xd] = 0x3f80000000000000;
  param_1[0xe] = 0x3f8000003f800000;
  param_1[0xf] = 0x3f8000003f800000;
  param_1[0x10] = 0x3f800000;
  param_1[0x11] = 0;
  param_1[0x12] = 0x3f80000000000000;
  param_1[0x13] = 0;
  param_1[0x14] = 0;
  param_1[0x15] = 0x3f800000;
  param_1[0x16] = 0;
  param_1[0x17] = 0x3f80000000000000;
  param_1[0x18] = 0x3f800000;
  param_1[0x19] = 0;
  param_1[0x1a] = 0x3f80000000000000;
  param_1[0x1b] = 0;
  param_1[0x1c] = 0;
  param_1[0x1d] = 0x3f800000;
  param_1[0x1e] = 0;
  param_1[0x1f] = 0x3f80000000000000;
  param_1[0x20] = 0x3f800000;
  param_1[0x21] = 0;
  param_1[0x22] = 0x3f80000000000000;
  param_1[0x23] = 0;
  param_1[0x24] = 0;
  param_1[0x25] = 0x3f800000;
  param_1[0x26] = 0;
  param_1[0x27] = 0x3f80000000000000;
  uVar3 = param_2[1];
  *param_1 = *param_2;
  param_1[1] = uVar3;
  uVar3 = param_2[3];
  param_1[2] = param_2[2];
  param_1[3] = uVar3;
  auVar6 = minps(*(undefined1 (*) [16])(param_2 + 4),_DAT_142f8a590);
  auVar6 = maxps(auVar7,auVar6);
  *(undefined1 (*) [16])(param_1 + 0x2c) = auVar6;
  auVar7._0_12_ = auVar6._0_12_;
  auVar7._12_4_ = 0x3f800000;
  *(undefined1 (*) [16])(param_1 + 0x2c) = auVar7;
  auVar7 = divps(_DAT_142fa62f0,auVar7);
  *(undefined4 *)((longlong)param_1 + 0x1a4) = 0;
  *(uint *)(param_1 + 0x2e) = auVar7._0_4_ & -(uint)(1.17549435e-35 < ABS(auVar6._0_4_));
  *(uint *)((longlong)param_1 + 0x174) = auVar7._4_4_ & -(uint)(1.17549435e-35 < ABS(auVar6._4_4_));
  *(uint *)(param_1 + 0x2f) = auVar7._8_4_ & -(uint)(1.17549435e-35 < ABS(auVar6._8_4_));
  *(int *)((longlong)param_1 + 0x17c) = auVar7._12_4_;
  if ((param_3 == 0) || (*(short *)(param_2 + 8) == -1)) {
    uVar4 = 0xffff;
  }
  else {
    uVar4 = *(undefined2 *)(param_3 + (longlong)*(short *)(param_2 + 8) * 2);
  }
  *(undefined2 *)(param_1 + 0x34) = uVar4;
  fVar8 = *(float *)(param_2 + 6);
  fVar1 = *(float *)((longlong)param_2 + 0x34);
  if (fVar8 <= 0.005) {
    return;
  }
  if (fVar1 <= 0.005) {
    return;
  }
  fVar9 = *(float *)(param_2 + 7);
  if (fVar9 < 0.0) {
    return;
  }
  if ((fVar9 < ABS(fVar8 - fVar1)) || (fVar9 < 1.17549435e-35)) {
LAB_142ce1cd5:
    *(undefined4 *)((longlong)param_1 + 0x1a4) = 1;
  }
  else {
    if (0.005 <= ABS(fVar8 - fVar1)) {
      *(undefined4 *)((longlong)param_1 + 0x1a4) = 3;
      fVar5 = fVar1 - fVar8;
      fVar10 = (1.0 / fVar9) * fVar5;
      fVar5 = fVar9 * fVar9 - fVar5 * fVar5;
      if (fVar5 <= 0.0) {
        fVar5 = 0.0;
      }
      fVar5 = SQRT(fVar5) * (1.0 / fVar9);
      fVar9 = fVar1;
      if (ABS(fVar10) * 0.03492077 <= fVar5) goto LAB_142ce1ce6;
      goto LAB_142ce1cd5;
    }
    *(undefined4 *)((longlong)param_1 + 0x1a4) = 2;
  }
  fVar5 = 1.0;
  fVar10 = 0.0;
  fVar9 = fVar8;
  if (fVar8 <= fVar1) {
    fVar9 = fVar1;
    fVar8 = fVar1;
  }
LAB_142ce1ce6:
  fVar1 = *(float *)(param_2 + 7);
  uVar2 = *(undefined4 *)((longlong)param_2 + 0x3c);
  *(float *)(param_1 + 0x30) = fVar8;
  *(float *)((longlong)param_1 + 0x184) = fVar9;
  *(float *)(param_1 + 0x31) = fVar1 * 0.5;
  *(undefined4 *)((longlong)param_1 + 0x18c) = uVar2;
  *(float *)(param_1 + 0x32) = fVar10;
  *(float *)((longlong)param_1 + 0x194) = fVar10 / fVar5;
  *(undefined4 *)(param_1 + 0x33) = 0;
  *(undefined4 *)((longlong)param_1 + 0x19c) = 0;
  *(uint *)(param_1 + 0x35) = (uint)*(byte *)((longlong)param_2 + 0x42);
                    // WARNING: Read-only address (ram,0x000142f844e0) is written
                    // WARNING: Read-only address (ram,0x000142f8a590) is written
                    // WARNING: Read-only address (ram,0x000142fa62f0) is written
  return;
}

