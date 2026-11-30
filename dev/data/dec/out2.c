// ===== sub_140631b60 =====

/* WARNING: Instruction at (ram,0x000140636dc5) overlaps instruction at (ram,0x000140636dc4)
    */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0x30458b48) */
/* WARNING: Removing unreachable block (ram,0x000140631e51) */
/* WARNING: Removing unreachable block (ram,0x000140631cdc) */
/* WARNING: Removing unreachable block (ram,0x000140631e66) */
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
/* WARNING: Removing unreachable block (ram,0x000140631e68) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1 * FUN_140631b60(undefined8 param_1,longlong param_2)

{
  byte bVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  int iVar6;
  ulonglong *puVar7;
  ulonglong uVar9;
  ulonglong uVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  ulonglong uVar13;
  ulonglong uVar14;
  uint auStackX_10 [2];
  undefined1 auStackX_18 [8];
  ulonglong uStackX_20;
  int iStack_88;
  undefined1 auStack_68 [16];
  ulonglong auStack_58 [4];
  undefined8 uVar8;
  
  if (*(longlong *)(param_2 + 0x48) != 0) {
    uVar10 = *(longlong *)(param_2 + 8) + 0x1e2421a4798a328;
    uVar10 = (uVar10 >> 0x22 | uVar10 * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar11 = uVar10 >> 0x2b | uVar10 << 0x15;
    func_0x000140c7b380(auStack_68,auStack_58,auStackX_18,auStackX_10);
    auStack_58[0] = *(ulonglong *)(uVar11 + 0x110 + (ulonglong)auStackX_10[0] * 8) & auStack_58[0];
    auStack_58[0] = auStack_58[0] - (auStack_58[0] >> 1 & 0x5555555555555555);
    uVar10 = (auStack_58[0] >> 2 & 0x3333333333333333) + (auStack_58[0] & 0x3333333333333333);
    uVar10 = *(ulonglong *)
              (*(longlong *)(uVar11 + 0x80) +
              ((((uVar10 >> 4) + uVar10 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
              (ulonglong)*(byte *)((ulonglong)auStackX_10[0] + 0x130 + uVar11)) * 8);
    puVar7 = &uStackX_20;
    uStackX_20 = ((uVar10 >> 0x38 | uVar10 << 8) + 0x4d79452d486f9431 ^
                  *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91
                 ^ (ulonglong)DAT_1438480f3;
    DecodeKeyInPlace(puVar7);
    uVar8 = CONCAT71((int7)((ulonglong)puVar7 >> 8),(char)puVar7 + -0x28);
    iVar6 = (int)uVar8;
    func_0x00014064ff0b(uVar8);
    uVar10 = func_0x000140642c51(iVar6 + 0x3afb0880);
    uVar14 = (ulonglong)((int)param_2 + 0xd3040a05);
    uVar13 = (ulonglong)(uint)(*(int *)(uVar11 + 0x458b4864 + uVar14 * 4) * 0x30);
    MoverWishWorldPoint(((uVar10 << 0x2b | uVar10 >> 0x15) & (longlong)-iStack_88) + 0x20,
                        uVar13 - 0x38);
    uVar2 = *(undefined4 *)(uVar13 - 0x34);
    uVar3 = *(undefined4 *)(uVar13 - 0x30);
    uVar4 = *(undefined4 *)(uVar13 - 0x2c);
    uVar8 = *(undefined8 *)(uVar14 + 0x48);
    *(undefined4 *)(uVar13 - 0x48) = *(undefined4 *)(uVar13 - 0x38);
    *(undefined4 *)(uVar13 - 0x44) = uVar2;
    *(undefined4 *)(uVar13 - 0x40) = uVar3;
    *(undefined4 *)(uVar13 - 0x3c) = uVar4;
    SetCharacterControllerVelocity(uVar8,uVar13 - 0x48);
    uVar10 = *(longlong *)(uVar14 + 8) + 0x1e2421a4798a328;
    uVar10 = (uVar10 >> 0x22 | uVar10 * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar12 = uVar10 >> 0x2b | uVar10 << 0x15;
    func_0x000140cac960(uVar13 - 0x48,uVar13 - 0x58,uVar13 + 0x28,uVar13 + 0x20);
    uVar2 = *(undefined4 *)(uVar13 + 0x28);
    uVar10 = *(ulonglong *)(uVar12 + 0x110 + (ulonglong)*(uint *)(uVar13 + 0x20) * 8);
    uVar9 = uVar10 & *(ulonglong *)(uVar13 - 0x58);
    uVar11 = *(ulonglong *)(uVar13 - 0x48);
    uVar9 = uVar9 - (uVar9 >> 1 & 0x5555555555555555);
    uVar9 = (uVar9 >> 2 & 0x3333333333333333) + (uVar9 & 0x3333333333333333);
    uVar9 = *(ulonglong *)
             (*(longlong *)(uVar12 + 0x80) +
             ((((uVar9 >> 4) + uVar9 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
             (ulonglong)*(byte *)(uVar12 + 0x130 + (ulonglong)*(uint *)(uVar13 + 0x20))) * 8);
    *(ulonglong *)(uVar13 + 0x30) =
         ((uVar9 >> 0x38 | uVar9 << 8) + 0x4d79452d486f9431 ^ *(ulonglong *)(_DAT_143b79598 + 0x198)
         ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3;
    DecodeKeyInPlace();
    register0x00000020 = (BADSPACEBASE *)(longlong)-(int)((uVar10 & uVar11) >> ((byte)uVar2 & 0x3f))
    ;
    uVar10 = (*(ulonglong *)(uVar13 + 0x30) << 0x2b | *(ulonglong *)(uVar13 + 0x30) >> 0x15) &
             (ulonglong)register0x00000020;
    if (uVar10 != 0) {
      bVar1 = *(byte *)(uVar14 + 0x40);
      register0x00000020 = (BADSPACEBASE *)(ulonglong)bVar1;
      if ((bVar1 != 0) && ((*(byte *)(uVar10 + 0x58) & 0x10) != 0)) {
        puVar5 = (undefined1 *)FUN_140801400(uVar14,0);
        return puVar5;
      }
      if (((*(char *)(uVar14 + 0x41) != '\0') && (bVar1 == 0)) &&
         ((*(byte *)(uVar10 + 0x58) & 0x10) == 0)) {
        register0x00000020 = (BADSPACEBASE *)FUN_140801400(uVar14,1);
      }
    }
  }
  return (undefined1 *)register0x00000020;
}


// ===== sub_140cb11d0 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_140cb11d0(longlong *param_1,longlong param_2,longlong param_3)

{
  ulonglong uVar1;
  undefined1 auStack_b38 [112];
  longlong *local_ac8;
  longlong local_aa8;
  undefined1 auStack_a98 [2608];
  ulonglong local_68;
  
  local_68 = _DAT_143ac5f40 ^ (ulonglong)auStack_b38;
  *(undefined4 *)((longlong)param_1 + 0xc) = 0x80000020;
  *param_1 = (longlong)(param_1 + 2);
  *(undefined4 *)(param_1 + 1) = 0;
  uVar1 = *(longlong *)(param_2 + 8) + 0x1e2421a4798a328;
  uVar1 = (uVar1 >> 0x22 | uVar1 * 0x40000000) ^ 0xe1379e3cb308170d;
  local_ac8 = param_1;
  local_aa8 = param_3;
  if ((*(char *)(param_3 + 0x20) != '\0') && (*(float *)(param_3 + 0x18) == 0.0)) {
    FUN_1426c3d40(local_68 ^ (ulonglong)auStack_b38);
    return;
  }
                    /* WARNING: Subroutine does not return */
  FUN_140c81de0(uVar1 >> 0x2b | uVar1 << 0x15,auStack_a98,0);
}


// ===== sub_140cc05d0 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_140cc05d0(longlong *param_1,undefined4 param_2)

{
  longlong lVar1;
  code *pcVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  longlong lVar9;
  ulonglong uVar10;
  undefined4 auStackX_20 [2];
  undefined8 uStack_10;
  
  uStack_10 = 0x140cc05e0;
  lVar9 = __chkstk();
  lVar9 = -lVar9;
  *(ulonglong *)(&stack0x0000f088 + lVar9) =
       _DAT_143ac5f40 ^ (ulonglong)(&stack0xfffffffffffffff8 + lVar9);
  lVar1 = param_1[1];
  *(undefined4 *)((longlong)auStackX_20 + lVar9) = 0;
  *(undefined4 *)(&stack0x00000018 + lVar9) = param_2;
  uVar10 = (lVar1 + 0x1e2421a4798a328U >> 0x22 | (lVar1 + 0x1e2421a4798a328U) * 0x40000000) ^
           0xe1379e3cb308170d;
  uVar10 = uVar10 >> 0x2b | uVar10 << 0x15;
  lVar1 = *(longlong *)(uVar10 + 0x28);
  *(undefined8 *)((longlong)&uStack_10 + lVar9) = 0x140cc0669;
  FUN_140ce97e0(&stack0x00000048 + lVar9,uVar10,
                (lVar1 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914309,
                param_1 + 0x21a);
  uVar3 = *(undefined4 *)((longlong)param_1 + 0x1144);
  lVar1 = param_1[0x229];
  uVar4 = *(undefined4 *)((longlong)param_1 + 0x114c);
  *(int *)(&stack0x00000028 + lVar9) = (int)param_1[0x228];
  *(undefined4 *)(&stack0x0000002c + lVar9) = uVar3;
  *(int *)(&stack0x00000030 + lVar9) = (int)lVar1;
  *(undefined4 *)(&stack0x00000034 + lVar9) = uVar4;
  *(undefined8 *)((longlong)&uStack_10 + lVar9) = 0x140cc0682;
  FUN_140ca5c50(param_1,&stack0x00000028 + lVar9);
  *(undefined8 *)((longlong)&uStack_10 + lVar9) = 0x140cc0696;
  MoverRampVector(param_1,&stack0x00000038 + lVar9,param_1 + 0x21a);
  fVar5 = *(float *)(&stack0x00000028 + lVar9);
  fVar6 = *(float *)(&stack0x0000002c + lVar9);
  fVar7 = *(float *)(&stack0x00000030 + lVar9);
  fVar8 = *(float *)(&stack0x00000034 + lVar9);
  lVar1 = param_1[0x35b];
  *(float *)(&stack0x00000028 + lVar9) = fVar5 + *(float *)(&stack0x00000038 + lVar9);
  *(float *)(&stack0x0000002c + lVar9) = fVar6 + *(float *)(&stack0x0000003c + lVar9);
  *(float *)(&stack0x00000030 + lVar9) = fVar7 + *(float *)(&stack0x00000040 + lVar9);
  *(float *)(&stack0x00000034 + lVar9) = fVar8 + *(float *)(&stack0x00000044 + lVar9);
  *(float *)(&stack0x00000038 + lVar9) = fVar5 + *(float *)(&stack0x00000038 + lVar9);
  *(float *)(&stack0x0000003c + lVar9) = fVar6 + *(float *)(&stack0x0000003c + lVar9);
  *(float *)(&stack0x00000040 + lVar9) = fVar7 + *(float *)(&stack0x00000040 + lVar9);
  *(float *)(&stack0x00000044 + lVar9) = fVar8 + *(float *)(&stack0x00000044 + lVar9);
  *(undefined8 *)((longlong)&uStack_10 + lVar9) = 0x140cc06bb;
  SetCharacterControllerVelocity(lVar1,&stack0x00000038 + lVar9);
  pcVar2 = *(code **)(*param_1 + 0x98);
  *(undefined8 *)((longlong)&uStack_10 + lVar9) = 0x140cc06c7;
  (*pcVar2)(param_1);
  *(undefined8 *)((longlong)&uStack_10 + lVar9) = 0x140cc06d1;
  FUN_140ce9c00(&stack0x00000048 + lVar9);
  *(undefined8 *)((longlong)&uStack_10 + lVar9) = 0x140cc06e1;
  FUN_1426c3d40(*(ulonglong *)(&stack0x0000f088 + lVar9) ^
                (ulonglong)(&stack0xfffffffffffffff8 + lVar9));
  return;
}


// ===== sub_140eeeb60 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulonglong FUN_140eeeb60(longlong param_1,undefined8 param_2,undefined8 *param_3,undefined8 param_4,
                       char param_5)

{
  uint *puVar1;
  bool bVar2;
  undefined8 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  ulonglong in_RAX;
  ulonglong uVar7;
  longlong lVar8;
  float afStack_98 [4];
  undefined1 local_88 [80];
  
  if (*(char *)(param_1 + 0x6d) == '\0') {
    if (*(char *)(param_1 + 0x70) != '\0') {
      uVar7 = *(longlong *)(*(longlong *)(param_1 + 8) + 8) + 0x1e2421a4798a328;
      uVar7 = (uVar7 >> 0x22 | uVar7 * 0x40000000) ^ 0xe1379e3cb308170d;
      uVar7 = *(longlong *)((uVar7 >> 0x2b | uVar7 << 0x15) + 0x28) + 0x8de7b99822d387dfU ^
              0x8ef3269b22f53799;
                    /* WARNING: Subroutine does not return */
      FUN_140567590(local_88,*(undefined1 *)(uVar7 + 0xb9e8ebfc25914311),uVar7 + 0xb9e8ebfc25914315)
      ;
    }
    *(undefined4 *)(param_3 + 6) = *(undefined4 *)(param_1 + 0x20);
    *(int *)((longlong)param_3 + 0x34) = *(int *)(param_1 + 0x24);
    uVar3 = *(undefined8 *)(param_1 + 0x38);
    *param_3 = *(undefined8 *)(param_1 + 0x30);
    param_3[1] = uVar3;
    uVar6 = _UNK_14328cddc;
    uVar5 = _DAT_14328cdd8;
    uVar4 = _DAT_14328cdd4;
    *(undefined4 *)(param_3 + 2) = _DAT_14328cdd0;
    *(undefined4 *)((longlong)param_3 + 0x14) = uVar4;
    *(undefined4 *)(param_3 + 3) = uVar5;
    *(undefined4 *)((longlong)param_3 + 0x1c) = uVar6;
    param_3[4] = 0;
    param_3[5] = 0;
    *(undefined2 *)(param_3 + 8) = 1;
    lVar8 = *(longlong *)(param_1 + 8);
    if ((*(int *)(param_1 + 0x20) != *(int *)(lVar8 + 0x1520)) ||
       (*(int *)(param_1 + 0x24) != *(int *)(lVar8 + 0x1524))) {
      FUN_140cbaee0(lVar8,param_1 + 0x20);
      lVar8 = *(longlong *)(param_1 + 8);
    }
    if (*(char *)(param_1 + 0x6c) != '\0') {
      *(uint *)(lVar8 + 0x10d0) = *(uint *)(lVar8 + 0x10d0) | 0x8000;
      lVar8 = *(longlong *)(param_1 + 8);
    }
    if ((*(uint *)(param_1 + 0x20) != _DAT_1441880e8) &&
       ((*(uint *)(param_1 + 0x20) & 0x1fffffff) != 0x1fffffff)) {
      uVar3 = *(undefined8 *)(param_1 + 0x38);
      *(undefined8 *)(lVar8 + 0x1140) = *(undefined8 *)(param_1 + 0x30);
      *(undefined8 *)(lVar8 + 0x1148) = uVar3;
      lVar8 = *(longlong *)(param_1 + 8);
    }
    afStack_98[0] = _DAT_142f7aae4;
    if (param_5 == '\0') {
      afStack_98[0] = 0.0;
    }
    FUN_140cb3990(lVar8,afStack_98,0x15);
    bVar2 = _DAT_142f80ff8 < afStack_98[0];
    FUN_140cc0700(*(undefined8 *)(param_1 + 8));
    FUN_140cbc610(*(undefined8 *)(param_1 + 8),bVar2);
    uVar3 = _DAT_14328cd48;
    lVar8 = *(longlong *)(param_1 + 8);
    *(undefined8 *)(lVar8 + 0x1150) = _DAT_14328cd40;
    *(undefined8 *)(lVar8 + 0x1158) = uVar3;
    lVar8 = *(longlong *)(param_1 + 8);
    puVar1 = (uint *)(lVar8 + 0x10d0);
    *puVar1 = *puVar1 & 0xfff7ffff;
    uVar7 = CONCAT71((int7)((ulonglong)lVar8 >> 8),1);
  }
  else {
    uVar7 = in_RAX & 0xffffffffffffff00;
  }
  return uVar7;
}


