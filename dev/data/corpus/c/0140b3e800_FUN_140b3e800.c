
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140b3e800(undefined8 param_1,undefined8 param_2,longlong param_3,undefined8 param_4,
                  undefined8 param_5)

{
  int iVar1;
  longlong lVar2;
  undefined1 uVar3;
  
  uVar3 = 0;
  if (param_3 != 0) {
    lVar2 = func_0x000140c28eb0(_DAT_143b7f410);
    if (lVar2 != 0) {
      func_0x000140c29850(lVar2,param_3,0x39);
    }
  }
  if ((*(longlong *)(_DAT_143b796a8 + 0x40) != 0) &&
     ((iVar1 = *(int *)(*(longlong *)(_DAT_143b796a8 + 0x40) + 0xf8), iVar1 == 2 || (iVar1 == 3))))
  {
    uVar3 = 1;
  }
                    // WARNING: Subroutine does not return
  FUN_141940c00(param_5,uVar3);
}

