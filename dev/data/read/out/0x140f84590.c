// FUN_140f84590 undefined FUN_140f84590(void)
// size 811
// callers: []
// callees: [{"name": "FUN_140f81ed0", "address": "140f81ed0"}, {"name": "FUN_140f82380", "address": "140f82380"}, {"name": "FUN_140f826b0", "address": "140f826b0"}, {"name": "FUN_1426c3bcc", "address": "1426c3bcc"}, {"name": "TypeDescriptorFinalize", "address": "1421cdb90"}, {"name": "_Init_thread_footer", "address": "1426c3b60"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_140f84590(undefined8 param_1)

{
  int *piVar1;
  
  _DAT_143c3f080 = 0;
  piVar1 = (int *)(*(longlong *)((longlong)ThreadLocalStoragePointer + (ulonglong)__tls_index * 8) +
                  0x50);
  if (*piVar1 < _DAT_143c3c610) {
                    // WARNING: Subroutine does not return
    FUN_1426c3bcc(&DAT_143c3c610);
  }
  _DAT_143c3f090 = 0;
  _DAT_143c3f0fc = 0;
  if (_DAT_143c3c73c <= *piVar1) {
    _DAT_143c3f088 = &DAT_143c3c620;
    _DAT_143c3f0f8 = 4;
    TypeDescriptorFinalize(&DAT_143c3f060);
    return param_1;
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3bcc(&DAT_143c3c73c);
}

