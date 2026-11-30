
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cdf990(longlong param_1,undefined8 *param_2,short param_3)

{
  longlong lVar1;
  undefined1 uVar2;
  undefined8 uVar3;
  int iVar4;
  longlong lVar5;
  undefined1 auStack_b8 [32];
  undefined *puStack_98;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined8 local_78;
  undefined8 uStack_70;
  undefined8 uStack_68;
  undefined8 uStack_60;
  undefined2 local_58;
  undefined2 uStack_56;
  undefined2 uStack_54;
  undefined2 uStack_52;
  undefined2 uStack_50;
  undefined2 uStack_4e;
  undefined2 uStack_4c;
  undefined1 uStack_4a;
  undefined1 uStack_49;
  undefined4 uStack_48;
  undefined4 uStack_44;
  undefined4 uStack_40;
  undefined4 uStack_3c;
  ulonglong local_38;
  
  local_38 = _DAT_143ac5f40 ^ (ulonglong)auStack_b8;
  if (*(char *)(*(longlong *)(param_1 + 0x78) + (longlong)param_3) < '\0') {
    *(undefined1 *)(*(longlong *)(param_1 + 0x78) + (longlong)param_3) =
         *(undefined1 *)(param_1 + 0x24);
    local_78 = param_2[2];
    uStack_70 = param_2[3];
    uStack_88 = *param_2;
    uStack_80 = param_2[1];
    local_58 = *(undefined2 *)(param_2 + 6);
    uStack_56 = *(undefined2 *)((longlong)param_2 + 0x32);
    uStack_54 = *(undefined2 *)((longlong)param_2 + 0x34);
    uStack_52 = *(undefined2 *)((longlong)param_2 + 0x36);
    uStack_50 = *(undefined2 *)(param_2 + 7);
    uStack_4e = *(undefined2 *)((longlong)param_2 + 0x3a);
    uStack_4c = *(undefined2 *)((longlong)param_2 + 0x3c);
    uStack_68 = param_2[4];
    uStack_60 = param_2[5];
    uVar2 = (undefined1)*(undefined2 *)((longlong)param_2 + 0x3e);
    if (*(char *)(param_1 + 0x89) != '\0') {
      uVar2 = 0;
    }
    uStack_48 = *(undefined4 *)(param_2 + 8);
    uStack_44 = *(undefined4 *)((longlong)param_2 + 0x44);
    uStack_40 = *(undefined4 *)(param_2 + 9);
    uStack_3c = *(undefined4 *)((longlong)param_2 + 0x4c);
    _uStack_4a = CONCAT11((char)((ushort)*(undefined2 *)((longlong)param_2 + 0x3e) >> 8),uVar2);
    iVar4 = *(int *)(param_1 + 0x20);
    if (*(int *)(param_1 + 0x24) == iVar4) {
      iVar4 = iVar4 + (iVar4 >> 1);
      puStack_98 = &DAT_142f7aa00;
      if (iVar4 < 2) {
        iVar4 = 2;
      }
      *(int *)(param_1 + 0x20) = iVar4;
      uVar3 = func_0x000142cadee0(iVar4 << 6,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(uVar3,*(undefined8 *)(param_1 + 0x18),(longlong)*(int *)(param_1 + 0x24) << 6);
    }
    lVar1 = *(longlong *)(param_1 + 0x18);
    lVar5 = (longlong)*(int *)(param_1 + 0x24) * 0x40;
    *(int *)(param_1 + 0x24) = *(int *)(param_1 + 0x24) + 1;
    uVar3 = FUN_142cc3d90(*(undefined2 *)(param_1 + 0x58),&uStack_88);
    *(undefined8 *)(lVar5 + 0x34 + lVar1) = uVar3;
    *(short *)(lVar5 + 0x30 + lVar1) = param_3;
    *(undefined2 *)(lVar5 + 0x2c + lVar1) = 0xffff;
    *(undefined1 *)(lVar5 + 0x2e + lVar1) = 0xff;
    *(undefined4 *)(lVar5 + 0x20 + lVar1) = 0;
    *(undefined4 *)(lVar5 + 0x24 + lVar1) = uStack_68._4_4_;
    *(undefined4 *)(lVar5 + 0x28 + lVar1) = (undefined4)uStack_60;
    *(undefined1 *)(lVar5 + 0x3c + lVar1) = 0;
    func_0x000142cb4f20(uVar3,*(byte *)(param_1 + 0x160) + 1);
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_38 ^ (ulonglong)auStack_b8);
}

