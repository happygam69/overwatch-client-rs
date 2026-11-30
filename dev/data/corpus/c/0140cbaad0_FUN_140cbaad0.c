
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cbaad0(longlong param_1)

{
  undefined4 local_res8 [2];
  undefined4 local_res10 [6];
  
  if ((*(uint *)(param_1 + 0x10d0) & 0x80000c) == 0) {
    func_0x000140ca9120();
  }
  local_res10[0] = _DAT_1441880e8;
  local_res8[0] = 0;
  FUN_140cbaee0(param_1,local_res10,local_res8);
  *(undefined4 *)(param_1 + 0x10e0) = *(undefined4 *)(param_1 + 0xe4);
  return;
}

