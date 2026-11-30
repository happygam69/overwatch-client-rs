// ===== sub_140ca9730 =====

/* WARNING: Instruction at (ram,0x000140ca9e7b) overlaps instruction at (ram,0x000140ca9e76)
    */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x000140ca9a50) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Looks up component id 0x26 and binds the mover component to the character body */

float * ConstructMoverBody(ulonglong param_1,longlong *param_2)

{
  short sVar1;
  undefined4 *puVar2;
  undefined8 uVar3;
  code *pcVar4;
  bool bVar5;
  char unaff_00084f00;
  undefined1 *unaff_0008ae00;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  char cVar16;
  undefined2 uVar17;
  int iVar18;
  longlong lVar19;
  longlong lVar20;
  ulonglong uVar21;
  int *piVar22;
  int *piVar23;
  uint7 uVar25;
  char *pcVar24;
  int **ppiVar26;
  undefined8 *puVar27;
  longlong *plVar28;
  ulonglong uVar29;
  ulonglong uVar30;
  float *pfVar31;
  undefined1 *puVar32;
  ulonglong *puVar33;
  undefined8 *puVar34;
  undefined4 uVar35;
  uint uVar37;
  ulonglong uVar38;
  undefined4 uVar39;
  undefined2 in_FS;
  bool bVar40;
  bool bVar41;
  byte bVar42;
  undefined1 uVar43;
  byte bVar44;
  float10 in_ST0;
  float fVar45;
  float fVar46;
  undefined4 uVar47;
  uint local_res8 [2];
  byte local_res10 [8];
  int *local_res18;
  undefined4 local_res20;
  undefined4 uStackX_24;
  undefined8 auStack_ca30 [6186];
  ulonglong auStack_8e0 [261];
  undefined1 auStack_b8 [16];
  float afStack_a8 [4];
  undefined8 local_98;
  undefined8 local_90;
  undefined8 local_88;
  undefined8 local_80;
  ulonglong local_78 [7];
  undefined4 uVar36;
  
  puVar33 = (ulonglong *)auStack_b8;
  auStack_8e0[0x104] = 0x140ca975f;
  lVar19 = (**(code **)(*param_2 + 0x10))(param_2,0x26);
  plVar28 = *(longlong **)(lVar19 + 8);
  auStack_8e0[0x104] = 0x140ca9777;
  cVar16 = (**(code **)(*plVar28 + 0x10))(plVar28,&DAT_143cf6990);
  *(undefined1 *)(param_1 + 0x1a77) = 0;
  lVar20 = param_1 + 0x268;
  if (cVar16 == '\0') {
    plVar28 = (longlong *)0x0;
  }
  auStack_8e0[0x104] = 0x140ca9799;
  CopyMoverComponentFields(lVar20,plVar28);
  fVar45 = *(float *)(param_1 + 0x2e4) * _DAT_1431102c4;
  *(undefined2 *)(param_1 + 0x398) = 0x101;
  *(undefined4 *)(param_1 + 0x39c) = 0x3f800000;
  *(undefined4 *)(param_1 + 0x3a0) = 0x3f800000;
  fVar45 = fVar45 + *(float *)(param_1 + 0x2e8);
  *(undefined4 *)(param_1 + 0x3a4) = 0x3f800000;
  *(undefined4 *)(param_1 + 0x3a8) = 0x3f800000;
  *(undefined4 *)(param_1 + 0x3b0) = 0xc61c4000;
  *(undefined4 *)(param_1 + 0x3b4) = 0x461c4000;
  *(undefined4 *)(param_1 + 0x3bc) = 0xc61c4000;
  fVar46 = *(float *)(param_1 + 0x2e0);
  if (*(float *)(param_1 + 0x2e0) <= fVar45) {
    fVar46 = fVar45;
  }
  *(undefined4 *)(param_1 + 0x3c0) = 0x461c4000;
  *(float *)(param_1 + 0x2e0) = fVar46;
  fVar45 = *(float *)(param_1 + 0x2f0) * _DAT_1431102c4 + *(float *)(param_1 + 0x2f4);
  fVar46 = *(float *)(param_1 + 0x2ec);
  if (*(float *)(param_1 + 0x2ec) <= fVar45) {
    fVar46 = fVar45;
  }
  *(float *)(param_1 + 0x2ec) = fVar46;
  auStack_8e0[0x104] = 0x140ca9856;
  FUN_140ca4980(param_1 + 0x3c8,lVar20);
  auStack_8e0[0x104] = 0x140ca9865;
  FUN_140ca4980(param_1 + 0x528,lVar20);
  uVar39 = 0;
  *(undefined4 *)(param_1 + 0x1a80) = 0;
  *(undefined4 *)(param_1 + 0x1a78) = 0x2a4601;
  *(undefined1 *)(param_1 + 0x1a7f) = 1;
  *(undefined4 *)(param_1 + 0x1a88) = 0x14;
  *(undefined4 *)(param_1 + 0x1a60) = 0xffffffff;
  *(undefined1 *)(param_1 + 0x1a75) = 0;
  auStack_8e0[0x104] = 0x140ca98a5;
  lVar20 = (**(code **)(*param_2 + 0x88))(param_2);
  if (lVar20 == 0x4000000000016be) {
    *(undefined1 *)(param_1 + 0x1a7e) = 1;
  }
  puVar2 = *(undefined4 **)(lVar19 + 0x10);
  bVar40 = false;
  uVar47 = 0;
  uVar36 = 1;
  uVar35 = 1;
  if (puVar2 != (undefined4 *)0x0) {
    bVar40 = *(char *)(puVar2 + 1) != '\0';
    if (bVar40) {
      uVar47 = *puVar2;
    }
    sVar1 = *(short *)((longlong)puVar2 + 6);
    if ((sVar1 != 0) && (*(short *)(param_1 + 0x23c) != sVar1)) {
      *(short *)(param_1 + 0x23c) = sVar1;
      auStack_8e0[0x104] = 0x140ca9908;
      FUN_1421c3c90(param_1 + 0x1c0,1,1);
    }
  }
  uVar29 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar29 = (uVar29 >> 0x22 | uVar29 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar30 = uVar29 >> 0x2b | uVar29 << 0x15;
  auStack_8e0[0x104] = 0x140ca9943;
  func_0x000140cac960(&local_res20,&local_98,local_res10,local_res8);
  uVar38 = CONCAT44(uStackX_24,local_res20);
  uVar29 = *(ulonglong *)(uVar30 + 0x110 + (ulonglong)local_res8[0] * 8);
  bVar42 = local_res10[0] & 0x3f;
  local_98 = local_98 & uVar29;
  local_98 = local_98 - (local_98 >> 1 & 0x5555555555555555);
  uVar21 = (local_98 >> 2 & 0x3333333333333333) + (local_98 & 0x3333333333333333);
  uVar21 = *(ulonglong *)
            (*(longlong *)(uVar30 + 0x80) +
            ((((uVar21 >> 4) + uVar21 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + uVar30)) * 8);
  uVar43 = 0;
  local_res18 = (int *)(((uVar21 >> 0x38 | uVar21 << 8) + 0x4d79452d486f9431 ^
                         *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) +
                        0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3);
  bVar41 = local_res18 == (int *)0x0;
  auStack_8e0[0x104] = 0x140ca9a21;
  piVar22 = (int *)DecodeKeyInPlace(&local_res18);
  cVar16 = (char)piVar22;
  piVar23 = local_res18;
  if (bVar41) {
    if (!bVar41) {
      uVar43 = SCARRY1(cVar16,'_');
      uVar36 = 0x97590a6;
      goto code_r0x000140ca9a3e;
    }
  }
  else {
    if (bVar41) {
      uVar43 = SCARRY1((char)*piVar22,cVar16);
      *(char *)piVar22 = (char)*piVar22 + cVar16;
    }
    else if (!bVar41) {
      puVar33 = (ulonglong *)auStack_b8;
      if (!bVar41) goto code_r0x000140ca9a52;
      uVar43 = SCARRY4(*piVar22,(int)piVar22);
      *piVar22 = *piVar22 + (int)piVar22;
    }
code_r0x000140ca9a3e:
    uVar35 = uVar36;
    auStack_8e0[0x104] = 0x140ca9a46;
    func_0x000140cb91bb();
    auStack_8e0[0x104] = 0x140ca9a4b;
    piVar23 = (int *)func_0x000140cbadc0();
    puVar33 = auStack_8e0 + 0x104;
    auStack_8e0[0x104] = param_1;
    if ((bool)uVar43) {
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    }
  }
code_r0x000140ca9a52:
  uVar25 = (uint7)((ulonglong)piVar23 >> 8);
  uVar29 = (CONCAT71(uVar25,(char)piVar23 + -0x6b) << 0x2b | (ulonglong)(uVar25 >> 0xd)) &
           (longlong)-(int)((uVar38 & uVar29) >> bVar42);
  if (uVar29 != 0) {
    uVar29 = *(ulonglong *)(uVar29 + 0x58);
    if (((uVar29 >> 0x17 & 1) == 0) && (uVar39 = uVar35, (uVar29 >> 0x18 & 1) == 0)) {
      if ((uVar29 >> 0x19 & 1) == 0) {
        if ((uVar29 >> 0x1a & 1) == 0) {
          uVar39 = 0xffffffff;
          if ((uVar29 >> 0x1b & 1) != 0) {
            uVar39 = 4;
          }
        }
        else {
          uVar39 = 3;
        }
      }
      else {
        uVar39 = 2;
      }
    }
    *(undefined4 *)(param_1 + 0x1a60) = uVar39;
    *(byte *)(param_1 + 0x1a75) = (byte)(uVar29 >> 0x1c) & 1;
    if (*(longlong *)(param_1 + 0x1ad8) != 0) {
      uVar29 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
      uVar29 = (uVar29 >> 0x22 | uVar29 * 0x40000000) ^ 0xe1379e3cb308170d;
      *(undefined8 *)((longlong)puVar33 + -8) = 0x140ca9b0a;
      uVar17 = func_0x000140cb7700(uVar29 >> 0x2b | uVar29 << 0x15,uVar39);
      uVar3 = *(undefined8 *)(param_1 + 0x1ad8);
      *(undefined8 *)((longlong)puVar33 + -8) = 0x140ca9b19;
      func_0x000142cbd1a0(uVar3,uVar17);
    }
    *(byte *)(param_1 + 0x1b10) = *(byte *)(param_1 + 0x1b10) | 1;
    *(undefined8 *)((longlong)puVar33 + -8) = 0x140ca9b28;
    SubmitMoverPhysicsCommand(param_1);
  }
  *(undefined2 *)(param_1 + 0x1a64) = 0;
  *(undefined8 *)((longlong)puVar33 + -8) = 0x140ca9b44;
  ApplyStateModifiers(param_1);
  uVar29 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar29 = (uVar29 >> 0x22 | uVar29 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar21 = uVar29 >> 0x2b | uVar29 << 0x15;
  *(undefined8 *)((longlong)puVar33 + -8) = 0x140ca9b75;
  func_0x000142001f80(&local_90,&local_88,local_res10,local_res8);
  uVar29 = *(ulonglong *)(uVar21 + 0x110 + (ulonglong)local_res8[0] * 8);
  uVar38 = (local_90 & uVar29) >> (local_res10[0] & 0x3f);
  local_88 = local_88 & uVar29;
  local_88 = local_88 - (local_88 >> 1 & 0x5555555555555555);
  uVar29 = (local_88 >> 2 & 0x3333333333333333) + (local_88 & 0x3333333333333333);
  uVar29 = *(ulonglong *)
            (*(longlong *)(uVar21 + 0x80) +
            ((((uVar29 >> 4) + uVar29 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + uVar21)) * 8);
  ppiVar26 = &local_res18;
  bVar44 = 0;
  piVar22 = (int *)(((uVar29 >> 0x38 | uVar29 << 8) + 0x4d79452d486f9431 ^
                     *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) +
                    0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3);
  bVar42 = (longlong)piVar22 < 0;
  bVar41 = piVar22 == (int *)0x0;
  *(undefined8 *)((longlong)puVar33 + -8) = 0x140ca9c53;
  local_res18 = piVar22;
  piVar23 = (int *)DecodeKeyInPlace();
  if (bVar41 || bVar44 != bVar42) {
    if (bVar41 || bVar44 != bVar42) {
      if (bVar41 || bVar44 != bVar42) goto LAB_140ca9c8c_2;
      *piVar23 = *piVar23 + (int)piVar23;
    }
    else {
      *(char *)(uVar38 + 1) = *(char *)(uVar38 + 1) >> 1;
      *(char *)((longlong)ppiVar26 + -0x643b5c12) =
           *(char *)((longlong)ppiVar26 + -0x643b5c12) +
           (char)piVar23 + (char)((ulonglong)ppiVar26 >> 8);
      *(undefined2 *)(uVar21 - 0x2709ffff) = in_FS;
    }
code_r0x000140ca9c77:
    *(undefined8 *)((longlong)puVar33 + -8) = 0xffffffffffffff8f;
    *(undefined8 *)((longlong)puVar33 + -0x10) = 0x140ca9c7e;
    iVar18 = func_0x000140cbaefc();
    param_1 = (ulonglong)((int)param_1 + 0x27f5359);
    piVar23 = (int *)(ulonglong)(iVar18 - 0x59);
    puVar33 = (ulonglong *)((longlong)puVar33 + -8);
  }
  else {
    bVar5 = (char)piVar22 < '\0';
    if ((bool)(bVar41 & 1U) || bVar5 != (bool)(bVar42 & 1)) {
      *(undefined8 *)((longlong)puVar33 + -8) = 0xffffffffbf822e7c;
      uVar38 = (ulonglong)((int)uVar38 + 0x167e90);
      *(undefined8 *)((longlong)puVar33 + -0x10) = 0x140ca9c6a;
      func_0x000140cc1c3a();
      param_1 = (ulonglong)((int)param_1 + 0xef643b5d);
      *(undefined8 *)((longlong)puVar33 + -0x10) = 0x140ca9c75;
      func_0x000140cc4001();
      puVar33 = (ulonglong *)((longlong)puVar33 + -8);
      goto code_r0x000140ca9c77;
    }
    if (!(bool)(bVar41 & 1U) && bVar5 == (bool)(bVar42 & 1)) {
LAB_140ca9c8c_2:
      piVar23 = local_res18;
    }
  }
  uVar29 = ((longlong)piVar23 << 0x2b | (ulonglong)piVar23 >> 0x15) & (longlong)-(int)uVar38;
  plVar28 = (longlong *)(param_1 + 0x20);
  if (param_1 == 0) {
    plVar28 = (longlong *)0x0;
  }
  pcVar4 = (code *)**(undefined8 **)(uVar29 + 0x18);
  *(undefined8 *)((longlong)puVar33 + -8) = 0x140ca9cbd;
  (*pcVar4)(uVar29 + 0x18,plVar28);
  fVar45 = *(float *)(param_1 + 0x454) + *(float *)(param_1 + 0x44c);
  fVar46 = *(float *)(param_1 + 0x448) + *(float *)(param_1 + 0x440);
  uVar21 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  if (fVar46 <= fVar45) {
    fVar46 = fVar45;
  }
  uVar21 = (uVar21 >> 0x22 | uVar21 * 0x40000000) ^ 0xe1379e3cb308170d;
  pfVar31 = (float *)(uVar21 >> 0x2b | uVar21 << 0x15);
  fVar46 = (float)((uint)fVar46 ^ _DAT_142f817a0);
  if (0.0 <= fVar46) {
    fVar46 = 0.0;
  }
  *(float *)(param_1 + 0x688) = fVar46;
  fVar46 = *(float *)(param_1 + 0x46c) + *(float *)(param_1 + 0x46c);
  if (fVar46 <= 0.0) {
    fVar46 = 0.0;
  }
  *(float *)(param_1 + 0x68c) = fVar46;
  *(undefined8 *)((longlong)puVar33 + -8) = 0x140ca9d58;
  func_0x000140c7b380(&local_80,local_78,&local_res20,&local_res18);
  uVar21 = *(ulonglong *)(pfVar31 + ((ulonglong)local_res18 & 0xffffffff) * 2 + 0x44);
  local_78[0] = local_78[0] & uVar21;
  local_78[0] = local_78[0] - (local_78[0] >> 1 & 0x5555555555555555);
  uVar38 = (local_78[0] >> 2 & 0x3333333333333333) + (local_78[0] & 0x3333333333333333);
  uVar38 = *(ulonglong *)
            (*(longlong *)(pfVar31 + 0x20) +
            ((((uVar38 >> 4) + uVar38 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)(((ulonglong)local_res18 & 0xffffffff) + 0x130 + (longlong)pfVar31))
            * 8);
  puVar27 = &local_98;
  local_98 = ((uVar38 >> 0x38 | uVar38 << 8) + 0x4d79452d486f9431 ^
              *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
             (ulonglong)DAT_1438480f3;
  bVar41 = local_98 == 0;
  *(undefined8 *)((longlong)puVar33 + -8) = 0x140ca9e36;
  pcVar24 = (char *)DecodeKeyInPlace();
  uVar37 = (uint)((local_80 & uVar21) >> ((byte)local_res20 & 0x3f));
  if (bVar41) {
    if (bVar41) {
LAB_140ca9e76_5:
      uVar21 = (ulonglong)-uVar37;
      uVar38 = local_98 >> 0x15;
      uVar30 = local_98 << 0x2b;
      bVar41 = (longlong)(local_98 << 0x2a) < 0;
      goto code_r0x000140ca9e83;
    }
    *(undefined8 *)((longlong)puVar33 + -8) = 0x1d;
    *(undefined8 *)((longlong)puVar33 + -0x10) = 0x140ca9e55;
    pcVar24 = (char *)func_0x000140cc38a8();
    iVar18 = (int)puVar27 + -0x50dd9da8;
    puVar27 = (undefined8 *)
              (ulonglong)
              CONCAT22((short)((uint)iVar18 >> 0x10),
                       CONCAT11((char)((uint)iVar18 >> 8) + 'h',(char)iVar18));
    puVar32 = (undefined1 *)((longlong)puVar33 + -8);
    if (uVar37 < 0xffffffd5) {
      if (uVar37 != 0xffffffd5) {
        fVar46 = *pfVar31;
        fVar45 = pfVar31[1];
        fVar6 = pfVar31[2];
        fVar7 = *(float *)((longlong)puVar33 + 0x3c);
        fVar8 = *(float *)((longlong)puVar33 + 0x40);
        fVar9 = *(float *)((longlong)puVar33 + 0x44);
        fVar10 = *(float *)((longlong)puVar33 + 0x2c);
        fVar11 = *(float *)((longlong)puVar33 + 0x30);
        fVar12 = *(float *)((longlong)puVar33 + 0x34);
        fVar13 = *(float *)((longlong)puVar33 + 0x4c);
        fVar14 = *(float *)((longlong)puVar33 + 0x50);
        fVar15 = *(float *)((longlong)puVar33 + 0x54);
        *pfVar31 = fVar45 * *(float *)((longlong)puVar33 + 0x38) +
                   fVar46 * *(float *)((longlong)puVar33 + 0x28) +
                   fVar6 * *(float *)((longlong)puVar33 + 0x48);
        pfVar31[1] = fVar45 * fVar7 + fVar46 * fVar10 + fVar6 * fVar13;
        pfVar31[2] = fVar45 * fVar8 + fVar46 * fVar11 + fVar6 * fVar14;
        pfVar31[3] = fVar45 * fVar9 + fVar46 * fVar12 + fVar6 * fVar15;
      }
      return pfVar31;
    }
  }
  else {
    if (!bVar41) {
      if (bVar41) {
        *(float **)((longlong)puVar33 + -8) = pfVar31;
                    /* WARNING: Bad instruction - Truncating control flow here */
        halt_baddata();
      }
      goto LAB_140ca9e76_5;
    }
    *pcVar24 = *pcVar24 + (char)pcVar24;
    puVar32 = (undefined1 *)puVar33;
  }
  uVar30 = CONCAT62((int6)((ulonglong)puVar27 >> 0x10),
                    CONCAT11((char)((ulonglong)puVar27 >> 8) + -0x62,(char)puVar27));
  uVar3 = rdtsc();
  uVar38 = CONCAT44((int)((ulonglong)pcVar24 >> 0x20),(int)uVar3);
  *(ulonglong *)(puVar32 + -8) = uVar38;
  uVar21 = *(ulonglong *)(puVar32 + -8);
  puVar34 = (undefined8 *)(ulonglong)(uint)(*(int *)(uVar21 + 0x485782be) * -0x75);
  bVar41 = false;
  *(short *)(uVar38 - 0x75) = (short)in_ST0;
  unaff_00084f00 = '\b';
  puVar33 = (ulonglong *)(puVar32 + -8);
  unaff_0008ae00 = puVar32 + -8;
  puVar27 = (undefined8 *)(puVar32 + -8);
  *(undefined8 **)(puVar32 + -8) = puVar34;
  cVar16 = '\a';
  do {
    puVar34 = puVar34 + -1;
    puVar27 = puVar27 + -1;
    *puVar27 = *puVar34;
    cVar16 = cVar16 + -1;
  } while ('\0' < cVar16);
code_r0x000140ca9e83:
  lVar20 = (ulonglong)(byte)(unaff_00084f00 - 1) * -8;
  *(undefined1 **)((longlong)puVar33 + lVar20 + -8) = unaff_0008ae00;
  plVar28 = (longlong *)((uVar30 | (int)uVar38 + 0x2be1c148 + (uint)bVar41) & (longlong)(int)uVar21)
  ;
  if (plVar28 != (longlong *)0x0) {
    pcVar4 = *(code **)(*plVar28 + 0x78);
    *(undefined8 *)((longlong)puVar33 + lVar20 + -0xc158) = 0x140ca9ea4;
    (*pcVar4)(plVar28,param_1 + 0x688);
  }
  if (*(longlong *)(uVar29 + 0x250) != 0) {
    *(undefined8 *)((longlong)puVar33 + lVar20 + -0xc158) = 0x140ca9ebf;
    FUN_140ca5db0(param_1,uVar29,uVar47,bVar40);
    if ((*(char *)(param_1 + 0x653) != '\0') && (*(char *)(param_1 + 0x1a84) != '\0')) {
      fVar46 = _DAT_142f89420;
      if (_DAT_142f89420 <= *(float *)(param_1 + 0x5a4)) {
        fVar46 = *(float *)(param_1 + 0x5a4);
      }
      fVar45 = *(float *)(param_1 + 0x5a0);
      *(undefined8 *)((longlong)puVar33 + lVar20 + -0xc158) = 0x140ca9efc;
      FUN_140ca61a0(param_1,fVar46,fVar45 - (fVar46 + fVar46));
    }
  }
  *(uint *)(param_1 + 0x10d0) = *(uint *)(param_1 + 0x10d0) | 0x1000000;
  *(undefined8 *)((longlong)puVar33 + lVar20 + -0xc158) = 0x140ca9f0e;
  FUN_140ca9680(param_1);
  *(undefined8 *)((longlong)puVar33 + lVar20 + -0xc0a0) =
       *(undefined8 *)((longlong)puVar33 + lVar20 + -0xc0a8);
  uVar43 = *(undefined1 *)(param_1 + 0x10);
  pcVar4 = *(code **)(*param_2 + 0x10);
  *(undefined8 *)((longlong)puVar33 + lVar20 + -0xc0c8) = 0x141b265b9;
  lVar19 = (*pcVar4)(param_2,uVar43);
  if ((lVar19 != 0) && (*(longlong **)(lVar19 + 8) != (longlong *)0x0)) {
    pcVar4 = *(code **)(**(longlong **)(lVar19 + 8) + 0x28);
    *(undefined8 *)((longlong)puVar33 + lVar20 + -0xc0c8) = 0x141b265cd;
    lVar20 = (*pcVar4)();
    *(ulonglong *)(param_1 + 0x18) = (ulonglong)*(uint *)(lVar20 + 0xb8);
    return (float *)0x1;
  }
  *(undefined8 *)(param_1 + 0x18) = 0;
  return (float *)0x1;
}


