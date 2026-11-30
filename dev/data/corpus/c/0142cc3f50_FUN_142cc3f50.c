
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_142cc3f50(ushort param_1,longlong param_2)

{
  longlong *plVar1;
  longlong lVar2;
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  uint uVar9;
  int iVar10;
  ulonglong uVar11;
  
  if (((param_1 < 0x3fff) &&
      (lVar2 = *(longlong *)(_DAT_1442a0bc0 + (ulonglong)param_1 * 8), lVar2 != -0x3bc68fe326813956)
      ) && (auVar3._4_4_ = -(uint)((float)(*(uint *)(param_2 + 0x14) & 0x7f800000) == INFINITY),
           auVar3._0_4_ = -(uint)((float)(*(uint *)(param_2 + 0x10) & 0x7f800000) == INFINITY),
           auVar3._8_4_ = -(uint)((float)(*(uint *)(param_2 + 0x18) & 0x7f800000) == INFINITY),
           auVar3._12_4_ = -(uint)((float)(*(uint *)(param_2 + 0x1c) & 0x7f800000) == INFINITY),
           uVar9 = movmskps(0xd97ec6aa,auVar3), (uVar9 & 7) == 0)) {
    fVar5 = *(float *)(param_2 + 0x20);
    fVar6 = *(float *)(param_2 + 0x24);
    fVar7 = *(float *)(param_2 + 0x28);
    fVar8 = *(float *)(param_2 + 0x2c);
    auVar4._4_4_ = -(uint)((float)((uint)fVar6 & 0x7f800000) == INFINITY);
    auVar4._0_4_ = -(uint)((float)((uint)fVar5 & 0x7f800000) == INFINITY);
    auVar4._8_4_ = -(uint)((float)((uint)fVar7 & 0x7f800000) == INFINITY);
    auVar4._12_4_ = -(uint)((float)((uint)fVar8 & 0x7f800000) == INFINITY);
    iVar10 = movmskps(uVar9,auVar4);
    if (((iVar10 == 0) &&
        (1.17549435e-35 < fVar8 * fVar8 + fVar7 * fVar7 + fVar6 * fVar6 + fVar5 * fVar5)) &&
       (uVar11 = lVar2 + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c, *(int *)(uVar11 + 0x15c) == 0)) {
      plVar1 = (longlong *)(uVar11 + 0x2a0);
      iVar10 = FUN_142cbe600(plVar1);
      func_0x000142cd4290(*plVar1 + (longlong)iVar10 * 0x50,param_2);
      if (iVar10 != -1) {
        return CONCAT44(CONCAT22(param_1,*(undefined2 *)(*plVar1 + 0x34 + (longlong)iVar10 * 0x50)),
                        iVar10);
      }
    }
  }
  return 0xffff0000ffffffff;
}

