// ===== sub_142cf3f80 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_142cf3f80(int *param_1,longlong param_2,float *param_3)

{
  float *pfVar1;
  undefined8 *puVar2;
  undefined4 *puVar3;
  undefined8 *puVar4;
  float *pfVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  undefined4 uVar9;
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
  undefined4 uVar25;
  uint uVar26;
  uint uVar27;
  float fVar28;
  float fVar29;
  float fVar30;
  undefined1 *puVar31;
  char cVar32;
  char cVar33;
  short sVar34;
  uint uVar35;
  undefined4 uVar36;
  undefined8 uVar37;
  undefined8 uVar38;
  undefined8 uVar39;
  longlong lVar40;
  undefined1 *puVar41;
  longlong lVar42;
  undefined4 *puVar43;
  longlong lVar44;
  char cVar45;
  ulonglong uVar46;
  ulonglong uVar47;
  uint uVar48;
  ulonglong uVar49;
  longlong lVar50;
  int *piVar51;
  ulonglong uVar52;
  int iVar53;
  bool bVar54;
  undefined4 extraout_XMM0_Da;
  float fVar55;
  float extraout_XMM0_Da_00;
  undefined8 uVar56;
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
  float fVar57;
  float fVar58;
  float fVar59;
  float fVar60;
  float fVar61;
  float fVar62;
  float fVar63;
  float fVar64;
  float fVar65;
  float fVar66;
  float fVar70;
  undefined1 auVar67 [16];
  undefined1 auVar68 [16];
  undefined1 auVar69 [16];
  float fVar71;
  float fVar72;
  float fVar73;
  float fVar74;
  float fVar76;
  undefined1 auVar75 [16];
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
    uVar56 = func_0x000142cb4140(*(undefined8 *)(param_1 + 4));
    *(undefined8 *)(param_2 + 0x640) = uVar56;
    *(undefined4 *)(param_2 + 0x648) = extraout_XMM0_Dc;
    *(undefined4 *)(param_2 + 0x64c) = extraout_XMM0_Dd;
    uVar56 = func_0x000142cb3d00(*(undefined8 *)(param_1 + 4));
    *(undefined8 *)(param_2 + 0x650) = uVar56;
    *(undefined4 *)(param_2 + 0x658) = extraout_XMM0_Dc_00;
    *(undefined4 *)(param_2 + 0x65c) = extraout_XMM0_Dd_00;
    if (local_f8 != local_1f8) {
      FUN_142cadf00();
    }
  }
  else {
    uVar56 = func_0x000142cd4ff0(*(undefined8 *)(param_1 + 2));
    uVar52 = (ulonglong)uVar56 >> 0x20;
    fVar60 = (float)uVar56;
    *(undefined8 *)(param_2 + 0x620) = uVar56;
    *(float *)(param_2 + 0x628) = extraout_XMM0_Dc_01;
    *(float *)(param_2 + 0x62c) = extraout_XMM0_Dd_01;
    *(undefined8 *)(param_2 + 0x660) = 0;
    uStack_4e0 = 0;
    fStack_460 = extraout_XMM0_Dc_01;
    fStack_45c = extraout_XMM0_Dd_01;
    uStack_468 = uVar56;
    uVar37 = func_0x000142cd50f0(*(undefined8 *)(param_1 + 2));
    *(undefined4 *)(param_2 + 0x630) = extraout_XMM0_Da;
    *(undefined4 *)(param_2 + 0x634) = extraout_XMM0_Db;
    *(undefined4 *)(param_2 + 0x638) = extraout_XMM0_Dc_02;
    *(undefined4 *)(param_2 + 0x63c) = extraout_XMM0_Dd_02;
    fVar59 = _UNK_142f84a0c;
    fVar58 = _UNK_142f84a08;
    fVar57 = _UNK_142f84a04;
    *(float *)(param_2 + 0x640) = _DAT_142f84a00;
    *(float *)(param_2 + 0x644) = fVar57;
    *(float *)(param_2 + 0x648) = fVar58;
    *(float *)(param_2 + 0x64c) = fVar59;
    fVar59 = _UNK_142f84a0c;
    fVar58 = _UNK_142f84a08;
    fVar57 = _UNK_142f84a04;
    *(float *)(param_2 + 0x650) = _DAT_142f84a00;
    *(float *)(param_2 + 0x654) = fVar57;
    *(float *)(param_2 + 0x658) = fVar58;
    *(float *)(param_2 + 0x65c) = fVar59;
    *(undefined4 *)(param_2 + 0x20c) = 0;
    if (*(int *)(param_2 + 0x208) < 0) {
      *(undefined4 *)(param_2 + 0x208) = 0;
      if (*(longlong *)(param_2 + 0x200) != param_2) {
        FUN_142cadf00();
      }
      local_518 = (undefined8 *)&DAT_142f7aa00;
      uVar37 = func_0x000142cadee0(*(int *)(param_2 + 0x208) << 5,0x10,&DAT_142f7aa00,0);
      *(undefined8 *)(param_2 + 0x200) = uVar37;
    }
    lVar50 = param_2 + 0x210;
    *(undefined4 *)(param_2 + 0x61c) = 0;
    local_488 = lVar50;
    if (*(int *)(param_2 + 0x618) < 0) {
      *(undefined4 *)(param_2 + 0x618) = 0;
      if (*(longlong *)(param_2 + 0x610) != lVar50) {
        FUN_142cadf00();
      }
      local_518 = (undefined8 *)&DAT_142f7aa00;
      uVar37 = func_0x000142cadee0(*(int *)(param_2 + 0x618) << 5,0x10,&DAT_142f7aa00,0);
      *(undefined8 *)(param_2 + 0x610) = uVar37;
    }
    fVar57 = param_3[4];
    fVar58 = param_3[5];
    fVar59 = param_3[6];
    fVar20 = param_3[7];
    auVar67._4_4_ = -(uint)((float)((uint)fVar58 & (uint)_UNK_143083294) == _UNK_143083294);
    auVar67._0_4_ = -(uint)((float)((uint)fVar57 & (uint)_DAT_143083290) == _DAT_143083290);
    auVar67._8_4_ = -(uint)((float)((uint)fVar59 & (uint)_UNK_143083298) == _UNK_143083298);
    auVar67._12_4_ = -(uint)((float)((uint)fVar20 & (uint)_UNK_14308329c) == _UNK_14308329c);
    uVar35 = movmskps((int)uVar37,auVar67);
    if ((uVar35 & 7) == 0) {
      fVar6 = param_3[10];
      fVar7 = param_3[8];
      fVar21 = *param_3;
      fVar22 = param_3[1];
      fVar23 = param_3[2];
      fVar24 = param_3[3];
      sStack_506 = func_0x000142cd5170(*(undefined8 *)(param_1 + 2));
      fVar8 = param_3[9];
      sStack_504 = func_0x000142cd5070(*(undefined8 *)(param_1 + 2));
      piVar51 = param_1 + 0x10;
      param_1[0x113] = 0;
      uVar37 = uStack_468;
      if (param_1[0x112] < 0) {
        param_1[0x112] = 0;
        if (*(int **)(param_1 + 0x110) != piVar51) {
          FUN_142cadf00();
        }
        local_518 = (undefined8 *)&DAT_142f7aa00;
        uVar37 = func_0x000142cadee0(param_1[0x112] << 6,0x10,&DAT_142f7aa00,0);
        *(undefined8 *)(param_1 + 0x110) = uVar37;
        uVar37 = uStack_468;
      }
      uVar27 = _UNK_142f817a8;
      uVar26 = _UNK_142f817a4;
      uVar35 = _DAT_142f817a0;
      puVar41 = auStack_408;
      lStack_4c0 = (longlong)param_1[0xd];
      iStack_500 = 0;
      uStack_200 = 0x10;
      fVar66 = extraout_XMM0_Dc_01;
      fVar70 = extraout_XMM0_Dd_01;
      fVar76 = extraout_XMM0_Dc_01;
      fVar62 = extraout_XMM0_Dd_01;
      puStack_208 = puVar41;
      uStack_468 = uVar56;
      if (0 < (int)param_3[0xb]) {
        fVar71 = fVar6 * fVar6;
        uStack_468 = uVar37;
        do {
          lVar40 = lStack_4c0;
          fVar70 = (float)((ulonglong)uVar56 >> 0x20);
          fVar66 = (float)uVar56;
          piVar51[0x103] = 0;
          if (piVar51[0x102] < 0) {
            piVar51[0x102] = 0;
            if (*(int **)(piVar51 + 0x100) != piVar51) {
              FUN_142cadf00();
            }
            local_518 = (undefined8 *)&DAT_142f7aa00;
            uVar56 = func_0x000142cadee0(piVar51[0x102] << 6,0x10,&DAT_142f7aa00,0);
            *(undefined8 *)(piVar51 + 0x100) = uVar56;
          }
          bVar54 = (int)uStack_200 < 0;
          uStack_200 = uStack_200 & 0xffffffff;
          if (bVar54) {
            uStack_200 = 0;
            uStack_200._0_4_ = 0;
            if (puStack_208 != auStack_408) {
              FUN_142cadf00(puStack_208);
            }
            local_518 = (undefined8 *)&DAT_142f7aa00;
            puStack_208 = (undefined1 *)
                          func_0x000142cadee0((int)uStack_200 << 5,0x10,&DAT_142f7aa00,0);
          }
          FUN_142cd4d90(*(undefined8 *)(param_1 + 2));
          uStack_4d8 = 0;
          if (0 < lVar40) {
            do {
              uVar56 = *(undefined8 *)(*(longlong *)(param_1 + 10) + uStack_4d8 * 8);
              uStack_498 = uVar56;
              cVar32 = func_0x000142cbb260(uVar56);
              uVar37 = func_0x000142cb9d60(uVar56);
              while (((iVar53 = 0, (short)((ulonglong)uVar37 >> 0x30) != -1 || ((int)uVar37 != -1))
                     || ((short)((ulonglong)uVar37 >> 0x20) != 0))) {
                uVar38 = func_0x000142cc5730(uVar37);
                uVar39 = func_0x000142cc57e0(uVar37);
                fVar62 = _DAT_14306ad20;
                fVar63 = _UNK_14306ad24;
                fVar64 = _UNK_14306ad28;
                if (((uStack_498._6_2_ == (short)((ulonglong)uVar38 >> 0x30)) &&
                    ((int)uVar56 == (int)uVar38)) &&
                   (uStack_498._4_2_ == (short)((ulonglong)uVar38 >> 0x20))) {
                  uVar38 = uVar39;
                  fVar62 = (float)(uVar35 ^ (uint)_DAT_14306ad20);
                  fVar63 = (float)(uVar26 ^ (uint)_UNK_14306ad24);
                  fVar64 = (float)(uVar27 ^ (uint)_UNK_14306ad28);
                }
                cVar33 = func_0x000142cba420(uVar38);
                cVar45 = false;
                bStack_508 = false;
                uStack_507 = 0;
                if (cVar33 == '\x02') {
                  uStack_507 = 1;
                  if (sStack_506 != -1) {
                    uVar39 = func_0x000142cba360(uVar38);
                    sVar34 = func_0x000142cd5170(uVar39);
                    bStack_508 = sVar34 == sStack_506;
                  }
                  cVar45 = bStack_508;
                  uVar39 = func_0x000142cba360(uVar38);
                  sVar34 = func_0x000142cd5070(uVar39);
                  if (sStack_504 <= sVar34) goto LAB_142cf44e8;
                  uVar37 = func_0x000142cba180(uVar56,uVar37);
                }
                else {
LAB_142cf44e8:
                  iStack_4f0 = func_0x000142cc5920(uVar37);
                  if (0 < iStack_4f0) {
                    do {
                      lVar40 = func_0x000142cc5890(uVar37,iVar53);
                      fVar30 = _UNK_142f84a0c;
                      fVar29 = _UNK_142f84a08;
                      fVar28 = _UNK_142f84a04;
                      fVar65 = _DAT_142f84a00;
                      lVar50 = 1;
                      lVar44 = (longlong)*(short *)(lVar40 + 0xf6);
                      uVar36 = *(undefined4 *)(lVar40 + 0x18);
                      fVar72 = *(float *)(lVar40 + 0xc0) * fVar62;
                      fVar73 = *(float *)(lVar40 + 0xc4) * fVar63;
                      fVar74 = *(float *)(lVar40 + 200) * fVar64;
                      auVar68._4_4_ = uVar36;
                      auVar68._0_4_ = uVar36;
                      auVar68._8_4_ = uVar36;
                      auVar68._12_4_ = uVar36;
                      if (1 < lVar44) {
                        if (4 < lVar44) {
                          lVar42 = (lVar44 - 5U >> 2) + 1;
                          lVar50 = lVar42 * 4 + 1;
                          puVar43 = (undefined4 *)(lVar40 + 0x78);
                          do {
                            uVar36 = puVar43[-0xc];
                            uVar9 = *puVar43;
                            auVar11._4_4_ = uVar36;
                            auVar11._0_4_ = uVar36;
                            auVar11._8_4_ = uVar36;
                            auVar11._12_4_ = uVar36;
                            auVar67 = minps(auVar68,auVar11);
                            uVar36 = puVar43[0xc];
                            auVar18._4_4_ = uVar9;
                            auVar18._0_4_ = uVar9;
                            auVar18._8_4_ = uVar9;
                            auVar18._12_4_ = uVar9;
                            auVar67 = minps(auVar67,auVar18);
                            uVar9 = puVar43[0x18];
                            auVar12._4_4_ = uVar36;
                            auVar12._0_4_ = uVar36;
                            auVar12._8_4_ = uVar36;
                            auVar12._12_4_ = uVar36;
                            auVar67 = minps(auVar67,auVar12);
                            auVar19._4_4_ = uVar9;
                            auVar19._0_4_ = uVar9;
                            auVar19._8_4_ = uVar9;
                            auVar19._12_4_ = uVar9;
                            auVar68 = minps(auVar67,auVar19);
                            lVar42 = lVar42 + -1;
                            puVar43 = puVar43 + 0x30;
                          } while (lVar42 != 0);
                          if (lVar44 <= lVar50) goto LAB_142cf45cb;
                        }
                        puVar43 = (undefined4 *)(lVar50 * 0x30 + 0x18 + lVar40);
                        lVar44 = lVar44 - lVar50;
                        do {
                          uVar36 = *puVar43;
                          puVar43 = puVar43 + 0xc;
                          auVar13._4_4_ = uVar36;
                          auVar13._0_4_ = uVar36;
                          auVar13._8_4_ = uVar36;
                          auVar13._12_4_ = uVar36;
                          auVar68 = minps(auVar68,auVar13);
                          lVar44 = lVar44 + -1;
                        } while (lVar44 != 0);
                      }
LAB_142cf45cb:
                      fVar61 = (fVar72 * fVar66 + fVar73 * fVar70 + fVar74 * fVar76) - auVar68._0_4_
                      ;
                      if ((cVar45 == '\0') && (cVar32 != '\0')) {
                        uStack_418 = 0;
LAB_142cf4631:
                        uVar39 = uVar38;
LAB_142cf4634:
                        fVar55 = (float)func_0x000142cb99c0(uVar39);
                      }
                      else {
                        uStack_418 = 1;
                        fVar55 = fVar8;
                        if (cVar45 == '\0') {
                          uVar39 = uVar56;
                          if (cVar32 != '\0') goto LAB_142cf4631;
                          goto LAB_142cf4634;
                        }
                      }
                      iVar10 = piVar51[0x102];
                      if (piVar51[0x103] == iVar10) {
                        piVar51[0x102] = iVar10 * 2;
                        local_518 = (undefined8 *)&DAT_142f7aa00;
                        uVar39 = func_0x000142cadee0(iVar10 << 7,0x10,&DAT_142f7aa00,0);
                        FUN_142efe2b0(uVar39,*(undefined8 *)(piVar51 + 0x100),
                                      (longlong)piVar51[0x103] << 6);
                        if (*(int **)(piVar51 + 0x100) != piVar51) {
                          FUN_142cadf00();
                        }
                        *(undefined8 *)(piVar51 + 0x100) = uVar39;
                        cVar45 = bStack_508;
                      }
                      lVar50 = *(longlong *)(piVar51 + 0x100);
                      lVar40 = (longlong)piVar51[0x103] * 0x40;
                      pfVar1 = (float *)(lVar40 + lVar50);
                      *pfVar1 = fVar72;
                      pfVar1[1] = fVar73;
                      pfVar1[2] = fVar74;
                      pfVar1[3] = fVar61;
                      pfVar1 = (float *)(lVar40 + 0x10 + lVar50);
                      *pfVar1 = fVar55;
                      pfVar1[1] = fVar55;
                      pfVar1[2] = fVar55;
                      pfVar1[3] = fVar55;
                      pfVar1 = (float *)(lVar40 + 0x20 + lVar50);
                      *pfVar1 = fVar65;
                      pfVar1[1] = fVar28;
                      pfVar1[2] = fVar29;
                      pfVar1[3] = fVar30;
                      puVar4 = (undefined8 *)(lVar40 + 0x30 + lVar50);
                      *puVar4 = CONCAT71(uStack_417,uStack_418);
                      puVar4[1] = uStack_410;
                      piVar51[0x103] = piVar51[0x103] + 1;
                      uStack_4a8 = 0;
                      uStack_4a4 = (undefined4)uVar38;
                      uStack_4a0 = (undefined4)((ulonglong)uVar38 >> 0x20);
                      if ((cVar45 != '\0') || (uStack_49c = 0, cVar32 == '\0')) {
                        uStack_49c = 1;
                      }
                      iVar10 = (int)uStack_200;
                      uStack_49b = uStack_507;
                      fStack_4b8 = fVar72;
                      fStack_4b4 = fVar73;
                      fStack_4b0 = fVar74;
                      fStack_4ac = fVar61;
                      if (uStack_200._4_4_ == (int)uStack_200) {
                        uStack_200 = CONCAT44(uStack_200._4_4_,(int)uStack_200 * 2);
                        local_518 = (undefined8 *)&DAT_142f7aa00;
                        puVar41 = (undefined1 *)
                                  func_0x000142cadee0(iVar10 << 6,0x10,&DAT_142f7aa00,0);
                        FUN_142efe2b0(puVar41,puStack_208,(longlong)uStack_200._4_4_ << 5);
                        if (puStack_208 != auStack_408) {
                          FUN_142cadf00();
                        }
                        puStack_208 = puVar41;
                      }
                      iVar53 = iVar53 + 1;
                      pfVar1 = (float *)(puStack_208 + (longlong)uStack_200._4_4_ * 0x20);
                      *pfVar1 = fStack_4b8;
                      pfVar1[1] = fStack_4b4;
                      pfVar1[2] = fStack_4b0;
                      pfVar1[3] = fStack_4ac;
                      *(ulonglong *)(puStack_208 + (longlong)uStack_200._4_4_ * 0x20 + 0x10) =
                           CONCAT44(uStack_4a4,uStack_4a8);
                      *(ulonglong *)
                       ((longlong)(puStack_208 + (longlong)uStack_200._4_4_ * 0x20 + 0x10) + 8) =
                           CONCAT26(uStack_49a,CONCAT15(uStack_49b,CONCAT14(uStack_49c,uStack_4a0)))
                      ;
                      uStack_200 = CONCAT44(uStack_200._4_4_ + 1,(int)uStack_200);
                      cVar45 = bStack_508;
                    } while (iVar53 < iStack_4f0);
                  }
                  uVar37 = func_0x000142cba180(uVar56,uVar37);
                }
              }
              uStack_4d8 = uStack_4d8 + 1;
              param_2 = local_4e8;
              lVar50 = local_488;
              param_1 = local_4f8;
            } while (uStack_4d8 < lStack_4c0);
          }
          uVar46 = 0;
          local_518 = &uStack_4d8;
          uStack_4d8 = CONCAT44(fVar6,fVar6);
          uStack_498 = CONCAT44(fVar7 * fVar58 + (float)uVar52 + fVar22,
                                fVar7 * fVar57 + fVar60 + fVar21);
          fStack_4d0 = fVar6;
          fStack_4cc = fVar6;
          fStack_490 = fVar7 * fVar59 + extraout_XMM0_Dc_01 + fVar23;
          fStack_48c = fVar7 * fVar20 + extraout_XMM0_Dd_01 + fVar24;
          FUN_142cf5020(param_1,auStack_478,&iStack_4ec);
          *(int *)(param_2 + 0x660) = *(int *)(param_2 + 0x660) + iStack_4ec;
          if ((*(char *)(local_4c8 + 0xc) != '\0') &&
             (uVar47 = uVar46, uVar49 = uVar46, fVar62 = _DAT_142f84a00, fVar63 = _UNK_142f84a04,
             fVar64 = _UNK_142f84a08, fVar65 = _UNK_142f84a0c, 0 < param_1[0x113])) {
            do {
              puVar41 = puStack_208;
              pfVar1 = (float *)(uVar47 + 0x20 + *(longlong *)(param_1 + 0x110));
              auVar14._4_4_ = -(uint)(fVar63 < pfVar1[1]);
              auVar14._0_4_ = -(uint)(fVar62 < *pfVar1);
              auVar14._8_4_ = -(uint)(fVar64 < pfVar1[2]);
              auVar14._12_4_ = -(uint)(fVar65 < pfVar1[3]);
              iVar53 = movmskps((int)*(longlong *)(param_1 + 0x110),auVar14);
              if (iVar53 == 0xf) {
                *(float *)(puStack_208 + uVar46 + 0x10) = *pfVar1;
                iVar53 = *(int *)(lVar50 + 0x408);
                if (*(int *)(lVar50 + 0x40c) == iVar53) {
                  local_518 = (undefined8 *)&DAT_142f7aa00;
                  *(int *)(lVar50 + 0x408) = iVar53 * 2;
                  uVar56 = func_0x000142cadee0(iVar53 << 6,0x10,&DAT_142f7aa00,0);
                  FUN_142efe2b0(uVar56,*(undefined8 *)(lVar50 + 0x400),
                                (longlong)*(int *)(lVar50 + 0x40c) << 5);
                  if (*(longlong *)(lVar50 + 0x400) != lVar50) {
                    FUN_142cadf00();
                  }
                  *(undefined8 *)(lVar50 + 0x400) = uVar56;
                }
                puVar4 = (undefined8 *)(puVar41 + uVar46);
                uVar56 = puVar4[1];
                lVar40 = *(longlong *)(lVar50 + 0x400);
                lVar44 = (longlong)*(int *)(lVar50 + 0x40c) * 0x20;
                puVar2 = (undefined8 *)(lVar44 + lVar40);
                *puVar2 = *puVar4;
                puVar2[1] = uVar56;
                puVar4 = (undefined8 *)(puVar41 + uVar46 + 0x10);
                uVar56 = puVar4[1];
                puVar2 = (undefined8 *)(lVar44 + 0x10 + lVar40);
                *puVar2 = *puVar4;
                puVar2[1] = uVar56;
                *(int *)(lVar50 + 0x40c) = *(int *)(lVar50 + 0x40c) + 1;
                param_1 = local_4f8;
                fVar62 = _DAT_142f84a00;
                fVar63 = _UNK_142f84a04;
                fVar64 = _UNK_142f84a08;
                fVar65 = _UNK_142f84a0c;
              }
              uVar48 = (int)uVar49 + 1;
              uVar46 = uVar46 + 0x20;
              uVar47 = uVar47 + 0x40;
              uVar49 = (ulonglong)uVar48;
            } while ((int)uVar48 < param_1[0x113]);
            piVar51 = param_1 + 0x10;
            param_2 = local_4e8;
          }
          param_3 = local_4c8;
          fStack_4d0 = (float)uStack_470;
          fStack_4cc = (float)uStack_46c;
          uVar36 = FUN_142cd5270(*(undefined8 *)(param_1 + 2),&uStack_4d8);
          uVar56 = CONCAT44(extraout_XMM0_Db_00,extraout_XMM0_Da_00);
          fVar66 = extraout_XMM0_Da_00 - fVar66;
          fVar70 = extraout_XMM0_Db_00 - fVar70;
          fVar66 = fVar66 * fVar66 + fVar70 * fVar70 +
                   (extraout_XMM0_Dc_03 - fVar76) * (extraout_XMM0_Dc_03 - fVar76);
          auVar69._4_4_ = -(uint)(fVar66 < fVar71);
          auVar69._0_4_ = -(uint)(fVar66 < fVar71);
          auVar69._8_4_ = -(uint)(fVar66 < fVar71);
          auVar69._12_4_ = -(uint)(fVar66 < fVar71);
          uVar48 = movmskps(uVar36,auVar69);
          puVar41 = (undefined1 *)(ulonglong)uVar48;
          fVar66 = fStack_460;
          fVar70 = fStack_45c;
          fVar76 = extraout_XMM0_Dc_03;
          fVar62 = extraout_XMM0_Dd_03;
          uVar37 = uStack_468;
        } while ((uVar48 != 0xf) && (iStack_500 = iStack_500 + 1, iStack_500 < (int)param_3[0xb]));
      }
      lVar50 = local_4e8;
      uVar52 = (ulonglong)uStack_468 >> 0x20;
      fVar57 = (float)uStack_468;
      uVar46 = 0;
      iVar53 = iStack_500;
      if (iStack_500 < _DAT_1442a1eac) {
        iVar53 = _DAT_1442a1eac;
      }
      _DAT_1442a1eac = iVar53;
      *(int *)(local_4e8 + 0x664) = iStack_500;
      *(undefined8 *)(local_4e8 + 0x620) = uVar56;
      *(float *)(local_4e8 + 0x628) = fVar76;
      *(float *)(local_4e8 + 0x62c) = fVar62;
      *(undefined4 *)(local_4e8 + 0x20c) = 0;
      if (*(int *)(local_4e8 + 0x208) < 0) {
        *(undefined4 *)(local_4e8 + 0x208) = 0;
        uStack_468 = uVar37;
        if (*(longlong *)(local_4e8 + 0x200) != local_4e8) {
          FUN_142cadf00();
        }
        local_518 = (undefined8 *)&DAT_142f7aa00;
        puVar41 = (undefined1 *)
                  func_0x000142cadee0(*(int *)(lVar50 + 0x208) << 5,0x10,&DAT_142f7aa00,0);
        *(undefined1 **)(lVar50 + 0x200) = puVar41;
        uVar37 = uStack_468;
      }
      fVar58 = param_3[8];
      auVar75._0_4_ = (float)uVar56 - fVar57;
      auVar75._4_4_ = (float)((ulonglong)uVar56 >> 0x20) - (float)uVar52;
      auVar75._8_4_ = fVar76 - fVar66;
      auVar75._12_4_ = fVar62 - fVar70;
      auVar15._4_4_ = fVar58;
      auVar15._0_4_ = fVar58;
      auVar15._8_4_ = fVar58;
      auVar15._12_4_ = fVar58;
      auVar67 = divps(auVar75,auVar15);
      *(undefined1 (*) [16])(lVar50 + 0x640) = auVar67;
      param_1[0x157] = 0;
      uStack_468 = uVar37;
      if (param_1[0x156] < 0) {
        param_1[0x156] = 0;
        if (*(int **)(param_1 + 0x154) != param_1 + 0x114) {
          FUN_142cadf00();
        }
        local_518 = (undefined8 *)&DAT_142f7aa00;
        puVar41 = (undefined1 *)func_0x000142cadee0(param_1[0x156] << 4,0x10,&DAT_142f7aa00,0);
        *(undefined1 **)(param_1 + 0x154) = puVar41;
      }
      piVar51 = local_4f8;
      uVar52 = uVar46;
      uVar47 = uVar46;
      fVar57 = _DAT_142f84a00;
      fVar58 = _UNK_142f84a04;
      fVar59 = _UNK_142f84a08;
      fVar60 = _UNK_142f84a0c;
      if (0 < param_1[0x113]) {
        do {
          puVar31 = puStack_208;
          iVar53 = (int)uVar47;
          lVar40 = *(longlong *)(piVar51 + 0x110);
          pfVar1 = (float *)(uVar46 + 0x20 + lVar40);
          auVar16._4_4_ = -(uint)(fVar58 < pfVar1[1]);
          auVar16._0_4_ = -(uint)(fVar57 < *pfVar1);
          auVar16._8_4_ = -(uint)(fVar59 < pfVar1[2]);
          auVar16._12_4_ = -(uint)(fVar60 < pfVar1[3]);
          uVar35 = movmskps((int)puVar41,auVar16);
          puVar41 = (undefined1 *)(ulonglong)uVar35;
          if (uVar35 == 0xf) {
            *(float *)(puStack_208 + uVar52 + 0x10) = *pfVar1;
            iVar53 = *(int *)(lVar50 + 0x208);
            if (*(int *)(lVar50 + 0x20c) == iVar53) {
              *(int *)(lVar50 + 0x208) = iVar53 * 2;
              local_518 = (undefined8 *)&DAT_142f7aa00;
              uVar56 = func_0x000142cadee0(iVar53 << 6,0x10,&DAT_142f7aa00,0);
              FUN_142efe2b0(uVar56,*(undefined8 *)(lVar50 + 0x200),
                            (longlong)*(int *)(lVar50 + 0x20c) << 5);
              if (*(longlong *)(lVar50 + 0x200) != lVar50) {
                FUN_142cadf00();
              }
              *(undefined8 *)(lVar50 + 0x200) = uVar56;
              piVar51 = local_4f8;
            }
            puVar43 = (undefined4 *)(puVar31 + uVar52);
            uVar36 = puVar43[1];
            uVar9 = puVar43[2];
            uVar25 = puVar43[3];
            puVar41 = *(undefined1 **)(lVar50 + 0x200);
            lVar44 = (longlong)*(int *)(lVar50 + 0x20c) * 0x20;
            puVar3 = (undefined4 *)(puVar41 + lVar44);
            *puVar3 = *puVar43;
            puVar3[1] = uVar36;
            puVar3[2] = uVar9;
            puVar3[3] = uVar25;
            puVar43 = (undefined4 *)(puVar31 + uVar52 + 0x10);
            uVar36 = puVar43[1];
            uVar9 = puVar43[2];
            uVar25 = puVar43[3];
            puVar3 = (undefined4 *)(puVar41 + lVar44 + 0x10);
            *puVar3 = *puVar43;
            puVar3[1] = uVar36;
            puVar3[2] = uVar9;
            puVar3[3] = uVar25;
            *(int *)(lVar50 + 0x20c) = *(int *)(lVar50 + 0x20c) + 1;
            if (*(char *)(uVar46 + 0x30 + lVar40) == '\0') {
              pfVar1 = (float *)(uVar46 + 0x20 + lVar40);
              pfVar5 = (float *)(uVar46 + 0x10 + lVar40);
              auVar17._4_4_ = -(uint)(pfVar1[1] < pfVar5[1]);
              auVar17._0_4_ = -(uint)(*pfVar1 < *pfVar5);
              auVar17._8_4_ = -(uint)(pfVar1[2] < pfVar5[2]);
              auVar17._12_4_ = -(uint)(pfVar1[3] < pfVar5[3]);
              uVar35 = movmskps((int)puVar41,auVar17);
              puVar41 = (undefined1 *)(ulonglong)uVar35;
              if (uVar35 == 0xf) {
                iVar53 = param_1[0x156];
                if (param_1[0x157] == iVar53) {
                  param_1[0x156] = iVar53 * 2;
                  local_518 = (undefined8 *)&DAT_142f7aa00;
                  uVar56 = func_0x000142cadee0(iVar53 << 5,0x10,&DAT_142f7aa00,0);
                  FUN_142efe2b0(uVar56,*(undefined8 *)(param_1 + 0x154),
                                (longlong)param_1[0x157] << 4);
                  if (*(int **)(param_1 + 0x154) != param_1 + 0x114) {
                    FUN_142cadf00();
                  }
                  *(undefined8 *)(param_1 + 0x154) = uVar56;
                }
                puVar43 = (undefined4 *)(uVar46 + lVar40);
                uVar36 = puVar43[1];
                uVar9 = puVar43[2];
                uVar25 = puVar43[3];
                puVar41 = *(undefined1 **)(param_1 + 0x154);
                puVar3 = (undefined4 *)(puVar41 + (longlong)param_1[0x157] * 0x10);
                *puVar3 = *puVar43;
                puVar3[1] = uVar36;
                puVar3[2] = uVar9;
                puVar3[3] = uVar25;
                param_1[0x157] = param_1[0x157] + 1;
              }
            }
            iVar53 = (int)uStack_4e0;
            fVar57 = _DAT_142f84a00;
            fVar58 = _UNK_142f84a04;
            fVar59 = _UNK_142f84a08;
            fVar60 = _UNK_142f84a0c;
          }
          uStack_4e0 = (ulonglong)(iVar53 + 1U);
          uVar46 = uVar46 + 0x40;
          uVar52 = uVar52 + 0x20;
          uVar47 = uStack_4e0;
        } while ((int)(iVar53 + 1U) < piVar51[0x113]);
      }
      if (puStack_208 != auStack_408) {
        FUN_142cadf00(puStack_208);
      }
    }
  }
  FUN_1426c3d40(local_e8 ^ (ulonglong)auStack_538);
  return;
}


