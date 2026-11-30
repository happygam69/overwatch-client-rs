
void FUN_140651a50(longlong param_1)

{
  longlong lVar1;
  undefined8 *puVar2;
  
  if (*(int *)(param_1 + 0x60) != 0) {
    puVar2 = (undefined8 *)(param_1 + 0x50);
    if (0x10 < *(uint *)(param_1 + 100)) {
      puVar2 = (undefined8 *)*puVar2;
    }
    FUN_141d18850(puVar2,2,0,0,0);
  }
  *(undefined1 *)(param_1 + 0x2ea) = 0;
  lVar1 = func_0x000141bbe1b0();
  *(undefined8 *)(param_1 + 0x2f0) = *(undefined8 *)(lVar1 + 0x40);
  return;
}

