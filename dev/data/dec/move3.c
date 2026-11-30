// ===== sub_140cbb260 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* The per-frame body update: modifiers, submit, input build, wish spring, then direct
   SetCharacterControllerVelocity */

void MoverUpdateFrame(longlong param_1,undefined4 *param_2,ulonglong param_3,undefined8 param_4)

{
  undefined1 uVar1;
  longlong lVar2;
  longlong lVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  float fVar7;
  longlong lVar8;
  undefined4 *puVar9;
  ulonglong uVar10;
  longlong lVar11;
  undefined8 unaff_R12;
  undefined8 unaff_R13;
  int iVar12;
  undefined8 unaff_R15;
  undefined4 uVar13;
  undefined8 uVar14;
  float fVar15;
  float fVar16;
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  undefined8 unaff_XMM6_Qa;
  undefined8 unaff_XMM6_Qb;
  undefined4 unaff_XMM7_Da;
  undefined4 unaff_XMM7_Db;
  undefined4 unaff_XMM7_Dc;
  undefined4 unaff_XMM7_Dd;
  undefined8 unaff_XMM8_Qa;
  undefined8 unaff_XMM8_Qb;
  undefined4 auStackX_8 [8];
  undefined1 auStack_f828 [592];
  undefined1 auStack_f5d8 [1040];
  undefined1 auStack_f1c8 [61512];
  int iStack_180;
  ulonglong local_78;
  undefined8 uStack_30;
  
  uStack_30 = 0x140cbb279;
  lVar8 = __chkstk();
  lVar8 = -lVar8;
  local_78 = _DAT_143ac5f40 ^ (ulonglong)(&stack0xffffffffffffffd8 + lVar8);
  lVar2 = *(longlong *)(param_1 + 0x1ad8);
  *(undefined4 **)(&stack0x00000048 + lVar8) = param_2;
  if ((lVar2 != 0) && (*(char *)(param_1 + 0x1a77) != '\0')) {
    uVar13 = *(undefined4 *)(param_1 + 0x1520);
    *(undefined8 *)(&stack0x0000f980 + lVar8) = unaff_R12;
    lVar2 = param_1 + 0x10d0;
    *(undefined4 *)(param_1 + 0x78) = uVar13;
    uVar13 = *(undefined4 *)(param_1 + 0x1524);
    *(undefined8 *)(&stack0x0000f940 + lVar8) = unaff_R13;
    *(undefined8 *)(&stack0x0000f938 + lVar8) = unaff_R15;
    *(undefined8 *)(&stack0x0000f928 + lVar8) = unaff_XMM6_Qa;
    *(undefined8 *)(&stack0x0000f930 + lVar8) = unaff_XMM6_Qb;
    *(undefined4 *)(param_1 + 0x7c) = uVar13;
    uVar13 = *(undefined4 *)(param_1 + 0x1140);
    uVar4 = *(undefined4 *)(param_1 + 0x1144);
    uVar5 = *(undefined4 *)(param_1 + 0x1148);
    uVar6 = *(undefined4 *)(param_1 + 0x114c);
    *(undefined4 *)(&stack0x0000f918 + lVar8) = unaff_XMM7_Da;
    *(undefined4 *)(&stack0x0000f91c + lVar8) = unaff_XMM7_Db;
    *(undefined4 *)(&stack0x0000f920 + lVar8) = unaff_XMM7_Dc;
    *(undefined4 *)(&stack0x0000f924 + lVar8) = unaff_XMM7_Dd;
    *(undefined4 *)(param_1 + 0x80) = uVar13;
    *(undefined4 *)(param_1 + 0x84) = uVar4;
    *(undefined4 *)(param_1 + 0x88) = uVar5;
    *(undefined4 *)(param_1 + 0x8c) = uVar6;
    *(undefined8 *)(&stack0x0000f908 + lVar8) = unaff_XMM8_Qa;
    *(undefined8 *)(&stack0x0000f910 + lVar8) = unaff_XMM8_Qb;
    *(undefined8 *)((longlong)&uStack_30 + lVar8) = 0x140cbb31e;
    puVar9 = (undefined4 *)MoverRampVector(uVar13,(longlong)auStackX_8 + lVar8,lVar2);
    uVar13 = puVar9[1];
    uVar4 = puVar9[2];
    uVar5 = puVar9[3];
    *(undefined4 *)(param_1 + 0x90) = *puVar9;
    *(undefined4 *)(param_1 + 0x94) = uVar13;
    *(undefined4 *)(param_1 + 0x98) = uVar4;
    *(undefined4 *)(param_1 + 0x9c) = uVar5;
    uVar10 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
    uVar10 = (uVar10 >> 0x22 | uVar10 * 0x40000000) ^ 0xe1379e3cb308170d;
    *(undefined8 *)((longlong)&uStack_30 + lVar8) = 0x140cbb357;
    FUN_140de3940(auStack_f828,uVar10 >> 0x2b | uVar10 << 0x15);
    uVar10 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
    uVar10 = (uVar10 >> 0x22 | uVar10 * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar10 = uVar10 >> 0x2b | uVar10 << 0x15;
    *(undefined8 *)(&stack0xfffffffffffffff8 + lVar8) = 0;
    lVar3 = *(longlong *)(uVar10 + 0x28);
    *(undefined8 *)((longlong)&uStack_30 + lVar8) = 0x140cbb3ac;
    FUN_140ce96b0(auStack_f1c8,uVar10,
                  (lVar3 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914309,
                  auStack_f828);
    *(undefined8 *)((longlong)&uStack_30 + lVar8) = 0x140cbb3bf;
    FUN_140cb11d0(auStack_f5d8,param_1,auStack_f828);
    *(bool *)(param_1 + 0x1a80) = 0 < iStack_180;
    fVar7 = _DAT_142f7aae4;
    *(undefined1 *)(param_1 + 0x1a7d) = 0;
    uVar13 = param_2[1];
    uVar4 = param_2[2];
    uVar5 = param_2[3];
    *(undefined4 *)(param_1 + 0xd0) = *param_2;
    *(undefined4 *)(param_1 + 0xd4) = uVar13;
    *(undefined4 *)(param_1 + 0xd8) = uVar4;
    *(undefined4 *)(param_1 + 0xdc) = uVar5;
    *(undefined4 *)(param_1 + 0xe0) = param_2[4];
    iVar12 = (int)param_3;
    if (0 < (int)*(uint *)(param_1 + 0x1a58)) {
      lVar3 = *(longlong *)(param_1 + 0x1a50);
      lVar11 = (longlong)(int)((param_3 & 0xffffffff) % (ulonglong)*(uint *)(param_1 + 0x1a58)) *
               0x20;
      if (*(int *)(lVar11 + 0x10 + lVar3) == iVar12) {
        auVar18 = *(undefined1 (*) [16])(lVar11 + lVar3);
        *(undefined1 (*) [16])(&stack0x00000028 + lVar8) = auVar18;
        fVar15 = auVar18._4_4_ * auVar18._4_4_ + auVar18._0_4_ * auVar18._0_4_ +
                 auVar18._8_4_ * auVar18._8_4_;
        if (_DAT_142f7aad0 < fVar15) {
          auVar17 = rsqrtss(ZEXT416((uint)fVar15),ZEXT416((uint)fVar15));
          fVar16 = auVar17._0_4_;
          fVar15 = fVar15 * (_DAT_1431107e0 - fVar15 * fVar16 * fVar16) * fVar16 * _DAT_143110800;
          if (fVar7 < fVar15) {
            auVar17._4_4_ = fVar15;
            auVar17._0_4_ = fVar15;
            auVar17._8_4_ = fVar15;
            auVar17._12_4_ = fVar15;
            auVar18 = divps(auVar18,auVar17);
            *(undefined1 (*) [16])(&stack0x00000028 + lVar8) = auVar18;
          }
        }
        *(undefined8 *)((longlong)&uStack_30 + lVar8) = 0x140cbb4a3;
        uVar13 = FUN_140c9e430(lVar2);
        *(undefined8 *)((longlong)&uStack_30 + lVar8) = 0x140cbb4b2;
        uVar14 = func_0x0001426c40f0(uVar13);
        uVar1 = *(undefined1 *)(lVar11 + 0x14 + lVar3);
        *(int *)((longlong)auStackX_8 + lVar8) = (int)uVar14;
        *(int *)((longlong)auStackX_8 + lVar8 + 8) = (int)((ulonglong)uVar14 >> 0x20);
        *(undefined4 *)((longlong)auStackX_8 + lVar8 + 4) = 0;
        *(undefined4 *)((longlong)auStackX_8 + lVar8 + 0xc) = 0;
        *(undefined8 *)((longlong)&uStack_30 + lVar8) = 0x140cbb4ee;
        FUN_140c13160(param_1 + 0xd0,(longlong)auStackX_8 + lVar8,&stack0x00000028 + lVar8,uVar1);
      }
    }
    *(undefined8 *)((longlong)&uStack_30 + lVar8) = 0x140cbb500;
    FUN_140cc20c0(param_1,param_1 + 0xd0);
    *(int *)(param_1 + 0xe4) = iVar12;
    *(undefined8 *)(param_1 + 0xe8) = param_4;
    *(undefined4 *)(param_1 + 0x250) = *(undefined4 *)(param_1 + 0xc0);
    *(undefined4 *)(param_1 + 0x254) = *(undefined4 *)(param_1 + 0xc4);
    *(undefined4 *)(param_1 + 600) = *(undefined4 *)(param_1 + 200);
    *(undefined4 *)(param_1 + 0x25c) = *(undefined4 *)(param_1 + 0xcc);
    *(int *)(param_1 + 0x10d8) = iVar12;
                    /* WARNING: Subroutine does not return */
    *(undefined8 *)((longlong)&uStack_30 + lVar8) = 0x140cbb530;
    FUN_140c9e260(lVar2,(longlong)auStackX_8 + lVar8);
  }
  *(undefined8 *)((longlong)&uStack_30 + lVar8) = 0x140cbc042;
  FUN_1426c3d40(local_78 ^ (ulonglong)(&stack0xffffffffffffffd8 + lVar8));
  return;
}


// ===== sub_140cb63c0 =====

/* WARNING: Instruction at (ram,0x000140cb66b7) overlaps instruction at (ram,0x000140cb66b4)
    */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x000140cb6506) */
/* WARNING: Removing unreachable block (ram,0x000140cc8f85) */
/* WARNING: Removing unreachable block (ram,0x000140cc8f9d) */
/* WARNING: Removing unreachable block (ram,0x000140cc8fa9) */
/* WARNING: Removing unreachable block (ram,0x000140cc8fc5) */
/* WARNING: Removing unreachable block (ram,0x000140cc8fd5) */
/* WARNING: Removing unreachable block (ram,0x000140cc8ff6) */
/* WARNING: Removing unreachable block (ram,0x000140cc8ffa) */
/* WARNING: Removing unreachable block (ram,0x000140cc9002) */
/* WARNING: Removing unreachable block (ram,0x000140cc9006) */
/* WARNING: Removing unreachable block (ram,0x000140cb6511) */
/* WARNING: Removing unreachable block (ram,0x000140cb6513) */
/* WARNING: Removing unreachable block (ram,0x000140ccbe67) */
/* WARNING: Removing unreachable block (ram,0x000140cb6525) */
/* WARNING: Removing unreachable block (ram,0x000140cc46a2) */
/* WARNING: Removing unreachable block (ram,0x000140cb6534) */
/* WARNING: Removing unreachable block (ram,0x000140cb652e) */
/* WARNING: Removing unreachable block (ram,0x000140cb6530) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_140cb63c0(longlong param_1,undefined8 param_2)

{
  char *pcVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  ulonglong uVar5;
  int *piVar6;
  int iVar7;
  ulonglong uVar9;
  ulonglong uVar10;
  ulonglong uVar11;
  longlong *plVar12;
  uint uVar13;
  bool bVar14;
  char cVar15;
  char cVar16;
  undefined4 extraout_XMM0_Da;
  undefined4 extraout_XMM0_Da_00;
  undefined8 uVar17;
  undefined4 extraout_XMM0_Db;
  uint local_res8 [2];
  ulonglong local_res18;
  ulonglong local_res20;
  longlong lStack_98;
  byte local_68 [8];
  ulonglong local_60;
  ulonglong local_58;
  ulonglong local_50;
  ulonglong local_48 [2];
  ulonglong *puVar8;
  
  uVar9 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar9 = (uVar9 >> 0x22 | uVar9 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar10 = uVar9 >> 0x2b | uVar9 << 0x15;
  WriteIndexConstants(&local_60,&local_58,&local_res18,local_res8);
  uVar9 = *(ulonglong *)(uVar10 + 0x110 + (ulonglong)local_res8[0] * 8);
  local_58 = uVar9 & local_58;
  local_58 = local_58 - (local_58 >> 1 & 0x5555555555555555);
  uVar5 = (local_58 >> 2 & 0x3333333333333333) + (local_58 & 0x3333333333333333);
  uVar5 = *(ulonglong *)
           (*(longlong *)(uVar10 + 0x80) +
           ((((uVar5 >> 4) + uVar5 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + uVar10)) * 8);
  local_res20 = ((uVar5 >> 0x38 | uVar5 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
  uVar17 = DecodeKeyInPlace();
  uVar9 = (local_res20 << 0x2b | local_res20 >> 0x15) &
          (longlong)-(int)((uVar9 & local_60) >> ((byte)local_res18 & 0x3f));
  if (uVar9 == 0) {
    uVar2 = 1;
  }
  else {
    uVar2 = *(undefined2 *)(uVar9 + 0xbc);
  }
  local_res8[0] = CONCAT22(local_res8[0]._2_2_,uVar2);
  if ((*(uint *)(param_1 + 0x10d0) >> 0x17 & 1) != 0) {
    return uVar17;
  }
  uVar5 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar13 = *(uint *)(param_1 + 0x10d0) & 0x80000c;
  uVar5 = (uVar5 >> 0x22 | uVar5 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar11 = uVar5 >> 0x2b | uVar5 << 0x15;
  func_0x000140d4d010(&local_50,local_48,local_68,&local_res20);
  uVar5 = *(ulonglong *)(uVar11 + 0x110 + (local_res20 & 0xffffffff) * 8);
  local_48[0] = uVar5 & local_48[0];
  local_48[0] = local_48[0] - (local_48[0] >> 1 & 0x5555555555555555);
  uVar10 = (local_48[0] >> 2 & 0x3333333333333333) + (local_48[0] & 0x3333333333333333);
  uVar10 = *(ulonglong *)
            (*(longlong *)(uVar11 + 0x80) +
            ((((uVar10 >> 4) + uVar10 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((local_res20 & 0xffffffff) + 0x130 + uVar11)) * 8);
  puVar8 = &local_res18;
  cVar16 = '\0';
  local_res18 = ((uVar10 >> 0x38 | uVar10 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
  cVar15 = (longlong)local_res18 < 0;
  bVar14 = local_res18 == 0;
  piVar6 = (int *)DecodeKeyInPlace(puVar8);
  iVar7 = (int)puVar8;
  iVar3 = (int)piVar6;
  if (bVar14 || cVar16 != cVar15) {
    if (!bVar14 && cVar16 == cVar15) {
      *piVar6 = *piVar6 + iVar3;
      goto code_r0x000140cb669b;
    }
LAB_140cb66cb_1:
    iVar3 = (int)local_res18;
  }
  else if (bVar14 || cVar16 != cVar15) {
code_r0x000140cb669b:
    uVar9 = (ulonglong)((int)uVar9 + 0x40);
    func_0x000140cc8c27(extraout_XMM0_Da,0x8178cf60);
    iVar3 = func_0x000140cb9881(iVar7 + 0x66b0fab9);
    iVar3 = iVar3 + -0x127f90bc;
  }
  else if (!bVar14 && cVar16 == cVar15) goto LAB_140cb66cb_1;
  pcVar1 = (char *)((ulonglong)(iVar3 + 0x89387cccU) - 0x50f634b6);
  *pcVar1 = *pcVar1 >> 0x18;
  uVar4 = iVar3 + 0x89387cccU & 0x50458b48;
  plVar12 = (longlong *)
            (((ulonglong)uVar4 << 0x2b | (ulonglong)(uVar4 >> 0x15)) &
            (longlong)-(int)((uVar5 & local_50) >> (local_68[0] & 0x3f)));
  if ((plVar12 == (longlong *)0x0) || (*(int *)(param_1 + 0x1ad0) < 1)) {
    bVar14 = false;
  }
  else {
    bVar14 = true;
  }
  if ((((uVar13 == 0) && (!bVar14)) && (plVar12 != (longlong *)0x0)) &&
     ((char)plVar12[0x1a8] != '\0')) {
    cVar15 = (**(code **)(*plVar12 + 0x58))(plVar12,*(undefined4 *)(param_1 + 0xe4));
    uVar17 = CONCAT44(extraout_XMM0_Db,extraout_XMM0_Da_00);
    if (cVar15 != '\0') goto LAB_140cb6767;
  }
  uVar17 = func_0x000140cb86c0(param_1,param_2,lStack_98 + 0x40,0);
  if (uVar9 != 0) {
    *(undefined2 *)(uVar9 + 0xbc) = *(undefined2 *)(lStack_98 + 0x40);
  }
  if (plVar12 != (longlong *)0x0) {
    uVar17 = (**(code **)(*plVar12 + 0x60))(plVar12,param_2);
  }
  if (uVar13 != 0) {
    return uVar17;
  }
  if (bVar14) {
    return uVar17;
  }
LAB_140cb6767:
  if ((plVar12 != (longlong *)0x0) && ((char)plVar12[0x1a8] != '\0')) {
    uVar17 = (**(code **)(*plVar12 + 0x68))(plVar12,param_2,*(undefined4 *)(param_1 + 0xe4));
  }
  return uVar17;
}


// ===== sub_140cba030 =====

/* WARNING: Instruction at (ram,0x000140cba3a0) overlaps instruction at (ram,0x000140cba39e)
    */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_140cba030(ulonglong param_1,undefined8 *param_2,undefined8 *param_3,float *param_4)

{
  undefined1 (*pauVar1) [16];
  uint *puVar2;
  bool bVar3;
  bool bVar4;
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined8 uVar7;
  undefined8 uVar8;
  uint uVar9;
  char cVar10;
  undefined2 uVar11;
  undefined8 *puVar12;
  longlong lVar13;
  char *pcVar14;
  float *pfVar15;
  ulonglong uVar16;
  uint *puVar17;
  ulonglong *puVar18;
  ulonglong uVar19;
  ulonglong uVar20;
  undefined1 **ppuVar21;
  undefined1 **ppuVar22;
  undefined1 **ppuVar23;
  undefined1 **ppuVar24;
  undefined1 **ppuVar25;
  undefined1 *puVar26;
  byte bVar27;
  bool bVar28;
  byte bVar29;
  byte bVar30;
  float fVar31;
  float fVar32;
  undefined4 uVar33;
  undefined8 uVar34;
  float extraout_XMM0_Dc;
  undefined1 auVar35 [16];
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar41;
  float fVar42;
  float fVar43;
  float fVar44;
  float fVar45;
  undefined1 auVar40 [16];
  float fVar46;
  undefined1 auVar47 [16];
  float in_XMM3_Da;
  float fVar48;
  float in_XMM5_Da;
  undefined4 unaff_XMM6_Da;
  undefined4 unaff_XMM6_Db;
  undefined4 unaff_XMM6_Dc;
  undefined4 unaff_XMM6_Dd;
  float unaff_XMM7_Da;
  float unaff_XMM7_Db;
  float fVar49;
  float unaff_XMM7_Dc;
  float fVar50;
  float unaff_XMM7_Dd;
  undefined4 unaff_XMM8_Da;
  undefined4 unaff_XMM8_Db;
  undefined4 unaff_XMM8_Dc;
  undefined4 unaff_XMM8_Dd;
  float unaff_XMM9_Da;
  undefined4 unaff_XMM9_Db;
  undefined4 unaff_XMM9_Dc;
  undefined4 unaff_XMM9_Dd;
  float unaff_XMM10_Da;
  undefined4 unaff_XMM10_Db;
  undefined4 unaff_XMM10_Dc;
  undefined4 unaff_XMM10_Dd;
  float unaff_XMM11_Da;
  undefined4 unaff_XMM11_Db;
  undefined4 unaff_XMM11_Dc;
  undefined4 unaff_XMM11_Dd;
  undefined4 unaff_XMM12_Da;
  undefined4 unaff_XMM12_Db;
  undefined4 unaff_XMM12_Dc;
  undefined4 unaff_XMM12_Dd;
  float unaff_XMM13_Da;
  float unaff_XMM13_Db;
  float unaff_XMM13_Dc;
  undefined4 unaff_XMM13_Dd;
  float unaff_XMM14_Da;
  float unaff_XMM14_Db;
  float unaff_XMM14_Dc;
  float unaff_XMM14_Dd;
  uint auStackX_8 [2];
  byte abStackX_10 [8];
  ulonglong uStackX_18;
  ulonglong uStackX_20;
  undefined1 *puStack_128;
  undefined1 auStack_120 [40];
  ulonglong auStack_f8 [2];
  undefined1 auStack_e8 [16];
  float fStack_d8;
  float fStack_d4;
  float fStack_d0;
  float fStack_cc;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  float fStack_a8;
  float fStack_a4;
  undefined8 uStack_a0;
  char cStack_98;
  undefined1 uStack_97;
  undefined1 uStack_96;
  undefined1 uStack_95;
  undefined1 local_5f [31];
  
  puVar26 = local_5f;
  ppuVar21 = &puStack_128;
  ppuVar22 = &puStack_128;
  ppuVar23 = &puStack_128;
  ppuVar24 = &puStack_128;
  ppuVar25 = &puStack_128;
  uVar34 = *(undefined8 *)(param_4 + 2);
  puVar2 = (uint *)(param_1 + 0x10d0);
  param_2[0xc] = *(undefined8 *)param_4;
  param_2[0xd] = uVar34;
  puVar12 = (undefined8 *)FUN_140c9f300(puVar2);
  uVar34 = puVar12[1];
  *param_2 = *puVar12;
  param_2[1] = uVar34;
  fVar31 = *(float *)(param_1 + 0xc0);
  fVar49 = *(float *)(param_1 + 0xc4);
  fVar50 = *(float *)(param_1 + 200);
  fVar32 = *(float *)(param_1 + 0xcc);
  if ((*puVar2 >> 0x17 & 1) == 0) {
    in_XMM3_Da = fVar31;
    fVar48 = fVar49;
    fVar38 = fVar50;
    fVar36 = fVar32;
    if (((*puVar2 & 0x80000c) == 0) && (*(char *)(param_4 + 0x10) != '\0')) {
      in_XMM3_Da = param_4[4];
      fVar48 = param_4[5];
      fVar38 = param_4[6];
      fVar36 = param_4[7];
    }
    *(float *)(param_2 + 2) = in_XMM3_Da;
    *(float *)((longlong)param_2 + 0x14) = fVar48;
    *(float *)(param_2 + 3) = fVar38;
    *(float *)((longlong)param_2 + 0x1c) = fVar36;
    lVar13 = param_1 + 0x11f0;
    if ((*puVar2 & 0x80) == 0) {
      lVar13 = 0;
    }
    if (lVar13 != 0) {
      pcVar14 = (char *)(param_1 + 0x1210);
      if ((*puVar2 & 0x80) == 0) {
        pcVar14 = &DAT_00000020;
      }
      cVar10 = *pcVar14;
      if ((cVar10 == '\x04') || (((cVar10 - 2U & 0xfc) == 0 && (cVar10 != '\x04')))) {
        fVar39 = *(float *)(param_1 + 0x1154) * fVar48 + *(float *)(param_1 + 0x1150) * in_XMM3_Da +
                 *(float *)(param_1 + 0x1158) * fVar38;
        fVar31 = fVar39 * in_XMM3_Da;
        fVar48 = fVar39 * fVar48;
        fVar38 = fVar39 * fVar38;
        fVar36 = fVar39 * fVar36;
        goto LAB_140cba151;
      }
    }
    fVar39 = *(float *)(param_1 + 0x1154) * fVar49 + *(float *)(param_1 + 0x1150) * fVar31 +
             *(float *)(param_1 + 0x1158) * fVar50;
    fVar31 = fVar39 * fVar31;
    fVar48 = fVar39 * fVar49;
    fVar38 = fVar39 * fVar50;
    fVar36 = fVar39 * fVar32;
  }
  else {
    *(float *)(param_2 + 2) = fVar31;
    *(float *)((longlong)param_2 + 0x14) = fVar49;
    *(float *)(param_2 + 3) = fVar50;
    *(float *)((longlong)param_2 + 0x1c) = fVar32;
    fVar31 = 0.0;
    fVar48 = 0.0;
    fVar38 = 0.0;
    fVar36 = 0.0;
    fVar39 = 0.0;
  }
LAB_140cba151:
  *(float *)(param_2 + 0x11) = fVar39;
  *(float *)(param_2 + 4) = fVar31;
  *(float *)((longlong)param_2 + 0x24) = fVar48;
  *(float *)(param_2 + 5) = fVar38;
  *(float *)((longlong)param_2 + 0x2c) = fVar36;
  pfVar15 = (float *)FUN_140c9f300(puVar2,auStack_e8);
  pauVar1 = (undefined1 (*) [16])(param_2 + 0xe);
  fVar31 = pfVar15[1];
  fVar49 = pfVar15[2];
  fVar50 = pfVar15[3];
  *(float *)(param_2 + 6) = *pfVar15 - *(float *)(param_2 + 4);
  *(float *)((longlong)param_2 + 0x34) = fVar31 - *(float *)((longlong)param_2 + 0x24);
  *(float *)(param_2 + 7) = fVar49 - *(float *)(param_2 + 5);
  *(float *)((longlong)param_2 + 0x3c) = fVar50 - *(float *)((longlong)param_2 + 0x2c);
  *(undefined1 *)(param_2 + 0x13) = *(undefined1 *)(param_4 + 0x10);
  uVar34 = *(undefined8 *)(param_4 + 10);
  *(undefined8 *)*pauVar1 = *(undefined8 *)(param_4 + 8);
  param_2[0xf] = uVar34;
  fVar31 = (float)func_0x000140ca72b0(param_1);
  if (_DAT_142f81780 < fVar31) {
    auVar35._4_4_ = fVar31;
    auVar35._0_4_ = fVar31;
    auVar35._8_4_ = fVar31;
    auVar35._12_4_ = fVar31;
    auVar35 = divps(*pauVar1,auVar35);
    *pauVar1 = auVar35;
    cVar10 = FUN_140cb3b10(param_1,pauVar1,5);
    fVar49 = *(float *)((longlong)param_2 + 0x74);
    fVar50 = *(float *)(param_2 + 0xf);
    fVar32 = *(float *)((longlong)param_2 + 0x7c);
    *(float *)*pauVar1 = *(float *)*pauVar1 * fVar31;
    *(float *)((longlong)param_2 + 0x74) = fVar49 * fVar31;
    *(float *)(param_2 + 0xf) = fVar50 * fVar31;
    *(float *)((longlong)param_2 + 0x7c) = fVar32 * fVar31;
    ppuVar25 = &puStack_128;
    if (cVar10 != '\0') {
      uStack_a0 = *(undefined8 *)(param_4 + 0xe);
      cStack_98 = *(char *)(param_4 + 0x10);
      uStack_c8 = *(undefined8 *)(param_4 + 4);
      uStack_c0 = *(undefined8 *)(param_4 + 6);
      uStack_b8 = *(undefined8 *)(param_4 + 8);
      uStack_b0 = *(undefined8 *)(param_4 + 10);
      fVar49 = param_4[0xc];
      fVar50 = param_4[0xd];
      uStack_97 = *(undefined1 *)((longlong)param_4 + 0x41);
      uStack_96 = *(undefined1 *)((longlong)param_4 + 0x42);
      uStack_95 = *(undefined1 *)((longlong)param_4 + 0x43);
      fVar32 = *param_4;
      fVar48 = param_4[1];
      fVar38 = param_4[2];
      fStack_cc = param_4[3];
      fStack_d8 = fVar32;
      fStack_d4 = fVar48;
      fStack_d0 = fVar38;
      fStack_a8 = fVar49;
      fStack_a4 = fVar50;
      if (cStack_98 == '\0') {
        uVar19 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
        uVar19 = (uVar19 >> 0x22 | uVar19 * 0x40000000) ^ 0xe1379e3cb308170d;
        uVar20 = uVar19 >> 0x2b | uVar19 << 0x15;
        WriteIndexConstants(&uStackX_20,auStack_f8,abStackX_10,auStackX_8);
        uVar19 = *(ulonglong *)(uVar20 + 0x110 + (ulonglong)auStackX_8[0] * 8);
        auStack_f8[0] = uVar19 & auStack_f8[0];
        auStack_f8[0] = auStack_f8[0] - (auStack_f8[0] >> 1 & 0x5555555555555555);
        uVar16 = (auStack_f8[0] >> 2 & 0x3333333333333333) + (auStack_f8[0] & 0x3333333333333333);
        uVar16 = *(ulonglong *)
                  (*(longlong *)(uVar20 + 0x80) +
                  ((((uVar16 >> 4) + uVar16 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
                  (ulonglong)*(byte *)((ulonglong)auStackX_8[0] + 0x130 + uVar20)) * 8);
        puVar18 = &uStackX_18;
        bVar27 = 0;
        bVar30 = 0;
        uVar16 = ((uVar16 >> 0x38 | uVar16 << 8) + 0x4d79452d486f9431 ^
                  *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91
                 ^ (ulonglong)DAT_1438480f3;
        bVar29 = (longlong)uVar16 < 0;
        bVar28 = uVar16 == 0;
        uStackX_18 = uVar16;
        puVar17 = (uint *)DecodeKeyInPlace();
        if (bVar28 || bVar30 != bVar29) {
          ppuVar24 = &puStack_128;
          if (!bVar28 && bVar30 == bVar29) goto code_r0x000140cba39e;
        }
        else {
          bVar4 = (char)uVar16 < '\0';
          bVar3 = (bool)(bVar29 & 1);
          bVar28 = (bool)(bVar28 & 1);
          if (bVar28 || bVar4 != bVar3) {
            ppuVar21 = (undefined1 **)auStack_120;
            puVar17 = (uint *)0x0;
            puVar26 = puStack_128;
code_r0x000140cba385:
            uVar20 = rdtsc();
            uVar16 = uVar20 >> 0x20;
            puVar17 = (uint *)CONCAT44((int)((ulonglong)puVar17 >> 0x20),(int)uVar20);
            bVar29 = -(char)((ulonglong)puVar18 >> 8);
            param_1 = (ulonglong)((int)param_1 - 0x15);
            bVar27 = 0x6a < bVar29;
            cVar10 = bVar29 + 0x95;
            puVar18 = (ulonglong *)
                      CONCAT62((int6)((ulonglong)puVar18 >> 0x10),CONCAT11(cVar10,(char)puVar18));
            bVar29 = cVar10 < '\0';
            ppuVar22 = ppuVar21;
code_r0x000140cba39e:
            ppuVar23 = ppuVar22;
            if ((bool)bVar29) {
              fVar38 = unaff_XMM9_Da * in_XMM3_Da + *(float *)((uVar16 - 8) + (longlong)puVar17 * 4)
              ;
              fVar36 = unaff_XMM10_Da * in_XMM3_Da +
                       *(float *)((uVar16 - 4) + (longlong)puVar17 * 4);
              *(float *)((longlong)ppuVar22 + 0x30) = fVar31;
              *(float *)((longlong)ppuVar22 + 0x3c) = fVar31;
              *(float *)((longlong)ppuVar22 + 0x38) = fVar31;
              *(undefined4 *)((longlong)ppuVar22 + 0x34) = 0;
              fVar49 = *(float *)((longlong)ppuVar22 + 0x30);
              fVar50 = *(float *)((longlong)ppuVar22 + 0x34);
              fVar32 = *(float *)((longlong)ppuVar22 + 0x38);
              fVar48 = *(float *)((longlong)ppuVar22 + 0x3c);
              if (in_XMM5_Da <= fVar31 * fVar31 + fVar31 * fVar31) {
                fVar39 = fVar49 * fVar49;
                fVar42 = fVar50 * fVar50;
                auVar40._8_4_ = fVar32 * fVar32;
                auVar40._4_4_ = auVar40._8_4_;
                auVar40._0_4_ = auVar40._8_4_;
                auVar40._12_4_ = auVar40._8_4_;
                auVar47._0_4_ = fVar42 + fVar39 + auVar40._8_4_;
                auVar47._4_4_ = fVar42 + fVar39 + auVar40._8_4_;
                auVar47._8_4_ = fVar42 + fVar39 + auVar40._8_4_;
                auVar47._12_4_ = fVar42 + fVar39 + auVar40._8_4_;
                auVar35 = rsqrtps(auVar40,auVar47);
                fVar39 = auVar35._0_4_;
                fVar42 = auVar35._4_4_;
                fVar43 = auVar35._8_4_;
                fVar37 = auVar35._12_4_;
                fVar49 = fVar49 * (unaff_XMM14_Da - fVar39 * fVar39 * auVar47._0_4_) *
                                  fVar39 * unaff_XMM7_Da;
                fVar50 = fVar50 * (unaff_XMM14_Db - fVar42 * fVar42 * auVar47._4_4_) *
                                  fVar42 * unaff_XMM7_Db;
                fVar32 = fVar32 * (unaff_XMM14_Dc - fVar43 * fVar43 * auVar47._8_4_) *
                                  fVar43 * unaff_XMM7_Dc;
                fVar48 = fVar48 * (unaff_XMM14_Dd - fVar37 * fVar37 * auVar47._12_4_) *
                                  fVar37 * unaff_XMM7_Dd;
              }
              fVar39 = *(float *)((longlong)param_2 + 0xbc);
              fVar42 = *(float *)(param_2 + 0x18);
              *(float *)((longlong)ppuVar22 + 0x30) = fVar38 * fVar49 * fVar39;
              *(float *)((longlong)ppuVar22 + 0x34) = fVar38 * fVar50 * fVar39;
              *(float *)((longlong)ppuVar22 + 0x38) = fVar38 * fVar32 * fVar39;
              *(float *)((longlong)ppuVar22 + 0x3c) = fVar38 * fVar48 * fVar39;
              *(float *)((longlong)ppuVar22 + 0x34) = fVar31 * fVar36 * fVar42;
              if (*(char *)(param_2 + 0x17) != '\0') {
                *(undefined4 *)((longlong)ppuVar22 + 0x3c) = unaff_XMM13_Dd;
                *(float *)((longlong)ppuVar22 + 0x38) = unaff_XMM13_Dc * fVar38;
                *(float *)((longlong)ppuVar22 + 0x34) = unaff_XMM13_Db * fVar36;
                *(float *)((longlong)ppuVar22 + 0x30) = unaff_XMM13_Da * fVar38;
              }
              fVar31 = *(float *)((longlong)param_2 + 0xcc);
              *(float *)((longlong)ppuVar22 + 0x30) = *(float *)((longlong)ppuVar22 + 0x30) * fVar31
              ;
              *(float *)((longlong)ppuVar22 + 0x34) = *(float *)((longlong)ppuVar22 + 0x34) * fVar31
              ;
              *(float *)((longlong)ppuVar22 + 0x38) = *(float *)((longlong)ppuVar22 + 0x38) * fVar31
              ;
              *(float *)((longlong)ppuVar22 + 0x3c) = *(float *)((longlong)ppuVar22 + 0x3c) * fVar31
              ;
              if (unaff_XMM11_Da < fVar36) {
                fVar49 = *(float *)((longlong)param_2 + 0xc4) - *(float *)((longlong)param_2 + 0xa4)
                ;
                fVar31 = *(float *)((longlong)ppuVar22 + 0x34);
                if (*(float *)((longlong)ppuVar22 + 0x34) <= fVar49) {
                  fVar31 = fVar49;
                }
                *(float *)((longlong)ppuVar22 + 0x34) = fVar31;
              }
              uVar34 = *param_2;
              *(undefined8 *)((longlong)ppuVar22 + -8) = 0x140ccadf4;
              FUN_140cd6e00((undefined1 *)((longlong)ppuVar22 + 0x30),uVar34);
              uVar34 = *(undefined8 *)((longlong)ppuVar22 + 0x38);
              *param_3 = *(undefined8 *)((longlong)ppuVar22 + 0x30);
              param_3[1] = uVar34;
              uVar19 = *(ulonglong *)(puVar26 + 0x10);
              *(undefined8 *)((longlong)ppuVar22 + -8) = 0x140ccae16;
              FUN_1426c3d40(uVar19 ^ (ulonglong)ppuVar22);
              return;
            }
          }
          else {
            if (!bVar28 && bVar4 == bVar3) {
              ppuVar24 = &puStack_128;
              if ((bVar28 || bVar4 != bVar3) || (ppuVar24 = &puStack_128, !bVar28 && bVar4 == bVar3)
                 ) goto code_r0x000140cba3ab;
              goto code_r0x000140cba385;
            }
            bVar27 = CARRY4(*puVar17,(uint)puVar17);
            *puVar17 = *puVar17 + (uint)puVar17;
          }
          *(int *)((longlong)puVar18 + 0x7f1436a5) =
               *(int *)((longlong)puVar18 + 0x7f1436a5) + -0x29 + (uint)bVar27;
          ppuVar24 = ppuVar23;
        }
code_r0x000140cba3ab:
        uVar19 = (*(ulonglong *)(puVar26 + 0x77) << 0x2b | *(ulonglong *)(puVar26 + 0x77) >> 0x15) &
                 (longlong)-(int)((uVar19 & uStackX_20) >> (abStackX_10[0] & 0x3f));
        if (uVar19 == 0) {
          uVar11 = 1;
        }
        else {
          uVar11 = *(undefined2 *)(uVar19 + 0xbc);
        }
        *(undefined2 *)(puVar26 + 0x67) = uVar11;
        *(undefined1 *)((longlong)ppuVar24 + 0x20) = 1;
        *(undefined8 *)((longlong)ppuVar24 + -8) = 0x140cba3ff;
        MoverWishWriter(param_1,puVar26 + -0x79,puVar26 + 0x67,_DAT_142f84b3c);
        fVar50 = *(float *)(puVar26 + -0x45);
        fVar49 = *(float *)(puVar26 + -0x49);
        fVar32 = *(float *)(puVar26 + -0x79);
        fVar48 = *(float *)(puVar26 + -0x75);
        fVar38 = *(float *)(puVar26 + -0x71);
        if (puVar26[-0x39] != '\0') goto LAB_140cba41b;
      }
      else {
LAB_140cba41b:
        *(float *)((longlong)ppuVar24 + 0xc0) = unaff_XMM7_Da;
        *(float *)((longlong)ppuVar24 + 0xc4) = unaff_XMM7_Db;
        *(float *)((longlong)ppuVar24 + 200) = unaff_XMM7_Dc;
        *(float *)((longlong)ppuVar24 + 0xcc) = unaff_XMM7_Dd;
        *(float *)((longlong)ppuVar24 + 0xa0) = unaff_XMM9_Da;
        *(undefined4 *)((longlong)ppuVar24 + 0xa4) = unaff_XMM9_Db;
        *(undefined4 *)((longlong)ppuVar24 + 0xa8) = unaff_XMM9_Dc;
        *(undefined4 *)((longlong)ppuVar24 + 0xac) = unaff_XMM9_Dd;
        if ((fVar49 == *(float *)(param_1 + 0x78)) && (fVar50 == *(float *)(param_1 + 0x7c))) {
          uVar34 = *(undefined8 *)(param_1 + 200);
          uVar7 = *(undefined8 *)(param_1 + 0x90);
          uVar8 = *(undefined8 *)(param_1 + 0x98);
          fVar31 = *(float *)(param_1 + 0x80);
          fVar49 = *(float *)(param_1 + 0x84);
          fVar50 = *(float *)(param_1 + 0x88);
          *(undefined8 *)((longlong)ppuVar24 + 0x40) = *(undefined8 *)(param_1 + 0xc0);
          *(undefined8 *)((longlong)ppuVar24 + 0x48) = uVar34;
          *(undefined8 *)((longlong)ppuVar24 + 0x30) = uVar7;
          *(undefined8 *)((longlong)ppuVar24 + 0x38) = uVar8;
          *(undefined8 *)((longlong)ppuVar24 + -8) = 0x140cba463;
          FUN_140ca5d00(param_1,(undefined1 *)((longlong)ppuVar24 + 0x40));
          *(undefined8 *)((longlong)ppuVar24 + -8) = 0x140cba470;
          FUN_140ca5d00(param_1,(undefined1 *)((longlong)ppuVar24 + 0x30));
          fVar31 = ((*(float *)((longlong)ppuVar24 + 0x30) + fVar31) - fVar32) *
                   *(float *)((longlong)ppuVar24 + 0x40);
          fVar49 = ((*(float *)((longlong)ppuVar24 + 0x34) + fVar49) - fVar48) *
                   *(float *)((longlong)ppuVar24 + 0x44);
          fVar50 = ((*(float *)((longlong)ppuVar24 + 0x38) + fVar50) - fVar38) *
                   *(float *)((longlong)ppuVar24 + 0x48);
        }
        else {
          *(undefined8 *)((longlong)ppuVar24 + -8) = 0x140cba494;
          FUN_140ca7700(param_1,(undefined1 *)((longlong)ppuVar24 + 0x40),puVar26 + -0x79);
          uVar34 = *(undefined8 *)(param_1 + 0x1ad8);
          *(undefined8 *)((longlong)ppuVar24 + -8) = 0x140cba4a0;
          uVar34 = VariantPosition(uVar34);
          fVar31 = ((float)uVar34 - *(float *)((longlong)ppuVar24 + 0x40)) *
                   *(float *)(param_1 + 0xc0);
          fVar49 = ((float)((ulonglong)uVar34 >> 0x20) - *(float *)((longlong)ppuVar24 + 0x44)) *
                   *(float *)(param_1 + 0xc4);
          fVar50 = (extraout_XMM0_Dc - *(float *)((longlong)ppuVar24 + 0x48)) *
                   *(float *)(param_1 + 200);
        }
        *(undefined8 *)((longlong)ppuVar24 + -8) = 0x140cba4cd;
        fVar32 = (float)MoverRampScalar(param_1);
        fVar48 = *(float *)(param_1 + 0xc0);
        fVar38 = *(float *)(param_1 + 0xc4);
        fVar36 = *(float *)(param_1 + 200);
        fVar39 = *(float *)(param_1 + 0xcc);
        unaff_XMM9_Da = *(float *)((longlong)ppuVar24 + 0xa0);
        unaff_XMM9_Db = *(undefined4 *)((longlong)ppuVar24 + 0xa4);
        unaff_XMM9_Dc = *(undefined4 *)((longlong)ppuVar24 + 0xa8);
        unaff_XMM9_Dd = *(undefined4 *)((longlong)ppuVar24 + 0xac);
        fVar32 = fVar32 - (fVar31 + fVar49 + fVar50);
        unaff_XMM7_Da = *(float *)((longlong)ppuVar24 + 0xc0);
        unaff_XMM7_Db = *(float *)((longlong)ppuVar24 + 0xc4);
        unaff_XMM7_Dc = *(float *)((longlong)ppuVar24 + 200);
        unaff_XMM7_Dd = *(float *)((longlong)ppuVar24 + 0xcc);
        fVar49 = *(float *)((longlong)param_2 + 0x74) * fVar38 + *(float *)(param_2 + 0xe) * fVar48
                 + *(float *)(param_2 + 0xf) * fVar36;
        fVar31 = param_4[9] * fVar38 + param_4[8] * fVar48 + param_4[10] * fVar36;
        if (fVar31 <= fVar32) {
          fVar32 = fVar31;
        }
        fVar31 = fVar49;
        if (fVar49 <= fVar32) {
          fVar31 = fVar32;
        }
        fVar31 = fVar31 - fVar49;
        *(float *)(param_2 + 0xe) = fVar31 * fVar48 + *(float *)(param_2 + 0xe);
        *(float *)((longlong)param_2 + 0x74) =
             fVar31 * fVar38 + *(float *)((longlong)param_2 + 0x74);
        *(float *)(param_2 + 0xf) = fVar31 * fVar36 + *(float *)(param_2 + 0xf);
        *(float *)((longlong)param_2 + 0x7c) =
             fVar31 * fVar39 + *(float *)((longlong)param_2 + 0x7c);
      }
      unaff_XMM8_Da = *(undefined4 *)((longlong)ppuVar24 + 0xb0);
      unaff_XMM8_Db = *(undefined4 *)((longlong)ppuVar24 + 0xb4);
      unaff_XMM8_Dc = *(undefined4 *)((longlong)ppuVar24 + 0xb8);
      unaff_XMM8_Dd = *(undefined4 *)((longlong)ppuVar24 + 0xbc);
      ppuVar25 = ppuVar24;
    }
    unaff_XMM6_Da = *(undefined4 *)((longlong)ppuVar25 + 0xd0);
    unaff_XMM6_Db = *(undefined4 *)((longlong)ppuVar25 + 0xd4);
    unaff_XMM6_Dc = *(undefined4 *)((longlong)ppuVar25 + 0xd8);
    unaff_XMM6_Dd = *(undefined4 *)((longlong)ppuVar25 + 0xdc);
  }
  if (*(char *)((longlong)param_2 + 0x9b) != '\0') {
    *(undefined8 *)((longlong)ppuVar25 + -8) = 0x140cba593;
    uVar33 = FUN_140c9e430(puVar2);
    *(undefined4 *)((longlong)param_2 + 0x8c) = uVar33;
                    /* WARNING: Subroutine does not return */
    *(undefined8 *)((longlong)ppuVar25 + -8) = 0x140cba5a8;
    FUN_140c9e260(puVar2,(undefined1 *)((longlong)ppuVar25 + 0x40));
  }
  *(undefined4 *)(param_2 + 0x10) = *(undefined4 *)param_3;
  *(undefined4 *)((longlong)param_2 + 0x84) = *(undefined4 *)((longlong)param_3 + 4);
  uVar9 = _DAT_142f817a0;
  *(undefined8 *)((longlong)ppuVar25 + 0x148) = *(undefined8 *)((longlong)ppuVar25 + 0x118);
  *(undefined8 *)((longlong)ppuVar25 + 0x120) = *(undefined8 *)((longlong)ppuVar25 + 0x108);
  fVar31 = *(float *)((longlong)param_2 + 0x84);
  *(undefined4 *)((longlong)ppuVar25 + 0x110) = unaff_XMM6_Da;
  *(undefined4 *)((longlong)ppuVar25 + 0x114) = unaff_XMM6_Db;
  *(undefined4 *)((longlong)ppuVar25 + 0x118) = unaff_XMM6_Dc;
  *(undefined4 *)((longlong)ppuVar25 + 0x11c) = unaff_XMM6_Dd;
  fVar49 = 0.0;
  if (0.0 <= fVar31) {
    fVar49 = fVar31;
  }
  *(float *)((longlong)ppuVar25 + 0x100) = unaff_XMM7_Da;
  *(float *)((longlong)ppuVar25 + 0x104) = unaff_XMM7_Db;
  *(float *)((longlong)ppuVar25 + 0x108) = unaff_XMM7_Dc;
  *(float *)((longlong)ppuVar25 + 0x10c) = unaff_XMM7_Dd;
  fVar50 = 0.0;
  if (fVar31 <= 0.0) {
    fVar50 = fVar31;
  }
  fVar32 = 0.0;
  *(float *)((longlong)ppuVar25 + 0x138) = fVar49;
  *(uint *)((longlong)ppuVar25 + 0x130) = *(uint *)(param_2 + 0x10) & _DAT_142f7aaf0;
  *(uint *)((longlong)ppuVar25 + 0x140) = (uint)fVar50 ^ _DAT_142f817a0;
  *(undefined8 *)((longlong)ppuVar25 + 0x78) = 0x140cb464e;
  FUN_140cb3990(param_1,(undefined1 *)((longlong)ppuVar25 + 0x138),0x11);
  *(undefined8 *)((longlong)ppuVar25 + 0x78) = 0x140cb4664;
  FUN_140cb3990(param_1,(undefined1 *)((longlong)ppuVar25 + 0x140),0x12);
  *(undefined8 *)((longlong)ppuVar25 + 0x78) = 0x140cb467a;
  FUN_140cb3990(param_1,(undefined1 *)((longlong)ppuVar25 + 0x130),0x13);
  fVar31 = *(float *)((longlong)ppuVar25 + 0x130);
  if ((0.0 <= fVar31) && (*(float *)(param_2 + 0x10) <= 0.0 && *(float *)(param_2 + 0x10) != 0.0)) {
    fVar31 = (float)((uint)fVar31 ^ uVar9);
  }
  fVar49 = *(float *)((longlong)ppuVar25 + 0x138);
  if (_DAT_142f7aae4 <= fVar31) {
    fVar31 = _DAT_142f7aae4;
  }
  fVar50 = *(float *)((longlong)ppuVar25 + 0x140);
  if (fVar31 <= _DAT_142f85138) {
    fVar31 = _DAT_142f85138;
  }
  *(float *)(param_2 + 0x10) = fVar31;
  fVar31 = fVar49 - fVar50;
  if (_DAT_142f7aae4 <= fVar49 - fVar50) {
    fVar31 = _DAT_142f7aae4;
  }
  if (fVar31 <= _DAT_142f85138) {
    fVar31 = _DAT_142f85138;
  }
  *(float *)((longlong)param_2 + 0x84) = fVar31;
  fVar38 = _UNK_1431107ec;
  fVar48 = _UNK_1431107e8;
  fVar50 = _UNK_1431107e4;
  fVar49 = _DAT_1431107e0;
  fVar31 = _DAT_142f7aad0;
  if (*(int *)(param_1 + 0x968) < 1) {
    return;
  }
  uVar34 = param_2[9];
  *(undefined8 *)((longlong)ppuVar25 + 0xa0) = param_2[8];
  *(undefined8 *)((longlong)ppuVar25 + 0xa8) = uVar34;
  *(undefined4 *)((longlong)ppuVar25 + 0xf0) = unaff_XMM8_Da;
  *(undefined4 *)((longlong)ppuVar25 + 0xf4) = unaff_XMM8_Db;
  *(undefined4 *)((longlong)ppuVar25 + 0xf8) = unaff_XMM8_Dc;
  *(undefined4 *)((longlong)ppuVar25 + 0xfc) = unaff_XMM8_Dd;
  *(undefined4 *)((longlong)ppuVar25 + 0xa4) = 0;
  *(float *)((longlong)ppuVar25 + 0xd0) = unaff_XMM10_Da;
  *(undefined4 *)((longlong)ppuVar25 + 0xd4) = unaff_XMM10_Db;
  *(undefined4 *)((longlong)ppuVar25 + 0xd8) = unaff_XMM10_Dc;
  *(undefined4 *)((longlong)ppuVar25 + 0xdc) = unaff_XMM10_Dd;
  fVar36 = *(float *)((longlong)ppuVar25 + 0xa8) * *(float *)((longlong)ppuVar25 + 0xa8) +
           *(float *)((longlong)ppuVar25 + 0xa0) * *(float *)((longlong)ppuVar25 + 0xa0);
  if (_DAT_142f7aad0 <= fVar36) {
    auVar5._4_4_ = fVar36;
    auVar5._0_4_ = fVar36;
    auVar5._8_4_ = fVar36;
    auVar5._12_4_ = fVar36;
    auVar35 = rsqrtps(ZEXT416((uint)fVar36),auVar5);
    fVar39 = auVar35._0_4_;
    fVar42 = auVar35._4_4_;
    fVar43 = auVar35._8_4_;
    fVar37 = auVar35._12_4_;
    fVar46 = (_DAT_1431107e0 - fVar39 * fVar39 * fVar36) * fVar39 * _DAT_143110800;
    fVar39 = *(float *)((longlong)ppuVar25 + 0xa0) * fVar46;
    fVar42 = *(float *)((longlong)ppuVar25 + 0xa4) *
             (_UNK_1431107e4 - fVar42 * fVar42 * fVar36) * fVar42 * _UNK_143110804;
    fVar43 = *(float *)((longlong)ppuVar25 + 0xa8) *
             (_UNK_1431107e8 - fVar43 * fVar43 * fVar36) * fVar43 * _UNK_143110808;
    fVar37 = *(float *)((longlong)ppuVar25 + 0xac) *
             (_UNK_1431107ec - fVar37 * fVar37 * fVar36) * fVar37 * _UNK_14311080c;
    if (0.0 <= fVar46 * fVar36) goto LAB_140cb4777;
  }
  fVar39 = _DAT_14328cde0;
  fVar42 = _DAT_14328cde4;
  fVar43 = _DAT_14328cde8;
  fVar37 = _DAT_14328cdec;
LAB_140cb4777:
  *(float *)((longlong)ppuVar25 + 0xa0) = fVar39;
  *(float *)((longlong)ppuVar25 + 0xa4) = fVar42;
  *(float *)((longlong)ppuVar25 + 0xa8) = fVar43;
  *(float *)((longlong)ppuVar25 + 0xac) = fVar37;
  *(undefined8 *)((longlong)ppuVar25 + 0x78) = 0x140cb4790;
  cVar10 = FUN_140cb3b10(param_1,(undefined1 *)((longlong)ppuVar25 + 0xa0),2);
  if (cVar10 != '\0') {
    fVar36 = *(float *)((longlong)ppuVar25 + 0xa0);
    fVar37 = *(float *)((longlong)ppuVar25 + 0xa8);
    *(float *)((longlong)ppuVar25 + 0xe0) = unaff_XMM9_Da;
    *(undefined4 *)((longlong)ppuVar25 + 0xe4) = unaff_XMM9_Db;
    *(undefined4 *)((longlong)ppuVar25 + 0xe8) = unaff_XMM9_Dc;
    *(undefined4 *)((longlong)ppuVar25 + 0xec) = unaff_XMM9_Dd;
    if (((fVar39 != fVar36) || (fVar42 != *(float *)((longlong)ppuVar25 + 0xa4))) ||
       (fVar43 != fVar37)) {
      *(undefined4 *)((longlong)ppuVar25 + 0xa4) = 0;
      *(float *)((longlong)ppuVar25 + 0xc0) = unaff_XMM11_Da;
      *(undefined4 *)((longlong)ppuVar25 + 0xc4) = unaff_XMM11_Db;
      *(undefined4 *)((longlong)ppuVar25 + 200) = unaff_XMM11_Dc;
      *(undefined4 *)((longlong)ppuVar25 + 0xcc) = unaff_XMM11_Dd;
      *(undefined4 *)((longlong)ppuVar25 + 0xb0) = unaff_XMM12_Da;
      *(undefined4 *)((longlong)ppuVar25 + 0xb4) = unaff_XMM12_Db;
      *(undefined4 *)((longlong)ppuVar25 + 0xb8) = unaff_XMM12_Dc;
      *(undefined4 *)((longlong)ppuVar25 + 0xbc) = unaff_XMM12_Dd;
      fVar37 = fVar37 * fVar37 + fVar36 * fVar36;
      fVar36 = _DAT_14328cde8;
      fVar42 = _DAT_14328cde0;
      if (fVar31 <= fVar37) {
        auVar6._4_4_ = fVar37;
        auVar6._0_4_ = fVar37;
        auVar6._8_4_ = fVar37;
        auVar6._12_4_ = fVar37;
        auVar35 = rsqrtps(ZEXT416((uint)fVar37),auVar6);
        fVar46 = auVar35._0_4_;
        fVar41 = auVar35._4_4_;
        fVar44 = auVar35._8_4_;
        fVar45 = auVar35._12_4_;
        fVar46 = (fVar49 - fVar46 * fVar46 * fVar37) * fVar46 * _DAT_143110800;
        *(float *)((longlong)ppuVar25 + 0xa0) = *(float *)((longlong)ppuVar25 + 0xa0) * fVar46;
        *(float *)((longlong)ppuVar25 + 0xa4) =
             *(float *)((longlong)ppuVar25 + 0xa4) *
             (fVar50 - fVar41 * fVar41 * fVar37) * fVar41 * _UNK_143110804;
        *(float *)((longlong)ppuVar25 + 0xa8) =
             *(float *)((longlong)ppuVar25 + 0xa8) *
             (fVar48 - fVar44 * fVar44 * fVar37) * fVar44 * _UNK_143110808;
        *(float *)((longlong)ppuVar25 + 0xac) =
             *(float *)((longlong)ppuVar25 + 0xac) *
             (fVar38 - fVar45 * fVar45 * fVar37) * fVar45 * _UNK_14311080c;
        if (0.0 <= fVar46 * fVar37) {
          fVar36 = *(float *)((longlong)ppuVar25 + 0xa8);
          fVar42 = *(float *)((longlong)ppuVar25 + 0xa0);
        }
      }
      fVar50 = *(float *)(param_2 + 0x10);
      fVar48 = *(float *)((longlong)param_2 + 0x84);
      fVar38 = fVar48 * fVar48 + fVar50 * fVar50;
      if (fVar31 < fVar38) {
        auVar35 = rsqrtss(ZEXT416((uint)fVar38),ZEXT416((uint)fVar38));
        fVar31 = auVar35._0_4_;
        fVar38 = fVar38 * (fVar49 - fVar38 * fVar31 * fVar31) * fVar31 * _DAT_143110800;
      }
      else {
        fVar38 = 0.0;
      }
      if ((fVar50 == 0.0) && (fVar48 == 0.0)) {
        fVar31 = 0.0;
      }
      else {
        *(undefined8 *)((longlong)ppuVar25 + 0x78) = 0x140cb48ce;
        fVar31 = (float)FUN_1426ce1e4();
      }
      if ((fVar39 == 0.0) && (fVar43 == 0.0)) {
        fVar49 = 0.0;
      }
      else {
        *(undefined8 *)((longlong)ppuVar25 + 0x78) = 0x140cb48ee;
        fVar49 = (float)FUN_1426ce1e4();
      }
      if ((fVar42 != 0.0) || (fVar36 != 0.0)) {
        *(undefined8 *)((longlong)ppuVar25 + 0x78) = 0x140cb490a;
        fVar32 = (float)FUN_1426ce1e4();
      }
      *(undefined8 *)((longlong)ppuVar25 + 0x78) = 0x140cb4923;
      uVar34 = func_0x0001426c40f0(fVar31 - (fVar32 - fVar49));
      *(float *)(param_2 + 0x10) = (float)uVar34 * fVar38;
      *(float *)((longlong)param_2 + 0x84) = (float)((ulonglong)uVar34 >> 0x20) * fVar38;
    }
  }
  return;
}


// ===== sub_140cc0dc0 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* The wish copy and +0x10fc/+0x1100 spring inside the mover update */

void MoverWishSpring(longlong param_1,longlong param_2,float param_3)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  float fVar8;
  undefined8 uVar9;
  float extraout_XMM0_Dc;
  float fVar10;
  float fVar11;
  undefined1 auVar12 [12];
  undefined8 local_68;
  undefined8 uStack_60;
  undefined8 local_58;
  undefined8 uStack_50;
  float local_48;
  float fStack_44;
  float fStack_40;
  undefined4 uStack_3c;
  
  if ((*(char *)(param_2 + 0x98) != '\0') && ((*(uint *)(param_1 + 0x10d0) & 0x80000c) == 0)) {
    uVar9 = *(undefined8 *)(param_2 + 0x68);
    *(undefined8 *)(param_1 + 0x1140) = *(undefined8 *)(param_2 + 0x60);
    *(undefined8 *)(param_1 + 0x1148) = uVar9;
  }
  fVar8 = *(float *)(param_1 + 0x1140);
  fVar11 = *(float *)(param_1 + 0x1144);
  fVar10 = *(float *)(param_1 + 0x1148);
  uStack_3c = *(undefined4 *)(param_1 + 0x114c);
  local_48 = fVar8;
  fStack_44 = fVar11;
  fStack_40 = fVar10;
  if ((*(int *)(param_1 + 0x1520) == *(int *)(param_1 + 0x78)) &&
     (*(int *)(param_1 + 0x1524) == *(int *)(param_1 + 0x7c))) {
    local_58 = *(undefined8 *)(param_1 + 0xc0);
    uStack_50 = *(undefined8 *)(param_1 + 200);
    local_68 = *(undefined8 *)(param_1 + 0x90);
    uStack_60 = *(undefined8 *)(param_1 + 0x98);
    fVar2 = *(float *)(param_1 + 0x80);
    fVar3 = *(float *)(param_1 + 0x84);
    fVar4 = *(float *)(param_1 + 0x88);
    FUN_140ca5d00(param_1,&local_58);
    FUN_140ca5d00(param_1,&local_68);
    auVar12._0_4_ = ((fVar2 + (float)local_68) - fVar8) * (float)local_58;
    auVar12._4_4_ = ((fVar3 + local_68._4_4_) - fVar11) * local_58._4_4_;
    auVar12._8_4_ = ((fVar4 + (float)uStack_60) - fVar10) * (float)uStack_50;
  }
  else {
    FUN_140ca7700(param_1,&local_58,&local_48);
    uVar9 = VariantPosition(*(undefined8 *)(param_1 + 0x1ad8));
    auVar12._0_4_ = ((float)uVar9 - (float)local_58) * *(float *)(param_1 + 0xc0);
    auVar12._4_4_ =
         ((float)((ulonglong)uVar9 >> 0x20) - local_58._4_4_) * *(float *)(param_1 + 0xc4);
    auVar12._8_4_ = (extraout_XMM0_Dc - (float)uStack_50) * *(float *)(param_1 + 200);
  }
  fVar8 = (float)MoverRampScalar(param_1);
  uVar5 = _DAT_142f7aaf0;
  fVar8 = (auVar12._4_4_ + auVar12._0_4_ + auVar12._8_4_) - fVar8;
  pfVar1 = (float *)(param_1 + 0x110c);
  if ((float)((uint)fVar8 & _DAT_142f7aaf0) <= _DAT_14311081c) {
    *(undefined8 *)(param_1 + 0x10fc) = 0;
    fVar11 = 0.0;
    *pfVar1 = 0.0;
  }
  else {
    fVar11 = *(float *)(param_1 + 0x5c0);
    fVar10 = fVar11 * _DAT_142f88c18 * param_3;
    fVar11 = (*pfVar1 - fVar8 * param_3 * _DAT_14311082c * fVar11 * fVar11) /
             ((*(float *)(param_1 + 0x5c4) + *(float *)(param_1 + 0x5c4) + fVar10) * fVar10 +
             _DAT_142f7aae4);
    *pfVar1 = fVar11;
    fVar11 = fVar11 * param_3 + fVar8;
    fVar10 = *(float *)(param_1 + 0x10fc);
    *(float *)(param_1 + 0x10fc) = fVar11;
    fVar2 = _DAT_142f81780;
    fVar10 = (float)((uint)(fVar11 - fVar10) & uVar5);
    if ((float)((uint)fVar11 & uVar5) <= _DAT_14311081c) {
      *(undefined4 *)(param_1 + 0x10fc) = 0;
      fVar11 = 0.0;
      if (param_3 <= fVar2) {
        *pfVar1 = 0.0;
      }
      else {
        *pfVar1 = (_DAT_142f85138 / param_3) * fVar8;
      }
    }
    fVar8 = *(float *)(param_1 + 0x1100);
    if (fVar8 == 0.0) goto LAB_140cc0fe7;
    if (fVar10 <= (float)((uint)fVar8 & uVar5)) {
      if (fVar8 <= 0.0) {
        fVar10 = (float)((uint)fVar10 ^ _DAT_142f817a0);
      }
      fVar8 = fVar8 - fVar10;
      *(float *)(param_1 + 0x1100) = fVar8;
      goto LAB_140cc0fe7;
    }
    *(undefined4 *)(param_1 + 0x1100) = 0;
  }
  fVar8 = 0.0;
LAB_140cc0fe7:
  fVar10 = *(float *)(param_1 + 0x688);
  if (*(float *)(param_1 + 0x68c) <= fVar11) {
    fVar11 = *(float *)(param_1 + 0x68c);
  }
  if (fVar11 <= fVar10) {
    fVar11 = fVar10;
  }
  *(float *)(param_1 + 0x10fc) = fVar11;
  if (*(float *)(param_1 + 0x68c) <= fVar8) {
    fVar8 = *(float *)(param_1 + 0x68c);
  }
  if (fVar8 <= fVar10) {
    fVar8 = fVar10;
  }
  *(float *)(param_1 + 0x1100) = fVar8;
  FUN_140ca02d0(param_1 + 0x10d0);
  fVar8 = *pfVar1 * _DAT_143110770 + _DAT_142f80ff8;
  iVar7 = (int)fVar8;
  iVar6 = iVar7 + -1;
  if ((float)iVar7 <= fVar8) {
    iVar6 = iVar7;
  }
  *pfVar1 = (float)(int)(float)iVar6 * _DAT_143110768;
  return;
}


