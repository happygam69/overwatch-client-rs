
// WARNING: Control flow encountered bad instruction data
// WARNING: Instruction at (ram,0x000140cb7877) overlaps instruction at (ram,0x000140cb7872)
// 
// WARNING: Removing unreachable block (ram,0x000140cd070a)
// WARNING: Removing unreachable block (ram,0x000140cb7ac7)
// WARNING: Removing unreachable block (ram,0x000140cb7b42)
// WARNING: Removing unreachable block (ram,0x000140cb7ae0)
// WARNING: Removing unreachable block (ram,0x000140cd061d)
// WARNING: Removing unreachable block (ram,0x000140cd0708)
// WARNING: Removing unreachable block (ram,0x000140cd070b)
// WARNING: Removing unreachable block (ram,0x000140cb7ae6)
// WARNING: Removing unreachable block (ram,0x000140cb7aea)
// WARNING: Removing unreachable block (ram,0x000140cd06da)
// WARNING: Removing unreachable block (ram,0x000140cd0710)
// WARNING: Removing unreachable block (ram,0x000140cd072c)
// WARNING: Removing unreachable block (ram,0x000140cd137b)
// WARNING: Removing unreachable block (ram,0x000140cb785f)
// WARNING: Removing unreachable block (ram,0x000140cb7870)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_140cb7700(ulonglong param_1,undefined8 param_2,float param_3)

{
  undefined1 uVar1;
  undefined8 uVar2;
  undefined2 uVar3;
  longlong lVar4;
  char cVar11;
  ulonglong uVar5;
  undefined4 extraout_var;
  int *piVar6;
  char *pcVar7;
  longlong lVar8;
  uint *puVar9;
  longlong *plVar10;
  byte bVar12;
  undefined2 uVar13;
  ulonglong *puVar14;
  code *UNRECOVERED_JUMPTABLE;
  uint in_EDX;
  ulonglong uVar15;
  ulonglong uVar16;
  int iVar17;
  undefined8 unaff_RBX;
  int *piVar18;
  undefined1 *puVar19;
  undefined8 *puVar20;
  ulonglong uVar21;
  uint uVar22;
  longlong *plVar23;
  uint uVar24;
  ulonglong uVar25;
  int in_R11D;
  bool bVar26;
  byte bVar27;
  char cVar28;
  char cVar29;
  undefined4 uVar30;
  float fVar31;
  float fVar32;
  float fVar33;
  undefined4 uVar34;
  undefined4 in_XMM1_Dc;
  undefined4 in_XMM1_Dd;
  float fVar35;
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  undefined4 in_XMM5_Da;
  float fVar40;
  undefined4 in_XMM5_Db;
  undefined4 in_XMM5_Dc;
  undefined4 in_XMM5_Dd;
  undefined4 unaff_XMM6_Da;
  float fVar41;
  undefined4 unaff_XMM6_Db;
  undefined4 unaff_XMM6_Dc;
  undefined4 unaff_XMM6_Dd;
  float fVar42;
  undefined4 unaff_XMM8_Da;
  undefined4 unaff_XMM8_Db;
  undefined4 unaff_XMM8_Dc;
  undefined4 unaff_XMM8_Dd;
  undefined4 unaff_XMM10_Da;
  undefined4 unaff_XMM10_Db;
  undefined4 unaff_XMM10_Dc;
  undefined4 unaff_XMM10_Dd;
  float fVar43;
  undefined4 unaff_XMM12_Da;
  undefined4 unaff_XMM12_Db;
  undefined4 unaff_XMM12_Dc;
  undefined4 unaff_XMM12_Dd;
  undefined4 unaff_XMM13_Da;
  float fVar44;
  undefined4 unaff_XMM13_Db;
  undefined4 unaff_XMM13_Dc;
  undefined4 unaff_XMM13_Dd;
  undefined4 unaff_XMM14_Da;
  float fVar45;
  undefined4 unaff_XMM14_Db;
  undefined4 unaff_XMM14_Dc;
  undefined4 unaff_XMM14_Dd;
  undefined4 unaff_XMM15_Da;
  undefined4 unaff_XMM15_Db;
  undefined4 unaff_XMM15_Dc;
  undefined4 unaff_XMM15_Dd;
  uint local_res10 [2];
  byte local_res18 [8];
  ulonglong local_res20;
  undefined8 uStack_a8;
  undefined1 *local_a0;
  undefined1 auStack_98 [32];
  undefined1 auStack_78 [8];
  ulonglong uStack_70;
  ulonglong local_68;
  undefined1 local_60;
  undefined7 uStack_5f;
  undefined1 uStack_58;
  undefined7 uStack_57;
  ulonglong auStack_50 [3];
  
  uVar34 = (undefined4)((ulonglong)param_2 >> 0x20);
  fVar31 = (float)param_2;
  puVar20 = (undefined8 *)auStack_98;
  if (in_EDX != 4) {
    return (ulonglong)(in_EDX & 0xffff);
  }
  local_a0 = (undefined1 *)0x140cb775d;
  func_0x000140c59d10(&local_68,&local_60,local_res18,local_res10);
  uVar5 = *(ulonglong *)(param_1 + 0x110 + (ulonglong)local_res10[0] * 8);
  uVar15 = uVar5 & CONCAT71(uStack_5f,local_60);
  iVar17 = (int)((uVar5 & local_68) >> ((byte)local_res18._0_4_ & 0x3f));
  uVar15 = uVar15 - (uVar15 >> 1 & 0x5555555555555555);
  uVar5 = (uVar15 >> 2 & 0x3333333333333333) + (uVar15 & 0x3333333333333333);
  uVar5 = *(ulonglong *)
           (*(longlong *)(param_1 + 0x80) +
           ((((uVar5 >> 4) + uVar5 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res10[0] + 0x130 + param_1)) * 8);
  puVar14 = &local_res20;
  bVar26 = false;
  uVar5 = ((uVar5 >> 0x38 | uVar5 << 8) + 0x4d79452d486f9431 ^
           *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
          (ulonglong)DAT_1438480f3;
  local_a0 = (undefined1 *)0x140cb783a;
  local_res20 = uVar5;
  func_0x000140543440();
  uVar30 = (undefined4)(uVar5 >> 0x20);
  if (bVar26) {
    if (bVar26) goto code_r0x000140cb787b;
    uVar30 = 0;
    unaff_RBX = CONCAT62((int6)((ulonglong)unaff_RBX >> 0x10),CONCAT11(0xf5,(char)unaff_RBX));
    param_1 = (ulonglong)((int)param_1 + 0xf273da5f);
code_r0x000140cb785a:
    param_1 = (ulonglong)((int)param_1 + 0x97ea8d65);
    piVar18 = (int *)CONCAT71((int7)((ulonglong)unaff_RBX >> 8),-(char)unaff_RBX);
    bVar27 = (byte)puVar14;
    uVar2 = rdtsc();
    uStack_a8 = CONCAT44(uVar30,(int)((ulonglong)uVar2 >> 0x20));
    piVar6 = (int *)CONCAT44(extraout_var,(int)uVar2);
    bVar26 = 0x99 < bVar27;
    bVar12 = bVar27 + 0x66;
    lVar8 = CONCAT71((int7)(CONCAT62((int6)((ulonglong)puVar14 >> 0x10),
                                     CONCAT11((char)((ulonglong)puVar14 >> 8) + -0x6b,bVar27)) >> 8)
                     ,bVar12);
    puVar20 = &uStack_a8;
    if (!bVar26 && bVar12 != 0) {
      bRam01010101448a0242 = bRam01010101448a0242 | bVar12;
      *(byte *)((longlong)piVar6 + -0x75) = *(byte *)((longlong)piVar6 + -0x75) | bVar12;
      *(undefined4 *)((longlong)piVar6 + -0x3f) = *(undefined4 *)((longlong)piVar6 + -0x3f);
      return (ulonglong)((uint)(byte)((char)uVar2 + 0x48) + *piVar18);
    }
    if (SCARRY1(bVar27,'f')) {
      uVar5 = (ulonglong)(uint)((int)uVar2 + *piVar6);
      pcVar7 = (char *)(uVar5 - 0x7b);
      *pcVar7 = *pcVar7 + bVar12;
      lVar4 = CONCAT17(uStack_58,uStack_5f);
      if (*pcVar7 != '\0') {
        uVar5 = (ulonglong)(*(int *)(lVar4 + 0x398) - 1U & 0x2aeaa2ab);
        uVar22 = *(uint *)(lVar8 + uVar5 * 4);
        if (-1 < (int)uVar22) {
          do {
            lVar8 = (ulonglong)uVar22 * 0x10;
            uVar5 = *(longlong *)(lVar4 + 0x388) + lVar8;
            if (*(int **)(*(longlong *)(lVar4 + 0x388) + 8 + lVar8) == piVar18) {
              plVar23 = (longlong *)(*(longlong *)(lVar4 + 0x390) + lVar8);
              if (plVar23 == (longlong *)0x0) {
                return uVar5;
              }
              local_a0 = auStack_98;
              if ((int)plVar23[1] <= (int)piVar18) {
                return uVar5;
              }
              do {
                uStack_5f = 0x140cc7ed2;
                uStack_58 = 0;
                uVar5 = FUN_140565eb0(0x3333333333333333,*plVar23 + (longlong)(int)piVar18 * 8);
                uVar22 = (int)piVar18 + 1;
                piVar18 = (int *)(ulonglong)uVar22;
              } while ((int)uVar22 < (int)plVar23[1]);
              return uVar5;
            }
            uVar22 = *(uint *)(uVar5 + 4);
          } while (-1 < (int)uVar22);
        }
      }
      return uVar5;
    }
    pcVar7 = (char *)(lVar8 + 0x458b48d6);
    cVar28 = *pcVar7;
    cVar11 = (char)((ulonglong)uVar2 >> 8);
    cVar29 = *pcVar7 - cVar11;
    *pcVar7 = cVar29 - bVar26;
    if (*pcVar7 == '\0' || (SBORROW1(cVar28,cVar11) != SBORROW1(cVar29,bVar26)) != *pcVar7 < '\0') {
      local_a0 = auStack_98;
      func_0x0001248cc0a0();
                    // WARNING: Bad instruction - Truncating control flow here
      halt_baddata();
    }
    *(char *)piVar6 = (char)*piVar6 + -(char)unaff_RBX;
    uVar5 = (ulonglong)uRam48def77f458b48d6;
    local_a0 = auStack_98;
  }
  else {
    if (bVar26) goto code_r0x000140cb785a;
code_r0x000140cb787b:
    iVar17 = -iVar17;
    uVar5 = local_res20;
  }
  if (((uVar5 << 0x2b | uVar5 >> 0x15) & (longlong)iVar17) != 0) {
LAB_140cb7b27:
    uVar5 = *(longlong *)(param_1 + 0x28) + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799;
    uVar1 = *(undefined1 *)(uVar5 + 0xb9e8ebfc25914311);
                    // WARNING: Subroutine does not return
    *(undefined8 *)((longlong)puVar20 + -8) = 0x140cb7b69;
    FUN_140567590(auStack_50,uVar1,uVar5 + 0xb9e8ebfc25914315);
  }
  *(undefined8 *)((longlong)puVar20 + -8) = 0x140cb78a5;
  uVar5 = FUN_140c5c980(param_1,0);
  puVar19 = (undefined1 *)puVar20;
  if (uVar5 != 0) {
    while( true ) {
      uVar22 = (uint)&local_res20;
      *(undefined8 *)(puVar19 + -8) = 0x140cb78c6;
      func_0x000140c59d10(&uStack_58,auStack_50,auStack_78);
      uVar25 = local_res20 & 0xffffffff;
      uVar15 = *(ulonglong *)(uVar5 + 0x110 + uVar25 * 8);
      uVar16 = uVar15 & auStack_50[0];
      uVar21 = (uVar15 & CONCAT71(uStack_57,uStack_58)) >> ((byte)auStack_78._0_4_ & 0x3f);
      uVar16 = uVar16 - (uVar16 >> 1 & 0x5555555555555555);
      uVar15 = (uVar16 >> 2 & 0x3333333333333333) + (uVar16 & 0x3333333333333333);
      uVar15 = *(ulonglong *)
                (*(longlong *)(uVar5 + 0x80) +
                ((((uVar15 >> 4) + uVar15 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
                (ulonglong)*(byte *)(uVar25 + 0x130 + uVar5)) * 8);
      uVar13 = (undefined2)((ulonglong)&uStack_70 >> 8);
      bVar12 = 0;
      uVar16 = ((uVar15 >> 0x38 | uVar15 << 8) + 0x4d79452d486f9431 ^
                *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
               (ulonglong)DAT_1438480f3;
      bVar27 = (longlong)uVar16 < 0;
      *(undefined8 *)(puVar19 + -8) = 0x140cb797b;
      uStack_70 = uVar16;
      pcVar7 = (char *)func_0x000140543440();
      uVar15 = uStack_70;
      puVar20 = (undefined8 *)puVar19;
      if (bVar12 == bVar27) {
        if (bVar12 == bVar27) goto code_r0x000140cb79b9;
        param_1 = param_1 + 1;
      }
      else if ((char)uVar16 < '\0' != (bool)(bVar27 & 1)) goto code_r0x000140cb79b9;
      iVar17 = (int)uVar5 + -0x51d282b2;
      *(ulonglong *)(puVar19 + -8) = uVar21;
      uVar3 = (undefined2)((uint)iVar17 >> 0x10);
      cVar28 = (char)iVar17;
      uVar5 = (ulonglong)CONCAT22(uVar3,CONCAT11((char)((uint)iVar17 >> 8) + -0x52,cVar28));
      *(ulonglong *)(puVar19 + -0x10) = uVar21;
      *(ulonglong *)(puVar19 + -0x18) = param_1;
      if ((char)uVar16 != '<') break;
      *pcVar7 = *pcVar7 + (char)pcVar7;
      pcVar7[-0x75] = pcVar7[-0x75] + (char)uVar13;
      puVar19 = puVar19 + -0x18;
    }
    uVar2 = *(undefined8 *)(puVar19 + -0x18);
    *(undefined8 *)(puVar19 + -0x18) = 0x140cb79a9;
    uVar30 = func_0x000140cc5161(CONCAT11((char)((ushort)uVar13 >> 8) + 'a',(char)uVar13),uVar2);
    cVar29 = SBORROW1(cVar28,-0x62);
    plVar23 = (longlong *)
              (ulonglong)CONCAT31((int3)(CONCAT22(uVar3,CONCAT11(0x95,cVar28)) >> 8),cVar28 + 'b');
    cVar28 = (char)(cVar28 + 'b') < '\0';
    uVar5 = rdtsc();
    *(undefined8 *)(puVar19 + -0x18) = 0x140cb79b3;
    uVar15 = func_0x000140cc4a1f(uVar30,uVar5 >> 0x20);
    puVar20 = (undefined8 *)(puVar19 + -0x10);
    if (cVar29 != cVar28) {
      if (fVar31 <= param_3) {
        fVar31 = param_3;
      }
      while (uVar24 = (int)uVar25 + 1, (int)uVar24 < in_R11D) {
        while( true ) {
          uVar25 = (ulonglong)uVar24;
          lVar8 = (longlong)(int)uVar24 * 0x38 + plVar23[0x10e];
          if ((*(uint *)(lVar8 + 0x1c) <= uVar22) && (uVar22 < *(uint *)(lVar8 + 0x20))) break;
          uVar24 = uVar24 + 1;
          if (in_R11D <= (int)uVar24) goto LAB_140cbeda6;
        }
        if (lVar8 == 0) break;
        if (*(uint *)(lVar8 + 0x28) < 0x2f) {
          UNRECOVERED_JUMPTABLE =
               (code *)(*(uint *)(uVar21 + 0xcbf510 + (longlong)(int)*(uint *)(lVar8 + 0x28) * 4) +
                       uVar21);
                    // WARNING: Could not recover jumptable at 0x000140cbd025. Too many branches
                    // WARNING: Treating indirect jump as call
          uVar5 = (*UNRECOVERED_JUMPTABLE)
                            (UNRECOVERED_JUMPTABLE,lVar8,*(undefined4 *)(puVar19 + 0x30));
          return uVar5;
        }
      }
LAB_140cbeda6:
      *(undefined4 *)(puVar19 + 0x250) = unaff_XMM6_Da;
      *(undefined4 *)(puVar19 + 0x254) = unaff_XMM6_Db;
      *(undefined4 *)(puVar19 + 600) = unaff_XMM6_Dc;
      *(undefined4 *)(puVar19 + 0x25c) = unaff_XMM6_Dd;
      *(undefined4 *)(puVar19 + 0x240) = unaff_XMM15_Da;
      *(undefined4 *)(puVar19 + 0x244) = unaff_XMM15_Db;
      *(undefined4 *)(puVar19 + 0x248) = unaff_XMM15_Dc;
      *(undefined4 *)(puVar19 + 0x24c) = unaff_XMM15_Dd;
      *(undefined4 *)(puVar19 + 0x230) = unaff_XMM14_Da;
      *(undefined4 *)(puVar19 + 0x234) = unaff_XMM14_Db;
      *(undefined4 *)(puVar19 + 0x238) = unaff_XMM14_Dc;
      *(undefined4 *)(puVar19 + 0x23c) = unaff_XMM14_Dd;
      *(undefined4 *)(puVar19 + 0x220) = unaff_XMM13_Da;
      *(undefined4 *)(puVar19 + 0x224) = unaff_XMM13_Db;
      *(undefined4 *)(puVar19 + 0x228) = unaff_XMM13_Dc;
      *(undefined4 *)(puVar19 + 0x22c) = unaff_XMM13_Dd;
      *(undefined4 *)(puVar19 + 0x200) = unaff_XMM12_Da;
      *(undefined4 *)(puVar19 + 0x204) = unaff_XMM12_Db;
      *(undefined4 *)(puVar19 + 0x208) = unaff_XMM12_Dc;
      *(undefined4 *)(puVar19 + 0x20c) = unaff_XMM12_Dd;
      *(undefined4 *)(puVar19 + 0x1f0) = unaff_XMM10_Da;
      *(undefined4 *)(puVar19 + 500) = unaff_XMM10_Db;
      *(undefined4 *)(puVar19 + 0x1f8) = unaff_XMM10_Dc;
      *(undefined4 *)(puVar19 + 0x1fc) = unaff_XMM10_Dd;
      *(float *)(puVar19 + 0x1e0) = fVar31;
      *(undefined4 *)(puVar19 + 0x1e4) = uVar34;
      *(undefined4 *)(puVar19 + 0x1e8) = in_XMM1_Dc;
      *(undefined4 *)(puVar19 + 0x1ec) = in_XMM1_Dd;
      *(undefined4 *)(puVar19 + 0x1d0) = unaff_XMM8_Da;
      *(undefined4 *)(puVar19 + 0x1d4) = unaff_XMM8_Db;
      *(undefined4 *)(puVar19 + 0x1d8) = unaff_XMM8_Dc;
      *(undefined4 *)(puVar19 + 0x1dc) = unaff_XMM8_Dd;
      *(undefined4 *)(puVar19 + 0x210) = in_XMM5_Da;
      *(undefined4 *)(puVar19 + 0x214) = in_XMM5_Db;
      *(undefined4 *)(puVar19 + 0x218) = in_XMM5_Dc;
      *(undefined4 *)(puVar19 + 0x21c) = in_XMM5_Dd;
      uVar24 = *(uint *)((longlong)plVar23 + 0x10e4);
      fVar31 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0x70)) {
        fVar31 = *(float *)(puVar19 + 0x70);
      }
      fVar32 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0x90)) {
        fVar32 = *(float *)(puVar19 + 0x90);
      }
      fVar36 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0xa0)) {
        fVar36 = *(float *)(puVar19 + 0xa0);
      }
      fVar39 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0xb0)) {
        fVar39 = *(float *)(puVar19 + 0xb0);
      }
      fVar37 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0xc0)) {
        fVar37 = *(float *)(puVar19 + 0xc0);
      }
      fVar41 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0xd0)) {
        fVar41 = *(float *)(puVar19 + 0xd0);
      }
      fVar42 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0xe0)) {
        fVar42 = *(float *)(puVar19 + 0xe0);
      }
      fVar40 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0xf0)) {
        fVar40 = *(float *)(puVar19 + 0xf0);
      }
      fVar38 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0x100)) {
        fVar38 = *(float *)(puVar19 + 0x100);
      }
      fVar45 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0x110)) {
        fVar45 = *(float *)(puVar19 + 0x110);
      }
      fVar43 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0x130)) {
        fVar43 = *(float *)(puVar19 + 0x130);
      }
      fVar44 = *(float *)(puVar19 + 0x120);
      if ((float)_DAT_1439b1230 <= *(float *)(puVar19 + 0x120)) {
        fVar44 = (float)_DAT_1439b1230;
      }
      if (fVar44 <= (float)_DAT_1439b1270) {
        fVar44 = (float)_DAT_1439b1270;
      }
      fVar35 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0x80)) {
        fVar35 = *(float *)(puVar19 + 0x80);
      }
      *(undefined1 (*) [16])(puVar19 + 0x80) = ZEXT416((uint)fVar35);
      fVar35 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0x10)) {
        fVar35 = *(float *)(puVar19 + 0x10);
      }
      *(undefined1 (*) [16])(puVar19 + 0x70) = ZEXT416((uint)fVar35);
      fVar35 = 0.0;
      if (0.0 <= *(float *)(puVar19 + 0x60)) {
        fVar35 = *(float *)(puVar19 + 0x60);
      }
      *(undefined1 (*) [16])(puVar19 + 0x60) = ZEXT416((uint)fVar35);
      if (uVar24 != 0xffffffff) {
        fVar35 = (1.0 / (float)_DAT_143871e08) * 320000.0;
        if (0.0 <= fVar35) {
          fVar35 = fVar35 + 0.5;
        }
        else {
          fVar35 = fVar35 - 0.5;
        }
        fVar33 = (1.0 / (float)_DAT_143871e08) * 1e+06;
        if (0.0 <= fVar33) {
          fVar33 = fVar33 + 0.5;
        }
        else {
          fVar33 = fVar33 - 0.5;
        }
        if (uVar24 <= uVar22) {
          if (uVar22 - uVar24 < (uint)(int)fVar35) {
            fVar41 = 0.01;
            *(undefined4 *)(plVar23 + 0xbd) = *(undefined4 *)((longlong)plVar23 + 0x5ec);
          }
          else if (((*(uint *)(plVar23 + 0x21a) & 0x80000c) == 0) ||
                  ((uint)(int)fVar33 <= uVar22 - uVar24)) goto LAB_140cbef9d;
          fVar40 = 1.0;
          fVar38 = 0.0;
        }
      }
LAB_140cbef9d:
      fVar35 = *(float *)(puVar19 + 0x60);
      if (100.0 <= fVar35) {
        fVar35 = 100.0;
      }
      *(float *)((longlong)plVar23 + 0x5e4) = fVar32 * *(float *)((longlong)plVar23 + 0x5e4);
      fVar33 = *(float *)(puVar19 + 0x30);
      if (fVar35 <= 0.0) {
        fVar35 = 0.0;
      }
      *(float *)(plVar23 + 0xba) = *(float *)(plVar23 + 0xba) * fVar32;
      *(float *)((longlong)plVar23 + 0x5d4) = *(float *)((longlong)plVar23 + 0x5d4) * fVar32;
      *(float *)(plVar23 + 0xbb) = *(float *)(plVar23 + 0xbb) * fVar32;
      *(float *)((longlong)plVar23 + 0x5dc) = *(float *)((longlong)plVar23 + 0x5dc) * fVar32;
      *(float *)((longlong)plVar23 + 0x5fc) = fVar41 * *(float *)((longlong)plVar23 + 0x5fc);
      *(float *)(plVar23 + 0xbd) = fVar36 * *(float *)(plVar23 + 0xbd);
      *(float *)(plVar23 + 0xbc) = fVar32 * *(float *)(plVar23 + 0xbc);
      fVar36 = *(float *)(puVar19 + 0x20);
      *(float *)((longlong)plVar23 + 0x5ec) = fVar39 * *(float *)((longlong)plVar23 + 0x5ec);
      *(float *)(plVar23 + 0xbe) = fVar37 * *(float *)(plVar23 + 0xbe);
      *(float *)(plVar23 + 0xbf) = fVar36 * fVar32 * *(float *)(plVar23 + 0xbf);
      fVar36 = *(float *)(puVar19 + 0x140);
      *(float *)((longlong)plVar23 + 0x60c) = fVar45;
      *(float *)(plVar23 + 0xc2) = fVar36 * *(float *)(plVar23 + 0xc2);
      *(undefined4 *)(plVar23 + 0xc3) = *(undefined4 *)(puVar19 + 0x80);
      *(undefined4 *)((longlong)plVar23 + 0x61c) = *(undefined4 *)(puVar19 + 0x150);
      *(undefined4 *)(plVar23 + 0xc4) = *(undefined4 *)(puVar19 + 0x160);
      fVar36 = *(float *)(puVar19 + 0x170);
      fVar39 = *(float *)(puVar19 + 0x180);
      *(float *)((longlong)plVar23 + 0x614) = fVar31;
      *(bool *)((longlong)plVar23 + 0x652) = 1.1920929e-05 < fVar36;
      fVar31 = *(float *)(puVar19 + 400);
      *(float *)((longlong)plVar23 + 0x5cc) = fVar43 * *(float *)((longlong)plVar23 + 0x5cc);
      *(bool *)(plVar23 + 0xcb) = 1.1920929e-05 < fVar39;
      *(undefined4 *)((longlong)plVar23 + 0x664) = *(undefined4 *)(puVar19 + 0x70);
      *(float *)(plVar23 + 0xcd) = fVar35;
      fVar36 = *(float *)(puVar19 + 0x1d0);
      *(bool *)((longlong)plVar23 + 0x659) = 1.1920929e-05 < fVar31;
      *(float *)((longlong)plVar23 + 0x5f4) =
           fVar42 * fVar41 * *(float *)((longlong)plVar23 + 0x5f4);
      *(float *)(plVar23 + 0xc0) = fVar38 * fVar40 * *(float *)(plVar23 + 0xc0);
      *(float *)(plVar23 + 0xc1) = fVar40 * *(float *)(plVar23 + 0xc1);
      *(float *)((longlong)plVar23 + 0x65c) = fVar44;
      *(float *)((longlong)plVar23 + 0x604) =
           fVar33 * fVar32 * *(float *)((longlong)plVar23 + 0x604);
      fVar31 = *(float *)(puVar19 + 0x1b0);
      *(float *)(plVar23 + 0xcc) = fVar32;
      *(float *)(plVar23 + 199) = *(float *)(plVar23 + 199) * fVar32;
      *(float *)((longlong)plVar23 + 0x63c) = *(float *)((longlong)plVar23 + 0x63c) * fVar32;
      *(float *)(plVar23 + 200) = *(float *)(plVar23 + 200) * fVar32;
      *(float *)((longlong)plVar23 + 0x644) = *(float *)((longlong)plVar23 + 0x644) * fVar32;
      fVar32 = fVar31;
      if (fVar36 < fVar31) {
        fVar32 = fVar36;
        fVar36 = fVar31;
      }
      fVar31 = *(float *)(puVar19 + 0x1e0);
      fVar39 = *(float *)(puVar19 + 0x1f0);
      fVar37 = fVar31;
      if (fVar39 < fVar31) {
        fVar37 = fVar39;
        fVar39 = fVar31;
      }
      fVar31 = *(float *)(puVar19 + 0x1c0);
      *(float *)(plVar23 + 0xce) = fVar32 * 0.017453292;
      fVar32 = *(float *)(puVar19 + 0x210);
      *(float *)(plVar23 + 0xcf) = *(float *)(puVar19 + 0x200) * 0.017453292;
      *(float *)((longlong)plVar23 + 0x66c) = fVar31 * 0.017453292;
      *(float *)((longlong)plVar23 + 0x674) = fVar36 * 0.017453292;
      *(float *)((longlong)plVar23 + 0x67c) = fVar37 * 0.017453292;
      *(float *)(plVar23 + 0xd0) = fVar39 * 0.017453292;
      if (0.0 <= fVar32) {
        fVar32 = fVar32 + 0.5;
      }
      else {
        fVar32 = fVar32 - 0.5;
      }
      uVar5 = (plVar23[1] + 0x1e2421a4798a328U >> 0x22 |
              (plVar23[1] + 0x1e2421a4798a328U) * 0x40000000) ^ 0xe1379e3cb308170d;
      *(short *)(plVar23 + 0xca) = (short)(int)fVar32;
      *(undefined8 *)(puVar19 + -0x18) = 0x140cbf2b7;
      cVar28 = func_0x000141c5d780(uVar5 >> 0x2b | uVar5 << 0x15,
                                   CONCAT71((uint7)(uint3)(uVar24 >> 8),0x5d));
      if ((cVar28 != '\0') && (*(char *)((longlong)plVar23 + 0x654) != (char)param_1)) {
        fVar31 = 0.5;
        if (*(float *)((longlong)plVar23 + 0x444) <= 0.5) {
          fVar31 = *(float *)((longlong)plVar23 + 0x444);
        }
        fVar32 = 0.5;
        if (*(float *)(plVar23 + 0x8a) <= 0.5) {
          fVar32 = *(float *)(plVar23 + 0x8a);
        }
        *(float *)((longlong)plVar23 + 0x5a4) = fVar31;
        *(float *)(plVar23 + 0xb6) = fVar32;
        fVar31 = 2.0;
        if (*(float *)((longlong)plVar23 + 0x44c) <= 2.0) {
          fVar31 = *(float *)((longlong)plVar23 + 0x44c);
        }
        fVar32 = 2.0;
        if (*(float *)(plVar23 + 0x88) <= 2.0) {
          fVar32 = *(float *)(plVar23 + 0x88);
        }
        *(float *)((longlong)plVar23 + 0x5ac) = fVar31;
        *(float *)(plVar23 + 0xb4) = fVar32;
      }
      *(float *)(plVar23 + 0xaf) = *(float *)(puVar19 + 0x220) * *(float *)(plVar23 + 0xaf);
      *(float *)((longlong)plVar23 + 0x57c) =
           *(float *)(puVar19 + 0x230) * *(float *)((longlong)plVar23 + 0x57c);
      *(float *)(plVar23 + 0xb0) = *(float *)(puVar19 + 0x240) * *(float *)(plVar23 + 0xb0);
      *(float *)((longlong)plVar23 + 0x584) =
           *(float *)(puVar19 + 0x40) * *(float *)((longlong)plVar23 + 0x584);
      *(float *)(plVar23 + 0xb1) = *(float *)(puVar19 + 0x50) * *(float *)(plVar23 + 0xb1);
      *(float *)((longlong)plVar23 + 0x58c) =
           *(float *)(puVar19 + 0x250) * *(float *)((longlong)plVar23 + 0x58c);
      if (0 < (int)plVar23[0x10f]) {
        puVar9 = (uint *)(plVar23[0x10e] + 0x1c);
        do {
          if (*(uint *)((longlong)plVar23 + 0xe4) < *puVar9) goto LAB_140cbf3de;
          uVar22 = (int)param_1 + 1;
          param_1 = (ulonglong)uVar22;
          puVar9 = puVar9 + 0xe;
        } while ((int)uVar22 < (int)plVar23[0x10f]);
      }
      UNRECOVERED_JUMPTABLE = *(code **)(*plVar23 + 0x68);
      *(undefined8 *)(puVar19 + -0x18) = 0x140cbf3de;
      (*UNRECOVERED_JUMPTABLE)(plVar23,0);
LAB_140cbf3de:
      lVar8 = plVar23[0xc2];
      *(undefined8 *)(puVar19 + -0x18) = 0x140cbf3ee;
      func_0x000140ca9180(plVar23,(int)lVar8);
      fVar31 = *(float *)(puVar19 + 0x330);
      uVar5 = (ulonglong)(1.1920929e-05 < *(float *)(puVar19 + 0x1a0));
      *(bool *)((longlong)plVar23 + 0x1a7b) = 1.1920929e-05 < *(float *)(puVar19 + 0x1a0);
      if (fVar31 != *(float *)(plVar23 + 0xcc)) {
        uVar5 = (plVar23[1] + 0x1e2421a4798a328U >> 0x22 |
                (plVar23[1] + 0x1e2421a4798a328U) * 0x40000000) ^ 0xe1379e3cb308170d;
        lVar8 = *(longlong *)((uVar5 >> 0x2b | uVar5 << 0x15) + 0x28);
        *(undefined8 *)(puVar19 + -0x18) = 0x140cbf456;
        plVar10 = (longlong *)
                  func_0x000140c28eb0((lVar8 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) +
                                      0xb9e8ebfc25914309);
        uVar5 = 0;
        if (plVar10 != (longlong *)0x0) {
          UNRECOVERED_JUMPTABLE = *(code **)(*plVar10 + 0x18);
          *(undefined8 *)(puVar19 + -0x18) = 0x140cbf46d;
          uVar5 = (*UNRECOVERED_JUMPTABLE)(plVar10,0x11);
        }
      }
      if (*(float *)(puVar19 + 0x338) != *(float *)((longlong)plVar23 + 0x664)) {
        uVar5 = (plVar23[1] + 0x1e2421a4798a328U >> 0x22 |
                (plVar23[1] + 0x1e2421a4798a328U) * 0x40000000) ^ 0xe1379e3cb308170d;
        lVar8 = *(longlong *)((uVar5 >> 0x2b | uVar5 << 0x15) + 0x28);
        *(undefined8 *)(puVar19 + -0x18) = 0x140cbf4a3;
        plVar10 = (longlong *)
                  func_0x000140c28eb0((lVar8 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) +
                                      0xb9e8ebfc25914309);
        uVar5 = 0;
        if (plVar10 != (longlong *)0x0) {
          UNRECOVERED_JUMPTABLE = *(code **)(*plVar10 + 0x18);
          *(undefined8 *)(puVar19 + -0x18) = 0x140cbf4ba;
          uVar5 = (*UNRECOVERED_JUMPTABLE)(plVar10,0x12);
        }
      }
      if ((short)plVar23[0xca] != (short)&uStack_5f) {
        lVar8 = plVar23[0x35b];
        *(undefined8 *)(puVar19 + -0x18) = 0x140cbf4f2;
        uVar5 = func_0x000142cbd190(lVar8);
      }
      return uVar5;
    }
code_r0x000140cb79b9:
    if (((uVar15 << 0x2b | uVar15 >> 0x15) & (longlong)-(int)uVar21) != 0) goto LAB_140cb7b27;
  }
  *(undefined8 *)((longlong)puVar20 + -8) = 0x140cb79e5;
  lVar8 = FUN_140c5c980(param_1,0);
  if (lVar8 != 0) {
    *(undefined8 *)((longlong)puVar20 + -8) = 0x140cb7a06;
    func_0x000140c4efa0(auStack_50,&uStack_58,local_res18,local_res10);
    uVar5 = *(ulonglong *)(lVar8 + 0x110 + (ulonglong)local_res10[0] * 8);
    uVar15 = uVar5 & CONCAT71(uStack_57,uStack_58);
    uVar15 = uVar15 - (uVar15 >> 1 & 0x5555555555555555);
    uVar15 = (uVar15 >> 2 & 0x3333333333333333) + (uVar15 & 0x3333333333333333);
    uVar15 = *(ulonglong *)
              (*(longlong *)(lVar8 + 0x80) +
              ((((uVar15 >> 4) + uVar15 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
              (ulonglong)*(byte *)((ulonglong)local_res10[0] + 0x130 + lVar8)) * 8);
    local_res20 = ((uVar15 >> 0x38 | uVar15 << 8) + 0x4d79452d486f9431 ^
                   *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91
                  ^ (ulonglong)DAT_1438480f3;
    *(undefined8 *)((longlong)puVar20 + -8) = 0x140cb7abb;
    func_0x000140543440(&local_res20);
    uVar5 = (local_res20 << 0x2b | local_res20 >> 0x15) &
            (longlong)-(int)((uVar5 & auStack_50[0]) >> (local_res18[0] & 0x3f));
    if (uVar5 != 0) {
      return (ulonglong)(uint)(int)*(char *)(uVar5 + 0xfa);
    }
  }
  return 0xffffffff;
}

