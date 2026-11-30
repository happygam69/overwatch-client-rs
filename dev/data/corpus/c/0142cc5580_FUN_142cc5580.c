
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc5580(longlong param_1,longlong param_2,longlong param_3,undefined8 *param_4,
                  undefined8 *param_5)

{
  int iVar1;
  longlong lVar2;
  undefined8 *puVar3;
  undefined1 auStack_188 [32];
  undefined1 auStack_168 [4];
  undefined4 uStack_164;
  undefined8 uStack_158;
  undefined4 uStack_150;
  undefined4 uStack_14c;
  undefined4 uStack_148;
  undefined4 uStack_144;
  undefined4 uStack_140;
  undefined4 uStack_13c;
  undefined8 uStack_138;
  ulonglong uStack_130;
  undefined8 uStack_128;
  undefined8 uStack_120;
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  undefined8 uStack_e8;
  undefined8 uStack_e0;
  undefined8 uStack_d8;
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined4 uStack_78;
  undefined4 uStack_74;
  undefined4 uStack_70;
  undefined4 uStack_6c;
  undefined4 uStack_68;
  undefined4 uStack_64;
  undefined4 uStack_60;
  undefined4 uStack_5c;
  undefined1 auStack_58 [8];
  undefined8 uStack_50;
  ulonglong uStack_38;
  
  *(undefined4 *)(param_2 + 0x40) = 1;
  if (*(char *)(param_1 + 0x50) == '\0') {
    uStack_38 = _DAT_143ac5f40 ^ (ulonglong)auStack_188;
    iVar1 = *(int *)(param_1 + 0x20);
    lVar2 = *(longlong *)(param_3 + 0x2b8);
    uStack_158 = 0;
    uStack_150 = 0;
    uStack_138 = 0;
    uStack_130 = uStack_130 & 0xffffffff00000000;
    uStack_148 = 0;
    uStack_144 = 0;
    uStack_140 = 0;
    uStack_13c = 0;
    uStack_128 = 0;
    uStack_120 = 0;
    uStack_164 = 0xffffffff;
    puVar3 = (undefined8 *)
             FUN_142cb8950((longlong)*(int *)(param_1 + 0x14) * 0xc0 + lVar2,auStack_58);
    uStack_158 = *puVar3;
    uStack_150 = *(undefined4 *)(puVar3 + 1);
    uStack_14c = *(undefined4 *)((longlong)puVar3 + 0xc);
    uStack_148 = *(undefined4 *)(puVar3 + 2);
    uStack_144 = *(undefined4 *)((longlong)puVar3 + 0x14);
    uStack_140 = *(undefined4 *)(puVar3 + 3);
    uStack_13c = *(undefined4 *)((longlong)puVar3 + 0x1c);
    puVar3 = (undefined8 *)FUN_142cb8950((longlong)iVar1 * 0xc0 + lVar2,auStack_58,param_3);
    uStack_138 = *puVar3;
    uStack_130 = puVar3[1];
    uStack_128 = puVar3[2];
    uStack_120 = puVar3[3];
    uStack_118 = *param_4;
    uStack_110 = param_4[1];
    uStack_108 = param_4[2];
    uStack_100 = param_4[3];
    uStack_e8 = param_4[6];
    uStack_e0 = param_4[7];
    uStack_f8 = param_4[4];
    uStack_f0 = param_4[5];
    uStack_c8 = param_4[10];
    uStack_c0 = param_4[0xb];
    uStack_d8 = param_4[8];
    uStack_d0 = param_4[9];
    uStack_a8 = param_5[2];
    uStack_a0 = param_5[3];
    uStack_b8 = *param_5;
    uStack_b0 = param_5[1];
    uStack_88 = param_5[6];
    uStack_80 = param_5[7];
    uStack_98 = param_5[4];
    uStack_90 = param_5[5];
    uStack_68 = *(undefined4 *)(param_5 + 10);
    uStack_64 = *(undefined4 *)((longlong)param_5 + 0x54);
    uStack_60 = *(undefined4 *)(param_5 + 0xb);
    uStack_5c = *(undefined4 *)((longlong)param_5 + 0x5c);
    uStack_78 = *(undefined4 *)(param_5 + 8);
    uStack_74 = *(undefined4 *)((longlong)param_5 + 0x44);
    uStack_70 = *(undefined4 *)(param_5 + 9);
    uStack_6c = *(undefined4 *)((longlong)param_5 + 0x4c);
    FUN_142d1c790(param_2,auStack_168);
                    // WARNING: Subroutine does not return
    FUN_1426c3d40(uStack_38 ^ (ulonglong)auStack_188);
  }
  if (*(char *)(param_1 + 0x50) == '\x01') {
    uStack_50 = 0x142cc55f5;
    FUN_142cfb4e0((longlong)*(int *)(param_1 + 0x3c) * 0x40 + *(longlong *)(param_3 + 0x378));
  }
  return;
}

