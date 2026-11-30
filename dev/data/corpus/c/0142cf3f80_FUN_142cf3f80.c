
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cf3f80(int *param_1,longlong param_2,float *param_3)

{
  float *pfVar1;
  undefined4 *puVar2;
  undefined8 *puVar3;
  float *pfVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  undefined4 uVar8;
  float fVar9;
  int iVar10;
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  undefined1 auVar19 [16];
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  undefined4 uVar27;
  char cVar28;
  char cVar29;
  short sVar30;
  uint uVar31;
  undefined4 uVar32;
  undefined8 uVar33;
  longlong lVar34;
  longlong lVar35;
  longlong lVar36;
  undefined1 *puVar37;
  int iVar38;
  longlong lVar39;
  undefined4 *puVar40;
  longlong lVar41;
  char cVar42;
  ulonglong uVar43;
  ulonglong uVar44;
  ulonglong uVar45;
  longlong lVar46;
  int *piVar47;
  ulonglong uVar48;
  bool bVar49;
  undefined4 extraout_XMM0_Da;
  float fVar50;
  float extraout_XMM0_Da_00;
  undefined8 uVar51;
  undefined4 extraout_XMM0_Db;
  float extraout_XMM0_Db_00;
  undefined4 extraout_XMM0_Dc;
  undefined4 extraout_XMM0_Dc_00;
  float extraout_XMM0_Dc_01;
  undefined4 extraout_XMM0_Dc_02;
  float extraout_XMM0_Dc_03;
  undefined4 extraout_XMM0_Dd;
  undefined4 extraout_XMM0_Dd_00;
  float extraout_XMM0_Dd_01;
  undefined4 extraout_XMM0_Dd_02;
  float extraout_XMM0_Dd_03;
  float fVar52;
  float fVar53;
  float fVar57;
  undefined1 auVar54 [16];
  undefined1 auVar55 [16];
  undefined1 auVar56 [16];
  float fVar58;
  float fVar59;
  float fVar60;
  float fVar61;
  float fVar62;
  float fVar63;
  float fVar64;
  float fVar65;
  float fVar67;
  undefined1 auVar66 [16];
  undefined1 auStack_538 [32];
  undefined8 *local_518;
  undefined8 *local_510;
  bool bStack_508;
  undefined1 uStack_507;
  short sStack_506;
  short sStack_504;
  int iStack_500;
  int *local_4f8;
  int iStack_4f0;
  int iStack_4ec;
  longlong local_4e8;
  ulonglong uStack_4e0;
  undefined8 uStack_4d8;
  float fStack_4d0;
  float fStack_4cc;
  float *local_4c8;
  longlong lStack_4c0;
  float fStack_4b8;
  float fStack_4b4;
  float fStack_4b0;
  float fStack_4ac;
  undefined4 uStack_4a8;
  undefined4 uStack_4a4;
  undefined4 uStack_4a0;
  undefined1 uStack_49c;
  undefined1 uStack_49b;
  undefined2 uStack_49a;
  undefined8 uStack_498;
  float fStack_490;
  float fStack_48c;
  longlong local_488;
  float fStack_480;
  float fStack_47c;
  undefined1 auStack_478 [8];
  undefined4 uStack_470;
  undefined4 uStack_46c;
  undefined8 uStack_468;
  float fStack_460;
  float fStack_45c;
  undefined1 uStack_418;
  undefined7 uStack_417;
  undefined8 uStack_410;
  undefined1 auStack_408 [512];
  undefined1 *puStack_208;
  undefined8 uStack_200;
  undefined8 local_1f8 [32];
  undefined8 *local_f8;
  undefined4 local_f0;
  undefined4 local_ec;
  ulonglong local_e8;
  
  local_e8 = _DAT_143ac5f40 ^ (ulonglong)auStack_538;
  local_4f8 = param_1;
  local_4e8 = param_2;
  local_4c8 = param_3;
  if (*param_1 == 1) {
    local_488 = *(longlong *)(param_3 + 4);
    fStack_480 = param_3[6];
    fStack_47c = param_3[7];
    func_0x000142cb5260(*(undefined8 *)(param_1 + 4),&local_488);
    local_f8 = local_1f8;
    local_1f8[0] = *(undefined8 *)(param_1 + 4);
    local_510 = local_1f8;
    local_518 = (undefined8 *)CONCAT44(local_518._4_4_,1);
    local_f0 = 0x20;
    local_ec = 1;
    FUN_142cc4cd0((short)param_1[1],param_3[8],8,3);
    func_0x000142cb47f0(*(undefined8 *)(param_1 + 4),param_2 + 0x620,param_2 + 0x630);
    uVar51 = func_0x000142cb4140(*(undefined8 *)(param_1 + 4));
    *(undefined8 *)(param_2 + 0x640) = uVar51;
    *(undefined4 *)(param_2 + 0x648) = extraout_XMM0_Dc;
    *(undefined4 *)(param_2 + 0x64c) = extraout_XMM0_Dd;
    uVar51 = func_0x000142cb3d00(*(undefined8 *)(param_1 + 4));
    *(undefined8 *)(param_2 + 0x650) = uVar51;
    *(undefined4 *)(param_2 + 0x658) = extraout_XMM0_Dc_00;
    *(undefined4 *)(param_2 + 0x65c) = extraout_XMM0_Dd_00;
    if (local_f8 != local_1f8) {
      func_0x000142cadf00();
    }
  }
  else {
    uVar51 = func_0x000142cd4ff0(*(undefined8 *)(param_1 + 2));
    uVar48 = (ulonglong)uVar51 >> 0x20;
    fVar59 = (float)uVar51;
    *(undefined8 *)(param_2 + 0x620) = uVar51;
    *(float *)(param_2 + 0x628) = extraout_XMM0_Dc_01;
    *(float *)(param_2 + 0x62c) = extraout_XMM0_Dd_01;
    *(undefined8 *)(param_2 + 0x660) = 0;
    uStack_4e0 = 0;
    fStack_460 = extraout_XMM0_Dc_01;
    fStack_45c = extraout_XMM0_Dd_01;
    uStack_468 = uVar51;
    uVar33 = func_0x000142cd50f0(*(undefined8 *)(param_1 + 2));
    *(undefined4 *)(param_2 + 0x630) = extraout_XMM0_Da;
    *(undefined4 *)(param_2 + 0x634) = extraout_XMM0_Db;
    *(undefined4 *)(param_2 + 0x638) = extraout_XMM0_Dc_02;
    *(undefined4 *)(param_2 + 0x63c) = extraout_XMM0_Dd_02;
    *(undefined4 *)(param_2 + 0x640) = 0;
    *(undefined4 *)(param_2 + 0x644) = 0;
    *(undefined4 *)(param_2 + 0x648) = 0;
    *(undefined4 *)(param_2 + 0x64c) = 0;
    *(undefined4 *)(param_2 + 0x650) = 0;
    *(undefined4 *)(param_2 + 0x654) = 0;
    *(undefined4 *)(param_2 + 0x658) = 0;
    *(undefined4 *)(param_2 + 0x65c) = 0;
    *(undefined4 *)(param_2 + 0x20c) = 0;
    if (*(int *)(param_2 + 0x208) < 0) {
      *(undefined4 *)(param_2 + 0x208) = 0;
      if (*(longlong *)(param_2 + 0x200) != param_2) {
        func_0x000142cadf00();
      }
      local_518 = (undefined8 *)&DAT_142f7aa00;
      uVar33 = func_0x000142cadee0(*(int *)(param_2 + 0x208) << 5,0x10,&DAT_142f7aa00,0);
      *(undefined8 *)(param_2 + 0x200) = uVar33;
    }
    lVar46 = param_2 + 0x210;
    *(undefined4 *)(param_2 + 0x61c) = 0;
    local_488 = lVar46;
    if (*(int *)(param_2 + 0x618) < 0) {
      *(undefined4 *)(param_2 + 0x618) = 0;
      if (*(longlong *)(param_2 + 0x610) != lVar46) {
        func_0x000142cadf00();
      }
      local_518 = (undefined8 *)&DAT_142f7aa00;
      uVar33 = func_0x000142cadee0(*(int *)(param_2 + 0x618) << 5,0x10,&DAT_142f7aa00,0);
      *(undefined8 *)(param_2 + 0x610) = uVar33;
    }
    fVar9 = param_3[4];
    fVar20 = param_3[5];
    fVar21 = param_3[6];
    fVar22 = param_3[7];
    auVar54._4_4_ = -(uint)((float)((uint)fVar20 & 0x7f800000) == INFINITY);
    auVar54._0_4_ = -(uint)((float)((uint)fVar9 & 0x7f800000) == INFINITY);
    auVar54._8_4_ = -(uint)((float)((uint)fVar21 & 0x7f800000) == INFINITY);
    auVar54._12_4_ = -(uint)((float)((uint)fVar22 & 0x7f800000) == INFINITY);
    uVar31 = movmskps((int)uVar33,auVar54);
    if ((uVar31 & 7) == 0) {
      fVar5 = param_3[10];
      fVar6 = param_3[8];
      fVar23 = *param_3;
      fVar24 = param_3[1];
      fVar25 = param_3[2];
      fVar26 = param_3[3];
      sStack_506 = func_0x000142cd5170(*(undefined8 *)(param_1 + 2));
      fVar7 = param_3[9];
      sStack_504 = func_0x000142cd5070(*(undefined8 *)(param_1 + 2));
      piVar47 = param_1 + 0x10;
      param_1[0x113] = 0;
      uVar33 = uStack_468;
      if (param_1[0x112] < 0) {
        param_1[0x112] = 0;
        if (*(int **)(param_1 + 0x110) != piVar47) {
          func_0x000142cadf00();
        }
        local_518 = (undefined8 *)&DAT_142f7aa00;
        uVar33 = func_0x000142cadee0(param_1[0x112] << 6,0x10,&DAT_142f7aa00,0);
        *(undefined8 *)(param_1 + 0x110) = uVar33;
        uVar33 = uStack_468;
      }
      puVar37 = auStack_408;
      lStack_4c0 = (longlong)param_1[0xd];
      iStack_500 = 0;
      uStack_200 = 0x10;
      fVar53 = extraout_XMM0_Dc_01;
      fVar57 = extraout_XMM0_Dd_01;
      fVar67 = extraout_XMM0_Dc_01;
      fVar63 = extraout_XMM0_Dd_01;
      puStack_208 = puVar37;
      uStack_468 = uVar51;
      if (0 < (int)param_3[0xb]) {
        fVar58 = fVar5 * fVar5;
        uStack_468 = uVar33;
        do {
          lVar34 = lStack_4c0;
          fVar57 = (float)((ulonglong)uVar51 >> 0x20);
          fVar53 = (float)uVar51;
          piVar47[0x103] = 0;
          if (piVar47[0x102] < 0) {
            piVar47[0x102] = 0;
            if (*(int **)(piVar47 + 0x100) != piVar47) {
              func_0x000142cadf00();
            }
            local_518 = (undefined8 *)&DAT_142f7aa00;
            uVar51 = func_0x000142cadee0(piVar47[0x102] << 6,0x10,&DAT_142f7aa00,0);
            *(undefined8 *)(piVar47 + 0x100) = uVar51;
          }
          bVar49 = (int)uStack_200 < 0;
          uStack_200 = uStack_200 & 0xffffffff;
          if (bVar49) {
            uStack_200 = 0;
            uStack_200._0_4_ = 0;
            if (puStack_208 != auStack_408) {
              func_0x000142cadf00(puStack_208);
            }
            local_518 = (undefined8 *)&DAT_142f7aa00;
            puStack_208 = (undefined1 *)
                          func_0x000142cadee0((int)uStack_200 << 5,0x10,&DAT_142f7aa00,0);
          }
          FUN_142cd4d90(*(undefined8 *)(param_1 + 2));
          uStack_4d8 = 0;
          if (0 < lVar34) {
            do {
              lVar46 = *(longlong *)(*(longlong *)(param_1 + 10) + uStack_4d8 * 8);
              uStack_498 = lVar46;
              cVar28 = func_0x000142cbb260(lVar46);
              uVar51 = func_0x000142cb9d60(lVar46);
              while (((iVar38 = 0, (short)((ulonglong)uVar51 >> 0x30) != -1 || ((int)uVar51 != -1))
                     || ((short)((ulonglong)uVar51 >> 0x20) != 0))) {
                lVar34 = func_0x000142cc5730(uVar51);
                lVar35 = func_0x000142cc57e0(uVar51);
                if (((uStack_498._6_2_ == (short)((ulonglong)lVar34 >> 0x30)) &&
                    ((int)lVar46 == (int)lVar34)) &&
                   (uStack_498._4_2_ == (short)((ulonglong)lVar34 >> 0x20))) {
                  fVar63 = -1.0;
                  fVar64 = -1.0;
                  fVar65 = -1.0;
                  lVar34 = lVar35;
                }
                else {
                  fVar63 = 1.0;
                  fVar64 = 1.0;
                  fVar65 = 1.0;
                }
                cVar29 = func_0x000142cba420(lVar34);
                cVar42 = false;
                bStack_508 = false;
                uStack_507 = 0;
                if (cVar29 == '\x02') {
                  uStack_507 = 1;
                  if (sStack_506 != -1) {
                    uVar33 = func_0x000142cba360(lVar34);
                    sVar30 = func_0x000142cd5170(uVar33);
                    bStack_508 = sVar30 == sStack_506;
                  }
                  cVar42 = bStack_508;
                  uVar33 = func_0x000142cba360(lVar34);
                  sVar30 = func_0x000142cd5070(uVar33);
                  if (sStack_504 <= sVar30) goto LAB_142cf44e8;
                  uVar51 = func_0x000142cba180(lVar46,uVar51);
                }
                else {
LAB_142cf44e8:
                  iStack_4f0 = func_0x000142cc5920(uVar51);
                  if (0 < iStack_4f0) {
                    do {
                      lVar36 = func_0x000142cc5890(uVar51,iVar38);
                      lVar35 = 1;
                      lVar41 = (longlong)*(short *)(lVar36 + 0xf6);
                      uVar32 = *(undefined4 *)(lVar36 + 0x18);
                      fVar60 = *(float *)(lVar36 + 0xc0) * fVar63;
                      fVar61 = *(float *)(lVar36 + 0xc4) * fVar64;
                      fVar62 = *(float *)(lVar36 + 200) * fVar65;
                      auVar55._4_4_ = uVar32;
                      auVar55._0_4_ = uVar32;
                      auVar55._8_4_ = uVar32;
                      auVar55._12_4_ = uVar32;
                      if (1 < lVar41) {
                        if (4 < lVar41) {
                          lVar39 = (lVar41 - 5U >> 2) + 1;
                          lVar35 = lVar39 * 4 + 1;
                          puVar40 = (undefined4 *)(lVar36 + 0x78);
                          do {
                            uVar32 = puVar40[-0xc];
                            uVar8 = *puVar40;
                            auVar11._4_4_ = uVar32;
                            auVar11._0_4_ = uVar32;
                            auVar11._8_4_ = uVar32;
                            auVar11._12_4_ = uVar32;
                            auVar54 = minps(auVar55,auVar11);
                            uVar32 = puVar40[0xc];
                            auVar18._4_4_ = uVar8;
                            auVar18._0_4_ = uVar8;
                            auVar18._8_4_ = uVar8;
                            auVar18._12_4_ = uVar8;
                            auVar54 = minps(auVar54,auVar18);
                            uVar8 = puVar40[0x18];
                            auVar12._4_4_ = uVar32;
                            auVar12._0_4_ = uVar32;
                            auVar12._8_4_ = uVar32;
                            auVar12._12_4_ = uVar32;
                            auVar54 = minps(auVar54,auVar12);
                            auVar19._4_4_ = uVar8;
                            auVar19._0_4_ = uVar8;
                            auVar19._8_4_ = uVar8;
                            auVar19._12_4_ = uVar8;
                            auVar55 = minps(auVar54,auVar19);
                            lVar39 = lVar39 + -1;
                            puVar40 = puVar40 + 0x30;
                          } while (lVar39 != 0);
                          if (lVar41 <= lVar35) goto LAB_142cf45cb;
                        }
                        puVar40 = (undefined4 *)(lVar35 * 0x30 + 0x18 + lVar36);
                        lVar41 = lVar41 - lVar35;
                        do {
                          uVar32 = *puVar40;
                          puVar40 = puVar40 + 0xc;
                          auVar13._4_4_ = uVar32;
                          auVar13._0_4_ = uVar32;
                          auVar13._8_4_ = uVar32;
                          auVar13._12_4_ = uVar32;
                          auVar55 = minps(auVar55,auVar13);
                          lVar41 = lVar41 + -1;
                        } while (lVar41 != 0);
                      }
LAB_142cf45cb:
                      fVar52 = (fVar60 * fVar53 + fVar61 * fVar57 + fVar62 * fVar67) - auVar55._0_4_
                      ;
                      if ((cVar42 == '\0') && (cVar28 != '\0')) {
                        uStack_418 = 0;
LAB_142cf4631:
                        lVar35 = lVar34;
LAB_142cf4634:
                        fVar50 = (float)func_0x000142cb99c0(lVar35);
                      }
                      else {
                        uStack_418 = 1;
                        fVar50 = fVar7;
                        if (cVar42 == '\0') {
                          lVar35 = lVar46;
                          if (cVar28 != '\0') goto LAB_142cf4631;
                          goto LAB_142cf4634;
                        }
                      }
                      iVar10 = piVar47[0x102];
                      if (piVar47[0x103] == iVar10) {
                        piVar47[0x102] = iVar10 * 2;
                        local_518 = (undefined8 *)&DAT_142f7aa00;
                        uVar51 = func_0x000142cadee0(iVar10 << 7,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
                        FUN_142efe2b0(uVar51,*(undefined8 *)(piVar47 + 0x100),
                                      (longlong)piVar47[0x103] << 6);
                      }
                      lVar35 = *(longlong *)(piVar47 + 0x100);
                      lVar36 = (longlong)piVar47[0x103] * 0x40;
                      pfVar1 = (float *)(lVar36 + lVar35);
                      *pfVar1 = fVar60;
                      pfVar1[1] = fVar61;
                      pfVar1[2] = fVar62;
                      pfVar1[3] = fVar52;
                      pfVar1 = (float *)(lVar36 + 0x10 + lVar35);
                      *pfVar1 = fVar50;
                      pfVar1[1] = fVar50;
                      pfVar1[2] = fVar50;
                      pfVar1[3] = fVar50;
                      puVar40 = (undefined4 *)(lVar36 + 0x20 + lVar35);
                      *puVar40 = 0;
                      puVar40[1] = 0;
                      puVar40[2] = 0;
                      puVar40[3] = 0;
                      puVar3 = (undefined8 *)(lVar36 + 0x30 + lVar35);
                      *puVar3 = CONCAT71(uStack_417,uStack_418);
                      puVar3[1] = uStack_410;
                      piVar47[0x103] = piVar47[0x103] + 1;
                      uStack_4a8 = 0;
                      uStack_4a4 = (undefined4)lVar34;
                      uStack_4a0 = (undefined4)((ulonglong)lVar34 >> 0x20);
                      if ((cVar42 != '\0') || (uStack_49c = 0, cVar28 == '\0')) {
                        uStack_49c = 1;
                      }
                      uStack_49b = uStack_507;
                      fStack_4b8 = fVar60;
                      fStack_4b4 = fVar61;
                      fStack_4b0 = fVar62;
                      fStack_4ac = fVar52;
                      if (uStack_200._4_4_ == (int)uStack_200) {
                        iVar38 = (int)uStack_200 << 6;
                        local_518 = (undefined8 *)&DAT_142f7aa00;
                        uStack_200._0_4_ = (int)uStack_200 * 2;
                        uVar51 = func_0x000142cadee0(iVar38,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
                        FUN_142efe2b0(uVar51,puStack_208,(longlong)uStack_200._4_4_ << 5);
                      }
                      iVar38 = iVar38 + 1;
                      pfVar1 = (float *)(puStack_208 + (longlong)uStack_200._4_4_ * 0x20);
                      *pfVar1 = fVar60;
                      pfVar1[1] = fVar61;
                      pfVar1[2] = fVar62;
                      pfVar1[3] = fVar52;
                      *(longlong *)(puStack_208 + (longlong)uStack_200._4_4_ * 0x20 + 0x10) =
                           lVar34 << 0x20;
                      *(longlong *)
                       ((longlong)(puStack_208 + (longlong)uStack_200._4_4_ * 0x20 + 0x10) + 8) =
                           CONCAT26(uStack_49a,CONCAT15(uStack_507,CONCAT14(uStack_49c,uStack_4a0)))
                      ;
                      uStack_200 = CONCAT44(uStack_200._4_4_ + 1,(int)uStack_200);
                      cVar42 = bStack_508;
                    } while (iVar38 < iStack_4f0);
                  }
                  uVar51 = func_0x000142cba180(lVar46,uVar51);
                }
              }
              uStack_4d8 = uStack_4d8 + 1;
              param_2 = local_4e8;
              lVar46 = local_488;
              param_1 = local_4f8;
            } while (uStack_4d8 < lStack_4c0);
          }
          uVar43 = 0;
          local_518 = &uStack_4d8;
          uStack_4d8 = CONCAT44(fVar5,fVar5);
          uStack_498 = CONCAT44(fVar6 * fVar20 + (float)uVar48 + fVar24,
                                fVar6 * fVar9 + fVar59 + fVar23);
          fStack_4d0 = fVar5;
          fStack_4cc = fVar5;
          fStack_490 = fVar6 * fVar21 + extraout_XMM0_Dc_01 + fVar25;
          fStack_48c = fVar6 * fVar22 + extraout_XMM0_Dd_01 + fVar26;
          FUN_142cf5020(param_1,auStack_478,&iStack_4ec);
          param_3 = local_4c8;
          *(int *)(param_2 + 0x660) = *(int *)(param_2 + 0x660) + iStack_4ec;
          if ((*(char *)(local_4c8 + 0xc) != '\0') &&
             (uVar44 = uVar43, uVar45 = uVar43, 0 < param_1[0x113])) {
            do {
              pfVar1 = (float *)(uVar44 + 0x20 + *(longlong *)(param_1 + 0x110));
              auVar14._4_4_ = -(uint)(0.0 < pfVar1[1]);
              auVar14._0_4_ = -(uint)(0.0 < *pfVar1);
              auVar14._8_4_ = -(uint)(0.0 < pfVar1[2]);
              auVar14._12_4_ = -(uint)(0.0 < pfVar1[3]);
              iVar38 = movmskps((int)*(longlong *)(param_1 + 0x110),auVar14);
              if (iVar38 == 0xf) {
                *(float *)(puStack_208 + uVar43 + 0x10) = *pfVar1;
                iVar38 = *(int *)(lVar46 + 0x408);
                if (*(int *)(lVar46 + 0x40c) == iVar38) {
                  local_518 = (undefined8 *)&DAT_142f7aa00;
                  *(int *)(lVar46 + 0x408) = iVar38 * 2;
                  uVar51 = func_0x000142cadee0(iVar38 << 6,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
                  FUN_142efe2b0(uVar51,*(undefined8 *)(lVar46 + 0x400),
                                (longlong)*(int *)(lVar46 + 0x40c) << 5);
                }
                uVar51 = *(undefined8 *)((longlong)(puStack_208 + uVar43) + 8);
                lVar34 = *(longlong *)(lVar46 + 0x400);
                lVar35 = (longlong)*(int *)(lVar46 + 0x40c) * 0x20;
                puVar3 = (undefined8 *)(lVar35 + lVar34);
                *puVar3 = *(undefined8 *)(puStack_208 + uVar43);
                puVar3[1] = uVar51;
                uVar51 = *(undefined8 *)((longlong)(puStack_208 + uVar43 + 0x10) + 8);
                puVar3 = (undefined8 *)(lVar35 + 0x10 + lVar34);
                *puVar3 = *(undefined8 *)(puStack_208 + uVar43 + 0x10);
                puVar3[1] = uVar51;
                *(int *)(lVar46 + 0x40c) = *(int *)(lVar46 + 0x40c) + 1;
                param_1 = local_4f8;
              }
              uVar31 = (int)uVar45 + 1;
              uVar43 = uVar43 + 0x20;
              uVar44 = uVar44 + 0x40;
              uVar45 = (ulonglong)uVar31;
            } while ((int)uVar31 < param_1[0x113]);
            piVar47 = param_1 + 0x10;
            param_2 = local_4e8;
          }
          fStack_4d0 = (float)uStack_470;
          fStack_4cc = (float)uStack_46c;
          uVar32 = FUN_142cd5270(*(undefined8 *)(param_1 + 2),&uStack_4d8);
          uVar51 = CONCAT44(extraout_XMM0_Db_00,extraout_XMM0_Da_00);
          fVar53 = extraout_XMM0_Da_00 - fVar53;
          fVar57 = extraout_XMM0_Db_00 - fVar57;
          fVar53 = fVar53 * fVar53 + fVar57 * fVar57 +
                   (extraout_XMM0_Dc_03 - fVar67) * (extraout_XMM0_Dc_03 - fVar67);
          auVar56._4_4_ = -(uint)(fVar53 < fVar58);
          auVar56._0_4_ = -(uint)(fVar53 < fVar58);
          auVar56._8_4_ = -(uint)(fVar53 < fVar58);
          auVar56._12_4_ = -(uint)(fVar53 < fVar58);
          uVar31 = movmskps(uVar32,auVar56);
          puVar37 = (undefined1 *)(ulonglong)uVar31;
          fVar53 = fStack_460;
          fVar57 = fStack_45c;
          fVar67 = extraout_XMM0_Dc_03;
          fVar63 = extraout_XMM0_Dd_03;
          uVar33 = uStack_468;
        } while ((uVar31 != 0xf) && (iStack_500 = iStack_500 + 1, iStack_500 < (int)param_3[0xb]));
      }
      lVar46 = local_4e8;
      uVar48 = (ulonglong)uStack_468 >> 0x20;
      fVar59 = (float)uStack_468;
      uVar43 = 0;
      iVar38 = iStack_500;
      if (iStack_500 < _DAT_1442a1eac) {
        iVar38 = _DAT_1442a1eac;
      }
      _DAT_1442a1eac = iVar38;
      *(int *)(local_4e8 + 0x664) = iStack_500;
      *(undefined8 *)(local_4e8 + 0x620) = uVar51;
      *(float *)(local_4e8 + 0x628) = fVar67;
      *(float *)(local_4e8 + 0x62c) = fVar63;
      *(undefined4 *)(local_4e8 + 0x20c) = 0;
      if (*(int *)(local_4e8 + 0x208) < 0) {
        *(undefined4 *)(local_4e8 + 0x208) = 0;
        uStack_468 = uVar33;
        if (*(longlong *)(local_4e8 + 0x200) != local_4e8) {
          func_0x000142cadf00();
        }
        local_518 = (undefined8 *)&DAT_142f7aa00;
        puVar37 = (undefined1 *)
                  func_0x000142cadee0(*(int *)(lVar46 + 0x208) << 5,0x10,&DAT_142f7aa00,0);
        *(undefined1 **)(lVar46 + 0x200) = puVar37;
        uVar33 = uStack_468;
      }
      fVar9 = param_3[8];
      auVar66._0_4_ = (float)uVar51 - fVar59;
      auVar66._4_4_ = (float)((ulonglong)uVar51 >> 0x20) - (float)uVar48;
      auVar66._8_4_ = fVar67 - fVar53;
      auVar66._12_4_ = fVar63 - fVar57;
      auVar15._4_4_ = fVar9;
      auVar15._0_4_ = fVar9;
      auVar15._8_4_ = fVar9;
      auVar15._12_4_ = fVar9;
      auVar54 = divps(auVar66,auVar15);
      *(undefined1 (*) [16])(lVar46 + 0x640) = auVar54;
      param_1[0x157] = 0;
      uStack_468 = uVar33;
      if (param_1[0x156] < 0) {
        param_1[0x156] = 0;
        if (*(int **)(param_1 + 0x154) != param_1 + 0x114) {
          func_0x000142cadf00();
        }
        local_518 = (undefined8 *)&DAT_142f7aa00;
        puVar37 = (undefined1 *)func_0x000142cadee0(param_1[0x156] << 4,0x10,&DAT_142f7aa00,0);
        *(undefined1 **)(param_1 + 0x154) = puVar37;
      }
      uVar48 = uVar43;
      uVar44 = uVar43;
      if (0 < param_1[0x113]) {
        do {
          iVar38 = (int)uVar44;
          lVar34 = *(longlong *)(local_4f8 + 0x110);
          pfVar1 = (float *)(uVar43 + 0x20 + lVar34);
          auVar16._4_4_ = -(uint)(0.0 < pfVar1[1]);
          auVar16._0_4_ = -(uint)(0.0 < *pfVar1);
          auVar16._8_4_ = -(uint)(0.0 < pfVar1[2]);
          auVar16._12_4_ = -(uint)(0.0 < pfVar1[3]);
          uVar31 = movmskps((int)puVar37,auVar16);
          puVar37 = (undefined1 *)(ulonglong)uVar31;
          if (uVar31 == 0xf) {
            *(float *)(puStack_208 + uVar48 + 0x10) = *pfVar1;
            iVar38 = *(int *)(lVar46 + 0x208);
            if (*(int *)(lVar46 + 0x20c) == iVar38) {
              *(int *)(lVar46 + 0x208) = iVar38 * 2;
              local_518 = (undefined8 *)&DAT_142f7aa00;
              uVar51 = func_0x000142cadee0(iVar38 << 6,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
              FUN_142efe2b0(uVar51,*(undefined8 *)(lVar46 + 0x200),
                            (longlong)*(int *)(lVar46 + 0x20c) << 5);
            }
            puVar40 = (undefined4 *)(puStack_208 + uVar48);
            uVar32 = puVar40[1];
            uVar8 = puVar40[2];
            uVar27 = puVar40[3];
            puVar37 = *(undefined1 **)(lVar46 + 0x200);
            lVar35 = (longlong)*(int *)(lVar46 + 0x20c) * 0x20;
            puVar2 = (undefined4 *)(puVar37 + lVar35);
            *puVar2 = *puVar40;
            puVar2[1] = uVar32;
            puVar2[2] = uVar8;
            puVar2[3] = uVar27;
            puVar40 = (undefined4 *)(puStack_208 + uVar48 + 0x10);
            uVar32 = puVar40[1];
            uVar8 = puVar40[2];
            uVar27 = puVar40[3];
            puVar2 = (undefined4 *)(puVar37 + lVar35 + 0x10);
            *puVar2 = *puVar40;
            puVar2[1] = uVar32;
            puVar2[2] = uVar8;
            puVar2[3] = uVar27;
            *(int *)(lVar46 + 0x20c) = *(int *)(lVar46 + 0x20c) + 1;
            if (*(char *)(uVar43 + 0x30 + lVar34) == '\0') {
              pfVar1 = (float *)(uVar43 + 0x20 + lVar34);
              pfVar4 = (float *)(uVar43 + 0x10 + lVar34);
              auVar17._4_4_ = -(uint)(pfVar1[1] < pfVar4[1]);
              auVar17._0_4_ = -(uint)(*pfVar1 < *pfVar4);
              auVar17._8_4_ = -(uint)(pfVar1[2] < pfVar4[2]);
              auVar17._12_4_ = -(uint)(pfVar1[3] < pfVar4[3]);
              uVar31 = movmskps((int)puVar37,auVar17);
              puVar37 = (undefined1 *)(ulonglong)uVar31;
              if (uVar31 == 0xf) {
                iVar38 = param_1[0x156];
                if (param_1[0x157] == iVar38) {
                  param_1[0x156] = iVar38 * 2;
                  local_518 = (undefined8 *)&DAT_142f7aa00;
                  uVar51 = func_0x000142cadee0(iVar38 << 5,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
                  FUN_142efe2b0(uVar51,*(undefined8 *)(param_1 + 0x154),
                                (longlong)param_1[0x157] << 4);
                }
                puVar40 = (undefined4 *)(uVar43 + lVar34);
                uVar32 = puVar40[1];
                uVar8 = puVar40[2];
                uVar27 = puVar40[3];
                puVar37 = *(undefined1 **)(param_1 + 0x154);
                puVar2 = (undefined4 *)(puVar37 + (longlong)param_1[0x157] * 0x10);
                *puVar2 = *puVar40;
                puVar2[1] = uVar32;
                puVar2[2] = uVar8;
                puVar2[3] = uVar27;
                param_1[0x157] = param_1[0x157] + 1;
              }
            }
            iVar38 = (int)uStack_4e0;
          }
          uStack_4e0 = (ulonglong)(iVar38 + 1U);
          uVar43 = uVar43 + 0x40;
          uVar48 = uVar48 + 0x20;
          uVar44 = uStack_4e0;
        } while ((int)(iVar38 + 1U) < local_4f8[0x113]);
      }
      if (puStack_208 != auStack_408) {
        func_0x000142cadf00(puStack_208);
      }
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_e8 ^ (ulonglong)auStack_538);
}

