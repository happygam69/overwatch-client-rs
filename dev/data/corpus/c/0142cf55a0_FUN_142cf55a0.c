
void FUN_142cf55a0(longlong param_1,undefined8 *param_2)

{
  undefined8 uVar1;
  char cVar2;
  undefined8 *puVar3;
  
  if (param_1 != 0) {
    cVar2 = func_0x000142cba720(**(undefined8 **)(param_1 + 0x28));
    if (cVar2 != '\x01') {
      uVar1 = *(undefined8 *)(param_1 + 0x568);
      *param_2 = *(undefined8 *)(param_1 + 0x560);
      param_2[1] = uVar1;
      uVar1 = *(undefined8 *)(param_1 + 0x578);
      param_2[2] = *(undefined8 *)(param_1 + 0x570);
      param_2[3] = uVar1;
      uVar1 = *(undefined8 *)(param_1 + 0x588);
      param_2[4] = *(undefined8 *)(param_1 + 0x580);
      param_2[5] = uVar1;
      return;
    }
    puVar3 = (undefined8 *)func_0x000142cb9920(**(undefined8 **)(param_1 + 0x28));
    uVar1 = puVar3[1];
    *param_2 = *puVar3;
    param_2[1] = uVar1;
    uVar1 = puVar3[3];
    param_2[2] = puVar3[2];
    param_2[3] = uVar1;
    *(undefined4 *)(param_2 + 4) = *(undefined4 *)(puVar3 + 4);
  }
  return;
}

