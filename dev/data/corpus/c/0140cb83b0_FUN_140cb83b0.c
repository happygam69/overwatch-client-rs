
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_140cb83b0(undefined8 param_1,uint *param_2,undefined4 param_3,longlong param_4,
                       longlong param_5)

{
  uint uVar1;
  ulonglong in_RAX;
  ulonglong uVar2;
  undefined1 local_18 [16];
  
  uVar1 = *param_2;
  if ((uVar1 == _DAT_1441880e8) ||
     (in_RAX = (ulonglong)(uVar1 & 0x1fffffff), (uVar1 & 0x1fffffff) == 0x1fffffff)) {
    uVar2 = in_RAX & 0xffffffffffffff00;
  }
  else {
    if ((param_5 == 0) || (uVar1 != *(uint *)(param_5 + 0x138))) {
                    // WARNING: Subroutine does not return
      FUN_140567590(local_18,*(undefined1 *)(param_4 + 8),param_4 + 0xc);
    }
    uVar2 = FUN_140c71e10(param_1,param_5,param_3);
  }
  return uVar2;
}

