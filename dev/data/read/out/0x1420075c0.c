// FUN_1420075c0 undefined FUN_1420075c0(void)
// size 129
// callers: []
// callees: []


void FUN_1420075c0(longlong *param_1,longlong param_2)

{
  undefined8 *puVar1;
  
  if ((*(longlong *)(param_2 + 0x18) != 0) && (*(longlong **)(param_2 + 0x20) != (longlong *)0x0)) {
    (**(code **)(**(longlong **)(param_2 + 0x20) + 0x20))();
    (**(code **)(**(longlong **)(param_2 + 0x20) + 8))
              (*(longlong **)(param_2 + 0x20),*(undefined8 *)(param_2 + 0x18));
  }
  *(longlong **)(param_2 + 0x20) = param_1;
  puVar1 = (undefined8 *)(param_2 + 8);
  *(longlong *)(param_2 + 0x18) = param_2;
  if ((undefined8 *)param_1[1] == (undefined8 *)0x0) {
    param_1[2] = (longlong)puVar1;
  }
  else {
    *(undefined8 *)param_1[1] = puVar1;
  }
  *(longlong *)(param_2 + 0x10) = param_1[1];
  *puVar1 = 0;
  *(int *)(param_1 + 3) = (int)param_1[3] + 1;
  param_1[1] = (longlong)puVar1;
                    // WARNING: Could not recover jumptable at 0x00014200763d. Too many branches
                    // WARNING: Treating indirect jump as call
  (**(code **)(*param_1 + 0x18))(param_1,param_2);
  return;
}

