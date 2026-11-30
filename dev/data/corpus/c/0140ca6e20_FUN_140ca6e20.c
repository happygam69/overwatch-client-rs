
void FUN_140ca6e20(longlong param_1)

{
  undefined8 uVar1;
  
  uVar1 = *(undefined8 *)(param_1 + 0x1a68);
  if ((((short)((ulonglong)uVar1 >> 0x30) != -1) || ((int)uVar1 != -1)) ||
     ((short)((ulonglong)uVar1 >> 0x20) != 0)) {
    FUN_142cc4150(*(undefined8 *)(param_1 + 0x1a68));
    *(undefined8 *)(param_1 + 0x1a68) = 0xffff0000ffffffff;
  }
  return;
}

