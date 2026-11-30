
void FUN_142cf38c0(int *param_1,longlong param_2)

{
  float *pfVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  undefined8 uVar5;
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  char cVar16;
  short sVar17;
  short sVar18;
  short sVar19;
  int iVar20;
  undefined8 uVar21;
  undefined8 uVar22;
  undefined8 uVar23;
  longlong lVar24;
  longlong lVar25;
  longlong lVar26;
  undefined4 *puVar27;
  longlong lVar28;
  longlong lVar29;
  undefined1 uVar30;
  int iVar31;
  bool bVar32;
  undefined8 uVar33;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dc_00;
  undefined1 auVar34 [16];
  undefined1 auVar35 [16];
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar40;
  float fVar41;
  short sStackX_1c;
  short sStackX_1e;
  longlong local_res20;
  short sStack_dc;
  short sStack_da;
  longlong local_d8;
  undefined4 uStack_a4;
  undefined4 uStack_a0;
  uint uStack_9c;
  undefined4 uStack_84;
  undefined4 uStack_80;
  undefined4 uStack_7c;
  
  lVar28 = (longlong)param_1[0xd];
  if (*param_1 == 1) {
    uVar33 = func_0x000142cb4770(*(undefined8 *)(param_1 + 4));
    func_0x000142cb38b0(*(undefined8 *)(param_1 + 4));
    if (0 < lVar28) {
      local_res20 = 0;
      do {
        uVar5 = *(undefined8 *)(*(longlong *)(param_1 + 10) + local_res20 * 8);
        uVar21 = func_0x000142cb9d60(uVar5);
        sStackX_1c = (short)((ulonglong)uVar5 >> 0x20);
        for (; (((short)((ulonglong)uVar21 >> 0x30) != -1 || ((int)uVar21 != -1)) ||
               ((short)((ulonglong)uVar21 >> 0x20) != 0));
            uVar21 = func_0x000142cba180(uVar5,uVar21)) {
          uVar22 = func_0x000142cc5730(uVar21);
          uVar23 = func_0x000142cc57e0(uVar21);
          sStackX_1e = (short)((ulonglong)uVar5 >> 0x30);
          if (((sStackX_1e == (short)((ulonglong)uVar22 >> 0x30)) && ((int)uVar5 == (int)uVar22)) &&
             (sStackX_1c == (short)((ulonglong)uVar22 >> 0x20))) {
            fVar39 = -1.0;
            fVar40 = -1.0;
            fVar41 = -1.0;
            uVar22 = uVar23;
          }
          else {
            fVar39 = 1.0;
            fVar40 = 1.0;
            fVar41 = 1.0;
          }
          iVar20 = func_0x000142cc5920(uVar21);
          iVar31 = 0;
          if (0 < iVar20) {
            do {
              lVar24 = func_0x000142cc5890(uVar21,iVar31);
              lVar29 = 1;
              lVar25 = (longlong)*(short *)(lVar24 + 0xf6);
              uVar2 = *(undefined4 *)(lVar24 + 0x18);
              fVar36 = fVar39 * *(float *)(lVar24 + 0xc0);
              fVar37 = fVar40 * *(float *)(lVar24 + 0xc4);
              fVar38 = fVar41 * *(float *)(lVar24 + 200);
              auVar35._4_4_ = uVar2;
              auVar35._0_4_ = uVar2;
              auVar35._8_4_ = uVar2;
              auVar35._12_4_ = uVar2;
              if (1 < lVar25) {
                if (4 < lVar25) {
                  lVar26 = (lVar25 - 5U >> 2) + 1;
                  lVar29 = lVar26 * 4 + 1;
                  puVar27 = (undefined4 *)(lVar24 + 0x78);
                  do {
                    uVar2 = puVar27[-0xc];
                    uVar3 = *puVar27;
                    auVar6._4_4_ = uVar2;
                    auVar6._0_4_ = uVar2;
                    auVar6._8_4_ = uVar2;
                    auVar6._12_4_ = uVar2;
                    auVar34 = minps(auVar35,auVar6);
                    uVar2 = puVar27[0xc];
                    auVar12._4_4_ = uVar3;
                    auVar12._0_4_ = uVar3;
                    auVar12._8_4_ = uVar3;
                    auVar12._12_4_ = uVar3;
                    auVar34 = minps(auVar34,auVar12);
                    uVar3 = puVar27[0x18];
                    auVar7._4_4_ = uVar2;
                    auVar7._0_4_ = uVar2;
                    auVar7._8_4_ = uVar2;
                    auVar7._12_4_ = uVar2;
                    auVar34 = minps(auVar34,auVar7);
                    auVar13._4_4_ = uVar3;
                    auVar13._0_4_ = uVar3;
                    auVar13._8_4_ = uVar3;
                    auVar13._12_4_ = uVar3;
                    auVar35 = minps(auVar34,auVar13);
                    lVar26 = lVar26 + -1;
                    puVar27 = puVar27 + 0x30;
                  } while (lVar26 != 0);
                  if (lVar25 <= lVar29) goto LAB_142cf3abb;
                }
                puVar27 = (undefined4 *)(lVar29 * 0x30 + 0x18 + lVar24);
                lVar25 = lVar25 - lVar29;
                do {
                  uVar2 = *puVar27;
                  puVar27 = puVar27 + 0xc;
                  auVar8._4_4_ = uVar2;
                  auVar8._0_4_ = uVar2;
                  auVar8._8_4_ = uVar2;
                  auVar8._12_4_ = uVar2;
                  auVar35 = minps(auVar35,auVar8);
                  lVar25 = lVar25 + -1;
                } while (lVar25 != 0);
              }
LAB_142cf3abb:
              iVar4 = *(int *)(param_2 + 0x208);
              uStack_9c = uStack_9c & 0xffff0000;
              if (*(int *)(param_2 + 0x20c) == iVar4) {
                *(int *)(param_2 + 0x208) = iVar4 * 2;
                uVar33 = func_0x000142cadee0(iVar4 << 6,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
                FUN_142efe2b0(uVar33,*(undefined8 *)(param_2 + 0x200),
                              (longlong)*(int *)(param_2 + 0x20c) << 5);
              }
              iVar31 = iVar31 + 1;
              lVar29 = *(longlong *)(param_2 + 0x200);
              uStack_a4 = (undefined4)uVar22;
              uStack_a0 = (undefined4)((ulonglong)uVar22 >> 0x20);
              lVar24 = (longlong)*(int *)(param_2 + 0x20c) * 0x20;
              pfVar1 = (float *)(lVar24 + lVar29);
              *pfVar1 = fVar36;
              pfVar1[1] = fVar37;
              pfVar1[2] = fVar38;
              pfVar1[3] = (fVar36 * (float)uVar33 + fVar37 * (float)((ulonglong)uVar33 >> 0x20) +
                          fVar38 * extraout_XMM0_Dc) - auVar35._0_4_;
              puVar27 = (undefined4 *)(lVar24 + 0x10 + lVar29);
              *puVar27 = 0;
              puVar27[1] = uStack_a4;
              puVar27[2] = uStack_a0;
              puVar27[3] = uStack_9c;
              *(int *)(param_2 + 0x20c) = *(int *)(param_2 + 0x20c) + 1;
            } while (iVar31 < iVar20);
          }
        }
        local_res20 = local_res20 + 1;
      } while (local_res20 < lVar28);
    }
  }
  else {
    uVar33 = func_0x000142cd4ff0(*(undefined8 *)(param_1 + 2));
    sVar17 = func_0x000142cd5170(*(undefined8 *)(param_1 + 2));
    sVar18 = func_0x000142cd5070(*(undefined8 *)(param_1 + 2));
    FUN_142cd4d90(*(undefined8 *)(param_1 + 2));
    if (0 < lVar28) {
      local_d8 = 0;
      do {
        uVar5 = *(undefined8 *)(*(longlong *)(param_1 + 10) + local_d8 * 8);
        uVar21 = func_0x000142cb9d60(uVar5);
        while ((((short)((ulonglong)uVar21 >> 0x30) != -1 || ((int)uVar21 != -1)) ||
               ((short)((ulonglong)uVar21 >> 0x20) != 0))) {
          uVar22 = func_0x000142cc5730(uVar21);
          uVar23 = func_0x000142cc57e0(uVar21);
          sStack_da = (short)((ulonglong)uVar5 >> 0x30);
          if (((sStack_da == (short)((ulonglong)uVar22 >> 0x30)) && ((int)uVar5 == (int)uVar22)) &&
             (sStack_dc = (short)((ulonglong)uVar5 >> 0x20),
             sStack_dc == (short)((ulonglong)uVar22 >> 0x20))) {
            fVar39 = -1.0;
            fVar40 = -1.0;
            fVar41 = -1.0;
            uVar22 = uVar23;
          }
          else {
            fVar39 = 1.0;
            fVar40 = 1.0;
            fVar41 = 1.0;
          }
          cVar16 = func_0x000142cba420(uVar22);
          bVar32 = false;
          uVar30 = 0;
          if (cVar16 == '\x02') {
            uVar30 = 1;
            if (sVar17 != -1) {
              uVar23 = func_0x000142cba360(uVar22);
              sVar19 = func_0x000142cd5170(uVar23);
              bVar32 = sVar19 == sVar17;
            }
            uVar23 = func_0x000142cba360(uVar22);
            sVar19 = func_0x000142cd5070(uVar23);
            if (sVar18 <= sVar19) goto LAB_142cf3d24;
            uVar21 = func_0x000142cba180(uVar5,uVar21);
          }
          else {
LAB_142cf3d24:
            iVar20 = func_0x000142cc5920(uVar21);
            iVar31 = 0;
            if (0 < iVar20) {
              do {
                lVar24 = func_0x000142cc5890(uVar21,iVar31);
                lVar29 = 1;
                lVar25 = (longlong)*(short *)(lVar24 + 0xf6);
                uVar2 = *(undefined4 *)(lVar24 + 0x18);
                fVar36 = fVar39 * *(float *)(lVar24 + 0xc0);
                fVar37 = fVar40 * *(float *)(lVar24 + 0xc4);
                fVar38 = fVar41 * *(float *)(lVar24 + 200);
                auVar34._4_4_ = uVar2;
                auVar34._0_4_ = uVar2;
                auVar34._8_4_ = uVar2;
                auVar34._12_4_ = uVar2;
                if (1 < lVar25) {
                  if (4 < lVar25) {
                    lVar26 = (lVar25 - 5U >> 2) + 1;
                    lVar29 = lVar26 * 4 + 1;
                    puVar27 = (undefined4 *)(lVar24 + 0x78);
                    do {
                      uVar2 = puVar27[-0xc];
                      uVar3 = *puVar27;
                      auVar9._4_4_ = uVar2;
                      auVar9._0_4_ = uVar2;
                      auVar9._8_4_ = uVar2;
                      auVar9._12_4_ = uVar2;
                      auVar34 = minps(auVar34,auVar9);
                      uVar2 = puVar27[0xc];
                      auVar14._4_4_ = uVar3;
                      auVar14._0_4_ = uVar3;
                      auVar14._8_4_ = uVar3;
                      auVar14._12_4_ = uVar3;
                      auVar34 = minps(auVar34,auVar14);
                      uVar3 = puVar27[0x18];
                      auVar10._4_4_ = uVar2;
                      auVar10._0_4_ = uVar2;
                      auVar10._8_4_ = uVar2;
                      auVar10._12_4_ = uVar2;
                      auVar34 = minps(auVar34,auVar10);
                      auVar15._4_4_ = uVar3;
                      auVar15._0_4_ = uVar3;
                      auVar15._8_4_ = uVar3;
                      auVar15._12_4_ = uVar3;
                      auVar34 = minps(auVar34,auVar15);
                      lVar26 = lVar26 + -1;
                      puVar27 = puVar27 + 0x30;
                    } while (lVar26 != 0);
                    if (lVar25 <= lVar29) goto LAB_142cf3e0b;
                  }
                  puVar27 = (undefined4 *)(lVar29 * 0x30 + 0x18 + lVar24);
                  lVar25 = lVar25 - lVar29;
                  do {
                    uVar2 = *puVar27;
                    puVar27 = puVar27 + 0xc;
                    auVar11._4_4_ = uVar2;
                    auVar11._0_4_ = uVar2;
                    auVar11._8_4_ = uVar2;
                    auVar11._12_4_ = uVar2;
                    auVar34 = minps(auVar34,auVar11);
                    lVar25 = lVar25 + -1;
                  } while (lVar25 != 0);
                }
LAB_142cf3e0b:
                iVar4 = *(int *)(param_2 + 0x208);
                uStack_7c._0_2_ = CONCAT11(uVar30,bVar32);
                if (*(int *)(param_2 + 0x20c) == iVar4) {
                  *(int *)(param_2 + 0x208) = iVar4 * 2;
                  uVar33 = func_0x000142cadee0(iVar4 << 6,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
                  FUN_142efe2b0(uVar33,*(undefined8 *)(param_2 + 0x200),
                                (longlong)*(int *)(param_2 + 0x20c) << 5);
                }
                iVar31 = iVar31 + 1;
                lVar29 = *(longlong *)(param_2 + 0x200);
                uStack_84 = (undefined4)uVar22;
                uStack_80 = (undefined4)((ulonglong)uVar22 >> 0x20);
                lVar24 = (longlong)*(int *)(param_2 + 0x20c) * 0x20;
                pfVar1 = (float *)(lVar24 + lVar29);
                *pfVar1 = fVar36;
                pfVar1[1] = fVar37;
                pfVar1[2] = fVar38;
                pfVar1[3] = (fVar36 * (float)uVar33 + fVar37 * (float)((ulonglong)uVar33 >> 0x20) +
                            fVar38 * extraout_XMM0_Dc_00) - auVar34._0_4_;
                puVar27 = (undefined4 *)(lVar24 + 0x10 + lVar29);
                *puVar27 = 0;
                puVar27[1] = uStack_84;
                puVar27[2] = uStack_80;
                puVar27[3] = uStack_7c;
                *(int *)(param_2 + 0x20c) = *(int *)(param_2 + 0x20c) + 1;
              } while (iVar31 < iVar20);
            }
            uVar21 = func_0x000142cba180(uVar5,uVar21);
          }
        }
        local_d8 = local_d8 + 1;
      } while (local_d8 < lVar28);
    }
  }
  return;
}

