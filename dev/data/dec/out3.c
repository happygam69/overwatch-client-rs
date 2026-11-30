// ===== sub_140631800 =====

/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Instruction at (ram,0x000140631b07) overlaps instruction at (ram,0x000140631b06)
    */
/* WARNING: Removing unreachable block (ram,0x000140631e51) */
/* WARNING: Removing unreachable block (ram,0x000140631cdc) */
/* WARNING: Removing unreachable block (ram,0x00014063186f) */
/* WARNING: Removing unreachable block (ram,0x000140631872) */
/* WARNING: Removing unreachable block (ram,0x000140631869) */
/* WARNING: Removing unreachable block (ram,0x000140631841) */
/* WARNING: Removing unreachable block (ram,0x00014063186b) */
/* WARNING: Removing unreachable block (ram,0x000140631873) */
/* WARNING: Removing unreachable block (ram,0x000140633c1f) */
/* WARNING: Removing unreachable block (ram,0x00014063187b) */
/* WARNING: Removing unreachable block (ram,0x00014063189f) */
/* WARNING: Removing unreachable block (ram,0x0001406318f3) */
/* WARNING: Removing unreachable block (ram,0x000140631813) */
/* WARNING: Removing unreachable block (ram,0x0001406319d9) */
/* WARNING: Removing unreachable block (ram,0x0001406319f0) */
/* WARNING: Removing unreachable block (ram,0x00014063197b) */
/* WARNING: Removing unreachable block (ram,0x000140631a08) */
/* WARNING: Removing unreachable block (ram,0x000140631a1a) */
/* WARNING: Removing unreachable block (ram,0x000140631a7b) */
/* WARNING: Removing unreachable block (ram,0x000140631a75) */
/* WARNING: Removing unreachable block (ram,0x000140631aa4) */
/* WARNING: Removing unreachable block (ram,0x000140631e3c) */
/* WARNING: Removing unreachable block (ram,0x00014064604c) */
/* WARNING: Removing unreachable block (ram,0x0001406460ad) */
/* WARNING: Removing unreachable block (ram,0x0001406460c1) */
/* WARNING: Removing unreachable block (ram,0x000140646151) */
/* WARNING: Removing unreachable block (ram,0x00014064615b) */
/* WARNING: Removing unreachable block (ram,0x000140631e4d) */
/* WARNING: Removing unreachable block (ram,0x000140633bc6) */
/* WARNING: Removing unreachable block (ram,0x000140631e53) */
/* WARNING: Removing unreachable block (ram,0x000140636dc4) */
/* WARNING: Removing unreachable block (ram,0x000140636de4) */
/* WARNING: Removing unreachable block (ram,0x000140636dee) */
/* WARNING: Removing unreachable block (ram,0x000140636dfd) */
/* WARNING: Removing unreachable block (ram,0x000140636dc1) */
/* WARNING: Removing unreachable block (ram,0x000140631e59) */
/* WARNING: Removing unreachable block (ram,0x0001406407db) */
/* WARNING: Removing unreachable block (ram,0x0001406407df) */
/* WARNING: Removing unreachable block (ram,0x0001406407e2) */
/* WARNING: Removing unreachable block (ram,0x0001406407eb) */
/* WARNING: Removing unreachable block (ram,0x0001406407ee) */
/* WARNING: Removing unreachable block (ram,0x000140640803) */
/* WARNING: Removing unreachable block (ram,0x000140640807) */
/* WARNING: Removing unreachable block (ram,0x000140640826) */
/* WARNING: Removing unreachable block (ram,0x00014064084d) */
/* WARNING: Removing unreachable block (ram,0x000140640840) */
/* WARNING: Removing unreachable block (ram,0x000140640850) */
/* WARNING: Removing unreachable block (ram,0x000140640867) */
/* WARNING: Removing unreachable block (ram,0x0001406408ce) */
/* WARNING: Removing unreachable block (ram,0x000140640884) */
/* WARNING: Removing unreachable block (ram,0x0001406408d4) */
/* WARNING: Removing unreachable block (ram,0x0001406408ed) */
/* WARNING: Removing unreachable block (ram,0x000140640901) */
/* WARNING: Removing unreachable block (ram,0x000140640991) */
/* WARNING: Removing unreachable block (ram,0x00014064099b) */
/* WARNING: Removing unreachable block (ram,0x000140631e66) */
/* WARNING: Removing unreachable block (ram,0x000140631b24) */
/* WARNING: Removing unreachable block (ram,0x000140631b2d) */
/* WARNING: Removing unreachable block (ram,0x30458b48) */
/* WARNING: Removing unreachable block (ram,0x000140631963) */
/* WARNING: Removing unreachable block (ram,0x000140631972) */
/* WARNING: Removing unreachable block (ram,0x000140631b8d) */
/* WARNING: Removing unreachable block (ram,0x000140631b22) */
/* WARNING: Removing unreachable block (ram,0x000140631aff) */
/* WARNING: Removing unreachable block (ram,0x00014063195c) */
/* WARNING: Removing unreachable block (ram,0x00014063196d) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulonglong * FUN_140631800(longlong param_1,undefined8 param_2,longlong param_3)

{
  ulonglong *puVar1;
  undefined4 uVar2;
  longlong lVar3;
  longlong *plVar4;
  undefined8 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  int iVar8;
  byte *pbVar9;
  ulonglong *puVar10;
  ulonglong uVar11;
  ulonglong *puVar12;
  uint uVar13;
  undefined8 uVar14;
  ulonglong uVar15;
  ulonglong uVar16;
  int iVar17;
  char cVar19;
  ulonglong uVar18;
  ulonglong uVar20;
  undefined8 *puVar21;
  ulonglong uVar22;
  longlong *plVar23;
  byte bVar24;
  undefined1 local_res8 [8];
  longlong lStackX_20;
  undefined1 auStack_68 [32];
  ulonglong auStack_48 [2];
  
  puVar12 = (ulonglong *)auStack_68;
  uVar18 = *(longlong *)(param_1 + -8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481;
  pbVar9 = (byte *)func_0x0001407b8670(local_res8);
  bVar24 = *pbVar9;
  uVar15 = *(ulonglong *)(uVar18 + 0xb0);
                    /* WARNING: Bad instruction - Truncating control flow here */
  lStackX_20 = ((ulonglong)DAT_143848113 ^ (uVar15 >> 0x17 | uVar15 << 0x29) ^
                *(ulonglong *)((longlong)_DAT_143b79598 + 0x4c) ^ 0x86779f8c87e4f016) +
               0x309bbf8525c62fd2;
  func_0x000140543370(&lStackX_20);
  lVar3 = *(longlong *)(uVar18 + 0xf0);
  plVar23 = (longlong *)((ulonglong)bVar24 * 0x10 + lStackX_20);
  puVar10 = (ulonglong *)func_0x0001407b8670(&lStackX_20);
  puVar21 = (undefined8 *)((ulonglong)(byte)*puVar10 * 0x10 + lVar3);
  if ((int)plVar23[1] == 0) {
    if (*(int *)(puVar21 + 1) == 0) {
      return puVar10;
    }
    uVar18 = 1;
    uVar15 = *(ulonglong *)*puVar21;
    puVar10 = (ulonglong *)*puVar21;
    iVar8 = 0;
  }
  else {
    uVar15 = (*(ulonglong *)*plVar23 ^ 0xba397115a070ffa9) + 0x4094aaa9c7911a89;
    uVar18 = 0;
    auStack_48[0] = (uVar15 << 0x38 | uVar15 >> 8) + 0x1119a990fa47dd38 ^ (ulonglong)DAT_1438486cb;
    func_0x0001405434b0(auStack_48);
    uVar15 = (auStack_48[0] >> 0x1f | auStack_48[0] << 0x21) ^
             *(ulonglong *)((longlong)_DAT_143b79598 + 0xac);
    puVar10 = _DAT_143b79598;
    iVar8 = 1;
  }
  while( true ) {
    while( true ) {
      while( true ) {
        if (uVar15 == 0) {
          return puVar10;
        }
        *(undefined8 *)((longlong)puVar12 + -8) = 0x140631a3c;
        puVar10 = (ulonglong *)FUN_140631b60(param_1 + -0x10,uVar15);
        if (iVar8 != (int)plVar23[1]) break;
        iVar17 = (int)uVar18;
        if (iVar17 == *(int *)(puVar21 + 1)) {
          return puVar10;
        }
        uVar18 = (ulonglong)(iVar17 + 1);
        uVar15 = ((ulonglong *)*puVar21)[iVar17];
        puVar10 = (ulonglong *)*puVar21;
      }
      uVar15 = (*(ulonglong *)(*plVar23 + (longlong)iVar8 * 8) ^ 0xba397115a070ffa9) +
               0x4094aaa9c7911a89;
      uVar16 = uVar15 >> 8;
      *(ulonglong *)((longlong)puVar12 + 0x20) =
           (uVar15 << 0x38 | uVar16) + 0x1119a990fa47dd38 ^ (ulonglong)DAT_1438486cb;
      *(undefined8 *)((longlong)puVar12 + -8) = 0x140631ad6;
      func_0x0001405434b0((undefined1 *)((longlong)puVar12 + 0x20));
      uVar11 = *(ulonglong *)((longlong)puVar12 + 0x20) << 0x21;
      uVar15 = *(ulonglong *)((longlong)puVar12 + 0x20) >> 0x1f | uVar11;
      if ((uint)puVar12 < 0x5001) {
        puVar12 = (ulonglong *)(ulonglong)((uint)puVar12 - 7);
      }
      puVar12[-1] = uVar11;
      if ((char)uVar18 < '\0') break;
      uVar15 = uVar15 ^ *(ulonglong *)((longlong)_DAT_143b79598 + 0xac);
      puVar10 = _DAT_143b79598;
      iVar8 = iVar8 + 1;
    }
    cVar19 = -0x17 - (char)(uVar18 >> 8);
    uVar18 = CONCAT62((int6)(uVar18 >> 0x10),CONCAT11(cVar19,(char)uVar18));
    if (cVar19 < '\0') {
                    /* WARNING: Bad instruction - Truncating control flow here */
      halt_baddata();
    }
    bVar24 = 0xffffffb2 < (uint)uVar16;
    *puVar12 = (ulonglong)((uint)uVar16 + 0x4d);
    puVar12[-1] = 0x140631b2f;
    puVar10 = (ulonglong *)func_0x00014064109f();
    puVar1 = (ulonglong *)(param_3 + -0x74b7ff8f);
    *puVar1 = (*puVar1 - 5) - (ulonglong)bVar24;
    plVar4 = (longlong *)*puVar12;
    if ((POPCOUNT(*puVar1 & 0xff) & 1U) == 0) break;
    uVar13 = (int)uVar15 + *(int *)((longlong)puVar10 + 0x33);
    uVar15 = (ulonglong)uVar13;
    *(char *)((longlong)puVar10 * 2 + -0x7ab80000) = (char)(uVar13 >> 8);
    param_1 = *plVar4;
    puVar12 = (ulonglong *)(plVar4 + 1);
    iVar8 = iVar8 + 1;
  }
  puVar10[-4] = 0x4094aaa9c7911a89;
  puVar10[-5] = 0x1119a990fa47dd38;
  puVar10[-6] = (ulonglong)plVar23;
  puVar10[-7] = 0xba397115a070ffa9;
  uVar15 = (uVar18 + 0x1e2421a4798a328 >> 0x22 | (uVar18 + 0x1e2421a4798a328) * 0x40000000) ^
           0xe1379e3cb308170d;
  uVar18 = uVar15 >> 0x2b | uVar15 << 0x15;
  *puVar12 = 0x140631bcd;
  func_0x000140c7b380(plVar4 + -0xb);
  uVar15 = *(ulonglong *)(uVar18 + 0x110 + (ulonglong)*(uint *)(plVar4 + 4) * 8) & plVar4[-9];
  uVar15 = uVar15 - (uVar15 >> 1 & 0x5555555555555555);
  uVar15 = (uVar15 >> 2 & 0x3333333333333333) + (uVar15 & 0x3333333333333333);
  uVar15 = *(ulonglong *)
            (*(longlong *)(uVar18 + 0x80) +
            ((((uVar15 >> 4) + uVar15 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)*(uint *)(plVar4 + 4) + 0x130 + uVar18)) * 8);
  plVar23 = plVar4 + 6;
  plVar4[6] = ((uVar15 >> 0x38 | uVar15 << 8) + 0x4d79452d486f9431 ^ _DAT_143b79598[0x33] ^
              0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3;
  *puVar12 = 0x140631caa;
  DecodeKeyInPlace(plVar23);
  uVar5 = puVar12[1];
  uVar14 = CONCAT71((int7)((ulonglong)plVar23 >> 8),(char)plVar23 + -0x28);
  iVar17 = (int)uVar14;
  puVar12[1] = 0x140631cd1;
  func_0x00014064ff0b(uVar14);
  puVar12[1] = 0xffffffffffffffe9;
  *puVar12 = 0x140631cde;
  uVar15 = func_0x000140642c51(iVar17 + 0x3afb0880);
  uVar22 = (ulonglong)(iVar8 + 0xd3040a06);
  uVar20 = (ulonglong)(uint)(*(int *)(uVar18 + 0x458b4864 + uVar22 * 4) * 0x30);
  *puVar12 = 0x140631d12;
  MoverWishWorldPoint(((uVar15 << 0x2b | uVar15 >> 0x15) & (longlong)-(int)uVar5) + 0x20,
                      uVar20 - 0x38);
  uVar2 = *(undefined4 *)(uVar20 - 0x34);
  uVar6 = *(undefined4 *)(uVar20 - 0x30);
  uVar7 = *(undefined4 *)(uVar20 - 0x2c);
  uVar5 = *(undefined8 *)(uVar22 + 0x48);
  *(undefined4 *)(uVar20 - 0x48) = *(undefined4 *)(uVar20 - 0x38);
  *(undefined4 *)(uVar20 - 0x44) = uVar2;
  *(undefined4 *)(uVar20 - 0x40) = uVar6;
  *(undefined4 *)(uVar20 - 0x3c) = uVar7;
  *puVar12 = 0x140631d27;
  SetCharacterControllerVelocity(uVar5,uVar20 - 0x48);
  uVar15 = *(longlong *)(uVar22 + 8) + 0x1e2421a4798a328;
  uVar15 = (uVar15 >> 0x22 | uVar15 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar16 = uVar15 >> 0x2b | uVar15 << 0x15;
  *puVar12 = 0x140631d4e;
  func_0x000140cac960(uVar20 - 0x48,uVar20 - 0x58,uVar20 + 0x28,uVar20 + 0x20);
  uVar2 = *(undefined4 *)(uVar20 + 0x28);
  uVar15 = *(ulonglong *)(uVar16 + 0x110 + (ulonglong)*(uint *)(uVar20 + 0x20) * 8);
  uVar11 = uVar15 & *(ulonglong *)(uVar20 - 0x58);
  uVar18 = *(ulonglong *)(uVar20 - 0x48);
  uVar11 = uVar11 - (uVar11 >> 1 & 0x5555555555555555);
  uVar11 = (uVar11 >> 2 & 0x3333333333333333) + (uVar11 & 0x3333333333333333);
  uVar11 = *(ulonglong *)
            (*(longlong *)(uVar16 + 0x80) +
            ((((uVar11 >> 4) + uVar11 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)(uVar16 + 0x130 + (ulonglong)*(uint *)(uVar20 + 0x20))) * 8);
  *(ulonglong *)(uVar20 + 0x30) =
       ((uVar11 >> 0x38 | uVar11 << 8) + 0x4d79452d486f9431 ^ _DAT_143b79598[0x33] ^
       0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3;
  *puVar12 = 0x140631e17;
  DecodeKeyInPlace();
  puVar10 = (ulonglong *)(longlong)-(int)((uVar15 & uVar18) >> ((byte)uVar2 & 0x3f));
  uVar15 = (*(ulonglong *)(uVar20 + 0x30) << 0x2b | *(ulonglong *)(uVar20 + 0x30) >> 0x15) &
           (ulonglong)puVar10;
  if (uVar15 != 0) {
    bVar24 = *(byte *)(uVar22 + 0x40);
    puVar10 = (ulonglong *)(ulonglong)bVar24;
    if ((bVar24 != 0) && ((*(byte *)(uVar15 + 0x58) & 0x10) != 0)) {
      *puVar12 = 0x140631ea7;
      puVar12 = (ulonglong *)FUN_140801400(uVar22,0);
      return puVar12;
    }
    if (((*(char *)(uVar22 + 0x41) != '\0') && (bVar24 == 0)) &&
       ((*(byte *)(uVar15 + 0x58) & 0x10) == 0)) {
      *puVar12 = (ulonglong)&LAB_140631ec8;
      puVar10 = (ulonglong *)FUN_140801400(uVar22,1);
    }
  }
  return puVar10;
}


// ===== sub_140c9e670 =====

/* Transforms the block +0x70 wish through the state matrix at +0x3f0; the copy stands when the id
   or the +0x40 flag says no */

float * MoverWishWorldPoint(longlong param_1,float *param_2)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  char cVar5;
  float local_48;
  float fStack_44;
  float fStack_40;
  float fStack_3c;
  float local_38;
  float fStack_34;
  float fStack_30;
  float fStack_2c;
  float local_28;
  float fStack_24;
  float fStack_20;
  float fStack_1c;
  float local_18;
  float fStack_14;
  float fStack_10;
  float fStack_c;
  
  fVar1 = *(float *)(param_1 + 0x70);
  fVar2 = *(float *)(param_1 + 0x74);
  fVar3 = *(float *)(param_1 + 0x78);
  fVar4 = *(float *)(param_1 + 0x7c);
  *param_2 = fVar1;
  param_2[1] = fVar2;
  param_2[2] = fVar3;
  param_2[3] = fVar4;
  cVar5 = MoverStateBlockMatrix(fVar1,&local_48);
  if (cVar5 != '\0') {
    fVar1 = *param_2;
    fVar2 = param_2[1];
    fVar3 = param_2[2];
    *param_2 = fVar2 * local_38 + fVar1 * local_48 + fVar3 * local_28 + local_18;
    param_2[1] = fVar2 * fStack_34 + fVar1 * fStack_44 + fVar3 * fStack_24 + fStack_14;
    param_2[2] = fVar2 * fStack_30 + fVar1 * fStack_40 + fVar3 * fStack_20 + fStack_10;
    param_2[3] = fVar2 * fStack_2c + fVar1 * fStack_3c + fVar3 * fStack_1c + fStack_c;
  }
  return param_2;
}


