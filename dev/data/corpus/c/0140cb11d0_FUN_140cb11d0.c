
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cb11d0(longlong *param_1,longlong param_2,longlong param_3)

{
  ulonglong uVar1;
  undefined1 auStack_b38 [112];
  longlong *local_ac8;
  longlong local_aa8;
  undefined1 auStack_a98 [2608];
  ulonglong local_68;
  
  local_68 = _DAT_143ac5f40 ^ (ulonglong)auStack_b38;
  *(undefined4 *)((longlong)param_1 + 0xc) = 0x80000020;
  *param_1 = (longlong)(param_1 + 2);
  *(undefined4 *)(param_1 + 1) = 0;
  uVar1 = *(longlong *)(param_2 + 8) + 0x1e2421a4798a328;
  uVar1 = (uVar1 >> 0x22 | uVar1 * 0x40000000) ^ 0xe1379e3cb308170d;
  local_ac8 = param_1;
  local_aa8 = param_3;
  if ((*(char *)(param_3 + 0x20) != '\0') && (*(float *)(param_3 + 0x18) == 0.0)) {
                    // WARNING: Subroutine does not return
    FUN_1426c3d40(local_68 ^ (ulonglong)auStack_b38);
  }
                    // WARNING: Subroutine does not return
  FUN_140c81de0(uVar1 >> 0x2b | uVar1 << 0x15,auStack_a98,0);
}

