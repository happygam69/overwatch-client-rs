
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1424a7d70(longlong param_1,char *param_2)

{
  char cVar1;
  char *_Str;
  int iVar2;
  size_t sVar3;
  longlong *plVar4;
  undefined8 uVar5;
  undefined1 auStack_b8 [32];
  undefined4 uStack_98;
  undefined4 uStack_94;
  undefined **ppuStack_90;
  undefined4 uStack_88;
  int iStack_84;
  undefined1 uStack_80;
  undefined8 uStack_78;
  undefined8 uStack_70;
  undefined1 uStack_68;
  undefined1 *puStack_60;
  undefined8 uStack_58;
  undefined1 *puStack_50;
  undefined8 uStack_48;
  char cStack_40;
  char cStack_3f;
  undefined1 uStack_3e;
  undefined4 auStack_38 [6];
  ulonglong local_20;
  
  local_20 = _DAT_143ac5f40 ^ (ulonglong)auStack_b8;
  _Str = *(char **)(param_2 + 0x10);
  if (_Str != (char *)0x0) {
    sVar3 = strlen(_Str);
    FUN_142697790(param_1 + 0x18,_Str,sVar3 & 0xffffffff);
    uStack_80 = 1;
    uStack_94 = 0x3ff;
    *(bool *)(param_1 + 0x48) = *param_2 == '\x01';
    uStack_98 = *(undefined4 *)(param_2 + 0x20);
    ppuStack_90 = &PTR_PTR_143aafdd8;
    puStack_60 = &LAB_1424a82b0;
    uStack_58 = *(undefined8 *)(param_1 + 0x10);
    uStack_88 = *(undefined4 *)(param_2 + 0x24);
    uStack_70 = 0;
    iStack_84 = 0x10000;
    if (*(int *)(param_2 + 0x28) != 0) {
      iStack_84 = *(int *)(param_2 + 0x28);
    }
    uStack_68 = 0;
    uStack_78 = *(undefined8 *)(param_2 + 0x18);
    cStack_3f = param_2[0x2c];
    uStack_3e = 0;
    puStack_50 = &LAB_1424a82c0;
    if ((cStack_3f != '\0') && (*param_2 == '\x01')) {
      cStack_3f = '\0';
    }
    cVar1 = *param_2;
    uVar5 = 0;
    if (cVar1 != '\0') {
      if (cVar1 == '\x01') {
        uVar5 = 2;
      }
      else if (cVar1 == '\x02') {
        uVar5 = 5;
      }
      else {
        uVar5 = 0;
        if (cVar1 == '\x03') {
          uVar5 = 1;
        }
      }
    }
    cStack_40 = param_2[1];
    uStack_48 = uStack_58;
    iVar2 = FUN_1424f3ee0(param_1 + 0x38,*(undefined8 *)(param_2 + 0x10),uVar5,&uStack_98);
    if (iVar2 == 0) {
      *(char *)(param_1 + 0x49) = param_2[1];
      *(undefined8 *)(param_1 + 0x40) = *(undefined8 *)(param_2 + 8);
    }
    else {
      if (iVar2 == 9) {
        plVar4 = (longlong *)(param_1 + 0x20);
        auStack_38[0] = 0;
        if ((*(byte *)(param_1 + 0x18) & 1) == 0) {
          plVar4 = (longlong *)*plVar4;
        }
        FUN_1424d4ee0(plVar4,auStack_38);
      }
      func_0x0001424a8e50(iVar2);
    }
  }
  FUN_1426c3d40(local_20 ^ (ulonglong)auStack_b8);
  return;
}

