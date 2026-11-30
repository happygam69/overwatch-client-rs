
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cb7610(longlong param_1,longlong param_2)

{
  uint uVar1;
  undefined1 auStack_28 [32];
  
  if (param_2 != 0) {
    uVar1 = *(uint *)(param_2 + 0x30);
    if ((uVar1 != _DAT_1441880e8) && ((uVar1 & 0x1fffffff) != 0x1fffffff)) {
      if ((uVar1 == *(uint *)(param_1 + 0x1520)) &&
         (*(int *)(param_2 + 0x34) == *(int *)(param_1 + 0x1524))) {
                    // WARNING: Subroutine does not return
        FUN_140c9e670(param_1 + 0x10d0,auStack_28);
      }
      *(undefined8 *)(param_2 + 0x20) = 0;
      *(undefined8 *)(param_2 + 0x28) = 0;
      *(undefined1 *)(param_2 + 0x43) = 1;
      return;
    }
    *(undefined8 *)(param_2 + 0x20) = 0;
    *(undefined8 *)(param_2 + 0x28) = 0;
    *(undefined1 *)(param_2 + 0x43) = 0;
  }
  return;
}

