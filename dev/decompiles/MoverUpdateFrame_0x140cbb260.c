
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// The per-frame body update: modifiers, submit, input build, wish spring, then direct
// SetCharacterControllerVelocity

void MoverUpdateFrame(longlong param_1,undefined4 *param_2,ulonglong param_3,undefined8 param_4)

{
  undefined1 uVar1;
  longlong lVar2;
  longlong lVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  longlong lVar7;
  undefined4 *puVar8;
  ulonglong uVar9;
  longlong lVar10;
  undefined8 unaff_R12;
  undefined8 unaff_R13;
  int iVar11;
  undefined8 unaff_R15;
  undefined4 uVar12;
  undefined8 uVar13;
  float fVar14;
  float fVar15;
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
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
  lVar7 = __chkstk();
  lVar7 = -lVar7;
  local_78 = _DAT_143ac5f40 ^ (ulonglong)(&stack0xffffffffffffffd8 + lVar7);
  lVar2 = *(longlong *)(param_1 + 0x1ad8);
  *(undefined4 **)(&stack0x00000048 + lVar7) = param_2;
  if ((lVar2 != 0) && (*(char *)(param_1 + 0x1a77) != '\0')) {
    uVar12 = *(undefined4 *)(param_1 + 0x1520);
    *(undefined8 *)(&stack0x0000f980 + lVar7) = unaff_R12;
    lVar2 = param_1 + 0x10d0;
    *(undefined4 *)(param_1 + 0x78) = uVar12;
    uVar12 = *(undefined4 *)(param_1 + 0x1524);
    *(undefined8 *)(&stack0x0000f940 + lVar7) = unaff_R13;
    *(undefined8 *)(&stack0x0000f938 + lVar7) = unaff_R15;
    *(undefined8 *)(&stack0x0000f928 + lVar7) = unaff_XMM6_Qa;
    *(undefined8 *)(&stack0x0000f930 + lVar7) = unaff_XMM6_Qb;
    *(undefined4 *)(param_1 + 0x7c) = uVar12;
    uVar12 = *(undefined4 *)(param_1 + 0x1140);
    uVar4 = *(undefined4 *)(param_1 + 0x1144);
    uVar5 = *(undefined4 *)(param_1 + 0x1148);
    uVar6 = *(undefined4 *)(param_1 + 0x114c);
    *(undefined4 *)(&stack0x0000f918 + lVar7) = unaff_XMM7_Da;
    *(undefined4 *)(&stack0x0000f91c + lVar7) = unaff_XMM7_Db;
    *(undefined4 *)(&stack0x0000f920 + lVar7) = unaff_XMM7_Dc;
    *(undefined4 *)(&stack0x0000f924 + lVar7) = unaff_XMM7_Dd;
    *(undefined4 *)(param_1 + 0x80) = uVar12;
    *(undefined4 *)(param_1 + 0x84) = uVar4;
    *(undefined4 *)(param_1 + 0x88) = uVar5;
    *(undefined4 *)(param_1 + 0x8c) = uVar6;
    *(undefined8 *)(&stack0x0000f908 + lVar7) = unaff_XMM8_Qa;
    *(undefined8 *)(&stack0x0000f910 + lVar7) = unaff_XMM8_Qb;
    *(undefined8 *)((longlong)&uStack_30 + lVar7) = 0x140cbb31e;
    puVar8 = (undefined4 *)MoverRampVector(uVar12,(longlong)auStackX_8 + lVar7,lVar2);
    uVar12 = puVar8[1];
    uVar4 = puVar8[2];
    uVar5 = puVar8[3];
    *(undefined4 *)(param_1 + 0x90) = *puVar8;
    *(undefined4 *)(param_1 + 0x94) = uVar12;
    *(undefined4 *)(param_1 + 0x98) = uVar4;
    *(undefined4 *)(param_1 + 0x9c) = uVar5;
    uVar9 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
    uVar9 = (uVar9 >> 0x22 | uVar9 * 0x40000000) ^ 0xe1379e3cb308170d;
    *(undefined8 *)((longlong)&uStack_30 + lVar7) = 0x140cbb357;
    FUN_140de3940(auStack_f828,uVar9 >> 0x2b | uVar9 << 0x15);
    uVar9 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
    uVar9 = (uVar9 >> 0x22 | uVar9 * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar9 = uVar9 >> 0x2b | uVar9 << 0x15;
    *(undefined8 *)(&stack0xfffffffffffffff8 + lVar7) = 0;
    lVar3 = *(longlong *)(uVar9 + 0x28);
    *(undefined8 *)((longlong)&uStack_30 + lVar7) = 0x140cbb3ac;
    FUN_140ce96b0(auStack_f1c8,uVar9,
                  (lVar3 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914309,
                  auStack_f828);
    *(undefined8 *)((longlong)&uStack_30 + lVar7) = 0x140cbb3bf;
    FUN_140cb11d0(auStack_f5d8,param_1,auStack_f828);
    *(bool *)(param_1 + 0x1a80) = 0 < iStack_180;
    *(undefined1 *)(param_1 + 0x1a7d) = 0;
    uVar12 = param_2[1];
    uVar4 = param_2[2];
    uVar5 = param_2[3];
    *(undefined4 *)(param_1 + 0xd0) = *param_2;
    *(undefined4 *)(param_1 + 0xd4) = uVar12;
    *(undefined4 *)(param_1 + 0xd8) = uVar4;
    *(undefined4 *)(param_1 + 0xdc) = uVar5;
    *(undefined4 *)(param_1 + 0xe0) = param_2[4];
    iVar11 = (int)param_3;
    if (0 < (int)*(uint *)(param_1 + 0x1a58)) {
      lVar3 = *(longlong *)(param_1 + 0x1a50);
      lVar10 = (longlong)(int)((param_3 & 0xffffffff) % (ulonglong)*(uint *)(param_1 + 0x1a58)) *
               0x20;
      if (*(int *)(lVar10 + 0x10 + lVar3) == iVar11) {
        auVar17 = *(undefined1 (*) [16])(lVar10 + lVar3);
        *(undefined1 (*) [16])(&stack0x00000028 + lVar7) = auVar17;
        fVar14 = auVar17._4_4_ * auVar17._4_4_ + auVar17._0_4_ * auVar17._0_4_ +
                 auVar17._8_4_ * auVar17._8_4_;
        if (1.17549435e-36 < fVar14) {
          auVar16 = rsqrtss(ZEXT416((uint)fVar14),ZEXT416((uint)fVar14));
          fVar15 = auVar16._0_4_;
          fVar14 = fVar14 * (3.0 - fVar14 * fVar15 * fVar15) * fVar15 * 0.5;
          if (1.0 < fVar14) {
            auVar16._4_4_ = fVar14;
            auVar16._0_4_ = fVar14;
            auVar16._8_4_ = fVar14;
            auVar16._12_4_ = fVar14;
            auVar17 = divps(auVar17,auVar16);
            *(undefined1 (*) [16])(&stack0x00000028 + lVar7) = auVar17;
          }
        }
        *(undefined8 *)((longlong)&uStack_30 + lVar7) = 0x140cbb4a3;
        uVar12 = FUN_140c9e430(lVar2);
        *(undefined8 *)((longlong)&uStack_30 + lVar7) = 0x140cbb4b2;
        uVar13 = func_0x0001426c40f0(uVar12);
        uVar1 = *(undefined1 *)(lVar10 + 0x14 + lVar3);
        *(int *)((longlong)auStackX_8 + lVar7) = (int)uVar13;
        *(int *)((longlong)auStackX_8 + lVar7 + 8) = (int)((ulonglong)uVar13 >> 0x20);
        *(undefined4 *)((longlong)auStackX_8 + lVar7 + 4) = 0;
        *(undefined4 *)((longlong)auStackX_8 + lVar7 + 0xc) = 0;
        *(undefined8 *)((longlong)&uStack_30 + lVar7) = 0x140cbb4ee;
        FUN_140c13160(param_1 + 0xd0,(longlong)auStackX_8 + lVar7,&stack0x00000028 + lVar7,uVar1);
      }
    }
    *(undefined8 *)((longlong)&uStack_30 + lVar7) = 0x140cbb500;
    FUN_140cc20c0(param_1,param_1 + 0xd0);
    *(int *)(param_1 + 0xe4) = iVar11;
    *(undefined8 *)(param_1 + 0xe8) = param_4;
    *(undefined4 *)(param_1 + 0x250) = *(undefined4 *)(param_1 + 0xc0);
    *(undefined4 *)(param_1 + 0x254) = *(undefined4 *)(param_1 + 0xc4);
    *(undefined4 *)(param_1 + 600) = *(undefined4 *)(param_1 + 200);
    *(undefined4 *)(param_1 + 0x25c) = *(undefined4 *)(param_1 + 0xcc);
    *(int *)(param_1 + 0x10d8) = iVar11;
                    // WARNING: Subroutine does not return
    *(undefined8 *)((longlong)&uStack_30 + lVar7) = 0x140cbb530;
    FUN_140c9e260(lVar2,(longlong)auStackX_8 + lVar7);
  }
  *(undefined8 *)((longlong)&uStack_30 + lVar7) = 0x140cbc042;
  FUN_1426c3d40(local_78 ^ (ulonglong)(&stack0xffffffffffffffd8 + lVar7));
  return;
}

