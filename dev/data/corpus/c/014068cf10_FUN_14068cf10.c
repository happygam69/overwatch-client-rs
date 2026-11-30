
// WARNING: Control flow encountered bad instruction data
// WARNING: Instruction at (ram,0x00014068d0b2) overlaps instruction at (ram,0x00014068d0b0)
// 
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 * FUN_14068cf10(longlong param_1,undefined8 *param_2)

{
  code *pcVar1;
  undefined8 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  longlong lVar6;
  ulonglong uVar7;
  char *pcVar8;
  longlong lVar9;
  longlong *plVar10;
  ulonglong *puVar11;
  undefined8 *puVar12;
  ulonglong uVar13;
  int iVar14;
  ulonglong uVar15;
  undefined8 *puVar16;
  undefined8 *puVar17;
  int unaff_ESI;
  longlong in_R10;
  undefined8 unaff_R14;
  bool bVar18;
  char cVar19;
  char cVar20;
  undefined8 uStack_580;
  undefined8 auStack_578 [7];
  ulonglong auStack_540 [2];
  uint uStack_530;
  byte abStack_52c [36];
  ulonglong uStack_508;
  ulonglong uStack_500;
  longlong lStack_4f8;
  undefined4 uStack_4f0;
  undefined4 uStack_4e8;
  undefined4 uStack_4e4;
  undefined4 uStack_4e0;
  undefined4 uStack_4dc;
  undefined4 uStack_4d8;
  undefined1 auStack_4d0 [24];
  undefined1 auStack_4b8 [64];
  undefined1 local_478 [1072];
  ulonglong local_48;
  
  puVar16 = auStack_578;
  puVar12 = auStack_578;
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_578;
  puVar17 = auStack_578;
  if (*(char *)(param_2 + 0x1bc) == '\0') goto LAB_14068d610;
  uStack_580 = 0x14068cf51;
  lVar6 = FUN_1407875e0(param_2);
  if ((lVar6 != 0) && (puVar17 = auStack_578, 0 < *(int *)(lVar6 + 0x30))) goto LAB_14068d610;
  uStack_580 = 0x14068cf70;
  lVar6 = FUN_140786360(param_2);
  puVar17 = auStack_578;
  if (lVar6 == 0) goto LAB_14068d610;
  uStack_580 = 0x14068cfad;
  func_0x000140ca9220(&uStack_508,&uStack_500,abStack_52c,&uStack_530);
  uVar7 = *(ulonglong *)(lVar6 + 0x110 + (ulonglong)uStack_530 * 8);
  uStack_500 = uVar7 & uStack_500;
  uVar15 = (uVar7 & uStack_508) >> (abStack_52c[0] & 0x3f);
  iVar14 = (int)uVar15;
  uStack_500 = uStack_500 - (uStack_500 >> 1 & 0x5555555555555555);
  uVar7 = (uStack_500 >> 2 & 0x3333333333333333) + (uStack_500 & 0x3333333333333333);
  uVar7 = *(ulonglong *)
           (*(longlong *)(lVar6 + 0x80) +
           ((((uVar7 >> 4) + uVar7 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)uStack_530 + 0x130 + lVar6)) * 8);
  puVar11 = auStack_540;
  cVar20 = '\0';
  uVar13 = ((uVar7 >> 0x38 | uVar7 << 8) + 0x4d79452d486f9431 ^
            *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
           (ulonglong)DAT_1438480f3;
  cVar19 = (longlong)uVar13 < 0;
  bVar18 = uVar13 == 0;
  uStack_580 = 0x14068d090;
  auStack_540[0] = uVar13;
  pcVar8 = (char *)func_0x000140543440(puVar11);
  uVar7 = auStack_540[0];
  if (bVar18 || cVar20 != cVar19) {
    if (bVar18 || cVar20 != cVar19) {
      puVar12 = auStack_578;
      if (bVar18 || cVar20 != cVar19) goto code_r0x00014068d0d0;
      *pcVar8 = *pcVar8 + (char)pcVar8;
    }
    else {
      puVar16 = &uStack_580;
      uStack_580 = 0xffffffffdc4c57ef;
      uVar2 = rdtsc();
      uVar13 = CONCAT44((int)(uVar13 >> 0x20),(int)((ulonglong)uVar2 >> 0x20));
      bVar18 = SBORROW4((uint)uVar2,-0x6b239d35);
      if (0x94dc62cb < (uint)uVar2) {
        while (((longlong)local_478 < in_R10 &&
               (lVar9 = in_R10 + -1 >> 1,
               (ulonglong)param_2[0x10] < *(ulonglong *)(lVar9 * 0xb0 + lVar6 + 0x80)))) {
          FUN_142c8e740(in_R10 * 0xb0 + lVar6);
          in_R10 = lVar9;
        }
        puVar12 = (undefined8 *)(in_R10 * 0xb0 + lVar6);
        *puVar12 = *param_2;
        puVar12[1] = param_2[1];
        puVar12[2] = param_2[2];
        puVar12[3] = param_2[3];
        puVar12[4] = param_2[4];
        *param_2 = 0;
        param_2[1] = 0;
        param_2[2] = 0;
        param_2[3] = 0;
        param_2[4] = 0;
        puVar12[5] = param_2[5];
        puVar12[6] = param_2[6];
        *(undefined4 *)(puVar12 + 7) = *(undefined4 *)(param_2 + 7);
        *(undefined4 *)((longlong)puVar12 + 0x3c) = *(undefined4 *)((longlong)param_2 + 0x3c);
        *(undefined1 *)(puVar12 + 8) = *(undefined1 *)(param_2 + 8);
        param_2[5] = 0;
        param_2[6] = 0;
        param_2[7] = 0;
        *(undefined1 *)(param_2 + 8) = 0;
        uVar3 = *(undefined4 *)((longlong)param_2 + 0x4c);
        uVar4 = *(undefined4 *)(param_2 + 10);
        uVar5 = *(undefined4 *)((longlong)param_2 + 0x54);
        *(undefined4 *)(puVar12 + 9) = *(undefined4 *)(param_2 + 9);
        *(undefined4 *)((longlong)puVar12 + 0x4c) = uVar3;
        *(undefined4 *)(puVar12 + 10) = uVar4;
        *(undefined4 *)((longlong)puVar12 + 0x54) = uVar5;
        puVar12[0xb] = param_2[0xb];
        auStack_578[0] = 0x142c8e7da;
        FUN_142c6d270(puVar12 + 0xc,param_2 + 0xc);
        puVar12[0xf] = param_2[0xf];
        puVar12[0x10] = param_2[0x10];
        puVar12[0x11] = param_2[0x11];
        *(undefined4 *)(puVar12 + 0x12) = *(undefined4 *)(param_2 + 0x12);
        *(undefined4 *)((longlong)puVar12 + 0x94) = *(undefined4 *)((longlong)param_2 + 0x94);
        *(undefined4 *)(puVar12 + 0x13) = *(undefined4 *)(param_2 + 0x13);
        *(undefined4 *)((longlong)puVar12 + 0x9c) = *(undefined4 *)((longlong)param_2 + 0x9c);
        *(undefined4 *)(puVar12 + 0x14) = *(undefined4 *)(param_2 + 0x14);
        *(undefined4 *)((longlong)puVar12 + 0xa4) = *(undefined4 *)((longlong)param_2 + 0xa4);
        *(undefined1 *)(puVar12 + 0x15) = *(undefined1 *)(param_2 + 0x15);
        *(undefined1 *)((longlong)puVar12 + 0xa9) = *(undefined1 *)((longlong)param_2 + 0xa9);
        *(undefined1 *)((longlong)puVar12 + 0xaa) = *(undefined1 *)((longlong)param_2 + 0xaa);
        *(undefined1 *)((longlong)puVar12 + 0xab) = *(undefined1 *)((longlong)param_2 + 0xab);
        auStack_578[0] = 0x142c8e882;
        FUN_142c956b0(param_2);
        return puVar12;
      }
      func_0x000140697ed6(-(char)puVar11);
      if (!bVar18) {
                    // WARNING: Bad instruction - Truncating control flow here
        halt_baddata();
      }
    }
    iVar14 = (int)CONCAT71((int7)(uVar15 >> 8),(char)uVar15 + 'b');
    cVar20 = SCARRY4(unaff_ESI,-0x18);
    uVar7 = (ulonglong)(unaff_ESI - 0x18U);
    cVar19 = (int)(unaff_ESI - 0x18U) < 0;
    *(undefined8 *)((longlong)puVar16 + -8) = 0x14068d0c1;
    func_0x00014068f667();
    puVar12 = puVar16;
    if (cVar20 != cVar19) {
      *(undefined **)((longlong)puVar16 + -8) = &UNK_14068d0c8;
      uVar7 = func_0x000140696e17();
      *(char *)(uVar13 + 0x448b4895) = *(char *)(uVar13 + 0x448b4895) - (char)uVar7;
      uVar7 = uVar7 & 0xffffffffffffff38;
      goto code_r0x00014068d0d0;
    }
  }
  else {
code_r0x00014068d0d0:
    uVar7 = (uVar7 << 0x2b | uVar7 >> 0x15) & (longlong)-iVar14;
    puVar17 = puVar12;
    if (uVar7 == 0) goto LAB_14068d610;
  }
  *(undefined8 *)((longlong)puVar12 + 0x540) = unaff_R14;
  uVar13 = *(longlong *)(param_1 + 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481;
  *(undefined8 *)((longlong)puVar12 + -8) = 0x14068d11a;
  lVar9 = FUN_14054abf0(uVar13);
  lVar9 = *(longlong *)(lVar9 + 0x50);
  if ((*(char *)(uVar7 + 0x1bf2) != '\0') || (puVar17 = puVar12, 0 < lVar9)) {
    pcVar1 = *(code **)(*(longlong *)
                         (*(longlong *)(param_1 + 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481) +
                       0x98);
    *(undefined8 *)((longlong)puVar12 + -8) = 0x14068d157;
    plVar10 = (longlong *)(*pcVar1)();
    pcVar1 = *(code **)(*plVar10 + 0x58);
    *(undefined8 *)((longlong)puVar12 + -8) = 0x14068d164;
    lStack_4f8 = (*pcVar1)(plVar10);
    uStack_4f0 = *(undefined4 *)(lStack_4f8 + 4);
    *(undefined8 *)((longlong)puVar12 + -8) = 0x14068d17d;
    FUN_140c65fc0(lStack_4f8,lVar6 + 0x138);
    *(undefined8 *)((longlong)puVar12 + -8) = 0x14068d189;
    func_0x00014081d7a0(auStack_4d0,uVar13);
    *(undefined4 *)(uVar7 + 0x1b78) = 2;
    *(undefined8 *)((longlong)puVar12 + -8) = 0x14068d19b;
    FUN_140cb4f00(uVar7);
    uStack_4d8 = *(undefined4 *)(param_2 + 0x244);
    uStack_4e8 = *(undefined4 *)(param_2 + 0x242);
    uStack_4e0 = *(undefined4 *)(param_2 + 0x243);
    uStack_4dc = *(undefined4 *)((longlong)param_2 + 0x121c);
    iVar14 = *(int *)((longlong)param_2 + 0xe14);
    uStack_4e4 = *(undefined4 *)(param_2 + 0x245);
    *(undefined1 *)((longlong)puVar12 + 0x20) = 0;
    *(undefined8 *)((longlong)puVar12 + -8) = 0x14068d1eb;
    FUN_140cbb260(uVar7,&uStack_4e8,iVar14 + 1,_DAT_143871e08);
    *(undefined8 *)((longlong)puVar12 + -8) = 0x14068d1f4;
    FUN_140620d40(auStack_4b8);
    *(undefined8 *)((longlong)puVar12 + -8) = 0x14068d223;
    FUN_140ca03c0(auStack_4b8,uVar7 + 0x1540,uVar7 + 0x10d0,(float)lVar9 / (float)_DAT_143871e08);
                    // WARNING: Subroutine does not return
    *(undefined8 *)((longlong)puVar12 + -8) = 0x14068d234;
    FUN_140c9e260(uVar7 + 0x10d0,(undefined1 *)((longlong)puVar12 + 0x60));
  }
LAB_14068d610:
                    // WARNING: Subroutine does not return
  *(undefined8 *)((longlong)puVar17 + -8) = 0x14068d61f;
  FUN_1426c3d40(local_48 ^ (ulonglong)puVar17);
}

