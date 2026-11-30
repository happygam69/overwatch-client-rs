
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140b3e670(undefined8 param_1,undefined8 param_2,longlong param_3,undefined8 param_4,
                  undefined8 param_5)

{
  longlong lVar1;
  undefined1 uVar2;
  
  uVar2 = 0;
  if (param_3 != 0) {
    lVar1 = func_0x000140c28eb0(_DAT_143b7f410);
    if (lVar1 != 0) {
      func_0x000140c29850(lVar1,param_3,0x39);
    }
    lVar1 = func_0x000140c28eb0(_DAT_143b7f410);
    if (lVar1 != 0) {
      func_0x000140c29850(lVar1,param_3,0x51);
    }
  }
  if (*(longlong *)(_DAT_143b796a8 + 0x40) != 0) {
    uVar2 = *(undefined1 *)(*(longlong *)(_DAT_143b796a8 + 0x40) + 0x14b);
  }
                    // WARNING: Subroutine does not return
  FUN_141940c00(param_5,uVar2);
}

