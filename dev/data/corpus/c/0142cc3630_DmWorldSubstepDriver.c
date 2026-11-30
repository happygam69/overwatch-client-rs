
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// The substep driver of the solver chain

void DmWorldSubstepDriver
               (longlong param_1,undefined1 (*param_2) [16],undefined4 param_3,undefined4 param_4,
               uint param_5,longlong param_6)

{
  undefined1 auVar1 [16];
  undefined8 uVar2;
  longlong lVar3;
  undefined4 in_EAX;
  int iVar4;
  longlong lVar5;
  ulonglong uVar6;
  longlong lVar7;
  longlong lVar8;
  longlong lVar9;
  undefined1 auVar10 [16];
  undefined1 auStack_68 [16];
  uint uStack_58;
  uint uStack_54;
  uint uStack_50;
  uint uStack_4c;
  undefined8 uStack_48;
  undefined8 uStack_40;
  undefined4 uStack_38;
  undefined4 uStack_34;
  undefined1 uStack_30;
  undefined2 uStack_2f;
  
  uVar6 = (ulonglong)param_5;
  if (param_5 != 0) {
    auVar1 = *param_2;
    auVar10._4_4_ = -(uint)(auVar1._4_4_ == 0.0);
    auVar10._0_4_ = -(uint)(auVar1._0_4_ == 0.0);
    auVar10._8_4_ = -(uint)(auVar1._8_4_ == 0.0);
    auVar10._12_4_ = -(uint)(auVar1._12_4_ == 0.0);
    iVar4 = movmskps(in_EAX,auVar10);
    if ((iVar4 != 0xf) &&
       (lVar7 = (longlong)*(int *)(param_6 + 0x10c), *(int *)(param_6 + 0x10c) != 0)) {
      if (*(char *)(param_1 + 400) != '\0') {
        FUN_142caf970(param_1 + 0x1b0,param_1);
        *(undefined1 *)(param_1 + 400) = 0;
      }
      lVar8 = 0;
      lVar5 = lVar8;
      if (0 < lVar7) {
        do {
          uVar2 = *(undefined8 *)(*(longlong *)(param_6 + 0x100) + lVar5 * 8);
          iVar4 = (int)uVar2;
          if (iVar4 < 0) {
            return;
          }
          if (*(int *)(param_1 + 0x294) <= iVar4) {
            return;
          }
          lVar9 = (longlong)iVar4 * 0x1c0;
          lVar3 = *(longlong *)(param_1 + 0x288);
          if (*(int *)(lVar9 + lVar3) != iVar4) {
            return;
          }
          if (*(short *)(lVar9 + 0x198 + lVar3) != (short)((ulonglong)uVar2 >> 0x20)) {
            return;
          }
          lVar5 = lVar5 + 1;
          *(undefined1 *)(lVar9 + 0x1b3 + lVar3) = 1;
        } while (lVar5 < lVar7);
      }
      uStack_30 = *(undefined1 *)(param_1 + 0x4c5);
      uStack_2f = 0x100;
      auVar10 = divps(_DAT_142fa62f0,auVar1);
      uStack_58 = auVar10._0_4_ & -(uint)(1.17549435e-35 < ABS(auVar1._0_4_));
      uStack_54 = auVar10._4_4_ & -(uint)(1.17549435e-35 < ABS(auVar1._4_4_));
      uStack_50 = auVar10._8_4_ & -(uint)(1.17549435e-35 < ABS(auVar1._8_4_));
      uStack_4c = auVar10._12_4_ & -(uint)(1.17549435e-35 < ABS(auVar1._12_4_));
      uStack_48 = 0x3f8000003f800000;
      uStack_40 = 0x3f8000003f800000;
      auStack_68 = auVar1;
      uStack_38 = param_3;
      uStack_34 = param_4;
      if (0 < (int)param_5) {
        do {
          FUN_142cc2510(param_1,auStack_68,param_6);
          uVar6 = uVar6 - 1;
        } while (uVar6 != 0);
      }
      if (0 < lVar7) {
        do {
          lVar5 = lVar8 * 8;
          lVar8 = lVar8 + 1;
          *(undefined1 *)
           ((longlong)*(int *)(*(longlong *)(param_6 + 0x100) + lVar5) * 0x1c0 + 0x1b3 +
           *(longlong *)(param_1 + 0x288)) = 0;
        } while (lVar8 < lVar7);
      }
    }
  }
                    // WARNING: Read-only address (ram,0x000142fa62f0) is written
  return;
}

