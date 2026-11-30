
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc4530(ushort param_1,undefined8 param_2,undefined4 *param_3,undefined4 *param_4,
                  undefined8 param_5)

{
  longlong lVar1;
  undefined4 local_28;
  undefined4 uStack_24;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined4 local_18;
  undefined4 uStack_14;
  undefined4 uStack_10;
  undefined4 uStack_c;
  
  if ((param_1 < 0x3fff) &&
     (lVar1 = *(longlong *)(_DAT_1442a0bc0 + (ulonglong)param_1 * 8), lVar1 != -0x3bc68fe326813956))
  {
    local_28 = *param_3;
    uStack_24 = param_3[1];
    uStack_20 = param_3[2];
    uStack_1c = param_3[3];
    local_18 = *param_4;
    uStack_14 = param_4[1];
    uStack_10 = param_4[2];
    uStack_c = param_4[3];
    FUN_142cc1540(lVar1 + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c,local_18,&local_28,param_5);
  }
  return;
}

