
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cefd70(longlong param_1,undefined4 *param_2)

{
  longlong lVar1;
  int iVar2;
  longlong lVar3;
  undefined1 auStack_68 [32];
  undefined8 uStack_48;
  undefined8 uStack_40;
  undefined4 uStack_38;
  undefined4 uStack_34;
  undefined4 uStack_30;
  undefined4 uStack_2c;
  undefined8 uStack_28;
  ulonglong local_20;
  
  local_20 = _DAT_143ac5f40 ^ (ulonglong)auStack_68;
  for (lVar1 = *(longlong *)(param_1 + 0x50); lVar1 != 0; lVar1 = *(longlong *)(lVar3 + lVar1)) {
    uStack_38 = *param_2;
    uStack_34 = param_2[1];
    uStack_30 = param_2[2];
    uStack_2c = param_2[3];
    uStack_28 = *(undefined8 *)(param_2 + 4);
    uStack_40 = *(undefined8 *)(*(longlong *)(lVar1 + 0x48) + 8);
    uStack_48 = **(undefined8 **)(lVar1 + 0x48);
    iVar2 = FUN_142cecb60(&uStack_40,&uStack_48,&uStack_38);
    lVar3 = 0x10;
    if (iVar2 != 1) {
      lVar3 = 8;
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_20 ^ (ulonglong)auStack_68);
}

