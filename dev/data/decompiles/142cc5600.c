// ===== sub_142cc5600 =====

undefined8
FUN_142cc5600(longlong param_1,undefined8 param_2,longlong param_3,undefined8 param_4,
             undefined8 param_5,undefined4 *param_6)

{
  undefined8 uVar1;
  undefined4 local_18;
  undefined4 uStack_14;
  undefined4 uStack_10;
  undefined4 uStack_c;
  
  if (*(char *)(param_1 + 0x50) == '\0') {
    local_18 = *param_6;
    uStack_14 = param_6[1];
    uStack_10 = param_6[2];
    uStack_c = param_6[3];
    uVar1 = FUN_142cfddf0(*(longlong *)(param_3 + 0x360) + (longlong)*(int *)(param_1 + 0x3c) * 0x18
                         );
    return uVar1;
  }
  if (*(char *)(param_1 + 0x50) == '\x01') {
    local_18 = *param_6;
    uStack_14 = param_6[1];
    uStack_10 = param_6[2];
    uStack_c = param_6[3];
    uVar1 = FUN_142cfc090((longlong)*(int *)(param_1 + 0x3c) * 0x40 + *(longlong *)(param_3 + 0x378)
                          ,param_2,param_3,param_1,param_4,param_5,&local_18);
    return uVar1;
  }
  return 0;
}


