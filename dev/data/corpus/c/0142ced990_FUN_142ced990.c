
// WARNING: Possible PIC construction at 0x000142ced9bf: Changing call to branch
// WARNING: Removing unreachable block (ram,0x000142ced9c4)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142ced990(undefined8 param_1)

{
  longlong local_38 [3];
  undefined4 local_20;
  undefined8 local_18;
  
  local_18 = 0;
  local_38[2] = 0;
  local_38[0] = 0;
  local_38[1] = 0;
  local_20 = 0;
  FUN_142ced1a0(local_38,param_1);
  if (pcRam00000001442a0160 != (code *)0x0) {
                    // WARNING: Could not recover jumptable at 0x000142cadf0c. Too many branches
                    // WARNING: Treating indirect jump as call
    (*pcRam00000001442a0160)();
    return;
  }
  if (local_38[0] != 0) {
                    // WARNING: Could not recover jumptable at 0x000141baffa2. Too many branches
                    // WARNING: Treating indirect jump as call
    (**(code **)(*_DAT_144188200 + 0x40))(_DAT_144188200,local_38[0]);
    return;
  }
  return;
}

