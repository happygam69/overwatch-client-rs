
void FUN_140ca9040(longlong param_1)

{
  undefined8 uVar1;
  
  if (*(longlong *)(param_1 + 0x1ab8) != 0) {
    FUN_142cbce70();
    *(undefined8 *)(param_1 + 0x1ab8) = 0;
  }
  (**(code **)(*(longlong *)(param_1 + -0x20) + 0xa0))(param_1 + -0x20);
  uVar1 = *(undefined8 *)(param_1 + 0x1a48);
  if ((((short)((ulonglong)uVar1 >> 0x30) != -1) || ((int)uVar1 != -1)) ||
     ((short)((ulonglong)uVar1 >> 0x20) != 0)) {
    FUN_142cc4150(*(undefined8 *)(param_1 + 0x1a48));
    *(undefined8 *)(param_1 + 0x1a48) = 0xffff0000ffffffff;
  }
  return;
}

