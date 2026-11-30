// FUN_1420076a0 undefined FUN_1420076a0(void)
// size 56
// callers: []
// callees: []


void FUN_1420076a0(longlong *param_1)

{
  longlong lVar1;
  longlong lVar2;
  
  lVar2 = param_1[1];
  while (lVar2 != 0) {
    lVar1 = *(longlong *)(lVar2 + 8);
    (**(code **)(*param_1 + 8))(param_1,*(undefined8 *)(lVar2 + 0x10));
    lVar2 = lVar1;
  }
  return;
}

