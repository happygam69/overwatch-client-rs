
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined * FUN_140653570(undefined8 param_1,undefined4 *param_2)

{
  if (_DAT_143b86154 <=
      *(int *)(*(longlong *)((longlong)ThreadLocalStoragePointer + (ulonglong)__tls_index * 8) +
              0x50)) {
    *param_2 = 1;
    return &DAT_143b86150;
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3bcc(&DAT_143b86154);
}

