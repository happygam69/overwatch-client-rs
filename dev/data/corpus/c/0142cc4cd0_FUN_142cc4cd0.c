
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_142cc4cd0(ushort param_1,undefined4 param_2,undefined8 param_3,undefined8 param_4,
                       undefined4 param_5,undefined8 param_6)

{
  uint uVar1;
  longlong lVar2;
  ulonglong uVar3;
  undefined4 uStack_18;
  undefined4 uStack_14;
  undefined4 uStack_10;
  undefined4 uStack_c;
  
  uVar3 = 0x3fff;
  if (param_1 < 0x3fff) {
    lVar2 = *(longlong *)(_DAT_1442a0bc0 + (ulonglong)param_1 * 8);
    uVar3 = 0xc439701cd97ec6aa;
    if (lVar2 != -0x3bc68fe326813956) {
      uVar3 = lVar2 + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c;
      LOCK();
      uVar1 = *(uint *)(uVar3 + 0x15c);
      *(uint *)(uVar3 + 0x15c) = 1;
      UNLOCK();
      if (uVar1 == 0) {
        uStack_18 = param_2;
        uStack_14 = param_2;
        uStack_10 = param_2;
        uStack_c = param_2;
        DmWorldSubstepDriver(uVar3,&uStack_18,param_3,param_4,param_5,param_6);
        LOCK();
        uVar1 = *(uint *)(uVar3 + 0x15c);
        *(uint *)(uVar3 + 0x15c) = 0;
        UNLOCK();
      }
      uVar3 = (ulonglong)uVar1;
    }
  }
  return uVar3;
}

