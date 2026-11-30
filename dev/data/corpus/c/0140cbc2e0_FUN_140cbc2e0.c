
void FUN_140cbc2e0(longlong *param_1)

{
  if (param_1[0x35b] != 0) {
    FUN_140cb00e0(param_1 + 0x14e);
                    // WARNING: Could not recover jumptable at 0x000140cbc30c. Too many branches
                    // WARNING: Treating indirect jump as call
    (**(code **)(*param_1 + 0x68))(param_1,1);
    return;
  }
  return;
}

