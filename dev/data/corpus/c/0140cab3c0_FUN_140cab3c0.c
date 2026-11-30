
ulonglong FUN_140cab3c0(undefined8 param_1,int param_2,byte *param_3)

{
  ulonglong uVar1;
  ulonglong uVar2;
  ulonglong uVar3;
  
  uVar1 = FUN_1406232f0(param_1,0x20);
  *param_3 = (byte)(uVar1 >> 0x1f) & 1;
  uVar3 = (ulonglong)(longlong)(param_2 + -1) >> 1;
  uVar3 = ((longlong)(param_2 + -1) * 2 ^ uVar3) & 0xaaaaaaaaaaaaaaaa ^ uVar3;
  uVar2 = uVar3 >> 2;
  uVar2 = (uVar3 * 4 ^ uVar2) & 0xcccccccccccccccc ^ uVar2;
  uVar3 = uVar2 >> 4;
  uVar3 = (uVar2 << 4 ^ uVar3) & 0xf0f0f0f0f0f0f0f0 ^ uVar3;
  return ((uVar3 & 0xf000) << 0x28 | uVar3 << 0x38) >> 4 | (ulonglong)((uint)uVar1 & 0x7fffffff);
}

