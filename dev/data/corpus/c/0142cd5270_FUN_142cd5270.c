
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_142cd5270(ulonglong param_1,uint *param_2)

{
  undefined1 auVar1 [16];
  uint uVar2;
  undefined8 *puVar3;
  int iVar4;
  ulonglong uVar5;
  longlong lVar6;
  uint local_28;
  uint uStack_24;
  uint uStack_20;
  uint uStack_1c;
  undefined1 local_18 [24];
  
  if (((((ushort)(param_1 >> 0x30) < 0x3fff) && (iVar4 = (int)param_1, iVar4 != -1)) &&
      (uVar5 = *(longlong *)(_DAT_1442a0bc0 + (param_1 >> 0x30) * 8) + 0xb3269b88d44d5fb2U ^
               0x77600ba5adcc265c, uVar5 != 0)) &&
     ((-1 < iVar4 && (iVar4 < *(int *)(uVar5 + 0x2ac))))) {
    lVar6 = (longlong)iVar4 * 0x50;
    if ((*(int *)(lVar6 + 0x20 + *(longlong *)(uVar5 + 0x2a0)) == iVar4) &&
       ((short)(param_1 >> 0x20) == *(short *)(lVar6 + 0x34 + *(longlong *)(uVar5 + 0x2a0)))) {
      if (*(int *)(uVar5 + 0x15c) != 0) {
        return *(undefined8 *)(lVar6 + 0x10 + *(longlong *)(uVar5 + 0x2a0));
      }
      local_28 = *param_2;
      uStack_24 = param_2[1];
      uStack_20 = param_2[2];
      uStack_1c = param_2[3];
      lVar6 = *(longlong *)(uVar5 + 0x2a0) + lVar6;
      auVar1._4_4_ = -(uint)((float)(uStack_24 & 0x7f800000) == INFINITY);
      auVar1._0_4_ = -(uint)((float)(local_28 & 0x7f800000) == INFINITY);
      auVar1._8_4_ = -(uint)((float)(uStack_20 & 0x7f800000) == INFINITY);
      auVar1._12_4_ = -(uint)((float)(uStack_1c & 0x7f800000) == INFINITY);
      uVar2 = movmskps(0,auVar1);
      if ((uVar2 & 7) != 0) {
        return *(undefined8 *)(lVar6 + 0x10);
      }
      puVar3 = (undefined8 *)FUN_142cd4610(lVar6,local_18,uVar5,&local_28);
      return *puVar3;
    }
  }
  return *(undefined8 *)param_2;
}

