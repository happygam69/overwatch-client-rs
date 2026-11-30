
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cfcba0(longlong param_1,longlong param_2,longlong param_3,longlong param_4)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined8 *puVar3;
  int iVar4;
  undefined1 auVar5 [16];
  float fVar6;
  float fVar7;
  float fVar8;
  undefined4 uVar9;
  undefined4 uVar10;
  undefined8 uVar11;
  int iVar12;
  uint uVar13;
  undefined4 uVar14;
  float *pfVar15;
  int *piVar16;
  undefined8 uVar17;
  longlong lVar18;
  longlong lVar19;
  int iVar20;
  longlong lVar21;
  longlong lVar22;
  longlong lVar23;
  longlong lVar24;
  longlong lVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  float fVar30;
  float fVar31;
  float fVar32;
  float fVar33;
  float fVar34;
  float fVar35;
  undefined1 auVar36 [16];
  undefined1 auStack_718 [32];
  undefined *puStack_6f8;
  undefined1 local_6e8 [32];
  float local_6c8;
  float fStack_6c4;
  float fStack_6c0;
  float fStack_6bc;
  float local_6b8;
  float fStack_6b4;
  float fStack_6b0;
  float fStack_6ac;
  float local_6a8;
  float fStack_6a4;
  float fStack_6a0;
  float fStack_69c;
  float local_698;
  float fStack_694;
  float fStack_690;
  float fStack_68c;
  undefined1 local_688 [512];
  undefined1 *local_488;
  undefined8 local_480;
  undefined1 auStack_478 [1024];
  undefined1 *puStack_78;
  int iStack_70;
  int iStack_6c;
  ulonglong local_68;
  
  local_68 = _DAT_143ac5f40 ^ (ulonglong)auStack_718;
  lVar22 = (longlong)*(int *)(param_3 + 0x14) * 0xc0 + *(longlong *)(param_2 + 0x2b8);
  lVar23 = (longlong)*(int *)(param_3 + 0x20) * 0xc0 + *(longlong *)(param_2 + 0x2b8);
  FUN_142cb8b80(lVar22,&local_6c8,param_2);
  local_698 = -local_6b8;
  fStack_694 = -fStack_6b4;
  fStack_690 = -fStack_6b0;
  fStack_68c = fStack_6ac;
  fVar26 = fStack_6ac * local_6c8 + (fStack_6c0 * fStack_694 - fStack_690 * fStack_6c4);
  fVar27 = fStack_6ac * fStack_6c4 + (local_6c8 * fStack_690 - local_698 * fStack_6c0);
  fVar28 = fStack_6ac * fStack_6c0 + (fStack_6c4 * local_698 - fStack_694 * local_6c8);
  fVar29 = fStack_6ac * fStack_6bc + (fStack_6bc * fStack_6ac - fStack_6ac * fStack_6bc);
  fVar30 = fVar27 * local_698 - fStack_694 * fVar26;
  fVar27 = fVar28 * fStack_694 - fStack_690 * fVar27;
  fVar26 = fVar26 * fStack_690 - local_698 * fVar28;
  fVar28 = fVar29 * fStack_6ac - fStack_6ac * fVar29;
  local_6a8 = -(fVar27 + fVar27 + local_6c8);
  fStack_6a4 = -(fVar26 + fVar26 + fStack_6c4);
  fStack_6a0 = -(fVar30 + fVar30 + fStack_6c0);
  fStack_69c = -(fVar28 + fVar28 + fStack_6bc);
  pfVar15 = (float *)FUN_142cd5c80(local_6e8,&local_6a8,lVar23);
  fVar26 = pfVar15[4];
  fVar27 = pfVar15[5];
  fVar28 = pfVar15[6];
  fVar29 = pfVar15[7];
  fVar30 = *pfVar15;
  fVar6 = pfVar15[1];
  fVar7 = pfVar15[2];
  fVar8 = pfVar15[3];
  auVar5._4_4_ = -(uint)(*(float *)(param_1 + 0x14) <= fVar6 && fVar27 <= *(float *)(param_1 + 0x24)
                        );
  auVar5._0_4_ = -(uint)(*(float *)(param_1 + 0x10) <= fVar30 &&
                        fVar26 <= *(float *)(param_1 + 0x20));
  auVar5._8_4_ = -(uint)(*(float *)(param_1 + 0x18) <= fVar7 && fVar28 <= *(float *)(param_1 + 0x28)
                        );
  auVar5._12_4_ =
       -(uint)(*(float *)(param_1 + 0x1c) <= fVar8 && fVar29 <= *(float *)(param_1 + 0x2c));
  uVar13 = movmskps((int)pfVar15,auVar5);
  if ((char)(uVar13 & 7) == '\a') {
    fVar35 = *(float *)(lVar23 + 0x88) * 4.0;
    auVar36._0_4_ =
         -(uint)(fVar30 - fVar35 <= *(float *)(param_1 + 0x10) &&
                *(float *)(param_1 + 0x20) <= fVar35 + fVar26);
    auVar36._4_4_ =
         -(uint)(fVar6 - fVar35 <= *(float *)(param_1 + 0x14) &&
                *(float *)(param_1 + 0x24) <= fVar35 + fVar27);
    auVar36._8_4_ =
         -(uint)(fVar7 - fVar35 <= *(float *)(param_1 + 0x18) &&
                *(float *)(param_1 + 0x28) <= fVar35 + fVar28);
    auVar36._12_4_ =
         -(uint)(fVar8 - fVar35 <= *(float *)(param_1 + 0x1c) &&
                *(float *)(param_1 + 0x2c) <= fVar35 + fVar29);
    uVar14 = movmskps(uVar13 & 7,auVar36);
    if (((byte)uVar14 & 7) == 7) goto LAB_142cfcf66;
  }
  fVar35 = *(float *)(lVar23 + 0x88);
  local_488 = local_688;
  local_480 = 0x80;
  lVar24 = 0;
  fVar31 = (fVar26 + fVar30) * 0.5;
  fVar32 = (fVar27 + fVar6) * 0.5;
  fVar33 = (fVar28 + fVar7) * 0.5;
  fVar34 = (fVar29 + fVar8) * 0.5;
  fVar26 = (fVar26 - fVar30) * 0.5 + fVar35;
  fVar27 = (fVar27 - fVar6) * 0.5 + fVar35;
  fVar28 = (fVar28 - fVar7) * 0.5 + fVar35;
  fVar35 = (fVar29 - fVar8) * 0.5 + fVar35;
  *(float *)(param_1 + 0x10) = fVar31 - fVar26;
  *(float *)(param_1 + 0x14) = fVar32 - fVar27;
  *(float *)(param_1 + 0x18) = fVar33 - fVar28;
  *(float *)(param_1 + 0x1c) = fVar34 - fVar35;
  *(float *)(param_1 + 0x20) = fVar26 + fVar31;
  *(float *)(param_1 + 0x24) = fVar27 + fVar32;
  *(float *)(param_1 + 0x28) = fVar28 + fVar33;
  *(float *)(param_1 + 0x2c) = fVar35 + fVar34;
  lVar19 = (longlong)*(int *)(lVar22 + 0x24) * 0x50;
  if (*(char *)(lVar22 + 0x20) == '\x03') {
    FUN_142caea70(lVar19 + *(longlong *)(param_2 + 0x318),local_688,(float *)(param_1 + 0x10),
                  *(undefined2 *)(lVar23 + 0x98));
  }
  else {
    FUN_142cd0180(lVar19 + *(longlong *)(param_2 + 0x330),local_688);
  }
  iVar12 = local_480._4_4_;
  lVar23 = (longlong)local_480._4_4_;
  puStack_78 = auStack_478;
  lVar22 = *(longlong *)(param_1 + 0x38);
  iStack_70 = 0x20;
  iStack_6c = local_480._4_4_;
  if (0x20 < local_480._4_4_) {
    iStack_70 = local_480._4_4_;
    puStack_6f8 = &DAT_142f7aa00;
    puStack_78 = (undefined1 *)func_0x000142cadee0(local_480._4_4_ << 5,0x10,&DAT_142f7aa00,0);
  }
  iVar20 = *(int *)(param_1 + 0x30);
  lVar19 = lVar24;
  lVar21 = lVar24;
  lVar25 = lVar24;
  if (0 < iVar12) {
    do {
      iVar4 = *(int *)(local_488 + lVar25 * 4);
      *(int *)(puStack_78 + lVar21) = iVar4;
      if (lVar19 < iVar20) {
        piVar16 = (int *)(lVar19 * 0x20 + lVar22);
        do {
          if (iVar4 <= *piVar16) {
            lVar18 = lVar19 * 0x20;
            if (*(int *)(lVar18 + lVar22) == iVar4) {
              puVar1 = (undefined4 *)(lVar18 + lVar22);
              uVar14 = puVar1[1];
              uVar9 = puVar1[2];
              uVar10 = puVar1[3];
              puVar3 = (undefined8 *)(lVar18 + 0x10 + lVar22);
              uVar17 = *puVar3;
              uVar11 = puVar3[1];
              puVar2 = (undefined4 *)(puStack_78 + lVar21);
              *puVar2 = *puVar1;
              puVar2[1] = uVar14;
              puVar2[2] = uVar9;
              puVar2[3] = uVar10;
              *(undefined8 *)(puStack_78 + lVar21 + 0x10) = uVar17;
              *(undefined8 *)((longlong)(puStack_78 + lVar21 + 0x10) + 8) = uVar11;
              goto LAB_142cfce84;
            }
            break;
          }
          lVar19 = lVar19 + 1;
          piVar16 = piVar16 + 8;
        } while (lVar19 < iVar20);
      }
      *(undefined2 *)(puStack_78 + lVar21 + 0x18) = 0;
      *(undefined2 *)(puStack_78 + lVar21 + 0x1a) = 0;
      *(undefined2 *)(puStack_78 + lVar21 + 0x1c) = 0;
      *(undefined4 *)(puStack_78 + lVar21 + 8) = 0xffffffff;
      puStack_78[lVar21 + 0x16] = 0;
LAB_142cfce84:
      lVar25 = lVar25 + 1;
      lVar21 = lVar21 + 0x20;
    } while (lVar25 < lVar23);
  }
  if (*(int *)(param_1 + 0x34) < iVar12) {
    if (param_4 != 0) {
      func_0x000142694c20(param_4);
    }
    func_0x000142cee060(param_2 + 8,*(undefined8 *)(param_1 + 0x38),*(int *)(param_1 + 0x34) << 5,1)
    ;
    iVar20 = 4;
    if (4 < iVar12 * 2) {
      iVar20 = iVar12 * 2;
    }
    *(int *)(param_1 + 0x34) = iVar20;
    uVar17 = FUN_142cede40(param_2 + 8,iVar20 << 5,1);
    *(undefined8 *)(param_1 + 0x38) = uVar17;
    if (param_4 != 0) {
      func_0x000142694c50(param_4);
    }
    lVar22 = *(longlong *)(param_1 + 0x38);
  }
  if (0 < iVar12) {
    do {
      lVar19 = lVar24 + 0x20;
      puVar1 = (undefined4 *)(puStack_78 + lVar24);
      uVar14 = puVar1[1];
      uVar9 = puVar1[2];
      uVar10 = puVar1[3];
      puVar2 = (undefined4 *)(lVar22 + -0x20 + lVar19);
      *puVar2 = *puVar1;
      puVar2[1] = uVar14;
      puVar2[2] = uVar9;
      puVar2[3] = uVar10;
      uVar17 = *(undefined8 *)((longlong)(puStack_78 + lVar24 + 0x10) + 8);
      puVar3 = (undefined8 *)(lVar22 + -0x10 + lVar19);
      *puVar3 = *(undefined8 *)(puStack_78 + lVar24 + 0x10);
      puVar3[1] = uVar17;
      lVar23 = lVar23 + -1;
      lVar24 = lVar19;
    } while (lVar23 != 0);
  }
  *(int *)(param_1 + 0x30) = iVar12;
  if (puStack_78 != auStack_478) {
    func_0x000142cadf00();
  }
  if (local_488 != local_688) {
    func_0x000142cadf00();
  }
LAB_142cfcf66:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_68 ^ (ulonglong)auStack_718);
}

