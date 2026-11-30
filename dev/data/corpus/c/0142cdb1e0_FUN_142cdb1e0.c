
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cdb1e0(ulonglong param_1,undefined8 *param_2,undefined8 *param_3,undefined8 *param_4,
                  undefined8 *param_5)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  int iVar5;
  longlong lVar6;
  longlong lVar7;
  ulonglong uVar8;
  
  if (((((ushort)(param_1 >> 0x30) < 0x3fff) && (iVar5 = (int)param_1, iVar5 != -1)) &&
      (uVar8 = *(longlong *)(_DAT_1442a0bc0 + (param_1 >> 0x30) * 8) + 0xb3269b88d44d5fb2U ^
               0x77600ba5adcc265c, uVar8 != 0)) &&
     ((-1 < iVar5 && (iVar5 < *(int *)(uVar8 + 0x39c))))) {
    lVar6 = (longlong)iVar5 * 0xe0;
    lVar7 = *(longlong *)(uVar8 + 0x390);
    if ((*(int *)(lVar6 + 0xac + lVar7) == iVar5) &&
       (((short)(param_1 >> 0x20) == *(short *)(lVar6 + 0xd0 + lVar7) &&
        (*(char *)(lVar6 + 0xa4 + lVar7) == '\t')))) {
      uVar1 = param_2[1];
      uVar2 = *param_3;
      uVar3 = param_3[1];
      lVar7 = (longlong)*(int *)(lVar6 + 0xa8 + lVar7) * 0x200 + *(longlong *)(uVar8 + 0x468);
      *(undefined8 *)(lVar7 + 0x10) = *param_2;
      *(undefined8 *)(lVar7 + 0x18) = uVar1;
      uVar1 = *param_4;
      uVar4 = param_4[1];
      *(undefined8 *)(lVar7 + 0x20) = uVar2;
      *(undefined8 *)(lVar7 + 0x28) = uVar3;
      uVar2 = *param_5;
      uVar3 = param_5[1];
      *(undefined8 *)(lVar7 + 0x30) = uVar1;
      *(undefined8 *)(lVar7 + 0x38) = uVar4;
      *(undefined8 *)(lVar7 + 0x40) = uVar2;
      *(undefined8 *)(lVar7 + 0x48) = uVar3;
    }
  }
  return;
}

