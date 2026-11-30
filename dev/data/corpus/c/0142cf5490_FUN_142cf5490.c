
void FUN_142cf5490(longlong param_1)

{
  undefined8 uVar1;
  
  if (param_1 != 0) {
    uVar1 = *(undefined8 *)(param_1 + 8);
    if ((((short)((ulonglong)uVar1 >> 0x30) != -1) || ((int)uVar1 != -1)) ||
       ((short)((ulonglong)uVar1 >> 0x20) != 0)) {
      FUN_142cc4320(*(undefined8 *)(param_1 + 8));
      *(undefined8 *)(param_1 + 8) = 0xffff0000ffffffff;
    }
    uVar1 = *(undefined8 *)(param_1 + 0x10);
    if ((((short)((ulonglong)uVar1 >> 0x30) != -1) || ((int)uVar1 != -1)) ||
       ((short)((ulonglong)uVar1 >> 0x20) != 0)) {
      FUN_142cc4150(*(undefined8 *)(param_1 + 0x10));
      *(undefined8 *)(param_1 + 0x10) = 0xffff0000ffffffff;
    }
    if (*(longlong *)(param_1 + 0x440) != param_1 + 0x40) {
      func_0x000142cadf00();
    }
    *(undefined8 *)(param_1 + 0x440) = 0;
    *(undefined8 *)(param_1 + 0x448) = 0;
    if (*(longlong *)(param_1 + 0x28) != param_1 + 0x18) {
      func_0x000142cadf00();
    }
    *(undefined8 *)(param_1 + 0x28) = 0;
    *(undefined8 *)(param_1 + 0x30) = 0;
    if (*(longlong *)(param_1 + 0x550) != param_1 + 0x450) {
      func_0x000142cadf00();
    }
    *(undefined8 *)(param_1 + 0x550) = 0;
    *(undefined8 *)(param_1 + 0x558) = 0;
    *(undefined2 *)(param_1 + 4) = 0xffff;
    func_0x000142cadf00(param_1);
  }
  return;
}

