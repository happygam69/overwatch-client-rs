// FUN_14079d950 undefined FUN_14079d950(void)
// size 30
// callers: []
// callees: []


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_14079d950(longlong param_1,uint param_2)

{
  undefined4 *puVar1;
  
  if (param_2 < 0xbd) {
    puVar1 = (undefined4 *)FUN_1405e1870(param_1 + 0x330);
    *(int *)(param_1 + 0x390) = *(int *)(param_1 + 0x390) + 1;
    *puVar1 = *(undefined4 *)(param_1 + 0x390);
    puVar1[1] = param_2;
                    // WARNING: Subroutine does not return
    FUN_14054a320(_DAT_143b796a8);
  }
  return 0;
}

