
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142ccc120(undefined8 param_1,undefined8 param_2)

{
  undefined1 auStack_78 [32];
  undefined1 local_58 [16];
  undefined8 local_48;
  undefined8 local_40;
  undefined8 local_38;
  undefined8 local_30;
  undefined8 local_28;
  undefined8 local_20;
  ulonglong local_18;
  
  local_18 = _DAT_143ac5f40 ^ (ulonglong)auStack_78;
  local_48 = 0;
  local_40 = 0;
  local_38 = 0;
  local_30 = 0;
  local_28 = 0;
  local_20 = 0;
  FUN_142cca460(local_58,param_1,param_2);
  func_0x000142cadf00(local_28);
  func_0x000142cadf00(local_38);
  func_0x000142cadf00(local_48);
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_18 ^ (ulonglong)auStack_78);
}

