// FUN_142cf35a0 undefined FUN_142cf35a0(void)
// size 794
// callers: [{"name": "FUN_142cf5440", "address": "142cf5440"}]
// callees: [{"name": "FUN_1426c3d40", "address": "1426c3d40"}, {"name": "FUN_142cc3f50", "address": "142cc3f50"}, {"name": "FUN_142efe2b0", "address": "142efe2b0"}, {"name": "OwnerCreateBody", "address": "142cc3d90"}, {"name": "ShapeAddToOwner", "address": "142cd4ef0"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cf35a0(int *param_1,int *param_2)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined1 auStack_168 [32];
  undefined *local_148;
  undefined8 local_138;
  undefined8 uStack_130;
  undefined8 local_128;
  undefined8 uStack_120;
  undefined8 local_118;
  undefined8 uStack_110;
  undefined8 local_108;
  undefined8 uStack_100;
  uint local_f8;
  undefined4 uStack_f4;
  undefined4 uStack_f0;
  undefined4 uStack_ec;
  undefined2 uStack_e8;
  undefined2 uStack_e6;
  undefined4 local_e4;
  undefined8 local_e0;
  undefined8 local_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  undefined8 local_c0;
  undefined2 local_b8;
  undefined8 local_b4;
  undefined4 local_ac;
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined8 local_88;
  undefined4 local_80;
  int local_7c;
  undefined4 local_78;
  undefined4 local_74;
  int local_70;
  undefined2 local_6c;
  undefined2 local_6a;
  undefined2 local_68;
  undefined4 local_66;
  undefined2 local_62;
  float local_58;
  float fStack_54;
  float fStack_50;
  float fStack_4c;
  float local_48;
  float fStack_44;
  float fStack_40;
  float fStack_3c;
  int local_38;
  ulonglong local_28;
  
  local_28 = _DAT_143ac5f40 ^ (ulonglong)auStack_168;
  *param_1 = *param_2;
  *(undefined2 *)(param_1 + 1) = *(undefined2 *)((longlong)param_2 + 0x86);
  param_1[2] = -1;
  param_1[3] = -0x10000;
  param_1[4] = -1;
  param_1[5] = -0x10000;
  *(int **)(param_1 + 0x110) = param_1 + 0x10;
  param_1[0x112] = 0x10;
  param_1[0x113] = 0;
  *(int **)(param_1 + 0x154) = param_1 + 0x114;
  param_1[0x156] = 0x10;
  param_1[0x157] = 0;
  *(int **)(param_1 + 10) = param_1 + 6;
  param_1[0xc] = 2;
  param_1[0xd] = 0;
  uVar2 = *(undefined8 *)(param_2 + 6);
  *(undefined8 *)(param_1 + 0x158) = *(undefined8 *)(param_2 + 4);
  *(undefined8 *)(param_1 + 0x15a) = uVar2;
  uVar2 = *(undefined8 *)(param_2 + 10);
  *(undefined8 *)(param_1 + 0x15c) = *(undefined8 *)(param_2 + 8);
  *(undefined8 *)(param_1 + 0x15e) = uVar2;
  uVar2 = *(undefined8 *)(param_2 + 0xe);
  *(undefined8 *)(param_1 + 0x160) = *(undefined8 *)(param_2 + 0xc);
  *(undefined8 *)(param_1 + 0x162) = uVar2;
  if (*param_1 == 0) {
    local_118 = *(undefined8 *)(param_2 + 0x26);
    local_108 = *(undefined8 *)(param_2 + 0x10);
    uStack_100 = *(undefined8 *)(param_2 + 0x12);
    uStack_e8 = (undefined2)param_2[0x23];
    uStack_e6 = *(undefined2 *)((longlong)param_2 + 0x8e);
    local_e4 = CONCAT31(local_e4._1_3_,1);
    local_e0 = 0;
    local_f8 = (uint)*(undefined8 *)(param_2 + 0x14);
    uStack_f4 = (undefined4)((ulonglong)*(undefined8 *)(param_2 + 0x14) >> 0x20);
    uStack_f0 = (undefined4)*(undefined8 *)(param_2 + 0x16);
    uStack_ec = (undefined4)((ulonglong)*(undefined8 *)(param_2 + 0x16) >> 0x20);
    uVar2 = FUN_142cc3f50((short)param_1[1],&local_118);
    *(undefined8 *)(param_1 + 2) = uVar2;
    local_48 = (float)param_2[8];
    fStack_44 = (float)param_2[9];
    fStack_40 = (float)param_2[10];
    fStack_3c = (float)param_2[0xb];
    local_58 = (float)param_2[4];
    fStack_54 = (float)param_2[5];
    fStack_50 = (float)param_2[6];
    fStack_4c = (float)param_2[7];
    local_a8 = 0x3f19999a;
    uStack_a0 = 0x3f8000003e4ccccd;
    local_38 = param_2[0xc];
    local_7c = param_2[0x22];
    local_ac = 0xffffffff;
    local_70 = param_2[0x20];
    local_98 = 0x3f8000003f800000;
    uStack_90 = 0;
    local_6c = (undefined2)param_2[0x21];
    local_68 = (undefined2)param_2[0x24];
    local_c8 = 0;
    local_c0 = 0x42c80000;
    local_b8 = 1;
    local_b4 = 0xffffffffffffffff;
    local_88 = 0x3f800000;
    local_80 = 0x3dcccccd;
    local_78 = 0x41200000;
    local_74 = 0x3f333333;
    local_6a = 0;
    local_66 = 0x100ffff;
    local_62 = 0x100;
    if ((local_48 - local_58) * (local_48 - local_58) +
        (fStack_44 - fStack_54) * (fStack_44 - fStack_54) +
        (fStack_40 - fStack_50) * (fStack_40 - fStack_50) <= 1.17549435e-35) {
      local_48 = local_58 + 0.01;
      fStack_44 = fStack_54 + 0.0;
      fStack_40 = fStack_50 + 0.0;
      fStack_3c = fStack_4c + 0.0;
    }
    uVar2 = ShapeAddToOwner(*(undefined8 *)(param_1 + 2),&local_c8);
    iVar1 = param_1[0xc];
    if (param_1[0xd] == iVar1) {
      param_1[0xc] = iVar1 * 2;
      local_148 = &DAT_142f7aa00;
      uVar3 = func_0x000142cadee0(iVar1 << 4,0x10,&DAT_142f7aa00,0);
      FUN_142efe2b0(uVar3,*(undefined8 *)(param_1 + 10),(longlong)param_1[0xd] << 3);
      if (*(int **)(param_1 + 10) != param_1 + 6) {
        func_0x000142cadf00();
      }
      *(undefined8 *)(param_1 + 10) = uVar3;
    }
    *(undefined8 *)(*(longlong *)(param_1 + 10) + (longlong)param_1[0xd] * 8) = uVar2;
    param_1[0xd] = param_1[0xd] + 1;
  }
  else if (*param_1 == 1) {
    local_118 = *(undefined8 *)(param_2 + 0x10);
    uStack_110 = *(undefined8 *)(param_2 + 0x12);
    local_108 = *(undefined8 *)(param_2 + 0x14);
    uStack_100 = *(undefined8 *)(param_2 + 0x16);
    local_e4 = 0xffffffff;
    local_d0 = 0;
    uStack_f4 = 0;
    uStack_f0 = 0;
    uStack_ec = 0x3f800000;
    uStack_e8 = 0;
    uStack_e6 = 0;
    local_d8 = 0;
    local_e0 = CONCAT17(local_e0._7_1_,0x1010000000000);
    local_f8 = local_f8 & 0xffffff00;
    local_e0 = CONCAT35(local_e0._5_3_,0x101010101);
    uVar2 = OwnerCreateBody((short)param_1[1],&local_118);
    *(undefined8 *)(param_1 + 4) = uVar2;
    local_138 = *(undefined8 *)(param_2 + 0x1c);
    uStack_130 = *(undefined8 *)(param_2 + 0x1e);
    local_128 = *(undefined8 *)(param_2 + 0x18);
    uStack_120 = *(undefined8 *)(param_2 + 0x1a);
    func_0x000142cb50e0(uVar2,&local_128,&local_138);
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_28 ^ (ulonglong)auStack_168);
}

