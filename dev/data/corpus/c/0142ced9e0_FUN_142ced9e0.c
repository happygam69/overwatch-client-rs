
bool FUN_142ced9e0(int *param_1,int *param_2)

{
  longlong lVar1;
  undefined8 *puVar2;
  undefined4 *puVar3;
  uint uVar4;
  int iVar5;
  longlong lVar6;
  undefined8 local_38;
  undefined8 uStack_30;
  undefined8 local_28;
  undefined4 local_20;
  undefined4 uStack_1c;
  undefined4 uStack_18;
  undefined4 uStack_14;
  undefined8 local_10;
  
  lVar6 = 0x20;
  if (*param_2 != 0) {
    lVar6 = 0x38;
  }
  uVar4 = 0x20;
  if (*param_1 != 0) {
    uVar4 = 0x38;
  }
  puVar2 = (undefined8 *)(lVar6 + *(longlong *)(param_2 + 2));
  local_38 = *puVar2;
  uStack_30 = puVar2[1];
  local_28 = *(undefined8 *)(lVar6 + 0x10 + *(longlong *)(param_2 + 2));
  puVar3 = (undefined4 *)((ulonglong)uVar4 + *(longlong *)(param_1 + 2));
  local_20 = *puVar3;
  uStack_1c = puVar3[1];
  uStack_18 = puVar3[2];
  uStack_14 = puVar3[3];
  local_10 = *(undefined8 *)((ulonglong)uVar4 + 0x10 + *(longlong *)(param_1 + 2));
  iVar5 = FUN_142ceca80(&local_20,&local_38);
  if (iVar5 != 1) {
    if (iVar5 == -1) {
      return false;
    }
    iVar5 = *param_1;
    if (iVar5 == 1) {
      if (*param_2 == 0) {
        return true;
      }
    }
    else if ((iVar5 == 0) && (*param_2 == 1)) {
      return false;
    }
    lVar6 = *(longlong *)(param_2 + 2) + 0x50;
    lVar1 = *(longlong *)(param_2 + 2) + 0x58;
    if (iVar5 != 0) {
      iVar5 = func_0x000142cecb10(lVar1,lVar6,*(longlong *)(param_1 + 2) + 0x50);
      return iVar5 == -1;
    }
    iVar5 = func_0x000142cecb10(lVar1,lVar6,*(longlong *)(param_1 + 2) + 0x58);
    return iVar5 == -1;
  }
  return true;
}

