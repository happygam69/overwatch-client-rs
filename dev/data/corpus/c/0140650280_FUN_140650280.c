
void FUN_140650280(longlong param_1)

{
  undefined8 *puVar1;
  longlong *plVar2;
  longlong *plVar3;
  undefined1 local_28 [32];
  
  if (*(int *)(param_1 + 0x698) != 0) {
    puVar1 = (undefined8 *)FUN_140cacbf0(local_28);
    if (0x10 < *(uint *)((longlong)puVar1 + 0x14)) {
      puVar1 = (undefined8 *)*puVar1;
    }
    plVar3 = (longlong *)(param_1 + 0x660);
    if (0x10 < *(uint *)(param_1 + 0x674)) {
      plVar3 = (longlong *)*plVar3;
    }
    plVar2 = (longlong *)(param_1 + 0x688);
    if (0x10 < *(uint *)(param_1 + 0x69c)) {
      plVar2 = (longlong *)*plVar2;
    }
    FUN_141d18730(plVar2,0,plVar3,0,0,puVar1);
    func_0x000141bb8ea0(local_28);
    *(undefined8 *)(param_1 + 0x778) = 0;
    *(undefined4 *)(param_1 + 0x780) = 0;
    return;
  }
  *(undefined8 *)(param_1 + 0x778) = 0;
  *(undefined4 *)(param_1 + 0x780) = 0;
  return;
}

