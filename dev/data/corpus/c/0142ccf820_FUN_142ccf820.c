
void FUN_142ccf820(int *param_1,float *param_2,float param_3)

{
  int iVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  char cVar14;
  int iVar15;
  longlong lVar16;
  longlong lVar17;
  bool bVar18;
  undefined2 uVar19;
  int iVar20;
  int iVar21;
  float fVar22;
  longlong lVar23;
  int iVar24;
  int iVar25;
  int iVar26;
  int iVar27;
  int iVar28;
  int iVar29;
  int iVar30;
  float fVar31;
  float fVar32;
  float fVar33;
  float fVar34;
  
  iVar15 = param_1[1] + -1;
  lVar17 = CONCAT44((int)param_3 >> 0x1f,(int)param_3 >> 1) / (longlong)iVar15;
  iVar20 = (int)lVar17;
  iVar28 = iVar20 * param_1[1];
  iVar29 = iVar20 + 1;
  iVar25 = ((int)param_3 >> 1) - iVar15 * iVar20;
  lVar23 = (longlong)(iVar25 + iVar28);
  if (*(char *)(*(longlong *)(param_1 + 0xe) + 7 + lVar23 * 8) != '\x04') {
    iVar1 = iVar20 + 2;
    iVar30 = 0;
    if (0 < iVar25 + -1) {
      iVar30 = iVar25 + -1;
    }
    iVar27 = iVar25 + 2;
    if (iVar15 < iVar25 + 2) {
      iVar27 = iVar15;
    }
    iVar24 = param_1[1] * iVar29;
    iVar15 = iVar24 + iVar25;
    iVar21 = iVar25 + 1 + iVar24;
    fVar22 = *(float *)(*(longlong *)(param_1 + 0xe) + lVar23 * 8);
    lVar16 = *(longlong *)(param_1 + 0xe);
    fVar2 = *(float *)(lVar16 + (longlong)(iVar25 + 1 + iVar28) * 8);
    fVar3 = *(float *)(lVar16 + (longlong)(iVar24 + iVar25) * 8);
    fVar4 = *(float *)(lVar16 + (longlong)iVar21 * 8);
    iVar26 = 0;
    if (0 < iVar20 + -1) {
      iVar26 = iVar20 + -1;
    }
    fVar5 = *(float *)(*(longlong *)(param_1 + 0xe) + (longlong)(iVar26 * param_1[1] + iVar25) * 8);
    lVar16 = *(longlong *)(param_1 + 0xe);
    fVar6 = *(float *)(lVar16 + (longlong)(iVar26 * param_1[1] + 1 + iVar25) * 8);
    fVar7 = *(float *)(lVar16 + (longlong)(iVar30 + iVar28) * 8);
    fVar8 = *(float *)(lVar16 + (longlong)(iVar27 + iVar28) * 8);
    iVar26 = iVar1;
    if (*param_1 + -1 < iVar1) {
      iVar26 = *param_1 + -1;
    }
    fVar9 = *(float *)(lVar16 + (longlong)(iVar30 + iVar24) * 8);
    fVar10 = *(float *)(lVar16 + (longlong)(iVar24 + iVar27) * 8);
    fVar11 = *(float *)(lVar16 + (longlong)(iVar26 * param_1[1] + iVar25) * 8);
    iVar30 = iVar25 + 1;
    fVar12 = *(float *)(*(longlong *)(param_1 + 0xe) + (longlong)(iVar26 * param_1[1] + iVar30) * 8)
    ;
    cVar14 = *(char *)(*(longlong *)(param_1 + 0xe) + 7 + lVar23 * 8);
    fVar13 = (float)param_1[2];
    fVar32 = (float)iVar20 * fVar13;
    fVar31 = (float)iVar25 * fVar13;
    fVar33 = fVar32 + fVar13;
    fVar34 = fVar31 + fVar13;
    if (cVar14 == '\0') {
      bVar18 = (bool)((~(byte)lVar17 ^ (byte)iVar25) & 1);
    }
    else {
      bVar18 = cVar14 == '\x01';
    }
    if (bVar18 == false) {
      if (((uint)param_3 & 1) == 0) {
        *param_2 = fVar32;
        param_2[1] = fVar31;
        param_2[2] = fVar22;
        param_2[3] = 0.0;
        param_2[4] = fVar33;
        param_2[5] = fVar31;
        param_2[6] = fVar3;
        param_2[7] = 0.0;
        param_2[8] = fVar32;
        param_2[9] = fVar34;
        param_2[10] = fVar2;
        param_2[0xb] = 0.0;
        param_2[0x18] = (float)(iVar25 + iVar28 + param_1[1] + 1);
        param_2[0x19] = (float)(iVar15 + 1 + param_1[1]);
        param_2[0x1a] = (float)(iVar30 + iVar28 + param_1[1] + 1);
        param_2[0xc] = fVar32;
        param_2[0xd] = fVar31 - fVar13;
        param_2[0xe] = fVar7;
        param_2[0xf] = 0.0;
        param_2[0x10] = fVar33;
        param_2[0x11] = fVar34;
        param_2[0x12] = fVar4;
        param_2[0x13] = 0.0;
        param_2[0x14] = fVar32 - fVar13;
        param_2[0x15] = fVar31;
        param_2[0x16] = fVar5;
        param_2[0x17] = 0.0;
        param_2[0x1b] = (float)(iVar29 * param_1[1] + iVar25);
        fVar22 = (float)(iVar1 * param_1[1] + 1 + iVar30);
        iVar29 = iVar20;
      }
      else {
        *param_2 = fVar33;
        param_2[1] = fVar31;
        param_2[2] = fVar3;
        param_2[3] = 0.0;
        param_2[4] = fVar33;
        param_2[5] = fVar34;
        param_2[6] = fVar4;
        param_2[7] = 0.0;
        param_2[8] = fVar32;
        param_2[9] = fVar34;
        param_2[10] = fVar2;
        param_2[0xb] = 0.0;
        param_2[0x18] = (float)(iVar15 + 1 + param_1[1]);
        param_2[0x19] = (float)(iVar21 + 1 + param_1[1]);
        param_2[0x1a] = (float)(iVar30 + iVar28 + param_1[1] + 1);
        param_2[0xc] = fVar33 + fVar13;
        param_2[0xd] = fVar34;
        param_2[0xe] = fVar12;
        param_2[0xf] = 0.0;
        param_2[0x10] = fVar33;
        param_2[0x11] = fVar34 + fVar13;
        param_2[0x12] = fVar10;
        param_2[0x13] = 0.0;
        param_2[0x14] = fVar32;
        param_2[0x15] = fVar31;
        param_2[0x16] = fVar22;
        param_2[0x17] = 0.0;
        param_2[0x1b] = (float)((iVar20 + 3) * param_1[1] + 1 + iVar30);
        fVar22 = (float)(iVar25 + 3 + iVar1 * param_1[1]);
      }
      param_2[0x1c] = fVar22;
      iVar30 = iVar29 * param_1[1] + iVar25;
    }
    else {
      *param_2 = fVar32;
      param_2[1] = fVar31;
      param_2[2] = fVar22;
      param_2[3] = 0.0;
      if (((uint)param_3 & 1) == 0) {
        param_2[4] = fVar33;
        param_2[5] = fVar31;
        param_2[6] = fVar3;
        param_2[7] = 0.0;
        param_2[8] = fVar33;
        param_2[9] = fVar34;
        param_2[10] = fVar4;
        param_2[0xb] = 0.0;
        param_2[0x18] = (float)(iVar25 + iVar28 + param_1[1] + 1);
        param_2[0x19] = (float)(iVar15 + 1 + param_1[1]);
        iVar15 = param_1[1];
        param_2[0xc] = fVar33;
        param_2[0xd] = fVar31 - fVar13;
        param_2[0xe] = fVar9;
        param_2[0xf] = 0.0;
        param_2[0x1a] = (float)(iVar21 + 1 + iVar15);
        param_2[0x10] = fVar33 + fVar13;
        param_2[0x11] = fVar31;
        param_2[0x12] = fVar11;
        param_2[0x13] = 0.0;
        param_2[0x14] = fVar32;
        param_2[0x15] = fVar34;
        param_2[0x16] = fVar2;
        param_2[0x17] = 0.0;
        param_2[0x1b] = (float)(iVar1 * param_1[1] + iVar25);
        param_2[0x1c] = (float)((iVar20 + 3) * param_1[1] + 1 + iVar25);
        iVar30 = iVar29 * param_1[1] + iVar30;
      }
      else {
        param_2[4] = fVar33;
        param_2[5] = fVar34;
        param_2[6] = fVar4;
        param_2[7] = 0.0;
        param_2[8] = fVar32;
        param_2[9] = fVar34;
        param_2[10] = fVar2;
        param_2[0xb] = 0.0;
        param_2[0x18] = (float)(iVar25 + iVar28 + param_1[1] + 1);
        param_2[0x19] = (float)(iVar21 + 1 + param_1[1]);
        iVar15 = param_1[1];
        param_2[0xc] = fVar33;
        param_2[0xd] = fVar31;
        param_2[0xe] = fVar3;
        param_2[0xf] = 0.0;
        param_2[0x1a] = (float)(iVar30 + iVar28 + iVar15 + 1);
        param_2[0x10] = fVar32;
        param_2[0x11] = fVar34 + fVar13;
        param_2[0x12] = fVar8;
        param_2[0x13] = 0.0;
        param_2[0x14] = fVar32 - fVar13;
        param_2[0x15] = fVar34;
        param_2[0x16] = fVar6;
        param_2[0x17] = 0.0;
        param_2[0x1b] = (float)(iVar1 * param_1[1] + 1 + iVar25);
        param_2[0x1c] = (float)(iVar25 + iVar29 * param_1[1] + 3);
        iVar30 = iVar20 * param_1[1] + iVar30;
      }
    }
    param_2[0x1d] = (float)(iVar30 + 1);
    *(undefined2 *)(param_2 + 0x1e) = 0x101;
    *(undefined1 *)((longlong)param_2 + 0x7a) = 1;
    param_2[0x1f] = param_3;
    *(undefined2 *)(param_2 + 0x20) =
         *(undefined2 *)
          (*(longlong *)(param_1 + 0xe) + 4 + (longlong)(iVar20 * param_1[1] + iVar25) * 8);
    if (*(code **)(param_1 + 0x10) == (code *)0x0) {
      uVar19 = (undefined2)param_1[0xc];
    }
    else {
      uVar19 = (**(code **)(param_1 + 0x10))
                         (param_1,param_3,
                          *(undefined1 *)
                           (*(longlong *)(param_1 + 0xe) + 6 +
                           (longlong)(iVar25 + iVar20 * param_1[1]) * 8));
    }
    *(undefined2 *)((longlong)param_2 + 0x82) = uVar19;
  }
  return;
}

