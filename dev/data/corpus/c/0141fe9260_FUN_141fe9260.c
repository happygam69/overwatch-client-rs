
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_141fe9260(longlong *param_1,longlong param_2)

{
  undefined4 *puVar1;
  undefined8 *puVar2;
  undefined4 *puVar3;
  ushort uVar4;
  ushort uVar5;
  int iVar6;
  uint uVar7;
  longlong lVar8;
  undefined4 uVar9;
  undefined4 uVar10;
  undefined4 uVar11;
  char cVar12;
  longlong lVar13;
  int *piVar14;
  uint uVar15;
  ulonglong *puVar16;
  longlong lVar17;
  int iVar18;
  byte bVar19;
  int local_res8 [2];
  byte bStack_27;
  undefined6 uStack_26;
  
  iVar18 = (int)param_1[0xb] + -1;
  lVar17 = (longlong)iVar18;
  if (-1 < iVar18) {
    lVar13 = lVar17 * 0x18;
    do {
      lVar8 = param_1[10];
      if (*(longlong *)(param_2 + 8) == *(longlong *)(lVar13 + 8 + lVar8)) {
        iVar6 = (int)param_1[0xb];
        if (iVar18 != iVar6 + -1) {
          puVar3 = (undefined4 *)(lVar8 + -0x18 + (longlong)iVar6 * 0x18);
          uVar9 = puVar3[1];
          uVar10 = puVar3[2];
          uVar11 = puVar3[3];
          puVar1 = (undefined4 *)(lVar13 + lVar8);
          *puVar1 = *puVar3;
          puVar1[1] = uVar9;
          puVar1[2] = uVar10;
          puVar1[3] = uVar11;
          *(undefined8 *)(lVar13 + 0x10 + lVar8) =
               *(undefined8 *)(lVar8 + -8 + (longlong)iVar6 * 0x18);
        }
        *(int *)(param_1 + 0xb) = (int)param_1[0xb] + -1;
      }
      iVar18 = iVar18 + -1;
      lVar13 = lVar13 + -0x18;
      lVar17 = lVar17 + -1;
    } while (-1 < lVar17);
  }
  uVar4 = *(ushort *)(param_2 + 0x10);
  uVar7 = *(uint *)(param_2 + 0x12);
  bVar19 = 0;
  lVar17 = *param_1;
  uVar15 = uVar7;
  while( true ) {
    if ((uVar15 & 0x3ffffff) < *(uint *)(lVar17 + 0x50)) {
      puVar16 = (ulonglong *)((ulonglong)(uVar15 & 0x3ffffff) + *(longlong *)(lVar17 + 0x58));
    }
    else {
      local_res8[0] = (uVar15 & 0x3ffffff) - *(uint *)(lVar17 + 0x50);
      puVar16 = (ulonglong *)func_0x000141fe7960(lVar17 + 0x10,local_res8);
    }
    uVar5 = (ushort)puVar16[1];
    if ((uVar5 & 0x10) == 0) break;
    uVar15 = (uint)*puVar16;
  }
  if (((uVar4 & 0x400) != 0) || ((uVar5 >> 10 & 1) != 0)) {
    bVar19 = 4;
  }
  if ((uVar5 & 8) != 0) {
    piVar14 = (int *)((longlong)puVar16 + 10);
    if (*(int *)(*(longlong *)((longlong)ThreadLocalStoragePointer + (ulonglong)__tls_index * 8) +
                0x50) < _DAT_1441b9768) {
                    // WARNING: Subroutine does not return
      FUN_1426c3bcc(&DAT_1441b9768);
    }
    if ((*puVar16 & 0xffff800000000000) == _DAT_1441b9760) {
      piVar14 = (int *)((longlong)puVar16 + 0x12);
    }
    else if ((puVar16[1] & 0x100) != 0) {
      piVar14 = piVar14 + (longlong)*piVar14 * 2 + 1;
    }
    if (piVar14 != (int *)0x0) {
      cVar12 = FUN_140847e10(param_1 + 8,(int)param_1[9] + 1);
      if (cVar12 != '\0') {
        lVar13 = param_1[9];
        lVar17 = param_1[8];
        puVar2 = (undefined8 *)(lVar17 + (longlong)(int)lVar13 * 0x18);
        *puVar2 = piVar14;
        puVar2[1] = (ulonglong)uVar7;
        *(ulonglong *)(lVar17 + 0x10 + (longlong)(int)lVar13 * 0x18) =
             (ulonglong)
             CONCAT61(uStack_26,((byte)(uVar7 >> 0x1d) & 1 | bVar19) * '\x02' | bStack_27 & 0xe0) <<
             8;
        *(int *)(param_1 + 9) = (int)param_1[9] + 1;
      }
      return 1;
    }
  }
  return 0;
}

