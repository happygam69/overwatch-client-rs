
// WARNING: Instruction at (ram,0x000140cb2f7c) overlaps instruction at (ram,0x000140cb2f7a)
// 
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

int FUN_140cb2db0(longlong *param_1,undefined8 param_2,float *param_3,int param_4)

{
  longlong lVar1;
  code *pcVar2;
  undefined8 *puVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  longlong *plVar8;
  longlong lVar9;
  ulonglong *puVar10;
  longlong lVar11;
  ulonglong uVar12;
  ulonglong uVar13;
  ulonglong **ppuVar14;
  ulonglong **ppuVar15;
  undefined1 *puVar16;
  int iVar17;
  bool bVar18;
  bool bVar19;
  float fVar20;
  undefined4 unaff_XMM6_Da;
  undefined4 unaff_XMM6_Db;
  undefined4 unaff_XMM6_Dc;
  undefined4 unaff_XMM6_Dd;
  undefined4 unaff_XMM7_Da;
  undefined4 unaff_XMM7_Db;
  undefined4 unaff_XMM7_Dc;
  undefined4 unaff_XMM7_Dd;
  uint auStackX_8 [2];
  ulonglong *puStack_100;
  undefined1 auStack_f8 [64];
  byte abStack_b8 [16];
  ulonglong auStack_a8 [2];
  ulonglong uStack_98;
  ulonglong auStack_90 [9];
  undefined1 local_47 [31];
  
  puVar16 = local_47;
  ppuVar14 = (ulonglong **)auStack_f8;
  ppuVar15 = (ulonglong **)auStack_f8;
  uVar12 = (param_1[1] + 0x1e2421a4798a328U >> 0x22 | (param_1[1] + 0x1e2421a4798a328U) * 0x40000000
           ) ^ 0xe1379e3cb308170d;
  uVar13 = uVar12 >> 0x2b | uVar12 << 0x15;
  puStack_100 = (ulonglong *)0x140cb2e19;
  func_0x000140c7b380(&uStack_98,auStack_90,abStack_b8,auStackX_8);
  uVar12 = *(ulonglong *)(uVar13 + 0x110 + (ulonglong)auStackX_8[0] * 8);
  auStack_90[0] = uVar12 & auStack_90[0];
  iVar17 = (int)((uVar12 & uStack_98) >> (abStack_b8[0] & 0x3f));
  auStack_90[0] = auStack_90[0] - (auStack_90[0] >> 1 & 0x5555555555555555);
  uVar12 = (auStack_90[0] >> 2 & 0x3333333333333333) + (auStack_90[0] & 0x3333333333333333);
  uVar12 = *(ulonglong *)
            (*(longlong *)(uVar13 + 0x80) +
            ((((uVar12 >> 4) + uVar12 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)auStackX_8[0] + 0x130 + uVar13)) * 8);
  puVar10 = auStack_a8;
  bVar18 = false;
  auStack_a8[0] =
       ((uVar12 >> 0x38 | uVar12 << 8) + 0x4d79452d486f9431 ^ *(ulonglong *)(_DAT_143b79598 + 0x198)
       ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3;
  bVar19 = auStack_a8[0] == 0;
  puStack_100 = (ulonglong *)0x140cb2ef6;
  fVar20 = (float)func_0x000140543440();
  if (bVar18 || bVar19) {
    if (!bVar18 && !bVar19) goto code_r0x000140cb2f1a;
    if (bVar18 || bVar19) goto code_r0x000140cb2f3b;
code_r0x000140cb2f2f:
    puVar3 = *ppuVar14;
    puVar16 = (undefined1 *)*puVar3;
    *(uint *)((longlong)param_1 + 0x69390377) = *(uint *)((longlong)param_1 + 0x69390377) >> 7;
    ppuVar15 = (ulonglong **)(puVar3 + 1);
code_r0x000140cb2f3b:
    uVar12 = *(ulonglong *)(puVar16 + -0x61);
    *(undefined4 *)((longlong)ppuVar15 + 0xc0) = unaff_XMM6_Da;
    *(undefined4 *)((longlong)ppuVar15 + 0xc4) = unaff_XMM6_Db;
    *(undefined4 *)((longlong)ppuVar15 + 200) = unaff_XMM6_Dc;
    *(undefined4 *)((longlong)ppuVar15 + 0xcc) = unaff_XMM6_Dd;
    uVar12 = (uVar12 << 0x2b | uVar12 >> 0x15) & (longlong)-iVar17;
    if (puVar16[0x7f] != '\0') {
      fVar20 = 1.0;
      goto LAB_140cb2ff8;
    }
    puVar16[0x7f] = 0;
    *(undefined8 *)((longlong)ppuVar15 + -8) = 0x140cb2f7a;
    fVar20 = (float)FUN_140ca95b0(param_1,param_2,puVar16 + 0x7f);
    bVar18 = puVar16[0x7f] == '\0';
  }
  else {
    if (!bVar18 && !bVar19) {
      ppuVar15 = (ulonglong **)auStack_f8;
      if (bVar18 || bVar19) {
        ppuVar15 = (ulonglong **)auStack_f8;
      }
      goto code_r0x000140cb2f3b;
    }
    param_1 = (longlong *)0x191df398;
    iVar17 = iVar17 + 0x626b6444;
    puVar10 = (ulonglong *)(ulonglong)((int)puVar10 + 0x1376909e);
code_r0x000140cb2f1a:
    uVar12 = (ulonglong)((int)uVar13 + 0xbdf354db);
    ppuVar15 = &puStack_100;
    ppuVar14 = &puStack_100;
    puStack_100 = puVar10;
    bVar18 = (int)puVar10 == -0x5b;
    if (!SCARRY4((int)puVar10,0x5b)) goto code_r0x000140cb2f2f;
  }
  if (!bVar18) {
    uVar13 = (param_1[1] + 0x1e2421a4798a328U >> 0x22 |
             (param_1[1] + 0x1e2421a4798a328U) * 0x40000000) ^ 0xe1379e3cb308170d;
    lVar1 = *(longlong *)((uVar13 >> 0x2b | uVar13 << 0x15) + 0x28);
    *(undefined8 *)((longlong)ppuVar15 + -8) = 0x140cb2fcf;
    plVar8 = (longlong *)
             func_0x000140c28eb0((lVar1 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) +
                                 0xb9e8ebfc25914309);
    if (plVar8 != (longlong *)0x0) {
      pcVar2 = *(code **)(*plVar8 + 0x18);
      *(undefined1 **)((longlong)ppuVar15 + -8) = &LAB_140cb2fe6;
      (*pcVar2)(plVar8,0x12);
    }
  }
  fVar20 = fVar20 * *(float *)((longlong)param_1 + 0x664);
LAB_140cb2ff8:
  *(undefined4 *)((longlong)ppuVar15 + 0xb0) = unaff_XMM7_Da;
  *(undefined4 *)((longlong)ppuVar15 + 0xb4) = unaff_XMM7_Db;
  *(undefined4 *)((longlong)ppuVar15 + 0xb8) = unaff_XMM7_Dc;
  *(undefined4 *)((longlong)ppuVar15 + 0xbc) = unaff_XMM7_Dd;
  if ((uVar12 == 0) || (fVar20 <= 0.0)) {
    param_4 = 0;
  }
  else {
    param_4 = *(int *)(uVar12 + 0x28) + 1 + param_4;
    if ((puVar16[0x6f] == '\0') && (puVar16[0x77] != '\0')) {
      fVar4 = *param_3;
      fVar5 = param_3[1];
      fVar6 = param_3[2];
      fVar7 = param_3[3];
      param_1[0x33c] = param_1[0x33c] + 1;
      lVar1 = param_1[0x33c];
      *(float *)(puVar16 + -0x61) = fVar20 * fVar4;
      *(float *)(puVar16 + -0x5d) = fVar20 * fVar5;
      *(float *)(puVar16 + -0x59) = fVar20 * fVar6;
      *(float *)(puVar16 + -0x55) = fVar20 * fVar7;
      *(undefined4 *)((longlong)ppuVar15 + 0x38) = 0x40a00000;
      *(undefined1 **)((longlong)ppuVar15 + 0x30) = puVar16 + -0x61;
      *(int *)((longlong)ppuVar15 + 0x28) = param_4;
      *(longlong *)((longlong)ppuVar15 + 0x20) = lVar1;
      *(undefined8 *)((longlong)ppuVar15 + -8) = 0x140cb3083;
      ApplyStateModifiersThenSubmit(param_1,uVar12 + 0x20,2,0);
      *(int *)((longlong)param_1 + 0x10e4) = param_4;
    }
    else {
      fVar4 = *param_3;
      fVar5 = param_3[1];
      fVar6 = param_3[2];
      fVar7 = param_3[3];
      param_1[0x33c] = param_1[0x33c] + 1;
      lVar1 = param_1[0x33c];
      *(float *)(puVar16 + -0x61) = fVar20 * fVar4;
      *(float *)(puVar16 + -0x5d) = fVar20 * fVar5;
      *(float *)(puVar16 + -0x59) = fVar20 * fVar6;
      *(float *)(puVar16 + -0x55) = fVar20 * fVar7;
      *(undefined4 *)((longlong)ppuVar15 + 0x38) = 0x40a00000;
      *(undefined1 **)((longlong)ppuVar15 + 0x30) = puVar16 + -0x61;
      *(int *)((longlong)ppuVar15 + 0x28) = param_4;
      *(longlong *)((longlong)ppuVar15 + 0x20) = lVar1;
      *(undefined8 *)((longlong)ppuVar15 + -8) = 0x140cb30de;
      ApplyStateModifiersThenSubmit(param_1,uVar12 + 0x20,1,0);
      fVar20 = 320000.0 / (float)_DAT_143871e08;
      if (0.0 <= fVar20) {
        fVar20 = fVar20 + 0.5;
      }
      else {
        fVar20 = fVar20 - 0.5;
      }
      param_1[0x33c] = param_1[0x33c] + 1;
      lVar1 = param_1[0x33c];
      if (param_1[0x35b] != 0) {
        *(undefined4 *)(puVar16 + -0x21) = 0xffffffff;
        *(undefined ***)(puVar16 + -0x41) = &PTR_ConstructStateModifierRecord_143110120;
        *(undefined4 *)(puVar16 + -0x39) = 3;
        *(longlong *)(puVar16 + -0x31) = lVar1;
        *(int *)(puVar16 + -0x25) = param_4;
        *(undefined4 *)(puVar16 + -0x19) = 4;
        *(undefined4 *)(puVar16 + -0x15) = 1;
        *(undefined8 *)(puVar16 + -0x11) = 0x3c23d70a;
        *(undefined4 *)(puVar16 + -0x29) = 0;
        *(undefined8 *)((longlong)ppuVar15 + -8) = 0x140cb317a;
        UpsertStateModifier(param_1 + 0x10e,puVar16 + -0x41);
        pcVar2 = *(code **)(*param_1 + 0x68);
        *(undefined1 **)((longlong)ppuVar15 + -8) = &LAB_140cb3185;
        (*pcVar2)(param_1,1);
      }
      if (param_1[0x35b] != 0) {
        iVar17 = (int)param_1[0x10f] + -1;
        if (-1 < iVar17) {
          lVar11 = (longlong)iVar17;
          lVar9 = lVar11 * 0x38 + param_1[0x10e];
          do {
            if ((*(int *)(lVar9 + 8) == 3) && (*(longlong *)(lVar9 + 0x10) == lVar1)) {
              *(int *)(lVar9 + 0x20) = (int)fVar20 + param_4;
              break;
            }
            lVar9 = lVar9 + -0x38;
            lVar11 = lVar11 + -1;
          } while (-1 < lVar11);
        }
        pcVar2 = *(code **)(*param_1 + 0x68);
        *(undefined1 **)((longlong)ppuVar15 + -8) = &LAB_140cb31d0;
        (*pcVar2)(param_1,CONCAT71((uint7)(uint3)((uint)((int)fVar20 + param_4) >> 8),1));
      }
      if (*(char *)((longlong)param_1 + 0x1a85) != '\0') {
        *(int *)((longlong)param_1 + 0x10e4) = param_4;
      }
    }
  }
  return param_4;
}

