
bool FUN_142cee720(undefined8 param_1,undefined8 param_2)

{
  char cVar1;
  undefined1 local_48 [48];
  undefined8 local_18;
  undefined8 local_10;
  
  func_0x000141b33060(local_48);
  local_18 = param_1;
  local_10 = param_2;
  cVar1 = FUN_142d19ce0(local_48,param_2);
  if (cVar1 != '\0') {
    FUN_142cee360(local_48);
  }
  FUN_142ced8a0(local_48);
  return cVar1 != '\0';
}

