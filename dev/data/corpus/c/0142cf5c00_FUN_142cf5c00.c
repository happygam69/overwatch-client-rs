
longlong FUN_142cf5c00(float *param_1,float *param_2,longlong param_3,int param_4,longlong param_5)

{
  float *pfVar1;
  float *pfVar2;
  undefined4 *puVar3;
  float fVar4;
  float fVar5;
  uint uVar6;
  ulonglong in_RAX;
  int iVar7;
  longlong lVar8;
  longlong lVar9;
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  float fVar19;
  
  fVar12 = *param_2;
  fVar13 = param_2[1];
  fVar14 = param_2[2];
  fVar15 = param_2[3];
  *(int *)(param_5 + 0x10c) = param_4;
  fVar19 = fVar12 * fVar12 + fVar13 * fVar13 + fVar14 * fVar14;
  if (*(int *)(param_5 + 0x108) < param_4) {
    *(int *)(param_5 + 0x108) = param_4;
    if (*(longlong *)(param_5 + 0x100) != param_5) {
      func_0x000142cadf00();
    }
    in_RAX = func_0x000142cadee0(*(int *)(param_5 + 0x108) << 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00
                                );
    *(ulonglong *)(param_5 + 0x100) = in_RAX;
  }
  if (0 < param_4) {
    lVar9 = 0;
    lVar8 = (longlong)param_4;
    do {
      in_RAX = *(ulonglong *)(param_5 + 0x100);
      puVar3 = (undefined4 *)(lVar9 + in_RAX);
      *puVar3 = 0;
      puVar3[1] = 0;
      puVar3[2] = 0;
      puVar3[3] = 0;
      lVar8 = lVar8 + -1;
      lVar9 = lVar9 + 0x10;
    } while (lVar8 != 0);
  }
  *param_1 = fVar12;
  param_1[1] = fVar13;
  param_1[2] = fVar14;
  param_1[3] = fVar15;
  iVar7 = 0;
  while( true ) {
    auVar17 = ZEXT816(0);
    if (0 < param_4) {
      lVar8 = 0;
      lVar9 = (longlong)param_4;
      do {
        pfVar1 = (float *)(lVar8 + param_3);
        pfVar2 = (float *)(lVar8 + *(longlong *)(param_5 + 0x100));
        fVar12 = *pfVar2;
        fVar13 = pfVar2[1];
        fVar14 = pfVar2[2];
        fVar15 = pfVar2[3];
        fVar16 = *param_1 * *pfVar1 + param_1[1] * pfVar1[1] + param_1[2] * pfVar1[2];
        auVar10._0_4_ = fVar12 - fVar16;
        auVar10._4_4_ = fVar13 - fVar16;
        auVar10._8_4_ = fVar14 - fVar16;
        auVar10._12_4_ = fVar15 - fVar16;
        auVar11 = maxps(auVar10,ZEXT816(0));
        *(undefined1 (*) [16])(lVar8 + *(longlong *)(param_5 + 0x100)) = auVar11;
        in_RAX = *(ulonglong *)(param_5 + 0x100);
        pfVar1 = (float *)(lVar8 + in_RAX);
        fVar12 = *pfVar1 - fVar12;
        fVar13 = pfVar1[1] - fVar13;
        fVar14 = pfVar1[2] - fVar14;
        fVar15 = pfVar1[3] - fVar15;
        pfVar1 = (float *)(lVar8 + param_3);
        fVar16 = pfVar1[1];
        fVar4 = pfVar1[2];
        fVar5 = pfVar1[3];
        lVar8 = lVar8 + 0x10;
        auVar11._4_4_ = fVar13 * fVar13;
        auVar11._0_4_ = fVar12 * fVar12;
        auVar11._8_4_ = fVar14 * fVar14;
        auVar11._12_4_ = fVar15 * fVar15;
        auVar17 = maxps(auVar17,auVar11);
        *param_1 = fVar12 * *pfVar1 + *param_1;
        param_1[1] = fVar13 * fVar16 + param_1[1];
        param_1[2] = fVar14 * fVar4 + param_1[2];
        param_1[3] = fVar15 * fVar5 + param_1[3];
        lVar9 = lVar9 + -1;
      } while (lVar9 != 0);
    }
    auVar18._4_4_ = -(uint)(auVar17._4_4_ < fVar19 * 3.046174e-08);
    auVar18._0_4_ = -(uint)(auVar17._0_4_ < fVar19 * 3.046174e-08);
    auVar18._8_4_ = -(uint)(auVar17._8_4_ < fVar19 * 3.046174e-08);
    auVar18._12_4_ = -(uint)(auVar17._12_4_ < fVar19 * 3.046174e-08);
    uVar6 = movmskps((int)in_RAX,auVar18);
    in_RAX = (ulonglong)uVar6;
    if (uVar6 == 0xf) break;
    iVar7 = iVar7 + 1;
    if (0x3f < iVar7) {
      return (ulonglong)(uint3)(uVar6 >> 8) << 8;
    }
  }
  return 1;
}

