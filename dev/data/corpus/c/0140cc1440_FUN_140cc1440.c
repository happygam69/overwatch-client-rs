
// WARNING: Instruction at (ram,0x000140cc181a) overlaps instruction at (ram,0x000140cc1815)
// 
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cc1440(longlong *param_1,float *param_2,char param_3,char param_4,undefined8 param_5,
                  float param_6)

{
  float fVar1;
  undefined4 uVar2;
  code *pcVar3;
  char unaff_00084f00;
  undefined8 *unaff_0008ae00;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  char cVar9;
  longlong lVar10;
  int iVar11;
  uint uVar12;
  ulonglong *puVar13;
  longlong *plVar14;
  ulonglong uVar15;
  ulonglong uVar16;
  ulonglong uVar17;
  undefined1 *puVar18;
  undefined4 *puVar21;
  undefined8 *puVar22;
  uint *puVar23;
  int iVar24;
  undefined1 uVar25;
  bool bVar26;
  float10 in_ST0;
  float fVar27;
  float fVar28;
  float fVar29;
  float fVar30;
  undefined4 uVar31;
  undefined4 unaff_XMM9_Da;
  undefined4 unaff_XMM9_Db;
  undefined4 unaff_XMM9_Dc;
  undefined4 unaff_XMM9_Dd;
  ulonglong local_res8;
  float local_res20 [2];
  undefined8 auStack_c9f0 [6186];
  undefined8 auStack_8a0 [257];
  undefined1 auStack_98 [32];
  ulonglong local_78 [2];
  float local_68;
  float fStack_64;
  float fStack_60;
  float fStack_5c;
  undefined8 *puVar19;
  undefined8 *puVar20;
  
  puVar22 = (undefined8 *)&stack0xffffffffffffffd8;
  puVar19 = (undefined8 *)auStack_98;
  puVar18 = auStack_98;
  puVar21 = (undefined4 *)auStack_98;
  local_res20[0] = 0.004;
  bVar26 = false;
  auStack_8a0[0x100] = 0x140cc148f;
  FUN_140cb3990(param_1,local_res20,0x26);
  puVar23 = (uint *)(param_1 + 0x21a);
  if ((*puVar23 & 0x80000c) == 0) {
    if (param_3 == '\0') {
      auStack_8a0[0x100] = 0x140cc1541;
      func_0x000140ca9120(param_1);
    }
    else if (0 < (int)param_1[0x35a]) {
      iVar24 = (int)param_1[0x35a] + -1;
      bVar26 = false;
      if (iVar24 == 0) {
        bVar26 = true;
      }
      goto LAB_140cc155b;
    }
  }
  else if ((param_3 != '\0') &&
          (*(float *)((longlong)param_1 + 0x1154) * param_2[1] +
           *(float *)(param_1 + 0x22a) * *param_2 + *(float *)(param_1 + 0x22b) * param_2[2] <
           local_res20[0])) {
    auStack_8a0[0x100] = 0x140cc14e0;
    func_0x000140ca91e0(param_1);
    *(undefined1 *)((longlong)param_1 + 0x1a7d) = 1;
    iVar11 = (int)(500000.0 / (float)_DAT_143871e08);
    iVar24 = iVar11 + -1;
    if ((float)iVar11 <= 500000.0 / (float)_DAT_143871e08) {
      iVar24 = iVar11;
    }
LAB_140cc155b:
    *(int *)(param_1 + 0x35a) = iVar24;
  }
  uVar31 = 0x3f800000;
  uVar12 = *puVar23 | 0x80000;
  if (param_6._0_1_ == '\0') {
    uVar12 = *puVar23 & 0xfff7ffff;
  }
  *puVar23 = uVar12;
  if (param_4 == '\0') {
    param_6 = 0.0;
  }
  else {
    param_6 = 1.0;
  }
  auStack_8a0[0x100] = 0x140cc15a5;
  FUN_140cb3990(param_1,&param_6,0x14);
  uVar12 = *puVar23;
  if ((uVar12 & 0x80000c) == 0) {
    if (param_6 <= 0.5) {
      *puVar23 = uVar12 & 0xfffffffe;
      goto LAB_140cc1674;
    }
    if ((uVar12 & 1) != 0) goto LAB_140cc1674;
    if (param_1[0x35b] != 0) {
      auStack_8a0[0x100] = 0x140cc15ee;
      FUN_140c9f300(puVar23,&local_68);
      fVar30 = *(float *)((longlong)param_1 + 0xc4) * fStack_64 +
               *(float *)(param_1 + 0x18) * local_68 + *(float *)(param_1 + 0x19) * fStack_60;
      if (((*puVar23 & 0x80000c) == 0) || (fVar30 <= 0.0)) {
        fVar29 = *(float *)((longlong)param_1 + 0x60c);
      }
      else {
        fVar29 = fVar30 + *(float *)((longlong)param_1 + 0x60c);
      }
      fVar29 = fVar29 - fVar30;
      local_68 = local_68 + fVar29 * *(float *)(param_1 + 0x18);
      fStack_64 = fStack_64 + fVar29 * *(float *)((longlong)param_1 + 0xc4);
      fStack_60 = fStack_60 + fVar29 * *(float *)(param_1 + 0x19);
      fStack_5c = fStack_5c + fVar29 * *(float *)((longlong)param_1 + 0xcc);
      auStack_8a0[0x100] = 0x140cc1657;
      FUN_140ca2740(puVar23,&local_68);
      auStack_8a0[0x100] = 0x140cc1661;
      func_0x000140ca9190(param_1,1);
      auStack_8a0[0x100] = 0x140cc166a;
      (**(code **)(*param_1 + 0x40))(param_1);
    }
    *puVar23 = *puVar23 | 1;
LAB_140cc167c:
    uVar16 = (param_1[1] + 0x1e2421a4798a328U >> 0x22 |
             (param_1[1] + 0x1e2421a4798a328U) * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar17 = uVar16 >> 0x2b | uVar16 << 0x15;
    auStack_8a0[0x100] = 0x140cc16b7;
    func_0x000140c7df60(local_78,&local_68,local_res20,&param_6);
    uVar16 = *(ulonglong *)(uVar17 + 0x110 + (ulonglong)(uint)param_6 * 8);
    uVar15 = uVar16 & CONCAT44(fStack_64,local_68);
    iVar24 = (int)((uVar16 & local_78[0]) >> (SUB41(local_res20[0],0) & 0x3f));
    uVar15 = uVar15 - (uVar15 >> 1 & 0x5555555555555555);
    uVar16 = (uVar15 >> 2 & 0x3333333333333333) + (uVar15 & 0x3333333333333333);
    uVar16 = *(ulonglong *)
              (*(longlong *)(uVar17 + 0x80) +
              ((((uVar16 >> 4) + uVar16 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
              (ulonglong)*(byte *)((ulonglong)(uint)param_6 + 0x130 + uVar17)) * 8);
    puVar13 = &local_res8;
    local_res8 = ((uVar16 >> 0x38 | uVar16 << 8) + 0x4d79452d486f9431 ^
                  *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91
                 ^ (ulonglong)DAT_1438480f3;
    bVar26 = local_res8 == 0;
    uVar25 = (POPCOUNT(local_res8 & 0xff) & 1U) == 0;
    auStack_8a0[0x100] = 0x140cc1794;
    func_0x000140543440();
    if (bVar26) {
      if (!bVar26) {
        puVar13 = (ulonglong *)(ulonglong)((int)puVar13 + 0x62239cda);
        puVar23 = (uint *)(ulonglong)((int)puVar23 + 0xda8b3f7a);
        auStack_8a0[0x100] = 0x140cc17af;
        iVar11 = func_0x000140cdd689();
        uVar25 = (POPCOUNT(iVar11 + 0xe78a6f33U & 0xff) & 1U) == 0;
        goto code_r0x000140cc17b5;
      }
LAB_140cc17cf:
      iVar24 = -iVar24;
      uVar16 = local_res8 >> 0x15;
      puVar13 = (ulonglong *)(local_res8 << 0x2b);
      bVar26 = (longlong)(local_res8 << 0x2a) < 0;
    }
    else {
      if (!bVar26) goto LAB_140cc17cf;
code_r0x000140cc17b5:
      puVar22 = (undefined8 *)0x509ce0cc;
      if ((bool)uVar25) {
        uRam00000000509ce124 = 0x3f800000;
        uRam00000000509ce12c = 0;
        goto FUN_140cbc610;
      }
      param_1 = (longlong *)(ulonglong)((int)param_1 + 0xba1026ca);
      auStack_8a0[0x100] = 0x140cc17c8;
      uVar16 = func_0x000140cdae10();
      uRam00000000c6353451 = uRam00000000c6353451 | 0x458b4800;
      bVar26 = false;
      *(byte *)((longlong)puVar13 - 9U) = *(byte *)((longlong)puVar13 - 9U) ^ (byte)uVar16;
      *(short *)(uVar16 - 0x75) = (short)in_ST0;
      unaff_00084f00 = '\b';
      puVar19 = auStack_8a0 + 0x100;
      unaff_0008ae00 = auStack_8a0 + 0x100;
      puVar20 = auStack_8a0 + 0x100;
      auStack_8a0[0x100] = 0x509ce0cc;
      cVar9 = '\a';
      do {
        puVar22 = puVar22 + -1;
        puVar20 = puVar20 + -1;
        *puVar20 = *puVar22;
        cVar9 = cVar9 + -1;
      } while ('\0' < cVar9);
    }
    lVar10 = (ulonglong)(byte)(unaff_00084f00 - 1) * -8;
    *(undefined8 **)((longlong)puVar19 + lVar10 + -8) = unaff_0008ae00;
    puVar18 = (undefined1 *)((longlong)puVar19 + lVar10 + -0xc150);
    plVar14 = (longlong *)
              (((ulonglong)puVar13 | (ulonglong)((int)uVar16 + 0x2be1c148 + (uint)bVar26)) &
              (longlong)iVar24);
    if (plVar14 != (longlong *)0x0) {
      uVar2 = *(undefined4 *)((longlong)param_1 + 0xe4);
      pcVar3 = *(code **)(*plVar14 + 0x60);
      *(undefined8 *)((longlong)puVar19 + lVar10 + -0xc158) = 0x140cc17f8;
      (*pcVar3)(plVar14,uVar2);
    }
    *(undefined4 *)(param_1 + 0x35a) = 0;
    puVar22 = unaff_0008ae00;
  }
  else {
LAB_140cc1674:
    if (bVar26) goto LAB_140cc167c;
  }
  cVar9 = '\0';
  if ((*puVar23 & 0x80000c) == 0) {
    cVar9 = *(char *)(puVar22 + 10);
  }
  puVar21 = (undefined4 *)puVar18;
  if (cVar9 == '\0') {
    uVar31 = 0;
  }
FUN_140cbc610:
  *(undefined4 *)(puVar22 + 0xb) = uVar31;
  *(undefined8 *)(puVar21 + -2) = 0x140cc182c;
  FUN_140cb3990(param_1,puVar22 + 0xb,0x15);
  fVar30 = *(float *)(puVar22 + 0xb);
  bVar26 = 0.5 < fVar30;
  uVar4 = *(undefined8 *)(puVar21 + 0x18);
  uVar5 = *(undefined8 *)(puVar21 + 0x1a);
  uVar6 = *(undefined8 *)(puVar21 + 0x10);
  uVar7 = *(undefined8 *)(puVar21 + 0x14);
  uVar8 = *(undefined8 *)(puVar21 + 0x16);
  *(undefined8 *)(puVar21 + 0x2c) = *(undefined8 *)(puVar21 + 0x2a);
  *(undefined8 *)(puVar21 + 0x24) = *(undefined8 *)(puVar21 + 0x22);
  *(ulonglong *)(puVar21 + 0x10) = _DAT_143ac5f40 ^ (ulonglong)(puVar21 + -8);
  if ((bool)((byte)(*(uint *)(param_1 + 0x21a) >> 1) & 1) != bVar26) {
    *(undefined8 *)(puVar21 + 0x18) = uVar6;
    *(undefined8 *)(puVar21 + 0x1a) = *(undefined8 *)(puVar21 + 0x12);
    puVar21[0x14] = unaff_XMM9_Da;
    puVar21[0x15] = unaff_XMM9_Db;
    puVar21[0x16] = unaff_XMM9_Dc;
    puVar21[0x17] = unaff_XMM9_Dd;
    *(undefined8 *)(puVar21 + -10) = 0x140cbc65b;
    fVar27 = (float)func_0x000140ca71c0(param_1,bVar26,1);
    fVar29 = 0.02;
    if (0.02 <= fVar27) {
      fVar29 = fVar27;
    }
    *(undefined8 *)(puVar21 + -10) = 0x140cbc67f;
    fVar28 = (float)func_0x000140ca70f0(param_1,bVar26,1);
    lVar10 = param_1[0x35b];
    *puVar21 = 0;
    *(undefined8 *)(puVar21 + 2) = 0;
    puVar21[0xc] = fVar29;
    puVar21[5] = fVar29;
    puVar21[0xd] = 0xffffffff;
    fVar27 = fVar29 * 0.1;
    if (fVar29 * 0.1 <= fVar28) {
      fVar27 = fVar28;
    }
    puVar21[4] = 0;
    *(undefined8 *)(puVar21 + 6) = 0;
    puVar21[8] = *puVar21;
    puVar21[9] = fVar27 + fVar29;
    puVar21[10] = puVar21[2];
    puVar21[0xb] = puVar21[3];
    *(undefined8 *)(puVar21 + -10) = 0x140cbc703;
    cVar9 = func_0x000142cbd170(lVar10,puVar21 + 4);
    if (cVar9 != '\0') {
      *(undefined8 *)(puVar21 + -10) = 0x140cbc717;
      func_0x000140ca9100(param_1,bVar26);
      fVar28 = *(float *)((longlong)param_1 + 0x5b4);
      fVar1 = *(float *)(param_1 + 0xb5);
      if (fVar28 < fVar1) {
        if (fVar30 <= 0.5) {
          fVar30 = *(float *)((longlong)param_1 + 0x10fc) + (fVar28 - fVar1);
        }
        else {
          fVar30 = *(float *)((longlong)param_1 + 0x10fc) - (fVar28 - fVar1);
          fVar1 = fVar28;
        }
        fVar28 = -fVar1;
        if (-fVar1 <= fVar30) {
          fVar28 = fVar30;
        }
        *(float *)((longlong)param_1 + 0x10fc) = fVar28;
        *(float *)(param_1 + 0x220) = fVar28;
      }
      pcVar3 = *(code **)(*param_1 + 0x98);
      *(undefined8 *)(puVar21 + -10) = 0x140cbc77b;
      (*pcVar3)(param_1);
      if ((*(char *)((longlong)param_1 + 0x1a74) == '\0') &&
         (((lVar10 = param_1[0x34d], (short)((ulonglong)lVar10 >> 0x30) != -1 || ((int)lVar10 != -1)
           ) || ((short)((ulonglong)lVar10 >> 0x20) != 0)))) {
        *(undefined8 *)(puVar21 + 0x20) = uVar4;
        *(undefined8 *)(puVar21 + 0x22) = uVar5;
        *(undefined8 *)(puVar21 + 0x1c) = uVar7;
        *(undefined8 *)(puVar21 + 0x1e) = uVar8;
        lVar10 = 0x5b4;
        if (!bVar26) {
          lVar10 = 0x5a8;
        }
        fVar30 = *(float *)(lVar10 + (longlong)param_1);
        fVar27 = fVar30 + fVar27;
        *(undefined8 *)(puVar21 + -10) = 0x140cbc7e7;
        FUN_140ca4eb0(param_1,fVar29,fVar27);
        *(float *)(param_1 + 0x34e) = (fVar27 * 0.5 + fVar29) - fVar30;
      }
    }
  }
                    // WARNING: Subroutine does not return
  *(undefined8 *)(puVar21 + -10) = 0x140cbc82c;
  FUN_1426c3d40(*(ulonglong *)(puVar21 + 0x10) ^ (ulonglong)(puVar21 + -8));
}

