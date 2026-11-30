
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cf5db0(float *param_1,float *param_2,int param_3)

{
  float *pfVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  undefined4 uVar11;
  int iVar12;
  ulonglong uVar13;
  ulonglong uVar14;
  ulonglong uVar15;
  float *pfVar16;
  longlong lVar17;
  float extraout_XMM0_Da;
  float extraout_XMM0_Da_00;
  float extraout_XMM0_Db;
  float extraout_XMM0_Db_00;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dc_00;
  float extraout_XMM0_Dd;
  float extraout_XMM0_Dd_00;
  float fVar18;
  float fVar19;
  undefined1 auVar20 [16];
  undefined1 auVar21 [16];
  float fVar22;
  undefined1 auStack_338 [32];
  undefined1 *puStack_318;
  float fStack_308;
  float fStack_304;
  float fStack_300;
  float fStack_2fc;
  float fStack_2f8;
  float fStack_2f4;
  float fStack_2f0;
  float fStack_2ec;
  undefined1 auStack_2e8 [256];
  undefined1 *puStack_1e8;
  undefined8 uStack_1e0;
  undefined1 auStack_1d8 [256];
  undefined1 *puStack_d8;
  undefined8 uStack_d0;
  float afStack_c8 [32];
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_338;
  fVar18 = *param_1;
  fVar19 = param_1[1];
  fVar6 = param_1[2];
  fVar7 = param_1[3];
  fVar22 = fVar18;
  if (param_3 < 1) goto LAB_142cf6009;
  if (param_3 == 1) {
    auVar20._0_4_ = *param_2 * fVar18 + param_2[1] * fVar19 + param_2[2] * fVar6;
    auVar20._4_4_ = auVar20._0_4_;
    auVar20._8_4_ = auVar20._0_4_;
    auVar20._12_4_ = auVar20._0_4_;
    auVar21 = minps(auVar20,_DAT_142f84a00);
    fVar22 = fVar18 - auVar21._0_4_ * *param_2;
    goto LAB_142cf6009;
  }
  if (param_3 < 9) {
    fStack_308 = fVar18;
    fStack_304 = fVar19;
    fStack_300 = fVar6;
    fStack_2fc = fVar7;
    uVar11 = FUN_142cf5850(&fStack_308,param_2,param_3);
    auVar2._4_4_ = -(uint)(extraout_XMM0_Db == 0.0);
    auVar2._0_4_ = -(uint)(extraout_XMM0_Da == 0.0);
    auVar2._8_4_ = -(uint)(extraout_XMM0_Dc == 0.0);
    auVar2._12_4_ = -(uint)(extraout_XMM0_Dd == 0.0);
    iVar12 = movmskps(uVar11,auVar2);
    fVar22 = extraout_XMM0_Da;
    fStack_308 = extraout_XMM0_Da;
    fStack_304 = extraout_XMM0_Db;
    if ((iVar12 == 0xf) &&
       (auVar3._4_4_ = -(uint)(fVar19 == 0.0), auVar3._0_4_ = -(uint)(fVar18 == 0.0),
       auVar3._8_4_ = -(uint)(fVar6 == 0.0), auVar3._12_4_ = -(uint)(fVar7 == 0.0),
       iVar12 = movmskps(0xf,auVar3), fVar22 = extraout_XMM0_Da, iVar12 != 0xf)) {
      puStack_d8 = auStack_1d8;
      uStack_d0 = 0x10;
      puStack_318 = auStack_1d8;
      fStack_2f8 = fVar18;
      fStack_2f4 = fVar19;
      fStack_2f0 = fVar6;
      fStack_2ec = fVar7;
      FUN_142cf5c00(&fStack_308,&fStack_2f8,param_2,param_3);
      fVar22 = fStack_308;
      if (puStack_d8 != auStack_1d8) {
        func_0x000142cadf00();
        fVar22 = fStack_308;
      }
    }
    goto LAB_142cf6009;
  }
  puStack_1e8 = auStack_2e8;
  puStack_318 = auStack_2e8;
  uStack_1e0 = 0x10;
  uVar13 = 0;
  fStack_2f8 = fVar18;
  fStack_2f4 = fVar19;
  fStack_2f0 = fVar6;
  fStack_2ec = fVar7;
  iVar12 = FUN_142cf5c00(&fStack_308,&fStack_2f8,param_2,param_3);
  fVar22 = fStack_308;
  if ((char)iVar12 == '\0') {
    pfVar16 = afStack_c8;
    lVar17 = (longlong)puStack_1e8 - (longlong)param_2;
    uVar14 = uVar13;
    uVar15 = uVar13;
    do {
      pfVar1 = (float *)((longlong)param_2 + lVar17);
      auVar21._4_4_ = -(uint)(pfVar1[1] == 0.0);
      auVar21._0_4_ = -(uint)(*pfVar1 == 0.0);
      auVar21._8_4_ = -(uint)(pfVar1[2] == 0.0);
      auVar21._12_4_ = -(uint)(pfVar1[3] == 0.0);
      iVar12 = movmskps(iVar12,auVar21);
      if (iVar12 != 0xf) {
        if (7 < (longlong)uVar13) goto LAB_142cf5fe2;
        fVar8 = param_2[1];
        fVar9 = param_2[2];
        fVar10 = param_2[3];
        uVar15 = (ulonglong)((int)uVar15 + 1);
        uVar13 = uVar13 + 1;
        *pfVar16 = *param_2;
        pfVar16[1] = fVar8;
        pfVar16[2] = fVar9;
        pfVar16[3] = fVar10;
        pfVar16 = pfVar16 + 4;
      }
      uVar14 = uVar14 + 1;
      param_2 = param_2 + 4;
    } while ((longlong)uVar14 < (longlong)param_3);
    fStack_2f8 = fVar18;
    fStack_2f4 = fVar19;
    fStack_2f0 = fVar6;
    fStack_2ec = fVar7;
    uVar11 = FUN_142cf5850(&fStack_2f8,afStack_c8,uVar15);
    auVar4._4_4_ = -(uint)(extraout_XMM0_Db_00 == 0.0);
    auVar4._0_4_ = -(uint)(extraout_XMM0_Da_00 == 0.0);
    auVar4._8_4_ = -(uint)(extraout_XMM0_Dc_00 == 0.0);
    auVar4._12_4_ = -(uint)(extraout_XMM0_Dd_00 == 0.0);
    iVar12 = movmskps(uVar11,auVar4);
    if (iVar12 != 0xf) {
      fVar19 = extraout_XMM0_Da_00 * 0.5 * extraout_XMM0_Da_00 * 0.5 +
               extraout_XMM0_Db_00 * 0.5 * extraout_XMM0_Db_00 * 0.5 +
               extraout_XMM0_Dc_00 * 0.5 * extraout_XMM0_Dc_00 * 0.5;
      fVar18 = fStack_308 * fStack_308 + fStack_304 * fStack_304 + fStack_300 * fStack_300;
      auVar5._4_4_ = -(uint)(fVar18 < fVar19);
      auVar5._0_4_ = -(uint)(fVar18 < fVar19);
      auVar5._8_4_ = -(uint)(fVar18 < fVar19);
      auVar5._12_4_ = -(uint)(fVar18 < fVar19);
      iVar12 = movmskps(iVar12,auVar5);
      fVar22 = extraout_XMM0_Da_00;
      if (iVar12 != 0xf) goto LAB_142cf5fe2;
    }
    fVar22 = fStack_308;
  }
LAB_142cf5fe2:
  if (puStack_1e8 != auStack_2e8) {
    func_0x000142cadf00(puStack_1e8);
  }
LAB_142cf6009:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(fVar22);
}

