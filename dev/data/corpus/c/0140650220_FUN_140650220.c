
void FUN_140650220(longlong param_1)

{
  longlong lVar1;
  longlong *plVar2;
  longlong *plVar3;
  
  lVar1 = func_0x000141bbe1b0();
  *(undefined8 *)(param_1 + 0x778) = *(undefined8 *)(lVar1 + 0x40);
  if (*(int *)(param_1 + 0x698) != 0) {
    plVar3 = (longlong *)(param_1 + 0x660);
    if (0x10 < *(uint *)(param_1 + 0x674)) {
      plVar3 = (longlong *)*plVar3;
    }
    plVar2 = (longlong *)(param_1 + 0x688);
    if (0x10 < *(uint *)(param_1 + 0x69c)) {
      plVar2 = (longlong *)*plVar2;
    }
    FUN_141d18850(plVar2,0,plVar3,0,0);
  }
  return;
}

