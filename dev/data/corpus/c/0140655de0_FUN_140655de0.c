
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140655de0(undefined8 param_1,longlong param_2,undefined8 param_3,undefined8 param_4,
                  longlong param_5,longlong *param_6)

{
  uint uVar1;
  ulonglong uVar2;
  uint uVar3;
  undefined1 auStack_568 [52];
  undefined4 auStack_534 [3];
  longlong lStack_528;
  undefined1 auStack_518 [16];
  undefined8 uStack_508;
  undefined8 uStack_4e8;
  undefined1 local_4b8 [1136];
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_568;
  lStack_528 = param_5;
  uStack_508 = param_4;
  uStack_4e8 = param_3;
  FUN_140620d40(local_4b8);
  uVar1 = *(uint *)((longlong)param_6 + 0x1c);
  if (uVar1 < *(uint *)(param_6 + 3)) {
    uVar2 = param_6[1];
    *(uint *)((longlong)param_6 + 0x1c) = uVar1 + 1;
    uVar3 = uVar1 + 1 >> 6;
    if ((uVar1 >> 6 != uVar3) && (uVar3 < *(uint *)(param_6 + 3) + 0x3f >> 6)) {
      param_6[1] = *(longlong *)(*param_6 + (ulonglong)uVar3 * 8);
    }
    auStack_534[0] = 0;
    if ((uVar2 >> ((byte)uVar1 & 0x3f) & 1) != 0) {
      FUN_140cad0b0(param_6,auStack_534,param_5 + 0xd0,0);
    }
  }
  else {
    auStack_534[0] = 0;
  }
                    // WARNING: Subroutine does not return
  FUN_140567590(auStack_518,*(undefined1 *)(param_2 + 8),param_2 + 0xc);
}

