
// WARNING: Possible PIC construction at 0x000142cee0cd: Changing call to branch
// WARNING: Removing unreachable block (ram,0x000142cee0d2)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cee0c0(longlong param_1)

{
  if (pcRam00000001442a0160 != (code *)0x0) {
                    // WARNING: Could not recover jumptable at 0x000142cadf0c. Too many branches
                    // WARNING: Treating indirect jump as call
    (*pcRam00000001442a0160)();
    return;
  }
  if (*(longlong *)(param_1 + 0x18) != 0) {
                    // WARNING: Could not recover jumptable at 0x000141baffa2. Too many branches
                    // WARNING: Treating indirect jump as call
    (**(code **)(*_DAT_144188200 + 0x40))(_DAT_144188200,*(longlong *)(param_1 + 0x18));
    return;
  }
  return;
}

