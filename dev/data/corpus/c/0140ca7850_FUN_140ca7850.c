
undefined1 * FUN_140ca7850(longlong param_1)

{
  undefined1 auStack_88 [128];
  
  if ((((*(byte *)(param_1 + 0x1b10) & 1) != 0) &&
      (*(float *)(param_1 + 0x5a4) < *(float *)(param_1 + 0x630) ||
       *(float *)(param_1 + 0x5a4) == *(float *)(param_1 + 0x630))) &&
     (0.05 < *(float *)(param_1 + 0x634) || *(float *)(param_1 + 0x634) == 0.05)) {
                    // WARNING: Subroutine does not return
    FUN_140c9e670(param_1 + 0x10d0,auStack_88);
  }
  return &stack0x00000000;
}

