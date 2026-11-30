
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cfdc90(undefined8 param_1,undefined8 param_2,longlong param_3,longlong param_4,
                  undefined8 *param_5,undefined8 *param_6)

{
  int iVar1;
  longlong lVar2;
  undefined8 *puVar3;
  undefined1 auStack_188 [32];
  undefined1 local_168 [4];
  undefined4 local_164;
  undefined8 local_158;
  undefined4 uStack_150;
  undefined4 uStack_14c;
  undefined4 local_148;
  undefined4 uStack_144;
  undefined4 uStack_140;
  undefined4 uStack_13c;
  undefined8 local_138;
  ulonglong uStack_130;
  undefined8 local_128;
  undefined8 uStack_120;
  undefined8 local_118;
  undefined8 uStack_110;
  undefined8 local_108;
  undefined8 uStack_100;
  undefined8 local_f8;
  undefined8 uStack_f0;
  undefined8 local_e8;
  undefined8 uStack_e0;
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
  undefined8 local_88;
  undefined8 uStack_80;
  undefined4 local_78;
  undefined4 uStack_74;
  undefined4 uStack_70;
  undefined4 uStack_6c;
  undefined4 local_68;
  undefined4 uStack_64;
  undefined4 uStack_60;
  undefined4 uStack_5c;
  undefined1 local_58 [32];
  ulonglong local_38;
  
  local_38 = _DAT_143ac5f40 ^ (ulonglong)auStack_188;
  iVar1 = *(int *)(param_4 + 0x20);
  lVar2 = *(longlong *)(param_3 + 0x2b8);
  local_158 = 0;
  uStack_150 = 0;
  local_138 = 0;
  uStack_130 = uStack_130 & 0xffffffff00000000;
  local_148 = 0;
  uStack_144 = 0;
  uStack_140 = 0;
  uStack_13c = 0;
  local_128 = 0;
  uStack_120 = 0;
  local_164 = 0xffffffff;
  puVar3 = (undefined8 *)FUN_142cb8950((longlong)*(int *)(param_4 + 0x14) * 0xc0 + lVar2,local_58);
  local_158 = *puVar3;
  uStack_150 = *(undefined4 *)(puVar3 + 1);
  uStack_14c = *(undefined4 *)((longlong)puVar3 + 0xc);
  local_148 = *(undefined4 *)(puVar3 + 2);
  uStack_144 = *(undefined4 *)((longlong)puVar3 + 0x14);
  uStack_140 = *(undefined4 *)(puVar3 + 3);
  uStack_13c = *(undefined4 *)((longlong)puVar3 + 0x1c);
  puVar3 = (undefined8 *)FUN_142cb8950((longlong)iVar1 * 0xc0 + lVar2,local_58,param_3);
  local_138 = *puVar3;
  uStack_130 = puVar3[1];
  local_128 = puVar3[2];
  uStack_120 = puVar3[3];
  local_118 = *param_5;
  uStack_110 = param_5[1];
  local_108 = param_5[2];
  uStack_100 = param_5[3];
  local_e8 = param_5[6];
  uStack_e0 = param_5[7];
  local_f8 = param_5[4];
  uStack_f0 = param_5[5];
  local_c8 = param_5[10];
  uStack_c0 = param_5[0xb];
  local_d8 = param_5[8];
  uStack_d0 = param_5[9];
  local_a8 = param_6[2];
  uStack_a0 = param_6[3];
  local_b8 = *param_6;
  uStack_b0 = param_6[1];
  local_88 = param_6[6];
  uStack_80 = param_6[7];
  local_98 = param_6[4];
  uStack_90 = param_6[5];
  local_68 = *(undefined4 *)(param_6 + 10);
  uStack_64 = *(undefined4 *)((longlong)param_6 + 0x54);
  uStack_60 = *(undefined4 *)(param_6 + 0xb);
  uStack_5c = *(undefined4 *)((longlong)param_6 + 0x5c);
  local_78 = *(undefined4 *)(param_6 + 8);
  uStack_74 = *(undefined4 *)((longlong)param_6 + 0x44);
  uStack_70 = *(undefined4 *)(param_6 + 9);
  uStack_6c = *(undefined4 *)((longlong)param_6 + 0x4c);
  FUN_142d1c790(param_2,local_168);
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_38 ^ (ulonglong)auStack_188);
}

