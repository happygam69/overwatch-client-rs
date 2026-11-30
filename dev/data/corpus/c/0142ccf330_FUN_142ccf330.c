
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142ccf330(int *param_1,int *param_2,undefined2 param_3)

{
  float fVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  float fVar7;
  float fVar8;
  float fVar9;
  undefined8 uVar10;
  uint uVar11;
  longlong lVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  float fVar16;
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  
  fVar1 = (float)param_2[2];
  param_1[2] = (int)fVar1;
  iVar3 = *param_2;
  *param_1 = iVar3;
  iVar4 = param_2[1];
  param_1[1] = iVar4;
  *(undefined8 *)(param_1 + 0xe) = *(undefined8 *)(param_2 + 0xc);
  *(undefined2 *)(param_1 + 0xc) = param_3;
  param_1[0x10] = 0;
  param_1[0x11] = 0;
  param_1[3] = (iVar3 * 2 + -2) * (iVar4 + -1);
  uVar10 = *(undefined8 *)(param_2 + 6);
  *(undefined8 *)(param_1 + 4) = *(undefined8 *)(param_2 + 4);
  *(undefined8 *)(param_1 + 6) = uVar10;
  fVar16 = (float)param_2[8];
  fVar7 = (float)param_2[9];
  fVar8 = (float)param_2[10];
  fVar9 = (float)param_2[0xb];
  param_1[8] = (int)fVar16;
  param_1[9] = (int)fVar7;
  param_1[10] = (int)fVar8;
  param_1[0xb] = (int)fVar9;
  auVar17._4_4_ = -(uint)(fVar7 <= (float)param_1[5]);
  auVar17._0_4_ = -(uint)(fVar16 <= (float)param_1[4]);
  auVar17._8_4_ = -(uint)(fVar8 <= (float)param_1[6]);
  auVar17._12_4_ = -(uint)(fVar9 <= (float)param_1[7]);
  uVar11 = movmskps(iVar4 + -1,auVar17);
  if ((uVar11 & 7) != 0) {
    iVar15 = 0;
    auVar17 = _DAT_1431102f0;
    auVar18 = _DAT_14331d1c0;
    if (0 < iVar3) {
      do {
        iVar14 = 0;
        if (0 < iVar4) {
          iVar13 = iVar4 * iVar15;
          do {
            fVar16 = (float)iVar14;
            lVar12 = (longlong)iVar13;
            iVar14 = iVar14 + 1;
            iVar13 = iVar13 + 1;
            uVar2 = *(undefined4 *)(*(longlong *)(param_1 + 0xe) + lVar12 * 8);
            auVar5._4_4_ = fVar16 * fVar1;
            auVar5._0_4_ = (float)iVar15 * fVar1;
            auVar5._8_4_ = uVar2;
            auVar5._12_4_ = 0;
            auVar17 = minps(auVar17,auVar5);
            auVar6._4_4_ = fVar16 * fVar1;
            auVar6._0_4_ = (float)iVar15 * fVar1;
            auVar6._8_4_ = uVar2;
            auVar6._12_4_ = 0;
            auVar18 = maxps(auVar18,auVar6);
          } while (iVar14 < iVar4);
        }
        iVar15 = iVar15 + 1;
      } while (iVar15 < iVar3);
    }
    param_1[4] = (int)(auVar17._0_4_ - 0.005);
    param_1[5] = (int)(auVar17._4_4_ - 0.005);
    param_1[6] = (int)(auVar17._8_4_ - 0.005);
    param_1[7] = (int)(auVar17._12_4_ - 0.0);
    param_1[8] = (int)(auVar18._0_4_ + 0.005);
    param_1[9] = (int)(auVar18._4_4_ + 0.005);
    param_1[10] = (int)(auVar18._8_4_ + 0.005);
    param_1[0xb] = (int)(auVar18._12_4_ + 0.0);
  }
  return;
}

