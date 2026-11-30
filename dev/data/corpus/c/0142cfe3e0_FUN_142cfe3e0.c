
// WARNING: Possible PIC construction at 0x000142cfe3f1: Changing call to branch
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cfe3e0(longlong *param_1)

{
  longlong lVar1;
  
  lVar1 = *param_1;
  if (lVar1 == 0) {
    if ((undefined8 *)param_1[399] == (undefined8 *)0x0) {
      return;
    }
    func_0x000142cadf00(*(undefined8 *)param_1[399]);
    lVar1 = param_1[399];
  }
  if (pcRam00000001442a0160 == (code *)0x0) {
    if (lVar1 == 0) {
      return;
    }
                    // WARNING: Could not recover jumptable at 0x000141baffa2. Too many branches
                    // WARNING: Treating indirect jump as call
    (**(code **)(*_DAT_144188200 + 0x40))(_DAT_144188200,lVar1);
    return;
  }
                    // WARNING: Could not recover jumptable at 0x000142cadf0c. Too many branches
                    // WARNING: Treating indirect jump as call
  (*pcRam00000001442a0160)();
  return;
}

