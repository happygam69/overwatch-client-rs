
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cfddf0(undefined8 param_1,undefined8 param_2,longlong param_3,longlong param_4,
                  undefined8 *param_5,undefined8 *param_6,undefined4 *param_7)

{
  int iVar1;
  longlong lVar2;
  undefined8 *puVar3;
  undefined1 auStack_128 [32];
  undefined8 local_108;
  undefined4 uStack_100;
  undefined4 uStack_fc;
  undefined4 local_f8;
  undefined4 uStack_f4;
  undefined4 uStack_f0;
  undefined4 uStack_ec;
  undefined8 local_e8;
  ulonglong uStack_e0;
  undefined8 local_d8;
  undefined8 uStack_d0;
  undefined8 local_c8;
  undefined8 uStack_c0;
  undefined8 local_b8;
  undefined8 uStack_b0;
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined4 local_88;
  undefined4 uStack_84;
  undefined4 uStack_80;
  undefined4 uStack_7c;
  undefined4 local_78;
  undefined4 uStack_74;
  undefined4 uStack_70;
  undefined4 uStack_6c;
  undefined1 local_68;
  undefined1 local_67;
  undefined1 local_58 [32];
  ulonglong local_38;
  
  local_38 = _DAT_143ac5f40 ^ (ulonglong)auStack_128;
  iVar1 = *(int *)(param_4 + 0x20);
  lVar2 = *(longlong *)(param_3 + 0x2b8);
  local_108 = 0;
  uStack_100 = 0;
  local_e8 = 0;
  uStack_e0 = uStack_e0 & 0xffffffff00000000;
  local_f8 = 0;
  uStack_f4 = 0;
  uStack_f0 = 0;
  uStack_ec = 0;
  local_d8 = 0;
  uStack_d0 = 0;
  local_68 = 0;
  puVar3 = (undefined8 *)FUN_142cb8950((longlong)*(int *)(param_4 + 0x14) * 0xc0 + lVar2,local_58);
  local_108 = *puVar3;
  uStack_100 = *(undefined4 *)(puVar3 + 1);
  uStack_fc = *(undefined4 *)((longlong)puVar3 + 0xc);
  local_f8 = *(undefined4 *)(puVar3 + 2);
  uStack_f4 = *(undefined4 *)((longlong)puVar3 + 0x14);
  uStack_f0 = *(undefined4 *)(puVar3 + 3);
  uStack_ec = *(undefined4 *)((longlong)puVar3 + 0x1c);
  puVar3 = (undefined8 *)FUN_142cb8950((longlong)iVar1 * 0xc0 + lVar2,local_58,param_3);
  local_e8 = *puVar3;
  uStack_e0 = puVar3[1];
  local_d8 = puVar3[2];
  uStack_d0 = puVar3[3];
  local_c8 = *param_5;
  uStack_c0 = param_5[1];
  local_b8 = param_5[2];
  uStack_b0 = param_5[3];
  local_98 = param_6[2];
  uStack_90 = param_6[3];
  local_a8 = *param_6;
  uStack_a0 = param_6[1];
  local_88 = *param_7;
  uStack_84 = param_7[1];
  uStack_80 = param_7[2];
  uStack_7c = param_7[3];
  local_78 = 0x3f800000;
  uStack_74 = 0x3f800000;
  uStack_70 = 0x3f800000;
  uStack_6c = 0x3f800000;
  local_67 = 1;
  FUN_142cc9460(param_2,&local_108);
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_38 ^ (ulonglong)auStack_128);
}

