
void FUN_140cc2c40(longlong param_1)

{
  ulonglong uVar1;
  undefined1 auStack_48 [32];
  
  uVar1 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar1 = (uVar1 >> 0x22 | uVar1 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar1 = *(longlong *)((uVar1 >> 0x2b | uVar1 << 0x15) + 0x28) + 0x8de7b99822d387dfU ^
          0x8ef3269b22f53799;
  if (0 < *(int *)(param_1 + 0xa8)) {
                    // WARNING: Subroutine does not return
    FUN_140567590(auStack_48,*(undefined1 *)(uVar1 + 0xb9e8ebfc25914311),uVar1 + 0xb9e8ebfc25914315)
    ;
  }
  return;
}

