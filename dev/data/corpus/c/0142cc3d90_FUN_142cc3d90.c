
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_142cc3d90(ushort param_1,uint *param_2)

{
  longlong lVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  uint uVar8;
  int iVar9;
  ulonglong uVar10;
  
  if ((param_1 < 0x3fff) &&
     (lVar1 = *(longlong *)(_DAT_1442a0bc0 + (ulonglong)param_1 * 8), lVar1 != -0x3bc68fe326813956))
  {
    auVar2._4_4_ = -(uint)((float)(param_2[1] & 0x7f800000) == INFINITY);
    auVar2._0_4_ = -(uint)((float)(*param_2 & 0x7f800000) == INFINITY);
    auVar2._8_4_ = -(uint)((float)(param_2[2] & 0x7f800000) == INFINITY);
    auVar2._12_4_ = -(uint)((float)(param_2[3] & 0x7f800000) == INFINITY);
    uVar8 = movmskps(0xd97ec6aa,auVar2);
    if ((uVar8 & 7) == 0) {
      fVar4 = (float)param_2[4];
      fVar5 = (float)param_2[5];
      fVar6 = (float)param_2[6];
      fVar7 = (float)param_2[7];
      auVar3._4_4_ = -(uint)((float)((uint)fVar5 & 0x7f800000) == INFINITY);
      auVar3._0_4_ = -(uint)((float)((uint)fVar4 & 0x7f800000) == INFINITY);
      auVar3._8_4_ = -(uint)((float)((uint)fVar6 & 0x7f800000) == INFINITY);
      auVar3._12_4_ = -(uint)((float)((uint)fVar7 & 0x7f800000) == INFINITY);
      iVar9 = movmskps(uVar8,auVar3);
      if (iVar9 == 0) {
        if ((1.17549435e-35 < fVar7 * fVar7 + fVar6 * fVar6 + fVar5 * fVar5 + fVar4 * fVar4) &&
           (uVar10 = lVar1 + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c, *(int *)(uVar10 + 0x15c) == 0
           )) {
          iVar9 = FUN_142cbff20(uVar10);
          if (iVar9 != -1) {
            return CONCAT44(CONCAT22(param_1,*(undefined2 *)
                                              ((longlong)iVar9 * 0x1c0 + 0x198 +
                                              *(longlong *)(uVar10 + 0x288))),iVar9);
          }
        }
      }
    }
  }
  return 0xffff0000ffffffff;
}

