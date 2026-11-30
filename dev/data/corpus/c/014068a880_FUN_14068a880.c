
// WARNING: Control flow encountered bad instruction data
// WARNING: Instruction at (ram,0x00014068ad2e) overlaps instruction at (ram,0x00014068ad29)
// 
// WARNING: Removing unreachable block (ram,0x00014068aa16)
// WARNING: Removing unreachable block (ram,0x00014068a9fc)
// WARNING: Removing unreachable block (ram,0x00014068a9f8)
// WARNING: Removing unreachable block (ram,0x00014069d480)
// WARNING: Removing unreachable block (ram,0x00014069d4aa)
// WARNING: Removing unreachable block (ram,0x00014069d4cb)
// WARNING: Removing unreachable block (ram,0x00014069d4da)
// WARNING: Removing unreachable block (ram,0x00014069d4e1)
// WARNING: Removing unreachable block (ram,0x00014069d50b)
// WARNING: Removing unreachable block (ram,0x00014069d512)
// WARNING: Removing unreachable block (ram,0x00014069d52f)
// WARNING: Removing unreachable block (ram,0x00014069d53e)
// WARNING: Removing unreachable block (ram,0x00014069d550)
// WARNING: Removing unreachable block (ram,0x00014069d57a)
// WARNING: Removing unreachable block (ram,0x00014069d581)
// WARNING: Removing unreachable block (ram,0x00014069d5a6)
// WARNING: Removing unreachable block (ram,0x00014069d5b5)
// WARNING: Removing unreachable block (ram,0x00014069d5c0)
// WARNING: Removing unreachable block (ram,0x00014069d5ea)
// WARNING: Removing unreachable block (ram,0x00014069d5f1)
// WARNING: Removing unreachable block (ram,0x00014069d612)
// WARNING: Removing unreachable block (ram,0x00014069d621)
// WARNING: Removing unreachable block (ram,0x00014069d630)
// WARNING: Removing unreachable block (ram,0x00014069d65a)
// WARNING: Removing unreachable block (ram,0x00014069d661)
// WARNING: Removing unreachable block (ram,0x00014069d682)
// WARNING: Removing unreachable block (ram,0x00014069d691)
// WARNING: Removing unreachable block (ram,0x00014069d6a0)
// WARNING: Removing unreachable block (ram,0x00014069d6ca)
// WARNING: Removing unreachable block (ram,0x00014069d6d1)
// WARNING: Removing unreachable block (ram,0x00014069d6ec)
// WARNING: Removing unreachable block (ram,0x00014069d6f5)
// WARNING: Removing unreachable block (ram,0x00014069d701)
// WARNING: Removing unreachable block (ram,0x00014069d710)
// WARNING: Removing unreachable block (ram,0x00014069d73b)
// WARNING: Removing unreachable block (ram,0x00014069d742)
// WARNING: Removing unreachable block (ram,0x00014069d753)
// WARNING: Removing unreachable block (ram,0x00014068a9fe)
// WARNING: Removing unreachable block (ram,0x00014068a9be)
// WARNING: Removing unreachable block (ram,0x00014068aa28)
// WARNING: Removing unreachable block (ram,0x00014068aa25)
// WARNING: Removing unreachable block (ram,0x00014068aa1f)
// WARNING: Removing unreachable block (ram,0x00014068a9a4)
// WARNING: Removing unreachable block (ram,0x00014068aa21)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_14068a880(undefined8 param_1,undefined8 *param_2,longlong param_3)

{
  int iVar1;
  undefined4 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  longlong lVar6;
  char cVar7;
  uint uVar8;
  uint uVar9;
  longlong lVar10;
  uint *puVar11;
  byte *pbVar12;
  byte bVar13;
  char cVar14;
  ulonglong *puVar15;
  ulonglong uVar16;
  ulonglong uVar17;
  ulonglong uVar18;
  ulonglong uVar19;
  undefined8 **ppuVar20;
  undefined8 **ppuVar21;
  undefined8 **ppuVar22;
  undefined8 **ppuVar23;
  undefined8 *puVar24;
  uint uVar25;
  undefined8 *puVar26;
  longlong unaff_R12;
  ulonglong unaff_R13;
  ulonglong uVar27;
  bool bVar28;
  char cVar29;
  bool bVar30;
  undefined8 *puStack_508;
  undefined8 *apuStack_500 [3];
  uint local_4e4;
  uint auStack_4e0 [2];
  ulonglong uStack_4d8;
  ulonglong uStack_4d0;
  ulonglong auStack_4c8 [2];
  undefined1 auStack_4b8 [176];
  undefined8 local_408 [23];
  longlong lStack_350;
  int iStack_344;
  undefined1 auStack_308 [704];
  ulonglong local_48;
  
  puVar24 = local_408;
  ppuVar20 = &puStack_508;
  ppuVar21 = &puStack_508;
  ppuVar22 = &puStack_508;
  local_48 = _DAT_143ac5f40 ^ (ulonglong)&puStack_508;
  ppuVar23 = &puStack_508;
  if (*(int *)(param_2 + 0x9c) == 0) goto LAB_14068ad62;
  uVar8 = *(uint *)(param_2 + 0xe);
  uVar17 = *(longlong *)(param_3 + 8) + 0x1e2421a4798a328;
  uVar17 = (uVar17 >> 0x22 | uVar17 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar18 = uVar17 >> 0x2b | uVar17 << 0x15;
  func_0x000140c7df60(&uStack_4d0,auStack_4c8,auStack_4e0,&local_4e4);
  uVar17 = *(ulonglong *)(uVar18 + 0x110 + (ulonglong)local_4e4 * 8);
  uVar16 = uVar17 & auStack_4c8[0];
  uVar17 = uVar17 & uStack_4d0;
  bVar13 = (byte)auStack_4e0[0];
  uVar16 = uVar16 - (uVar16 >> 1 & 0x5555555555555555);
  uVar16 = (uVar16 >> 2 & 0x3333333333333333) + (uVar16 & 0x3333333333333333);
  uVar16 = *(ulonglong *)
            (*(longlong *)(uVar18 + 0x80) +
            ((((uVar16 >> 4) + uVar16 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)local_4e4 + 0x130 + uVar18)) * 8);
                    // WARNING: Bad instruction - Truncating control flow here
  uStack_4d8 = ((uVar16 >> 0x38 | uVar16 << 8) + 0x4d79452d486f9431 ^
                *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
               (ulonglong)DAT_1438480f3;
  func_0x000140543440();
  uVar17 = (uStack_4d8 << 0x2b | uStack_4d8 >> 0x15) & (longlong)-(int)(uVar17 >> (bVar13 & 0x3f));
  if (uVar17 != 0) {
    cVar7 = FUN_140c7cf80(uVar17);
    iVar1 = *(int *)(uVar17 + 0x558);
    if ((((cVar7 != '\0' || (uVar8 >> 0xd & 1) != 0) &&
         (*(uint *)(uVar17 + 0x560) != _DAT_1441880e8)) &&
        ((*(uint *)(uVar17 + 0x560) & 0x1fffffff) != 0x1fffffff)) && (iVar1 != 0)) {
      FUN_140620d40(auStack_4b8);
      cVar7 = (**(code **)(**(longlong **)(param_3 + 0x1b70) + 0x50))
                        (*(longlong **)(param_3 + 0x1b70),iVar1,auStack_4b8,1);
      if ((cVar7 != '\0') &&
         ((lVar10 = FUN_1407875e0(param_2), lVar10 == 0 || (*(int *)(lVar10 + 0x44) == 0)))) {
                    // WARNING: Subroutine does not return
        FUN_140c9e670(auStack_4b8,auStack_4c8);
      }
      FUN_140620ee0(auStack_308);
      if ((lStack_350 != 0) && (-1 < iStack_344)) {
        func_0x000140578190(&PTR_PTR_143a01d18);
      }
    }
  }
  if ((((DAT_143872e7e == '\0') ||
       (cVar7 = (**(code **)(**(longlong **)(param_3 + 0x1b70) + 0x60))
                          (*(longlong **)(param_3 + 0x1b70),*(undefined4 *)(param_2 + 0xf),2),
       cVar7 == '\0')) ||
      (lVar10 = (**(code **)(**(longlong **)(param_3 + 0x1b70) + 0x58))
                          (*(longlong **)(param_3 + 0x1b70),*(undefined4 *)(param_2 + 0xf),2),
      lVar10 == 0)) ||
     ((*(int *)(lVar10 + 8) != *(int *)(param_2 + 0xf) ||
      (cVar7 = FUN_140c9f5a0(lVar10,param_2 + 0xe,2), cVar7 == '\0')))) {
    if ((*(uint *)(param_2 + 0x98) != _DAT_1441880e8) &&
       (((*(uint *)(param_2 + 0x98) & 0x1fffffff) != 0x1fffffff &&
        (*(char *)(param_2 + 0x16) == '\0')))) {
      cVar7 = FUN_140c9e740(param_2 + 0xe,param_2 + 0x8c);
      *(char *)(param_2 + 0x16) = cVar7;
    }
    if (((*(uint *)(param_2 + 0x98) == _DAT_1441880e8) ||
        ((*(uint *)(param_2 + 0x98) & 0x1fffffff) == 0x1fffffff)) ||
       (ppuVar23 = &puStack_508, *(char *)(param_2 + 0x16) != '\0')) {
      *(undefined4 *)(param_2 + 0xc) = 1;
      ppuVar23 = &puStack_508;
    }
    goto LAB_14068ad62;
  }
  puVar26 = (undefined8 *)(ulonglong)*(uint *)(param_2 + 0x9c);
  uVar17 = *(longlong *)(param_3 + 8) + 0x1e2421a4798a328;
  uVar17 = (uVar17 >> 0x22 | uVar17 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar16 = uVar17 >> 0x2b;
  uVar19 = uVar16 | uVar17 << 0x15;
  func_0x000140c618a0(auStack_4c8,&uStack_4d0,&local_4e4,auStack_4e0);
  uVar17 = *(ulonglong *)(uVar19 + 0x110 + (ulonglong)auStack_4e0[0] * 8);
  uVar27 = (auStack_4c8[0] & uVar17) >> ((byte)local_4e4 & 0x3f);
  uStack_4d0 = uStack_4d0 & uVar17;
  uStack_4d0 = uStack_4d0 - (uStack_4d0 >> 1 & 0x5555555555555555);
  uVar17 = (uStack_4d0 >> 2 & 0x3333333333333333) + (uStack_4d0 & 0x3333333333333333);
  uVar17 = *(ulonglong *)
            (*(longlong *)(uVar19 + 0x80) +
            ((((uVar17 >> 4) + uVar17 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)auStack_4e0[0] + 0x130 + uVar19)) * 8);
  puVar15 = &uStack_4d8;
  cVar29 = '\0';
  uVar18 = ((uVar17 >> 0x38 | uVar17 << 8) + 0x4d79452d486f9431 ^
            *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
           (ulonglong)DAT_1438480f3;
  cVar7 = (longlong)uVar18 < 0;
  bVar28 = uVar18 == 0;
  uStack_4d8 = uVar18;
  puVar11 = (uint *)func_0x000140543440();
  uVar17 = uStack_4d8;
  if (bVar28 || cVar29 != cVar7) {
    if (!bVar28 && cVar29 == cVar7) goto code_r0x00014068acde;
    if (!bVar28 && cVar29 == cVar7) goto code_r0x00014068ace4;
    if (bVar28 || cVar29 != cVar7) goto code_r0x00014068ad10;
code_r0x00014068acf5:
    cVar14 = (char)puVar15;
    bVar30 = SBORROW1((byte)uVar19,-0x37);
    bVar28 = false;
    ppuVar21 = ppuVar20;
    if ((byte)uVar19 < 0xc9) {
      do {
        lVar10 = _DAT_143b7f410;
        *(undefined8 *)((longlong)ppuVar20 + -8) = 0x14069bc91;
        pbVar12 = (byte *)func_0x0001407d36a0((undefined1 *)((longlong)ppuVar20 + 0x70));
        uVar2 = *(undefined4 *)((longlong)param_2 + 0x14);
        uVar17 = *(longlong *)(lVar10 + 0x160) + unaff_R12;
        uVar3 = param_2[1];
        uVar4 = *param_2;
        uVar17 = (uVar17 >> 0x1f | uVar17 << 0x21) ^ unaff_R13;
        uVar5 = *(undefined8 *)
                 ((longlong)puVar24 + (ulonglong)*pbVar12 * 8 + (uVar17 >> 0x29 | uVar17 << 0x17));
        *(undefined8 *)((longlong)ppuVar20 + -8) = 0x14069bcc0;
        FUN_140bf6460(uVar5,uVar4,uVar3,uVar2);
        param_2 = param_2 + 3;
      } while (param_2 != puVar26);
      uVar16 = 0;
      uVar17 = uVar16;
      if (*(longlong *)(uVar27 + 0x80) != 0) {
        do {
          lVar6 = _DAT_143b7f410;
          lVar10 = *(longlong *)(uVar27 + 0x78);
          if (*(longlong *)(lVar10 + 0x10 + uVar16) != 0) {
            if (*(longlong *)(lVar10 + 0x18 + uVar16) == 0) {
              *(undefined8 *)((longlong)ppuVar20 + -8) = 0x14069bd09;
              pbVar12 = (byte *)func_0x0001407d36a0((undefined1 *)((longlong)ppuVar20 + 0x70));
              uVar18 = *(longlong *)(lVar6 + 0x160) + unaff_R12;
              uVar18 = (uVar18 >> 0x1f | uVar18 << 0x21) ^ unaff_R13;
              uVar3 = *(undefined8 *)(lVar10 + 0x10 + uVar16);
              uVar4 = *(undefined8 *)
                       ((uVar18 >> 0x29 | uVar18 << 0x17) + 0x37a9e6a2eedd5214 +
                       (ulonglong)*pbVar12 * 8);
              *(undefined8 *)((longlong)ppuVar20 + -8) = 0x14069bd3f;
              FUN_140bf4f80(uVar4,uVar3,0);
            }
            else {
              *(undefined8 *)((longlong)ppuVar20 + -8) = 0x14069bd4b;
              pbVar12 = (byte *)func_0x0001407d36a0((undefined1 *)((longlong)ppuVar20 + 0x78));
              uVar3 = *(undefined8 *)(lVar10 + 0x10 + uVar16);
              uVar18 = *(longlong *)(lVar6 + 0x160) + unaff_R12;
              uVar18 = (uVar18 >> 0x1f | uVar18 << 0x21) ^ unaff_R13;
              uVar4 = *(undefined8 *)(lVar10 + 0x18 + uVar16);
              uVar5 = *(undefined8 *)
                       ((uVar18 >> 0x29 | uVar18 << 0x17) + 0x37a9e6a2eedd5214 +
                       (ulonglong)*pbVar12 * 8);
              *(undefined8 *)((longlong)ppuVar20 + -8) = 0x14069bd86;
              FUN_140bf3be0(uVar5,uVar4,uVar3,0);
            }
          }
          uVar17 = uVar17 + 1;
          uVar16 = uVar16 + 0x38;
        } while (uVar17 < *(ulonglong *)(uVar27 + 0x80));
        puVar24 = (undefined8 *)0x37a9e6a2eedd5214;
      }
      lVar10 = _DAT_143b7f410;
      *(undefined8 *)((longlong)ppuVar20 + -8) = 0x14069bdb5;
      pbVar12 = (byte *)func_0x0001407d36a0((undefined1 *)((longlong)ppuVar20 + 0x70));
      uVar17 = *(longlong *)(lVar10 + 0x160) + unaff_R12;
      uVar17 = (uVar17 >> 0x1f | uVar17 << 0x21) ^ unaff_R13;
      uVar3 = *(undefined8 *)
               ((longlong)puVar24 + (ulonglong)*pbVar12 * 8 + (uVar17 >> 0x29 | uVar17 << 0x17));
      *(undefined8 *)((longlong)ppuVar20 + -8) = 0x14069bde0;
      func_0x0001407d3690(uVar3,uVar27 + 0x90);
      return 0;
    }
code_r0x00014068acfe:
    if (!bVar30) {
      *(char *)puVar11 = ((char)*puVar11 + '|') - bVar28;
      *puVar11 = *puVar11 + (int)puVar11;
      *(char *)((longlong)puVar11 + -0x3f) = *(char *)((longlong)puVar11 + -0x3f) + cVar14;
                    // WARNING: Bad instruction - Truncating control flow here
      halt_baddata();
    }
    puVar24 = (undefined8 *)(ulonglong)(uint)(*(int *)(uVar18 - 0xf80367a) * 0x448b488f);
    uVar17 = (ulonglong)puVar11 & 0xffffffffffffff30;
    ppuVar22 = ppuVar21;
code_r0x00014068ad10:
    puVar15 = (ulonglong *)((uVar17 << 0x2b | uVar17 >> 0x15) & (longlong)-(int)uVar27);
    if (puVar15 != (ulonglong *)0x0) goto code_r0x00014068ad29;
  }
  else {
    if (!bVar28 && cVar29 == cVar7) {
      cVar14 = (char)puVar15;
      if (bVar28 || cVar29 != cVar7) {
                    // WARNING: Bad instruction - Truncating control flow here
        halt_baddata();
      }
      ppuVar22 = &puStack_508;
      if (bVar28 || cVar29 != cVar7) {
        uVar8 = (uint)puVar11;
        bVar28 = CARRY4(*puVar11,uVar8);
        bVar30 = SCARRY4(*puVar11,uVar8);
        *puVar11 = *puVar11 + uVar8;
        goto code_r0x00014068acfe;
      }
      goto code_r0x00014068ad10;
    }
    puVar15 = (ulonglong *)(ulonglong)((int)puVar15 + 0xfc81fe59);
code_r0x00014068acde:
    param_2 = (undefined8 *)0xf7e9008;
code_r0x00014068ace4:
    ppuVar22 = apuStack_500;
    uVar19 = uVar16 & 0xff;
    if ((char)((char)(uVar16 >> 8) + 'D') < 't') {
      ppuVar20 = apuStack_500;
      puVar11 = (uint *)0x167e40ba;
      puVar26 = apuStack_500[0];
      apuStack_500[0] = puVar24;
      goto code_r0x00014068acf5;
    }
    *(char *)puVar11 = (char)*puVar11 + (char)puVar11;
    puVar26 = puStack_508;
code_r0x00014068ad29:
    uVar8 = (uint)puVar15[0x2d2];
    if (uVar8 != 0xffffffff) {
      uVar25 = (uint)puVar26;
      uVar9 = uVar25 - _DAT_143854750;
      if ((int)uVar8 < (int)uVar9) {
        uVar8 = uVar9;
      }
      puVar26 = (undefined8 *)((ulonglong)puVar26 & 0xffffffff);
      if (uVar8 < uVar25) {
        puVar26 = (undefined8 *)(ulonglong)uVar8;
      }
    }
  }
  *(undefined8 *)((longlong)ppuVar22 + -8) = 0x14068ad56;
  ExpireMoverRecords(param_3,(ulonglong)puVar26 & 0xffffffff);
  *(undefined4 *)(param_2 + 0x9c) = 0;
  ppuVar23 = ppuVar22;
LAB_14068ad62:
  uVar17 = puVar24[0x78];
                    // WARNING: Subroutine does not return
  *(undefined8 *)((longlong)ppuVar23 + -8) = 0x14068ad71;
  FUN_1426c3d40(uVar17 ^ (ulonglong)ppuVar23);
}

