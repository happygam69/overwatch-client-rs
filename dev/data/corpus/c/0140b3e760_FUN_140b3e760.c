
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140b3e760(undefined8 param_1,ulonglong param_2,undefined8 param_3,undefined8 param_4,
                  undefined8 param_5)

{
  byte bVar1;
  
  func_0x000142168640(param_3);
  param_2 = param_2 & 0xffffffffffffff00;
  if (*(longlong *)(_DAT_143b796a8 + 0x40) != 0) {
    bVar1 = func_0x0001406ab2c0(*(longlong *)(_DAT_143b796a8 + 0x40),param_2);
    param_2 = (ulonglong)bVar1;
  }
                    // WARNING: Subroutine does not return
  FUN_141940c00(param_5,param_2);
}

