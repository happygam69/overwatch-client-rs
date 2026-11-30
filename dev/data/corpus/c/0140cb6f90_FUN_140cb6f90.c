
// WARNING: Instruction at (ram,0x000140cb70f4) overlaps instruction at (ram,0x000140cb70f2)
// 
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

float FUN_140cb6f90(longlong param_1,float *param_2,float *param_3)

{
  uint uVar1;
  code *pcVar2;
  longlong lVar3;
  int *piVar4;
  byte *pbVar5;
  undefined8 *puVar6;
  ulonglong uVar7;
  int **ppiVar8;
  float *pfVar9;
  ulonglong uVar10;
  int *piVar11;
  longlong *plVar12;
  undefined8 *puVar13;
  undefined1 *puVar14;
  undefined1 *puVar15;
  uint uVar16;
  int iVar17;
  ulonglong uVar18;
  ulonglong uVar19;
  bool bVar20;
  undefined1 uVar21;
  char cVar22;
  char cVar23;
  undefined2 in_FPUControlWord;
  float10 in_ST0;
  float fVar24;
  float fVar25;
  float fVar27;
  float fVar28;
  undefined1 auVar26 [16];
  float fVar29;
  undefined1 auVar30 [16];
  float fVar31;
  float fVar32;
  float fVar33;
  undefined4 unaff_XMM7_Da;
  undefined4 unaff_XMM7_Db;
  undefined4 unaff_XMM7_Dc;
  undefined4 unaff_XMM7_Dd;
  undefined4 unaff_XMM8_Da;
  undefined4 unaff_XMM8_Db;
  undefined4 unaff_XMM8_Dc;
  undefined4 unaff_XMM8_Dd;
  undefined4 unaff_XMM9_Da;
  undefined4 unaff_XMM9_Db;
  undefined4 unaff_XMM9_Dc;
  undefined4 unaff_XMM9_Dd;
  uint local_res8 [2];
  byte local_res20 [8];
  undefined8 uStack_c0;
  undefined1 auStack_b8 [32];
  int *local_98;
  ulonglong local_90;
  ulonglong local_88 [12];
  
  puVar13 = (undefined8 *)auStack_b8;
  puVar14 = auStack_b8;
  puVar15 = auStack_b8;
  uVar10 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar10 = (uVar10 >> 0x22 | uVar10 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar19 = uVar10 >> 0x2b;
  piVar11 = (int *)(uVar19 | uVar10 << 0x15);
  uStack_c0 = 0x140cb6ff0;
  func_0x000140c7df60(&local_90,local_88,local_res20,local_res8);
  local_88[0] = *(ulonglong *)(piVar11 + (ulonglong)local_res8[0] * 2 + 0x44) & local_88[0];
  uVar18 = (*(ulonglong *)(piVar11 + (ulonglong)local_res8[0] * 2 + 0x44) & local_90) >>
           (local_res20[0] & 0x3f);
  iVar17 = (int)uVar18;
  local_88[0] = local_88[0] - (local_88[0] >> 1 & 0x5555555555555555);
  uVar10 = (local_88[0] >> 2 & 0x3333333333333333) + (local_88[0] & 0x3333333333333333);
  uVar10 = *(ulonglong *)
            (*(longlong *)(piVar11 + 0x20) +
            ((((uVar10 >> 4) + uVar10 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + (longlong)piVar11)) * 8);
  ppiVar8 = &local_98;
  cVar23 = '\0';
  local_98 = (int *)(((uVar10 >> 0x38 | uVar10 << 8) + 0x4d79452d486f9431 ^
                      *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) +
                     0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3);
  cVar22 = (longlong)local_98 < 0;
  uVar21 = local_98 == (int *)0x0;
  bVar20 = (POPCOUNT((ulonglong)local_98 & 0xff) & 1U) == 0;
  uStack_c0 = 0x140cb70d9;
  piVar4 = (int *)func_0x000140543440();
  if (cVar23 == cVar22) {
    if (cVar23 != cVar22) {
      *(char *)piVar4 = (char)*piVar4 + (char)piVar4;
      goto code_r0x000140cb70e6;
    }
    if (cVar23 == cVar22) {
      if (cVar23 == cVar22) goto LAB_140cb711b;
      *(undefined2 *)(param_1 + -0x14) = in_FPUControlWord;
      goto code_r0x000140cb7108;
    }
    if (!bVar20) goto code_r0x000140cb7106;
  }
  else {
    if (cVar23 != cVar22) {
      if (cVar23 != cVar22) {
LAB_140cb711b:
        iVar17 = -iVar17;
        piVar4 = local_98;
        piVar11 = local_98;
        goto code_r0x000140cb712d;
      }
      *piVar4 = *piVar4 + (int)piVar4;
    }
code_r0x000140cb70e6:
    puVar13 = &uStack_c0;
    uStack_c0 = 0xffffffffffffff80;
    func_0x000140cb996a();
    piVar4 = (int *)func_0x000140cc9c6e();
    ppiVar8 = (int **)CONCAT71((int7)((ulonglong)ppiVar8 >> 8),0x87);
    piVar11 = (int *)CONCAT71((int7)((ulonglong)piVar11 >> 8),-(char)uVar19);
    while( true ) {
      piVar11 = (int *)CONCAT62((int6)((ulonglong)piVar11 >> 0x10),
                                CONCAT11((char)((ulonglong)piVar11 >> 8) + -0x6d,(char)piVar11));
      cVar23 = SCARRY4((int)uVar18,-0x26e98270);
      uVar16 = (int)uVar18 + 0xd9167d90;
      uVar18 = (ulonglong)uVar16;
      cVar22 = (int)uVar16 < 0;
      uVar21 = uVar16 == 0;
code_r0x000140cb7106:
      iVar17 = (int)uVar18;
      puVar14 = (undefined1 *)puVar13;
      if (!(bool)uVar21 && cVar23 == cVar22) break;
      uRamdbf62fc18058c1c6 = SUB84(piVar4,0);
    }
code_r0x000140cb7108:
    rdtsc();
    *(undefined8 *)(puVar14 + -8) = 5;
    piVar4 = (int *)0xef7bed7d;
  }
  puVar15 = (undefined1 *)(ulonglong)(uint)(*(int *)((longlong)ppiVar8 + -0x74b72c15) * -0x8dfdbbc);
  *(short *)((longlong)piVar4 + -0x75) = (short)in_ST0;
  *(int *)(puVar15 + 0x80) = *(int *)(puVar15 + 0x80) - (int)param_1;
code_r0x000140cb712d:
  *(undefined4 *)(puVar15 + 0x70) = unaff_XMM7_Da;
  *(undefined4 *)(puVar15 + 0x74) = unaff_XMM7_Db;
  *(undefined4 *)(puVar15 + 0x78) = unaff_XMM7_Dc;
  *(undefined4 *)(puVar15 + 0x7c) = unaff_XMM7_Dd;
  *(undefined4 *)(puVar15 + 0x60) = unaff_XMM8_Da;
  *(undefined4 *)(puVar15 + 100) = unaff_XMM8_Db;
  *(undefined4 *)(puVar15 + 0x68) = unaff_XMM8_Dc;
  *(undefined4 *)(puVar15 + 0x6c) = unaff_XMM8_Dd;
  *(undefined4 *)(puVar15 + 0x50) = unaff_XMM9_Da;
  *(undefined4 *)(puVar15 + 0x54) = unaff_XMM9_Db;
  *(undefined4 *)(puVar15 + 0x58) = unaff_XMM9_Dc;
  *(undefined4 *)(puVar15 + 0x5c) = unaff_XMM9_Dd;
  plVar12 = (longlong *)(((longlong)piVar11 << 0x2b | (ulonglong)piVar4 >> 0x15) & (longlong)iVar17)
  ;
  if (plVar12 != (longlong *)0x0) {
    *(undefined8 *)(puVar15 + -8) = 0x140cb715d;
    cVar22 = FUN_140c7d3c0(plVar12);
    if (cVar22 == '\0') {
      pcVar2 = *(code **)(*plVar12 + 0x50);
      *(undefined8 *)(puVar15 + -8) = 0x140cb7170;
      fVar24 = (float)(*pcVar2)(plVar12,0);
      *(undefined8 *)(puVar15 + -8) = 0x140cb7181;
      FUN_140ca72d0(param_1,puVar15 + 0x40);
      if (1.17549435e-36 <=
          *(float *)(puVar15 + 0x40) * *(float *)(puVar15 + 0x40) +
          *(float *)(puVar15 + 0x44) * *(float *)(puVar15 + 0x44) +
          *(float *)(puVar15 + 0x48) * *(float *)(puVar15 + 0x48)) {
        fVar31 = *(float *)(puVar15 + 0x40);
        fVar32 = *(float *)(puVar15 + 0x44);
        fVar33 = *(float *)(puVar15 + 0x48);
        fVar25 = fVar31 * fVar31;
        fVar27 = fVar32 * fVar32;
        auVar26._8_4_ = fVar33 * fVar33;
        auVar26._4_4_ = auVar26._8_4_;
        auVar26._0_4_ = auVar26._8_4_;
        auVar26._12_4_ = auVar26._8_4_;
        auVar30._0_4_ = fVar27 + fVar25 + auVar26._8_4_;
        auVar30._4_4_ = fVar27 + fVar25 + auVar26._8_4_;
        auVar30._8_4_ = fVar27 + fVar25 + auVar26._8_4_;
        auVar30._12_4_ = fVar27 + fVar25 + auVar26._8_4_;
        auVar26 = rsqrtps(auVar26,auVar30);
        fVar25 = auVar26._0_4_;
        fVar27 = auVar26._4_4_;
        fVar28 = auVar26._8_4_;
        fVar29 = auVar26._12_4_;
        fVar31 = (3.0 - fVar25 * fVar25 * auVar30._0_4_) * fVar25 * 0.5 * fVar31;
        fVar32 = (3.0 - fVar27 * fVar27 * auVar30._4_4_) * fVar27 * 0.5 * fVar32;
        fVar33 = (3.0 - fVar28 * fVar28 * auVar30._8_4_) * fVar28 * 0.5 * fVar33;
        *(float *)(puVar15 + 0x40) = fVar31;
        *(float *)(puVar15 + 0x44) = fVar32;
        *(float *)(puVar15 + 0x48) = fVar33;
        *(float *)(puVar15 + 0x4c) =
             (3.0 - fVar29 * fVar29 * auVar30._12_4_) * fVar29 * 0.5 * *(float *)(puVar15 + 0x4c);
        fVar25 = fVar32 * param_2[1] + fVar31 * *param_2 + fVar33 * param_2[2];
        fVar31 = fVar25 * fVar32 * fVar25 * fVar32 + fVar25 * fVar31 * fVar25 * fVar31 +
                 fVar25 * fVar33 * fVar25 * fVar33;
        fVar32 = 0.0;
        if (1.17549435e-36 < fVar31) {
          auVar26 = rsqrtss(ZEXT416((uint)fVar31),ZEXT416((uint)fVar31));
          fVar32 = auVar26._0_4_;
          fVar32 = fVar31 * (3.0 - fVar31 * fVar32 * fVar32) * fVar32 * 0.5;
        }
        uVar10 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
        uVar10 = (uVar10 >> 0x22 | uVar10 * 0x40000000) ^ 0xe1379e3cb308170d;
        lVar3 = *(longlong *)((uVar10 >> 0x2b | uVar10 << 0x15) + 0x28);
        *(undefined8 *)(puVar15 + -8) = 0x140cb72c2;
        pbVar5 = (byte *)func_0x000140c70eb0(puVar15 + 0xc0);
        uVar10 = *(longlong *)
                  ((lVar3 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914469) +
                 0x3fa981c8e7192fa6;
        uVar10 = (uVar10 >> 0x1f | uVar10 << 0x21) ^ 0x8784b4333a580288;
        lVar3 = *(longlong *)
                 ((uVar10 >> 0x29 | uVar10 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar5 * 8);
        if (lVar3 != 0) {
          *(undefined8 *)(puVar15 + -8) = 0x140cb730d;
          plVar12 = (longlong *)func_0x000140c70d20(lVar3);
          if (plVar12 != (longlong *)0x0) {
            *(undefined8 *)(puVar15 + -8) = 0x140cb7321;
            fVar31 = (float)FUN_140c70d90(lVar3);
            *(undefined8 *)(puVar15 + -8) = 0x140cb732d;
            fVar33 = (float)FUN_140c70db0(lVar3);
            if (1.1920929e-07 < ABS(fVar33)) {
              *(undefined8 *)(puVar15 + -8) = 0x140cb734c;
              puVar6 = (undefined8 *)func_0x000140ca7240(param_1);
              if (puVar6 != (undefined8 *)0x0) {
                plVar12 = (longlong *)*puVar6;
                fVar31 = *(float *)(puVar6 + 2);
                fVar33 = *(float *)((longlong)puVar6 + 0xc);
              }
              uVar16 = *(uint *)(plVar12 + 2);
              pfVar9 = (float *)plVar12[1];
              fVar32 = fVar32 / ABS(fVar33);
              if (1.0 <= fVar32) {
                fVar32 = 1.0;
              }
              if (fVar32 <= 0.0) {
                fVar32 = 0.0;
              }
              if (uVar16 == 1) {
                fVar33 = *(float *)(*plVar12 + (ulonglong)(uint)pfVar9[1] * 4);
              }
              else {
                fVar33 = *pfVar9;
                uVar1 = uVar16 - 1;
                if (fVar33 < fVar32) {
                  if (fVar32 < pfVar9[(ulonglong)uVar1 * 2] ||
                      fVar32 == pfVar9[(ulonglong)uVar1 * 2]) {
                    uVar19 = 0;
                    uVar10 = (ulonglong)uVar1;
                    if (0x3f < uVar16) {
                      do {
                        uVar7 = uVar19 + uVar10 >> 1;
                        uVar18 = uVar7;
                        if (pfVar9[uVar7 * 2] <= fVar32 && fVar32 != pfVar9[uVar7 * 2]) {
                          uVar18 = uVar10;
                          uVar19 = uVar7;
                        }
                        uVar10 = uVar18;
                      } while (0x3f < uVar18 - uVar19);
                      fVar33 = pfVar9[uVar19 * 2];
                      pfVar9 = pfVar9 + uVar19 * 2;
                    }
                    if (fVar33 < fVar32) {
                      do {
                        pfVar9 = pfVar9 + 2;
                      } while (*pfVar9 <= fVar32 && fVar32 != *pfVar9);
                    }
                    fVar33 = *(float *)(*plVar12 + (ulonglong)(uint)pfVar9[-1] * 4);
                    fVar33 = ((fVar32 - pfVar9[-2]) / (*pfVar9 - pfVar9[-2])) *
                             (*(float *)(*plVar12 + (ulonglong)(uint)pfVar9[1] * 4) - fVar33) +
                             fVar33;
                  }
                  else {
                    fVar33 = *(float *)(*plVar12 +
                                       (ulonglong)(uint)pfVar9[(ulonglong)uVar1 * 2 + 1] * 4);
                  }
                }
                else {
                  fVar33 = *(float *)(*plVar12 + (ulonglong)(uint)pfVar9[1] * 4);
                }
              }
              if (param_3 != (float *)0x0) {
                *param_3 = fVar33;
              }
              return fVar33 * fVar31 * fVar24;
            }
          }
        }
      }
    }
  }
  return 0.0;
}

