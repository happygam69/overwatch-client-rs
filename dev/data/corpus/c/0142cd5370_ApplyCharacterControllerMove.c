
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void ApplyCharacterControllerMove(ulonglong param_1,uint *param_2)

{
  longlong lVar1;
  undefined1 auVar2 [16];
  uint uVar3;
  int iVar4;
  undefined4 *puVar5;
  ulonglong uVar6;
  longlong lVar7;
  uint local_28;
  uint uStack_24;
  uint uStack_20;
  uint uStack_1c;
  undefined4 local_18;
  undefined4 uStack_14;
  undefined4 uStack_10;
  undefined4 uStack_c;
  
  if (((((ushort)(param_1 >> 0x30) < 0x3fff) && (iVar4 = (int)param_1, iVar4 != -1)) &&
      (uVar6 = *(longlong *)(_DAT_1442a0bc0 + (param_1 >> 0x30) * 8) + 0xb3269b88d44d5fb2U ^
               0x77600ba5adcc265c, uVar6 != 0)) &&
     ((-1 < iVar4 && (iVar4 < *(int *)(uVar6 + 0x2ac))))) {
    lVar1 = *(longlong *)(uVar6 + 0x2a0);
    lVar7 = (longlong)iVar4 * 0x50;
    if ((*(int *)(lVar1 + 0x20 + lVar7) == iVar4) &&
       ((short)(param_1 >> 0x20) == *(short *)(lVar1 + 0x34 + lVar7))) {
      local_28 = *param_2;
      uStack_24 = param_2[1];
      uStack_20 = param_2[2];
      uStack_1c = param_2[3];
      auVar2._4_4_ = -(uint)((float)(uStack_24 & 0x7f800000) == INFINITY);
      auVar2._0_4_ = -(uint)((float)(local_28 & 0x7f800000) == INFINITY);
      auVar2._8_4_ = -(uint)((float)(uStack_20 & 0x7f800000) == INFINITY);
      auVar2._12_4_ = -(uint)((float)(uStack_1c & 0x7f800000) == INFINITY);
      uVar3 = movmskps((int)lVar1,auVar2);
      if (((uVar3 & 7) == 0) && (*(int *)(uVar6 + 0x15c) == 0)) {
        puVar5 = (undefined4 *)(*(longlong *)(uVar6 + 0x2a0) + lVar7);
        local_18 = *puVar5;
        uStack_14 = puVar5[1];
        uStack_10 = puVar5[2];
        uStack_c = puVar5[3];
        MoveCharacterController(puVar5,uVar6,&local_28);
      }
    }
  }
  return;
}

