
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140652e00(undefined8 *param_1)

{
  longlong *plVar1;
  
  plVar1 = (longlong *)*param_1;
  if (plVar1 == (longlong *)0x0) {
    return;
  }
  func_0x000141c6b330(plVar1 + 0x1c);
  if ((*plVar1 != 0) && (-1 < *(int *)((longlong)plVar1 + 0xc))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)plVar1 + 0xc) = *(uint *)((longlong)plVar1 + 0xc) & 0x80000000;
    *plVar1 = 0;
  }
  *(undefined4 *)(plVar1 + 1) = 0;
  if (plVar1 != (longlong *)0x0) {
                    // WARNING: Could not recover jumptable at 0x000141baffa2. Too many branches
                    // WARNING: Treating indirect jump as call
    (**(code **)(*_DAT_144188200 + 0x40))(_DAT_144188200,plVar1);
    return;
  }
  return;
}

