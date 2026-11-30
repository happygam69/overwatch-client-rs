
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_142cc48d0(ushort param_1,undefined8 param_2,undefined8 *param_3)

{
  longlong lVar1;
  ulonglong uVar2;
  ulonglong local_a8;
  ulonglong local_a0;
  undefined8 local_98;
  byte local_90;
  undefined8 local_88;
  undefined8 uStack_80;
  undefined8 local_78;
  undefined8 uStack_70;
  undefined4 local_68;
  undefined4 uStack_64;
  undefined4 uStack_60;
  undefined4 uStack_5c;
  undefined8 local_58;
  undefined4 local_50;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined4 local_38;
  undefined4 uStack_34;
  undefined4 uStack_30;
  undefined4 uStack_2c;
  undefined4 local_28;
  undefined4 uStack_24;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined2 local_18;
  undefined1 local_16;
  
  uVar2 = 0x3fff;
  if (param_1 < 0x3fff) {
    lVar1 = *(longlong *)(_DAT_1442a0bc0 + (ulonglong)param_1 * 8);
    uVar2 = 0xc439701cd97ec6aa;
    if (lVar1 != -0x3bc68fe326813956) {
      local_a0 = param_3[0xb];
      local_88 = *param_3;
      uStack_80 = param_3[1];
      local_78 = param_3[2];
      uStack_70 = param_3[3];
      local_a8 = lVar1 + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c;
      local_58 = param_3[5];
      local_68 = *(undefined4 *)(param_3 + 4);
      local_28 = *(undefined4 *)((longlong)param_3 + 0x54);
      local_48 = param_3[8];
      uStack_40 = param_3[9];
      local_38 = *(undefined4 *)(param_3 + 10);
      local_50 = *(undefined4 *)(param_3 + 6);
      local_16 = *(undefined1 *)(param_3 + 0xe);
      local_18 = (undefined2)local_a0;
      local_90 = 0;
      local_98 = param_2;
      uStack_64 = local_68;
      uStack_60 = local_68;
      uStack_5c = local_68;
      uStack_34 = local_38;
      uStack_30 = local_38;
      uStack_2c = local_38;
      uStack_24 = local_28;
      uStack_20 = local_28;
      uStack_1c = local_28;
      DmBroadphaseReinit(local_a8 + 0x1b0,&local_a8,&local_88,local_a0 >> 0x30);
      return (ulonglong)local_90;
    }
  }
  return uVar2 & 0xffffffffffffff00;
}

