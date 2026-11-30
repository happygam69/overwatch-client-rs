
undefined8 FUN_140cac170(undefined8 param_1,undefined8 param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  undefined4 *local_res20;
  undefined4 *local_28;
  undefined1 local_20 [8];
  undefined1 local_18 [16];
  
  local_res20 = (undefined4 *)0x0;
  local_28 = (undefined4 *)0x0;
  FUN_140cabbb0(param_1,local_18,local_20,&local_res20,&local_28,param_2);
  if (local_res20 == (undefined4 *)0x0) {
    local_res20 = local_28;
    if (local_28 == (undefined4 *)0x0) {
      return 0;
    }
  }
  uVar1 = *local_res20;
  *param_3 = uVar1;
  return CONCAT71((uint7)(uint3)((uint)uVar1 >> 8),1);
}

