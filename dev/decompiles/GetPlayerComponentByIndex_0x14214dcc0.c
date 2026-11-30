
// Returns a player component from the indexed component array

undefined8 GetPlayerComponentByIndex(longlong param_1)

{
  longlong lVar1;
  longlong *plVar2;
  
  lVar1 = *(longlong *)(*(longlong *)(param_1 + 0x1a0) + 0x290);
  plVar2 = *(longlong **)(lVar1 + 0x60);
  if (*(longlong *)(lVar1 + 0x68) != 1) {
    plVar2 = plVar2 + 1;
  }
  return *(undefined8 *)(*plVar2 + (longlong)*(int *)(param_1 + 0x1a8) * 8);
}

