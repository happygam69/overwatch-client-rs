
void FUN_140651ab0(longlong param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 *puVar1;
  longlong *plVar2;
  undefined1 local_28 [32];
  
  if ((*(int *)(param_1 + 0x60) != 0) && (*(char *)(param_1 + 0x2ea) == '\0')) {
    *(undefined1 *)(param_1 + 0x2ea) = 1;
    puVar1 = (undefined8 *)FUN_140cacbf0(local_28,param_2,param_3,&DAT_142f7aa00);
    if (0x10 < *(uint *)((longlong)puVar1 + 0x14)) {
      puVar1 = (undefined8 *)*puVar1;
    }
    plVar2 = (longlong *)(param_1 + 0x50);
    if (0x10 < *(uint *)(param_1 + 100)) {
      plVar2 = (longlong *)*plVar2;
    }
    FUN_141d18730(plVar2,2,0,0,0,puVar1);
    func_0x000141bb8ea0(local_28);
    *(undefined8 *)(param_1 + 0x2f0) = 0;
    return;
  }
  *(undefined8 *)(param_1 + 0x2f0) = 0;
  return;
}

