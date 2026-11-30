
void FUN_140caee90(longlong param_1,undefined8 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined8 *puVar1;
  
  puVar1 = (undefined8 *)FUN_140573620(param_1 + 0x4f0);
  *(undefined4 *)(puVar1 + 1) = param_3;
  *(undefined4 *)((longlong)puVar1 + 0xc) = param_4;
  *puVar1 = param_2;
  return;
}

