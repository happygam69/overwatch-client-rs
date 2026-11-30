
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cdfb60(longlong param_1)

{
  FUN_142cde8e0(param_1,0);
  if (pcRam00000001442a0160 != (code *)0x0) {
                    // WARNING: Could not recover jumptable at 0x000142cadf0c. Too many branches
                    // WARNING: Treating indirect jump as call
    (*pcRam00000001442a0160)();
    return;
  }
  if (param_1 != 0) {
                    // WARNING: Could not recover jumptable at 0x000141baffa2. Too many branches
                    // WARNING: Treating indirect jump as call
    (**(code **)(*_DAT_144188200 + 0x40))(_DAT_144188200,param_1);
    return;
  }
  return;
}

