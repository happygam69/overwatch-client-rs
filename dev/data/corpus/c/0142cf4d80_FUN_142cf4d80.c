
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cf4d80(int *param_1,float *param_2)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  char cVar3;
  uint uVar4;
  undefined2 *puVar5;
  float fVar6;
  float fVar7;
  undefined8 uVar8;
  float fVar11;
  float fVar12;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dc_00;
  float fVar13;
  float extraout_XMM0_Dd;
  float extraout_XMM0_Dd_00;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  undefined1 auStack_c8 [32];
  float local_a8;
  undefined2 uStack_a0;
  undefined2 uStack_9e;
  undefined2 uStack_9c;
  undefined1 uStack_9a;
  undefined1 uStack_99;
  float *pfStack_98;
  undefined4 uStack_90;
  float fStack_8c;
  undefined8 *puStack_88;
  undefined8 uStack_80;
  char cStack_78;
  float fStack_68;
  float fStack_64;
  float fStack_60;
  float fStack_5c;
  float fStack_58;
  float fStack_54;
  float fStack_50;
  float fStack_4c;
  ulonglong local_48;
  undefined8 uVar9;
  float fVar10;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_c8;
  auVar1._4_4_ = -(uint)((float)((uint)param_2[1] & 0x7f800000) == INFINITY);
  auVar1._0_4_ = -(uint)((float)((uint)*param_2 & 0x7f800000) == INFINITY);
  auVar1._8_4_ = -(uint)((float)((uint)param_2[2] & 0x7f800000) == INFINITY);
  auVar1._12_4_ = -(uint)((float)((uint)param_2[3] & 0x7f800000) == INFINITY);
  uVar4 = movmskps((int)local_48,auVar1);
  if ((uVar4 & 7) == 0) {
    auVar2._4_4_ = -(uint)((float)((uint)param_2[5] & 0x7f800000) == INFINITY);
    auVar2._0_4_ = -(uint)((float)((uint)param_2[4] & 0x7f800000) == INFINITY);
    auVar2._8_4_ = -(uint)((float)((uint)param_2[6] & 0x7f800000) == INFINITY);
    auVar2._12_4_ = -(uint)((float)((uint)param_2[7] & 0x7f800000) == INFINITY);
    uVar4 = movmskps(uVar4,auVar2);
    if (((((uVar4 & 7) == 0) && (local_a8 = param_2[8], ((uint)local_a8 & 0x7f800000) != 0x7f800000)
         ) && (0.01 <= local_a8)) &&
       (((fVar20 = param_2[4] - *param_2, fVar21 = param_2[5] - param_2[1],
         fVar22 = param_2[6] - param_2[2],
         1.17549435e-35 < fVar20 * fVar20 + fVar21 * fVar21 + fVar22 * fVar22 && (*param_1 != 1)) &&
        ((param_1[0xd] != 0 &&
         (cVar3 = func_0x000142cba720(**(undefined8 **)(param_1 + 10)), cVar3 == '\x01')))))) {
      fVar23 = param_2[8] - 0.02;
      uVar8 = func_0x000142cd4ff0(*(undefined8 *)(param_1 + 2));
      fVar10 = (float)((ulonglong)uVar8 >> 0x20);
      uVar9 = func_0x000142cd50f0(*(undefined8 *)(param_1 + 2));
      fVar11 = (float)((ulonglong)uVar9 >> 0x20);
      fVar6 = (float)uVar9;
      uStack_80 = **(undefined8 **)(param_1 + 10);
      cStack_78 = '\0';
      puVar5 = (undefined2 *)func_0x000142cb9cd0(**(undefined8 **)(param_1 + 10));
      fVar20 = *param_2;
      fVar21 = param_2[1];
      fVar22 = param_2[2];
      fVar18 = param_2[3];
      if (fVar23 <= 0.005) {
        fVar23 = 0.005;
      }
      uStack_90 = 2;
      uStack_9c = 0;
      uStack_99 = 0;
      pfStack_98 = &fStack_68;
      fVar15 = (fVar22 * fVar11 - extraout_XMM0_Dc_00 * fVar21) + extraout_XMM0_Dd_00 * fVar20;
      fVar16 = (fVar20 * extraout_XMM0_Dc_00 - fVar6 * fVar22) + extraout_XMM0_Dd_00 * fVar21;
      fVar17 = (fVar21 * fVar6 - fVar11 * fVar20) + extraout_XMM0_Dd_00 * fVar22;
      fVar19 = (fVar18 * extraout_XMM0_Dd_00 - extraout_XMM0_Dd_00 * fVar18) +
               extraout_XMM0_Dd_00 * fVar18;
      fVar7 = fVar16 * fVar6 - fVar15 * fVar11;
      fVar12 = fVar17 * fVar11 - fVar16 * extraout_XMM0_Dc_00;
      fVar13 = fVar15 * extraout_XMM0_Dc_00 - fVar17 * fVar6;
      fVar14 = fVar19 * extraout_XMM0_Dd_00 - fVar19 * extraout_XMM0_Dd_00;
      fVar15 = param_2[4];
      fVar16 = param_2[5];
      fVar17 = param_2[6];
      fVar19 = param_2[7];
      fStack_68 = fVar12 + fVar12 + fVar20 + (float)uVar8;
      fStack_64 = fVar13 + fVar13 + fVar21 + fVar10;
      fStack_60 = fVar7 + fVar7 + fVar22 + extraout_XMM0_Dc;
      fStack_5c = fVar14 + fVar14 + fVar18 + extraout_XMM0_Dd;
      fVar22 = (fVar17 * fVar11 - extraout_XMM0_Dc_00 * fVar16) + extraout_XMM0_Dd_00 * fVar15;
      fVar21 = (fVar15 * extraout_XMM0_Dc_00 - fVar6 * fVar17) + extraout_XMM0_Dd_00 * fVar16;
      fVar18 = (fVar16 * fVar6 - fVar11 * fVar15) + extraout_XMM0_Dd_00 * fVar17;
      fVar7 = (fVar19 * extraout_XMM0_Dd_00 - extraout_XMM0_Dd_00 * fVar19) +
              extraout_XMM0_Dd_00 * fVar19;
      fVar20 = fVar21 * fVar6 - fVar22 * fVar11;
      fVar21 = fVar18 * fVar11 - fVar21 * extraout_XMM0_Dc_00;
      fVar22 = fVar22 * extraout_XMM0_Dc_00 - fVar18 * fVar6;
      fVar18 = fVar7 * extraout_XMM0_Dd_00 - fVar7 * extraout_XMM0_Dd_00;
      fStack_58 = fVar21 + fVar21 + fVar15 + (float)uVar8;
      fStack_54 = fVar22 + fVar22 + fVar16 + fVar10;
      fStack_50 = fVar20 + fVar20 + fVar17 + extraout_XMM0_Dc;
      fStack_4c = fVar18 + fVar18 + fVar19 + extraout_XMM0_Dd;
      uStack_a0 = *puVar5;
      uStack_9e = puVar5[1];
      puStack_88 = &uStack_80;
      uStack_9a = 7;
      fStack_8c = fVar23;
      func_0x000142cc4d70((short)param_1[1],&LAB_142cf53d0,&uStack_a0);
      if (cStack_78 != '\x01') {
        uVar8 = *(undefined8 *)(param_2 + 2);
        *(undefined8 *)(param_1 + 0x158) = *(undefined8 *)param_2;
        *(undefined8 *)(param_1 + 0x15a) = uVar8;
        fVar20 = param_2[5];
        fVar21 = param_2[6];
        fVar22 = param_2[7];
        param_1[0x15c] = (int)param_2[4];
        param_1[0x15d] = (int)fVar20;
        param_1[0x15e] = (int)fVar21;
        param_1[0x15f] = (int)fVar22;
        fVar20 = param_2[9];
        fVar21 = param_2[10];
        fVar22 = param_2[0xb];
        param_1[0x160] = (int)param_2[8];
        param_1[0x161] = (int)fVar20;
        param_1[0x162] = (int)fVar21;
        param_1[0x163] = (int)fVar22;
        FUN_142cbb3c0(**(undefined8 **)(param_1 + 10));
      }
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_c8);
}

