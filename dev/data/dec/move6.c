// ===== sub_140cb5b65 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_140cb5b65(void)

{
  uint *puVar1;
  undefined4 *puVar2;
  undefined1 uVar3;
  longlong lVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  undefined4 uVar11;
  float fVar12;
  float fVar13;
  char cVar14;
  int iVar15;
  undefined4 *puVar16;
  float *pfVar17;
  longlong lVar18;
  int iVar19;
  uint uVar20;
  longlong *unaff_RBP;
  longlong unaff_RSI;
  longlong *plVar21;
  uint uVar22;
  longlong unaff_R12;
  longlong *plVar23;
  longlong lVar24;
  longlong *unaff_R13;
  longlong lVar25;
  uint uVar26;
  float *unaff_R14;
  longlong *unaff_R15;
  undefined4 uVar27;
  float fVar28;
  float fVar29;
  undefined8 uVar30;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dd;
  undefined4 unaff_XMM12_Da;
  undefined4 unaff_XMM12_Db;
  undefined4 unaff_XMM12_Dc;
  undefined4 unaff_XMM12_Dd;
  undefined4 unaff_XMM13_Da;
  undefined4 unaff_XMM14_Da;
  undefined4 unaff_XMM15_Da;
  undefined4 unaff_XMM15_Db;
  undefined4 unaff_XMM15_Dc;
  undefined4 unaff_XMM15_Dd;
  undefined1 uStack0000000000000030;
  undefined1 uStack0000000000000031;
  undefined1 uStack0000000000000032;
  undefined1 uStack0000000000000033;
  undefined1 uStack0000000000000034;
  int iStack0000000000000038;
  int iStack000000000000003c;
  undefined4 uStack0000000000000048;
  undefined4 uStack000000000000004c;
  undefined8 in_stack_00000060;
  longlong in_stack_00000068;
  undefined8 in_stack_00000070;
  undefined8 in_stack_00000078;
  
  fVar13 = _DAT_143058fc0;
  fVar12 = _DAT_142f85108;
  fVar10 = _DAT_142f7aae4;
  puVar1 = (uint *)(unaff_R15 + 0x21a);
  plVar23 = (longlong *)(unaff_R12 + 0x680);
  plVar21 = (longlong *)(unaff_RSI + 0x890);
  unaff_RBP[-7] = (longlong)plVar21;
  unaff_RBP[-6] = (longlong)unaff_R13;
  unaff_RBP[-4] = (longlong)plVar23;
  do {
    *(int *)(unaff_R15 + 0xf) = (int)unaff_R15[0x2a4];
    *(undefined4 *)((longlong)unaff_R15 + 0x7c) = *(undefined4 *)((longlong)unaff_R15 + 0x1524);
    *(int *)(unaff_R15 + 0x10) = (int)unaff_R15[0x228];
    *(undefined4 *)((longlong)unaff_R15 + 0x84) = *(undefined4 *)((longlong)unaff_R15 + 0x1144);
    *(int *)(unaff_R15 + 0x11) = (int)unaff_R15[0x229];
    *(undefined4 *)((longlong)unaff_R15 + 0x8c) = *(undefined4 *)((longlong)unaff_R15 + 0x114c);
    puVar16 = (undefined4 *)MoverRampVector((int)unaff_R15[0x228],unaff_RBP + 0x1a,puVar1);
    uVar27 = puVar16[1];
    uVar5 = puVar16[2];
    uVar6 = puVar16[3];
    *(undefined4 *)(unaff_R15 + 0x12) = *puVar16;
    *(undefined4 *)((longlong)unaff_R15 + 0x94) = uVar27;
    *(undefined4 *)(unaff_R15 + 0x13) = uVar5;
    *(undefined4 *)((longlong)unaff_R15 + 0x9c) = uVar6;
    SubmitMoverPhysicsCommand();
    uVar3 = *(undefined1 *)(unaff_R14 + 0x12);
    *(uint *)(unaff_RBP + -0xc) = _DAT_1441880e8;
    unaff_RBP[-0xb] = _DAT_143110810;
    in_stack_00000070 = 0;
    in_stack_00000078 = 0;
    unaff_RBP[-0x10] = 0;
    unaff_RBP[-0xf] = 0;
    unaff_RBP[-0xe] = 0;
    unaff_RBP[-0xd] = 0;
    *(undefined4 *)((longlong)unaff_RBP + -0x5c) = 0;
    *(undefined4 *)(unaff_RBP + -10) = 0;
    uVar27 = FUN_140cc0700();
    FUN_140cb63c0(uVar27,&stack0x00000070);
    uVar26 = *(uint *)(unaff_RBP + -0xc);
    if ((uVar26 == _DAT_1441880e8) || ((uVar26 & 0x1fffffff) == 0x1fffffff)) {
      uVar27 = 0;
      unaff_RBP[-0xe] = 0;
      unaff_RBP[-0xd] = 0;
LAB_140cb5ce9:
      *(undefined1 *)((longlong)unaff_RBP + -0x4d) = 0;
    }
    else {
      if ((uVar26 == *(uint *)(unaff_R15 + 0x2a4)) &&
         (*(int *)((longlong)unaff_RBP + -0x5c) == *(int *)((longlong)unaff_R15 + 0x1524))) {
        MoverWishWorldPoint(puVar1,unaff_RBP + 4);
        uVar30 = VariantPosition(unaff_R15[0x35b]);
        uVar27 = MoverRampVector((float)uVar30,unaff_RBP + 2,puVar1);
        *(float *)(unaff_RBP + -0xe) =
             *(float *)(unaff_RBP + 4) - ((float)uVar30 - *(float *)(unaff_RBP + 2));
        *(float *)((longlong)unaff_RBP + -0x6c) =
             *(float *)((longlong)unaff_RBP + 0x24) -
             ((float)((ulonglong)uVar30 >> 0x20) - *(float *)((longlong)unaff_RBP + 0x14));
        *(float *)(unaff_RBP + -0xd) =
             *(float *)(unaff_RBP + 5) - (extraout_XMM0_Dc - *(float *)(unaff_RBP + 3));
        *(float *)((longlong)unaff_RBP + -100) =
             *(float *)((longlong)unaff_RBP + 0x2c) -
             (extraout_XMM0_Dd - *(float *)((longlong)unaff_RBP + 0x1c));
        goto LAB_140cb5ce9;
      }
      uVar27 = 0;
      *(undefined1 *)((longlong)unaff_RBP + -0x4d) = 1;
      unaff_RBP[-0xe] = 0;
      unaff_RBP[-0xd] = 0;
    }
    fVar28 = (float)FUN_140cbaee0(uVar27,unaff_RBP + -0xc,(longlong)unaff_RBP + -0x5c);
    if (*(char *)((longlong)unaff_RBP + -0x4d) != '\0') {
      pfVar17 = (float *)FUN_140c9f110(puVar1,unaff_RBP + 0x1c);
      fVar28 = (float)unaff_R15[0x1d] * fVar12;
      fVar29 = *pfVar17;
      fVar7 = pfVar17[1];
      fVar8 = pfVar17[2];
      fVar9 = pfVar17[3];
      *(undefined1 *)((longlong)unaff_RBP + -0x4d) = 0;
      *(float *)(unaff_RBP + -0xe) = fVar28 * fVar29;
      *(float *)((longlong)unaff_RBP + -0x6c) = fVar28 * fVar7;
      *(float *)(unaff_RBP + -0xd) = fVar28 * fVar8;
      *(float *)((longlong)unaff_RBP + -100) = fVar28 * fVar9;
    }
    fVar29 = (float)FUN_140cc1440(fVar28,unaff_RBP + -0x10,(char)unaff_RBP[-10],0,uVar3);
    fVar28 = *(float *)((longlong)unaff_R15 + 0x10ec);
    unaff_RBP[0x17] = 0;
    *(undefined4 *)(unaff_RBP + 0x18) = 0xffffffff;
    *(undefined2 *)(unaff_RBP + 0x19) = 1;
    *(undefined1 *)((longlong)unaff_RBP + 0xcb) = 1;
    if (fVar10 < fVar28) {
      fVar29 = fVar13 / fVar28;
      iVar15 = (int)fVar29;
      if (iVar15 < 1) {
        iVar15 = 1;
      }
      else if (0x14 < iVar15) {
        iVar15 = 0x14;
      }
    }
    else {
      iVar15 = 0x14;
    }
    *(int *)((longlong)unaff_RBP + 0xc4) = iVar15;
    *(undefined1 *)((longlong)unaff_RBP + 0xca) = 1;
    uVar27 = FUN_140cba030(fVar29,unaff_RBP + 6,&DAT_14418a278,&stack0x00000070);
    uVar27 = MoverWishSpring(uVar27,unaff_RBP + 6);
    if (iStack0000000000000038 == 0) {
      FUN_140ca2740(puVar1,unaff_R14 + 4);
      if ((DAT_1439b0920 == '\0') ||
         (((char)unaff_RBP[0x19] != '\0' &&
          (pfVar17 = (float *)FUN_140c9f300(puVar1,unaff_RBP + 0x1e),
          fVar10 < *(float *)((longlong)unaff_RBP + 0x44) * pfVar17[1] +
                   *(float *)(unaff_RBP + 8) * *pfVar17 + *(float *)(unaff_RBP + 9) * pfVar17[2]))))
      {
        func_0x000140ca9120();
      }
    }
    else {
      if (*(char *)((longlong)unaff_R14 + 0x4a) != '\0') {
        uVar27 = FUN_140cb2010(uVar27,unaff_RBP + 6);
      }
      if ((*(char *)((longlong)unaff_R14 + 0x49) != '\0') && ((*puVar1 & 0x80000c) == 0)) {
        uVar27 = FUN_140cb3cf0(*(undefined4 *)((longlong)unaff_R15 + 0x5fc),unaff_RBP + 6,
                               *(undefined4 *)((longlong)unaff_R15 + 0x5f4),(int)unaff_R15[0xbf],
                               *(undefined4 *)((longlong)unaff_R15 + 0x5fc));
      }
      if (0.0 < unaff_R14[0xc]) {
        FUN_140cb2b00(uVar27,unaff_RBP + 6);
      }
    }
    if (((_DAT_14328cd40 != *unaff_R14) || (_DAT_14328cd44 != unaff_R14[1])) ||
       (_DAT_14328cd48 != unaff_R14[2])) {
      FUN_140ca2740(puVar1,unaff_R14);
    }
    uVar11 = _UNK_142f84a0c;
    uVar6 = _UNK_142f84a08;
    uVar5 = _UNK_142f84a04;
    uVar27 = _DAT_142f84a00;
    unaff_RBP[100] = (longlong)(unaff_RBP + 0x24);
    unaff_RBP[0xec] = 0;
    unaff_RBP[0xe6] = (longlong)(unaff_RBP + 0x66);
    unaff_RBP[0x65] = 0x10;
    unaff_RBP[0xe7] = 0x20;
    *(undefined4 *)(unaff_RBP + 0xe8) = uVar27;
    *(undefined4 *)((longlong)unaff_RBP + 0x744) = uVar5;
    *(undefined4 *)(unaff_RBP + 0xe9) = uVar6;
    *(undefined4 *)((longlong)unaff_RBP + 0x74c) = uVar11;
    *(undefined4 *)(unaff_RBP + 0xea) = uVar27;
    *(undefined4 *)((longlong)unaff_RBP + 0x754) = uVar5;
    *(undefined4 *)(unaff_RBP + 0xeb) = uVar6;
    *(undefined4 *)((longlong)unaff_RBP + 0x75c) = uVar11;
    FUN_140cbf950(uVar27,unaff_RBP + 6);
    puVar16 = (undefined4 *)MoverWishWorldPoint(puVar1,unaff_RBP + 0x20);
    if (((int)unaff_R13[1] + 1 <= *(int *)((longlong)unaff_R13 + 0xc) * 2 >> 1) ||
       (cVar14 = FUN_1405c6a00(unaff_R13), cVar14 != '\0')) {
      uVar27 = puVar16[1];
      uVar5 = puVar16[2];
      uVar6 = puVar16[3];
      puVar2 = (undefined4 *)(*unaff_R13 + (longlong)(int)unaff_R13[1] * 0x10);
      *puVar2 = *puVar16;
      puVar2[1] = uVar27;
      puVar2[2] = uVar5;
      puVar2[3] = uVar6;
      *(int *)(unaff_R13 + 1) = (int)unaff_R13[1] + 1;
    }
    puVar16 = (undefined4 *)FUN_140c9f300(puVar1,unaff_RBP + 0x22);
    if (((int)plVar23[1] + 1 <= *(int *)((longlong)plVar23 + 0xc) * 2 >> 1) ||
       (cVar14 = FUN_1405c6a00(plVar23), cVar14 != '\0')) {
      uVar27 = puVar16[1];
      uVar5 = puVar16[2];
      uVar6 = puVar16[3];
      puVar2 = (undefined4 *)(*plVar23 + (longlong)(int)plVar23[1] * 0x10);
      *puVar2 = *puVar16;
      puVar2[1] = uVar27;
      puVar2[2] = uVar5;
      puVar2[3] = uVar6;
      *(int *)(plVar23 + 1) = (int)plVar23[1] + 1;
    }
    if ((*(int *)((longlong)plVar21 + 0xc) * 2 >> 1 < (int)plVar21[1] + 1) &&
       (cVar14 = FUN_140cc1f60(plVar21), cVar14 == '\0')) {
      plVar23 = (longlong *)0x0;
    }
    else {
      lVar24 = *plVar21;
      lVar25 = (longlong)(int)plVar21[1] * 0x210;
      *(longlong *)(lVar25 + lVar24) = lVar24 + 0x10 + lVar25;
      *(undefined4 *)(lVar25 + 8 + lVar24) = 0;
      *(undefined4 *)(lVar25 + 0xc + lVar24) = 0x80000020;
      plVar23 = (longlong *)((longlong)(int)plVar21[1] * 0x210 + *plVar21);
      *(int *)(plVar21 + 1) = (int)plVar21[1] + 1;
    }
    iVar15 = *(int *)((longlong)unaff_RBP + 0x73c) + -1;
    lVar24 = (longlong)iVar15;
    if (-1 < iVar15) {
      lVar25 = lVar24 << 5;
      do {
        iVar15 = *(int *)((longlong)plVar23 + 0xc) * 2;
        lVar4 = unaff_RBP[0xe6];
        uVar26 = (int)plVar23[1] + 1;
        iVar19 = iVar15 >> 1;
        if (iVar19 < (int)uVar26) {
          uVar20 = uVar26;
          if ((iVar19 != 0) && (uVar20 = iVar19 + (iVar15 >> 2), (int)uVar20 < (int)uVar26)) {
            uVar20 = uVar26;
          }
          lVar18 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar20 << 4,1);
          if (lVar18 != 0) {
            uVar26 = 0;
LAB_140cb60d9:
            uVar22 = *(uint *)(plVar23 + 1);
            if ((int)uVar20 < (int)*(uint *)(plVar23 + 1)) {
              uVar22 = uVar20;
            }
            lVar18 = FUN_142efe2b0(lVar18,*plVar23,(longlong)(int)uVar22 << 4);
            if (-1 < *(int *)((longlong)plVar23 + 0xc)) {
              FUN_140578190(&PTR_PTR_143a01d18,*plVar23);
            }
            *(uint *)(plVar23 + 1) = uVar22;
            *(uint *)((longlong)plVar23 + 0xc) = uVar20 & 0x7fffffff | uVar26 << 0x1f;
            *plVar23 = lVar18;
            goto LAB_140cb612c;
          }
          lVar18 = *plVar23;
          uVar26 = *(uint *)((longlong)plVar23 + 0xc) >> 0x1f;
          uVar20 = (int)(*(uint *)((longlong)plVar23 + 0xc) * 2) >> 1;
          if (lVar18 != 0) goto LAB_140cb60d9;
        }
        else {
LAB_140cb612c:
          puVar16 = (undefined4 *)(lVar4 + lVar25);
          uVar27 = puVar16[1];
          uVar5 = puVar16[2];
          uVar6 = puVar16[3];
          puVar2 = (undefined4 *)(*plVar23 + (longlong)(int)plVar23[1] * 0x10);
          *puVar2 = *puVar16;
          puVar2[1] = uVar27;
          puVar2[2] = uVar5;
          puVar2[3] = uVar6;
          *(int *)(plVar23 + 1) = (int)plVar23[1] + 1;
        }
        lVar24 = lVar24 + -1;
        lVar25 = lVar25 + -0x20;
      } while (-1 < lVar24);
      unaff_R14 = (float *)unaff_RBP[-8];
      plVar21 = (longlong *)unaff_RBP[-7];
      unaff_R13 = (longlong *)unaff_RBP[-6];
    }
    if ((longlong *)unaff_RBP[0xe6] != unaff_RBP + 0x66) {
      FUN_142cadf00();
    }
    if ((longlong *)unaff_RBP[100] != unaff_RBP + 0x24) {
      FUN_142cadf00();
    }
    plVar23 = (longlong *)unaff_RBP[-4];
    iStack0000000000000038 = iStack0000000000000038 + 1;
    if (iStack000000000000003c <= iStack0000000000000038) {
      lVar25 = *unaff_RBP;
      lVar4 = unaff_RBP[1];
      lVar24 = unaff_RBP[-2];
      FUN_140652e70(in_stack_00000060,unaff_R15 + 0x21a);
      if (lVar24 != 0) {
        *(undefined1 *)(lVar24 + 0xd41) = uStack0000000000000030;
      }
      uVar27 = FUN_140652e70(unaff_R15 + 0x21a,unaff_RBP + 0xee);
      *(undefined1 *)(unaff_R15 + 0xcb) = uStack0000000000000032;
      *(undefined1 *)((longlong)unaff_R15 + 0x659) = uStack0000000000000033;
      *(undefined4 *)(unaff_R15 + 0xc2) = unaff_XMM14_Da;
      *(undefined1 *)((longlong)unaff_R15 + 0x652) = uStack0000000000000031;
      func_0x000140ca90c0(uVar27,uStack0000000000000031);
      lVar24 = unaff_R15[0x35b];
      *(undefined1 *)((longlong)unaff_R15 + 0x1a77) = uStack0000000000000034;
      unaff_R15[0x336] = in_stack_00000068;
      *(undefined4 *)(unaff_R15 + 0x337) = unaff_XMM13_Da;
      *(undefined4 *)(unaff_R15 + 0xf) = uStack0000000000000048;
      *(undefined4 *)((longlong)unaff_R15 + 0x7c) = uStack000000000000004c;
      *(undefined4 *)(unaff_R15 + 0x10) = unaff_XMM15_Da;
      *(undefined4 *)((longlong)unaff_R15 + 0x84) = unaff_XMM15_Db;
      *(undefined4 *)(unaff_R15 + 0x11) = unaff_XMM15_Dc;
      *(undefined4 *)((longlong)unaff_R15 + 0x8c) = unaff_XMM15_Dd;
      unaff_R15[0x12] = lVar25;
      unaff_R15[0x13] = lVar4;
      *(undefined4 *)unaff_RBP = unaff_XMM12_Da;
      *(undefined4 *)((longlong)unaff_RBP + 4) = unaff_XMM12_Db;
      *(undefined4 *)(unaff_RBP + 1) = unaff_XMM12_Dc;
      *(undefined4 *)((longlong)unaff_RBP + 0xc) = unaff_XMM12_Dd;
      SetCharacterControllerVelocity(lVar24);
      (**(code **)(*unaff_R15 + 0x98))();
      FUN_140620ee0(unaff_RBP + 0x124);
      if ((unaff_RBP[0x11b] != 0) && (-1 < *(int *)((longlong)unaff_RBP + 0x8e4))) {
        FUN_140578190(&PTR_PTR_143a01d18);
        *(uint *)((longlong)unaff_RBP + 0x8e4) = *(uint *)((longlong)unaff_RBP + 0x8e4) & 0x80000000
        ;
        unaff_RBP[0x11b] = 0;
      }
      *(undefined4 *)(unaff_RBP + 0x11c) = 0;
      if ((unaff_RBP[0x1f84] != 0) && (-1 < *(int *)((longlong)unaff_RBP + 0xfc2c))) {
        FUN_140578190(&PTR_PTR_143a01d18);
        *(uint *)((longlong)unaff_RBP + 0xfc2c) =
             *(uint *)((longlong)unaff_RBP + 0xfc2c) & 0x80000000;
        unaff_RBP[0x1f84] = 0;
      }
      *(undefined4 *)(unaff_RBP + 0x1f85) = 0;
      FUN_140ce9c00(unaff_RBP + 0x17c);
      FUN_1426c3d40(unaff_RBP[0x1fa6] ^ (ulonglong)&stack0x00000000);
      return;
    }
  } while( true );
}


// ===== sub_140cb5760 =====

/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Instruction at (ram,0x000140cb5ade) overlaps instruction at (ram,0x000140cb5adc)
    */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* The command-driven body update: input build */

void MoverUpdateCommand(longlong *param_1,float *param_2,longlong param_3)

{
  byte *pbVar1;
  uint *puVar2;
  undefined8 *puVar3;
  float fVar4;
  undefined1 uVar5;
  undefined4 uVar6;
  longlong lVar7;
  code *pcVar8;
  ulonglong uVar9;
  longlong lVar10;
  longlong lVar11;
  longlong lVar12;
  float fVar13;
  float fVar14;
  undefined1 uVar15;
  char cVar16;
  longlong lVar17;
  char *pcVar18;
  longlong *plVar19;
  float *pfVar20;
  undefined8 *puVar21;
  longlong lVar22;
  int iVar23;
  uint uVar24;
  ulonglong uVar25;
  ulonglong uVar26;
  int iVar27;
  undefined8 unaff_RBX;
  undefined1 *puVar28;
  undefined1 *puVar29;
  longlong *plVar30;
  undefined8 unaff_RDI;
  ulonglong uVar31;
  longlong *plVar32;
  uint uVar33;
  undefined8 unaff_R12;
  undefined8 unaff_R13;
  longlong lVar34;
  longlong *plVar35;
  uint uVar36;
  undefined8 unaff_R14;
  undefined8 unaff_R15;
  bool bVar37;
  float fVar38;
  undefined8 uVar39;
  undefined8 uVar40;
  undefined8 extraout_XMM0_Qb;
  undefined8 extraout_XMM0_Qb_00;
  undefined4 unaff_XMM6_Da;
  undefined4 uVar41;
  undefined4 unaff_XMM6_Db;
  undefined4 uVar42;
  undefined4 unaff_XMM6_Dc;
  undefined4 uVar43;
  undefined4 unaff_XMM6_Dd;
  undefined4 uVar44;
  undefined4 unaff_XMM7_Da;
  float fVar45;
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
  undefined4 unaff_XMM10_Da;
  undefined4 unaff_XMM10_Db;
  undefined4 unaff_XMM10_Dc;
  undefined4 unaff_XMM10_Dd;
  undefined4 unaff_XMM11_Da;
  undefined4 unaff_XMM11_Db;
  undefined4 unaff_XMM11_Dc;
  undefined4 unaff_XMM11_Dd;
  undefined4 unaff_XMM12_Da;
  undefined4 unaff_XMM12_Db;
  undefined4 unaff_XMM12_Dc;
  undefined4 unaff_XMM12_Dd;
  undefined4 unaff_XMM13_Da;
  undefined4 unaff_XMM13_Db;
  undefined4 unaff_XMM13_Dc;
  undefined4 unaff_XMM13_Dd;
  undefined4 unaff_XMM14_Da;
  undefined4 unaff_XMM14_Db;
  undefined4 unaff_XMM14_Dc;
  undefined4 unaff_XMM14_Dd;
  undefined4 unaff_XMM15_Da;
  undefined4 unaff_XMM15_Db;
  undefined4 unaff_XMM15_Dc;
  undefined4 unaff_XMM15_Dd;
  char acStackX_21 [7];
  undefined8 uStack_fe98;
  undefined8 uStack_fe90;
  undefined8 uStack_fe88;
  undefined8 uStack_fe80;
  uint uStack_fe78;
  int iStack_fe74;
  undefined8 uStack_fe70;
  undefined4 uStack_fe68;
  float *pfStack_fe58;
  longlong *plStack_fe50;
  longlong *plStack_fe48;
  undefined8 uStack_fe38;
  float fStack_fe30;
  float fStack_fe2c;
  undefined8 uStack_fe28;
  float fStack_fe20;
  float fStack_fe1c;
  undefined1 local_fe18 [16];
  float fStack_fe08;
  float fStack_fe04;
  float fStack_fe00;
  float fStack_fdfc;
  float fStack_fdf8;
  float fStack_fdf4;
  float fStack_fdf0;
  float fStack_fdec;
  undefined1 auStack_fde8 [16];
  float fStack_fdd8;
  float fStack_fdd4;
  float fStack_fdd0;
  undefined8 uStack_fd60;
  undefined4 uStack_fd58;
  int iStack_fd54;
  undefined2 uStack_fd50;
  undefined1 uStack_fd4e;
  undefined1 uStack_fd4d;
  undefined1 auStack_fd48 [16];
  undefined1 auStack_fd38 [16];
  undefined1 auStack_fd28 [16];
  undefined1 auStack_fd18 [16];
  undefined1 auStack_fd08 [16];
  undefined1 auStack_fcf8 [512];
  undefined1 *puStack_faf8;
  undefined8 uStack_faf0;
  undefined1 auStack_fae8 [1024];
  undefined1 *puStack_f6e8;
  undefined8 uStack_f6e0;
  undefined8 uStack_f6d8;
  undefined8 uStack_f6d0;
  undefined8 uStack_f6c8;
  undefined8 uStack_f6c0;
  undefined8 uStack_f6b8;
  undefined1 auStack_f6a8 [360];
  longlong lStack_f540;
  undefined4 uStack_f538;
  uint uStack_f534;
  undefined1 auStack_f4f8 [704];
  undefined1 auStack_f238 [61504];
  longlong lStack_1f8;
  undefined4 uStack_1f0;
  uint uStack_1ec;
  ulonglong local_e8;
  undefined8 uStack_18;
  
  uStack_18 = 0x140cb5775;
  lVar17 = __chkstk();
  lVar17 = -lVar17;
  puVar28 = &stack0xfffffffffffffff0 + lVar17;
  puVar29 = &stack0xfffffffffffffff0 + lVar17;
  local_e8 = _DAT_143ac5f40 ^ (ulonglong)(&stack0xfffffffffffffff0 + lVar17);
  *(undefined8 *)(&stack0x0000ff28 + lVar17) = unaff_RBX;
  *(undefined8 *)(&stack0x0000fef0 + lVar17) = unaff_RDI;
  *(undefined8 *)(&stack0x0000fee8 + lVar17) = unaff_R12;
  *(undefined8 *)(&stack0x0000fee0 + lVar17) = unaff_R13;
  *(undefined8 *)(&stack0x0000fed8 + lVar17) = unaff_R14;
  *(undefined8 *)(&stack0x0000fed0 + lVar17) = unaff_R15;
  lVar7 = param_1[1];
  *(undefined4 *)(&stack0x0000fec0 + lVar17) = unaff_XMM6_Da;
  *(undefined4 *)(&stack0x0000fec4 + lVar17) = unaff_XMM6_Db;
  *(undefined4 *)(&stack0x0000fec8 + lVar17) = unaff_XMM6_Dc;
  *(undefined4 *)(&stack0x0000fecc + lVar17) = unaff_XMM6_Dd;
  *(longlong *)(&stack0x00000050 + lVar17) = param_3;
  *(undefined4 *)(&stack0x0000feb0 + lVar17) = unaff_XMM7_Da;
  *(undefined4 *)(&stack0x0000feb4 + lVar17) = unaff_XMM7_Db;
  *(undefined4 *)(&stack0x0000feb8 + lVar17) = unaff_XMM7_Dc;
  *(undefined4 *)(&stack0x0000febc + lVar17) = unaff_XMM7_Dd;
  *(undefined4 *)(&stack0x0000fe60 + lVar17) = unaff_XMM12_Da;
  *(undefined4 *)(&stack0x0000fe64 + lVar17) = unaff_XMM12_Db;
  *(undefined4 *)(&stack0x0000fe68 + lVar17) = unaff_XMM12_Dc;
  *(undefined4 *)(&stack0x0000fe6c + lVar17) = unaff_XMM12_Dd;
  uVar26 = (lVar7 + 0x1e2421a4798a328U >> 0x22 | (lVar7 + 0x1e2421a4798a328U) * 0x40000000) ^
           0xe1379e3cb308170d;
  *(undefined4 *)(&stack0x0000fe50 + lVar17) = unaff_XMM13_Da;
  *(undefined4 *)(&stack0x0000fe54 + lVar17) = unaff_XMM13_Db;
  *(undefined4 *)(&stack0x0000fe58 + lVar17) = unaff_XMM13_Dc;
  *(undefined4 *)(&stack0x0000fe5c + lVar17) = unaff_XMM13_Dd;
  uVar26 = uVar26 >> 0x2b | uVar26 << 0x15;
  *(undefined4 *)(&stack0x0000fe40 + lVar17) = unaff_XMM14_Da;
  *(undefined4 *)(&stack0x0000fe44 + lVar17) = unaff_XMM14_Db;
  *(undefined4 *)(&stack0x0000fe48 + lVar17) = unaff_XMM14_Dc;
  *(undefined4 *)(&stack0x0000fe4c + lVar17) = unaff_XMM14_Dd;
  *(undefined4 *)(&stack0x0000fe30 + lVar17) = unaff_XMM15_Da;
  *(undefined4 *)(&stack0x0000fe34 + lVar17) = unaff_XMM15_Db;
  *(undefined4 *)(&stack0x0000fe38 + lVar17) = unaff_XMM15_Dc;
  *(undefined4 *)(&stack0x0000fe3c + lVar17) = unaff_XMM15_Dd;
  lVar7 = *(longlong *)(uVar26 + 0x28);
  *(undefined8 *)((longlong)&uStack_18 + lVar17) = 0x140cb585f;
  pfStack_fe58 = param_2;
  FUN_140ce9740(auStack_f238,uVar26,
                (lVar7 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914309,0);
  lVar7 = param_1[0x35b];
  *(undefined8 *)((longlong)&uStack_18 + lVar17) = 0x140cb586b;
  uVar39 = VariantPosition(lVar7);
  *(undefined8 *)((longlong)&uStack_18 + lVar17) = 0x140cb5882;
  FUN_140688cb0(auStack_f6a8,param_1 + 0x21a);
  if (*(char *)(param_2 + 0x13) != '\0') {
    *(undefined8 *)((longlong)&uStack_18 + lVar17) = 0x140cb589c;
    MoverRampVector(param_1,&uStack_fe28,param_1 + 0x21a);
    fStack_fe30 = fStack_fe20 + param_2[10];
    fStack_fe2c = fStack_fe1c + param_2[0xb];
    lVar7 = param_1[0x35b];
    uStack_fe38 = (longlong *)
                  CONCAT44(uStack_fe28._4_4_ + param_2[9],(float)uStack_fe28 + param_2[8]);
    *(undefined8 *)((longlong)&uStack_18 + lVar17) = 0x140cb58b9;
    SetCharacterControllerVelocity(lVar7,&uStack_fe38);
    if (DAT_1439b0d30 != '\0') {
      *(undefined1 **)((longlong)&uStack_18 + lVar17) = &LAB_140cb58d2;
      FUN_140ca2520(param_1 + 0x21a,param_2 + 8);
    }
    pcVar8 = *(code **)(*param_1 + 0x98);
    *(undefined1 **)((longlong)&uStack_18 + lVar17) = &LAB_140cb58de;
    (*pcVar8)(param_1);
  }
  cVar16 = *(char *)((longlong)param_1 + 0x1a77);
  acStackX_21[lVar17 + 3] = cVar16;
  if (cVar16 == '\0') {
    *(undefined8 *)(&stack0x00000058 + lVar17) = 0;
  }
  else {
    *(longlong *)(&stack0x00000058 + lVar17) = param_1[0x336];
  }
  cVar16 = *(char *)((longlong)param_1 + 0x652);
  fVar45 = *(float *)(param_1 + 0x96);
  fVar4 = param_2[0xc];
  iVar27 = (int)param_1[0xf];
  lVar11 = param_1[0xc2];
  lVar34 = *(longlong *)*(undefined1 (*) [16])(param_1 + 0x12);
  uVar42 = *(undefined4 *)((longlong)param_1 + 0x94);
  lVar22 = param_1[0x13];
  uVar44 = *(undefined4 *)((longlong)param_1 + 0x9c);
  local_fe18 = *(undefined1 (*) [16])(param_1 + 0x12);
  lVar12 = param_1[0x337];
  lVar7 = param_1[0x10];
  lVar10 = param_1[0x11];
  acStackX_21[lVar17 + 1] = (char)param_1[0xcb];
  acStackX_21[lVar17 + 2] = *(char *)((longlong)param_1 + 0x659);
  *(float *)(param_1 + 0xc2) = fVar45 * fVar4;
  *(undefined4 *)(&stack0x0000003c + lVar17) = *(undefined4 *)((longlong)param_1 + 0x7c);
  *(undefined1 *)((longlong)param_1 + 0x652) = *(undefined1 *)((longlong)param_2 + 0x4b);
  *(undefined2 *)(param_1 + 0xcb) = 0x101;
  uVar5 = *(undefined1 *)((longlong)param_2 + 0x4b);
  acStackX_21[lVar17] = cVar16;
  *(int *)(&stack0x00000038 + lVar17) = iVar27;
  *(undefined8 *)((longlong)&uStack_18 + lVar17) = 0x140cb599b;
  func_0x000140ca90c0(param_1,uVar5);
  uVar26 = (param_1[1] + 0x1e2421a4798a328U >> 0x22 | (param_1[1] + 0x1e2421a4798a328U) * 0x40000000
           ) ^ 0xe1379e3cb308170d;
  uVar31 = uVar26 >> 0x2b | uVar26 << 0x15;
  *(undefined8 *)((longlong)&uStack_18 + lVar17) = 0x140cb59d0;
  func_0x000140d4d010(&stack0x00000040 + lVar17,&stack0x00000048 + lVar17,&stack0x0000002c + lVar17,
                      &stack0x00000028 + lVar17);
  uVar41 = *(undefined4 *)(&stack0x0000002c + lVar17);
  uVar26 = *(ulonglong *)(&stack0x00000040 + lVar17);
  uVar9 = *(ulonglong *)(uVar31 + 0x110 + (ulonglong)*(uint *)(&stack0x00000028 + lVar17) * 8);
  uVar25 = *(ulonglong *)(&stack0x00000048 + lVar17) & uVar9;
  uVar25 = uVar25 - (uVar25 >> 1 & 0x5555555555555555);
  uVar25 = (uVar25 >> 2 & 0x3333333333333333) + (uVar25 & 0x3333333333333333);
  uVar25 = *(ulonglong *)
            (*(longlong *)(uVar31 + 0x80) +
            ((((uVar25 >> 4) + uVar25 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)*(uint *)(&stack0x00000028 + lVar17) + 0x130 + uVar31))
            * 8);
  bVar37 = false;
  uVar25 = ((uVar25 >> 0x38 | uVar25 << 8) + 0x4d79452d486f9431 ^
            *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
           (ulonglong)DAT_1438480f3;
  *(ulonglong *)(&stack0x00000030 + lVar17) = uVar25;
  *(undefined8 *)((longlong)&uStack_18 + lVar17) = 0x140cb5ab4;
  pcVar18 = (char *)DecodeKeyInPlace(&stack0x00000030 + lVar17);
  if (bVar37) {
    if (bVar37) {
LAB_140cb5aef:
      uVar25 = *(ulonglong *)(&stack0x00000030 + lVar17);
      goto code_r0x000140cb5af4;
    }
    iVar27 = (int)*(undefined8 *)(&stack0xfffffffffffffff0 + lVar17);
    puVar28 = &stack0xfffffffffffffff8 + lVar17;
    if ('D' < (char)-(char)pcVar18) {
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    }
  }
  else {
    if (!bVar37) goto LAB_140cb5aef;
    *pcVar18 = *pcVar18 + (char)pcVar18;
  }
  *(undefined8 *)(puVar28 + -8) = 0x26;
  *(undefined8 *)(puVar28 + -0x10) = 0x140cb5ad9;
  FUN_140cbeaa6();
  puVar29 = puVar28 + -0x10;
  *(undefined8 *)(puVar28 + -0x10) = 0x5a;
  iVar27 = (int)CONCAT71((uint7)(uint3)((uint)(CONCAT31((int3)((uint)(iVar27 + 0x7ebf01f9) >> 8),
                                                        (char)(iVar27 + 0x7ebf01f9) + -0x2b) + -0x7a
                                              ) >> 8),0xa3);
  pbVar1 = (byte *)(CONCAT71((int7)(uVar25 >> 8),-(char)uVar25) + -0x588c2514);
  *pbVar1 = (char)uVar25 != '\0' | *pbVar1 << 1;
  uVar25 = (ulonglong)*(uint *)(puVar28 + 0x30);
code_r0x000140cb5af4:
  puVar29[0x30] = 0;
  uStack_fe28 = (uVar25 << 0x2b | uVar25 >> 0x15) &
                (longlong)-(int)((uVar26 & uVar9) >> ((byte)uVar41 & 0x3f));
  if (uStack_fe28 != 0) {
    puVar29[0x30] = *(undefined1 *)(uStack_fe28 + 0xd41);
    *(undefined1 *)(uStack_fe28 + 0xd41) = 1;
  }
  fVar14 = _DAT_143058fc0;
  fVar13 = _DAT_142f85108;
  fVar4 = _DAT_142f7aae4;
  fVar45 = param_2[0xd];
  fVar38 = 1.4013e-45;
  if (param_2[0xe] != 0.0) {
    fVar38 = param_2[0xe];
  }
  *(float *)(puVar29 + 0x3c) = fVar38;
  *(undefined4 *)(puVar29 + 0x38) = 0;
  fVar45 = fVar45 / (float)(int)fVar38;
  uVar41 = (int)lVar34;
  uVar43 = (int)lVar22;
  if (0 < (int)fVar38) {
    plVar35 = (longlong *)(param_3 + 0x470);
    *(undefined4 *)(puVar29 + 0xfeb0) = unaff_XMM8_Da;
    *(undefined4 *)(puVar29 + 0xfeb4) = unaff_XMM8_Db;
    *(undefined4 *)(puVar29 + 0xfeb8) = unaff_XMM8_Dc;
    *(undefined4 *)(puVar29 + 0xfebc) = unaff_XMM8_Dd;
    puVar2 = (uint *)(param_1 + 0x21a);
    uStack_fe38 = (longlong *)(param_3 + 0x680);
    *(undefined4 *)(puVar29 + 0xfea0) = unaff_XMM9_Da;
    *(undefined4 *)(puVar29 + 0xfea4) = unaff_XMM9_Db;
    *(undefined4 *)(puVar29 + 0xfea8) = unaff_XMM9_Dc;
    *(undefined4 *)(puVar29 + 0xfeac) = unaff_XMM9_Dd;
    plVar30 = (longlong *)(*(longlong *)(puVar29 + 0x60) + 0x890);
    *(undefined4 *)(puVar29 + 0xfe90) = unaff_XMM10_Da;
    *(undefined4 *)(puVar29 + 0xfe94) = unaff_XMM10_Db;
    *(undefined4 *)(puVar29 + 0xfe98) = unaff_XMM10_Dc;
    *(undefined4 *)(puVar29 + 0xfe9c) = unaff_XMM10_Dd;
    *(undefined4 *)(puVar29 + 0xfe80) = unaff_XMM11_Da;
    *(undefined4 *)(puVar29 + 0xfe84) = unaff_XMM11_Db;
    *(undefined4 *)(puVar29 + 0xfe88) = unaff_XMM11_Dc;
    *(undefined4 *)(puVar29 + 0xfe8c) = unaff_XMM11_Dd;
    plStack_fe50 = plVar30;
    plStack_fe48 = plVar35;
    do {
      plVar32 = uStack_fe38;
      *(int *)(param_1 + 0xf) = (int)param_1[0x2a4];
      *(undefined4 *)((longlong)param_1 + 0x7c) = *(undefined4 *)((longlong)param_1 + 0x1524);
      param_1[0x10] = param_1[0x228];
      param_1[0x11] = param_1[0x229];
      *(undefined8 *)(puVar29 + -8) = 0x140cb5c08;
      plVar19 = (longlong *)MoverRampVector(param_1,auStack_fd48,puVar2);
      lVar17 = plVar19[1];
      param_1[0x12] = *plVar19;
      param_1[0x13] = lVar17;
      *(undefined8 *)(puVar29 + -8) = 0x140cb5c1b;
      SubmitMoverPhysicsCommand(param_1);
      uVar5 = *(undefined1 *)(param_2 + 0x12);
      uStack_fe78 = _DAT_1441880e8;
      uStack_fe70 = _DAT_143110810;
      *(undefined8 *)(puVar29 + 0x70) = 0;
      *(undefined8 *)(puVar29 + 0x78) = 0;
      uStack_fe98 = 0;
      uStack_fe90 = 0;
      uStack_fe88 = 0;
      uStack_fe80 = 0;
      iStack_fe74 = 0;
      uStack_fe68 = 0;
      *(undefined8 *)(puVar29 + -8) = 0x140cb5c5d;
      FUN_140cc0700(param_1);
      *(undefined8 *)(puVar29 + -8) = 0x140cb5c6a;
      FUN_140cb63c0(param_1,puVar29 + 0x70);
      if ((uStack_fe78 == _DAT_1441880e8) || ((uStack_fe78 & 0x1fffffff) == 0x1fffffff)) {
        uStack_fe88 = 0;
        uStack_fe80 = 0;
LAB_140cb5ce9:
        uStack_fe68 = uStack_fe68 & 0xffffff;
      }
      else {
        if ((uStack_fe78 == *(uint *)(param_1 + 0x2a4)) &&
           (iStack_fe74 == *(int *)((longlong)param_1 + 0x1524))) {
          *(undefined8 *)(puVar29 + -8) = 0x140cb5ca6;
          MoverWishWorldPoint(puVar2,&fStack_fdf8);
          lVar17 = param_1[0x35b];
          *(undefined8 *)(puVar29 + -8) = 0x140cb5cb2;
          uVar40 = VariantPosition(lVar17);
          *(undefined8 *)(puVar29 + -8) = 0x140cb5cc4;
          MoverRampVector(param_1,&fStack_fe08,puVar2);
          uStack_fe88 = CONCAT44(fStack_fdf4 - ((float)((ulonglong)uVar40 >> 0x20) - fStack_fe04),
                                 fStack_fdf8 - ((float)uVar40 - fStack_fe08));
          uStack_fe80 = CONCAT44(fStack_fdec -
                                 ((float)((ulonglong)extraout_XMM0_Qb_00 >> 0x20) - fStack_fdfc),
                                 fStack_fdf0 - ((float)extraout_XMM0_Qb_00 - fStack_fe00));
          goto LAB_140cb5ce9;
        }
        uStack_fe68 = CONCAT13(1,(undefined3)uStack_fe68);
        uStack_fe88 = 0;
        uStack_fe80 = 0;
      }
      *(undefined8 *)(puVar29 + -8) = 0x140cb5cfd;
      FUN_140cbaee0(param_1,&uStack_fe78,&iStack_fe74);
      if (uStack_fe68._3_1_ != '\0') {
        *(undefined8 *)(puVar29 + -8) = 0x140cb5d12;
        pfVar20 = (float *)FUN_140c9f110(puVar2,auStack_fd38);
        fVar38 = (float)param_1[0x1d] * fVar13;
        uStack_fe68 = uStack_fe68 & 0xffffff;
        uStack_fe88 = CONCAT44(fVar38 * pfVar20[1],fVar38 * *pfVar20);
        uStack_fe80 = CONCAT44(fVar38 * pfVar20[3],fVar38 * pfVar20[2]);
      }
      uVar15 = (undefined1)uStack_fe68;
      puVar29[0x28] = uStack_fe68._1_1_;
      puVar29[0x20] = uVar5;
      *(undefined8 *)(puVar29 + -8) = 0x140cb5d56;
      FUN_140cc1440(param_1,&uStack_fe98,uVar15,0);
      uStack_fd60 = 0;
      uStack_fd58 = 0xffffffff;
      uStack_fd50 = 1;
      uStack_fd4d = 1;
      if (fVar4 < *(float *)((longlong)param_1 + 0x10ec)) {
        iStack_fd54 = (int)(fVar14 / *(float *)((longlong)param_1 + 0x10ec));
        if (iStack_fd54 < 1) {
          iStack_fd54 = 1;
        }
        else if (0x14 < iStack_fd54) {
          iStack_fd54 = 0x14;
        }
      }
      else {
        iStack_fd54 = 0x14;
      }
      uStack_fd4e = 1;
      *(undefined8 *)(puVar29 + -8) = 0x140cb5dd9;
      FUN_140cba030(param_1,auStack_fde8,&DAT_14418a278,puVar29 + 0x70);
      *(undefined8 *)(puVar29 + -8) = 0x140cb5de8;
      MoverWishSpring(param_1,auStack_fde8,fVar45);
      if (*(int *)(puVar29 + 0x38) == 0) {
        *(undefined8 *)(puVar29 + -8) = 0x140cb5dfb;
        FUN_140ca2740(puVar2,param_2 + 4);
        if (DAT_1439b0920 == '\0') {
LAB_140cb5e45:
          *(undefined8 *)(puVar29 + -8) = 0x140cb5e4d;
          func_0x000140ca9120();
        }
        else if ((char)uStack_fd50 != '\0') {
          *(undefined8 *)(puVar29 + -8) = 0x140cb5e20;
          pfVar20 = (float *)FUN_140c9f300(puVar2,auStack_fd28);
          if (fVar4 < fStack_fdd4 * pfVar20[1] + fStack_fdd8 * *pfVar20 + fStack_fdd0 * pfVar20[2])
          goto LAB_140cb5e45;
        }
      }
      else {
        if (*(char *)((longlong)param_2 + 0x4a) != '\0') {
          *(undefined8 *)(puVar29 + -8) = 0x140cb5e62;
          FUN_140cb2010(param_1,auStack_fde8);
        }
        if ((*(char *)((longlong)param_2 + 0x49) != '\0') && ((*puVar2 & 0x80000c) == 0)) {
          lVar17 = param_1[0xbf];
          uVar41 = *(undefined4 *)((longlong)param_1 + 0x5f4);
          *(undefined4 *)(puVar29 + 0x20) = *(undefined4 *)((longlong)param_1 + 0x5fc);
          *(undefined8 *)(puVar29 + -8) = 0x140cb5e9e;
          FUN_140cb3cf0(param_1,auStack_fde8,uVar41,(int)lVar17);
        }
        if (0.0 < param_2[0xc]) {
          *(undefined8 *)(puVar29 + -8) = 0x140cb5eb4;
          FUN_140cb2b00(param_1,auStack_fde8,fVar45);
        }
      }
      if (((_DAT_14328cd40 != *param_2) || (_DAT_14328cd44 != param_2[1])) ||
         (_DAT_14328cd48 != param_2[2])) {
        *(undefined8 *)(puVar29 + -8) = 0x140cb5eeb;
        FUN_140ca2740(puVar2,param_2);
      }
      puStack_faf8 = auStack_fcf8;
      puStack_f6e8 = auStack_fae8;
      uStack_f6b8 = 0;
      uStack_faf0 = 0x10;
      uStack_f6e0 = 0x20;
      uStack_f6d8 = _DAT_142f84a00;
      uStack_f6d0 = _UNK_142f84a08;
      uStack_f6c8 = _DAT_142f84a00;
      uStack_f6c0 = _UNK_142f84a08;
      *(undefined8 *)(puVar29 + -8) = 0x140cb5f51;
      FUN_140cbf950(param_1,auStack_fde8,fVar45);
      *(undefined8 *)(puVar29 + -8) = 0x140cb5f60;
      puVar21 = (undefined8 *)MoverWishWorldPoint(puVar2,auStack_fd18);
      if (*(int *)((longlong)plVar35 + 0xc) * 2 >> 1 < (int)plVar35[1] + 1) {
        *(undefined8 *)(puVar29 + -8) = 0x140cb5f7d;
        cVar16 = FUN_1405c6a00(plVar35);
        if (cVar16 != '\0') goto LAB_140cb5f81;
      }
      else {
LAB_140cb5f81:
        uVar40 = puVar21[1];
        puVar3 = (undefined8 *)(*plVar35 + (longlong)(int)plVar35[1] * 0x10);
        *puVar3 = *puVar21;
        puVar3[1] = uVar40;
        *(int *)(plVar35 + 1) = (int)plVar35[1] + 1;
      }
      *(undefined8 *)(puVar29 + -8) = 0x140cb5fa6;
      puVar21 = (undefined8 *)FUN_140c9f300(puVar2,auStack_fd08);
      if (*(int *)((longlong)plVar32 + 0xc) * 2 >> 1 < (int)plVar32[1] + 1) {
        *(undefined8 *)(puVar29 + -8) = 0x140cb5fc5;
        cVar16 = FUN_1405c6a00(plVar32);
        if (cVar16 != '\0') goto LAB_140cb5fc9;
      }
      else {
LAB_140cb5fc9:
        uVar40 = puVar21[1];
        puVar3 = (undefined8 *)(*plVar32 + (longlong)(int)plVar32[1] * 0x10);
        *puVar3 = *puVar21;
        puVar3[1] = uVar40;
        *(int *)(plVar32 + 1) = (int)plVar32[1] + 1;
      }
      if (*(int *)((longlong)plVar30 + 0xc) * 2 >> 1 < (int)plVar30[1] + 1) {
        *(undefined8 *)(puVar29 + -8) = 0x140cb5ff9;
        cVar16 = FUN_140cc1f60(plVar30);
        if (cVar16 != '\0') goto LAB_140cb6001;
        plVar32 = (longlong *)0x0;
      }
      else {
LAB_140cb6001:
        lVar17 = *plVar30;
        lVar34 = (longlong)(int)plVar30[1] * 0x210;
        *(longlong *)(lVar34 + lVar17) = lVar17 + 0x10 + lVar34;
        *(undefined4 *)(lVar34 + 8 + lVar17) = 0;
        *(undefined4 *)(lVar34 + 0xc + lVar17) = 0x80000020;
        plVar32 = (longlong *)((longlong)(int)plVar30[1] * 0x210 + *plVar30);
        *(int *)(plVar30 + 1) = (int)plVar30[1] + 1;
      }
      lVar17 = (longlong)(uStack_f6e0._4_4_ + -1);
      *(longlong *)(puVar29 + 0x40) = lVar17;
      if (-1 < uStack_f6e0._4_4_ + -1) {
        lVar34 = lVar17 << 5;
        do {
          iVar27 = *(int *)((longlong)plVar32 + 0xc) * 2;
          uVar36 = (int)plVar32[1] + 1;
          iVar23 = iVar27 >> 1;
          *(undefined1 **)(puVar29 + 0x50) = puStack_f6e8;
          if (iVar23 < (int)uVar36) {
            uVar24 = uVar36;
            if ((iVar23 != 0) && (uVar24 = iVar23 + (iVar27 >> 2), (int)uVar24 < (int)uVar36)) {
              uVar24 = uVar36;
            }
            *(undefined8 *)(puVar29 + -8) = 0x140cb60af;
            lVar22 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar24 << 4,1);
            if (lVar22 != 0) {
              uVar36 = 0;
LAB_140cb60d9:
              lVar17 = *plVar32;
              uVar33 = *(uint *)(plVar32 + 1);
              if ((int)uVar24 < (int)*(uint *)(plVar32 + 1)) {
                uVar33 = uVar24;
              }
              *(undefined8 *)(puVar29 + -8) = 0x140cb60f3;
              lVar22 = FUN_142efe2b0(lVar22,lVar17,(longlong)(int)uVar33 << 4);
              iVar27 = *(int *)((longlong)plVar32 + 0xc);
              *(longlong *)(puVar29 + 0x58) = lVar22;
              if (-1 < iVar27) {
                lVar17 = *plVar32;
                *(undefined8 *)(puVar29 + -8) = 0x140cb610d;
                FUN_140578190(&PTR_PTR_143a01d18,lVar17);
                lVar22 = *(longlong *)(puVar29 + 0x58);
              }
              *(uint *)(plVar32 + 1) = uVar33;
              lVar17 = *(longlong *)(puVar29 + 0x40);
              *(uint *)((longlong)plVar32 + 0xc) = uVar24 & 0x7fffffff | uVar36 << 0x1f;
              *plVar32 = lVar22;
              goto LAB_140cb612c;
            }
            lVar22 = *plVar32;
            uVar36 = *(uint *)((longlong)plVar32 + 0xc) >> 0x1f;
            uVar24 = (int)(*(uint *)((longlong)plVar32 + 0xc) * 2) >> 1;
            if (lVar22 != 0) goto LAB_140cb60d9;
          }
          else {
LAB_140cb612c:
            uVar40 = ((undefined8 *)(*(longlong *)(puVar29 + 0x50) + lVar34))[1];
            puVar21 = (undefined8 *)(*plVar32 + (longlong)(int)plVar32[1] * 0x10);
            *puVar21 = *(undefined8 *)(*(longlong *)(puVar29 + 0x50) + lVar34);
            puVar21[1] = uVar40;
            *(int *)(plVar32 + 1) = (int)plVar32[1] + 1;
          }
          lVar17 = lVar17 + -1;
          lVar34 = lVar34 + -0x20;
          *(longlong *)(puVar29 + 0x40) = lVar17;
          plVar30 = plStack_fe50;
          plVar35 = plStack_fe48;
          param_2 = pfStack_fe58;
        } while (-1 < lVar17);
      }
      if (puStack_f6e8 != auStack_fae8) {
        *(undefined8 *)(puVar29 + -8) = 0x140cb6180;
        FUN_142cadf00();
      }
      if (puStack_faf8 != auStack_fcf8) {
        *(undefined8 *)(puVar29 + -8) = 0x140cb6198;
        FUN_142cadf00();
      }
      iVar27 = *(int *)(puVar29 + 0x38);
      *(int *)(puVar29 + 0x38) = iVar27 + 1;
    } while (iVar27 + 1 < *(int *)(puVar29 + 0x3c));
    iVar27 = *(int *)(puVar29 + 0x48);
    param_3 = *(longlong *)(puVar29 + 0x60);
    cVar16 = puVar29[0x31];
    uVar41 = local_fe18._0_4_;
    uVar42 = local_fe18._4_4_;
    uVar43 = local_fe18._8_4_;
    uVar44 = local_fe18._12_4_;
  }
  uVar26 = uStack_fe28;
  *(undefined8 *)(puVar29 + -8) = 0x140cb61fc;
  FUN_140652e70(param_3,param_1 + 0x21a);
  if (uVar26 != 0) {
    *(undefined1 *)(uVar26 + 0xd41) = puVar29[0x30];
  }
  *(undefined8 *)(puVar29 + -8) = 0x140cb6237;
  FUN_140652e70(param_1 + 0x21a,auStack_f6a8);
  *(undefined1 *)(param_1 + 0xcb) = puVar29[0x32];
  *(undefined1 *)((longlong)param_1 + 0x659) = puVar29[0x33];
  *(int *)(param_1 + 0xc2) = (int)lVar11;
  *(char *)((longlong)param_1 + 0x652) = cVar16;
  *(undefined8 *)(puVar29 + -8) = 0x140cb626b;
  func_0x000140ca90c0(param_1,cVar16);
  lVar17 = param_1[0x35b];
  *(undefined1 *)((longlong)param_1 + 0x1a77) = puVar29[0x34];
  param_1[0x336] = *(longlong *)(puVar29 + 0x68);
  uVar6 = *(undefined4 *)(puVar29 + 0x4c);
  *(int *)(param_1 + 0x337) = (int)lVar12;
  *(int *)(param_1 + 0xf) = iVar27;
  *(undefined4 *)((longlong)param_1 + 0x7c) = uVar6;
  param_1[0x10] = lVar7;
  param_1[0x11] = lVar10;
  *(undefined4 *)(param_1 + 0x12) = uVar41;
  *(undefined4 *)((longlong)param_1 + 0x94) = uVar42;
  *(undefined4 *)(param_1 + 0x13) = uVar43;
  *(undefined4 *)((longlong)param_1 + 0x9c) = uVar44;
  local_fe18._8_4_ = (int)extraout_XMM0_Qb;
  local_fe18._0_8_ = uVar39;
  local_fe18._12_4_ = (int)((ulonglong)extraout_XMM0_Qb >> 0x20);
  *(undefined8 *)(puVar29 + -8) = 0x140cb62bd;
  SetCharacterControllerVelocity(lVar17,local_fe18);
  pcVar8 = *(code **)(*param_1 + 0x98);
  *(undefined8 *)(puVar29 + -8) = 0x140cb62c9;
  (*pcVar8)(param_1);
  *(undefined8 *)(puVar29 + -8) = 0x140cb62d5;
  FUN_140620ee0(auStack_f4f8);
  if ((lStack_f540 != 0) && (-1 < (int)uStack_f534)) {
    *(undefined8 *)(puVar29 + -8) = 0x140cb6342;
    FUN_140578190(&PTR_PTR_143a01d18);
    uStack_f534 = uStack_f534 & 0x80000000;
    lStack_f540 = 0;
  }
  uStack_f538 = 0;
  if ((lStack_1f8 != 0) && (-1 < (int)uStack_1ec)) {
    *(undefined8 *)(puVar29 + -8) = 0x140cb637a;
    FUN_140578190(&PTR_PTR_143a01d18);
    uStack_1ec = uStack_1ec & 0x80000000;
    lStack_1f8 = 0;
  }
  uStack_1f0 = 0;
  *(undefined8 *)(puVar29 + -8) = 0x140cb639d;
  FUN_140ce9c00(auStack_f238);
  *(undefined8 *)(puVar29 + -8) = 0x140cb63ac;
  FUN_1426c3d40(local_e8 ^ (ulonglong)puVar29);
  return;
}


