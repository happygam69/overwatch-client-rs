
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1406504d0(longlong *param_1)

{
  undefined8 uVar1;
  longlong *plVar2;
  undefined1 local_18;
  
  uVar1 = *(undefined8 *)((longlong)*(int *)((longlong)param_1 + 0x44) * 0x18 + 0x143852520);
  local_18 = (char)uVar1;
  if (local_18 != '\0') {
    (**(code **)(*param_1 + 0x1c0))
              (uVar1,*(undefined8 *)
                      ((longlong)*(int *)((longlong)param_1 + 0x44) * 0x18 + 0x143852518));
  }
  plVar2 = (longlong *)func_0x000140c28eb0(_DAT_143b7f410);
  if (plVar2 != (longlong *)0x0) {
                    // WARNING: Could not recover jumptable at 0x000140650531. Too many branches
                    // WARNING: Treating indirect jump as call
    (**(code **)(*plVar2 + 0x18))(plVar2,0x5e,*(code **)(*plVar2 + 0x18));
    return;
  }
  return;
}

