
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cbe9a0(longlong param_1)

{
  longlong lVar1;
  undefined1 auVar2 [16];
  uint uVar3;
  ulonglong uVar4;
  int iVar5;
  float *pfVar6;
  longlong lVar7;
  ulonglong uVar8;
  int iVar9;
  int iVar10;
  float *pfVar11;
  longlong lVar12;
  longlong lVar13;
  longlong lVar14;
  undefined1 auVar15 [16];
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  
  lVar7 = (longlong)*(int *)(param_1 + 0x358);
  uVar8 = 0;
  uVar4 = uVar8;
  if (0 < lVar7) {
    do {
      fVar19 = 0.0;
      fVar18 = 0.0;
      fVar17 = 0.0;
      fVar16 = 0.0;
      lVar12 = *(longlong *)(param_1 + 0x348) + uVar8;
      iVar9 = (int)uVar4;
      if (*(int *)(lVar12 + 0xc) == iVar9) {
        lVar13 = (longlong)*(int *)(lVar12 + 0x14) * 0xc0 + *(longlong *)(param_1 + 0x2b8);
        uVar3 = *(uint *)(lVar13 + 0xa4);
        lVar14 = (longlong)*(int *)(lVar12 + 0x20) * 0xc0 + *(longlong *)(param_1 + 0x2b8);
        uVar4 = (ulonglong)(uVar3 & 3);
        iVar5 = (int)uVar3 >> 2;
        uVar3 = *(uint *)(lVar14 + 0xa4);
        iVar10 = (int)uVar3 >> 2;
        if ((iVar5 < 0) || (*(int *)(param_1 + 0x1e8 + uVar4 * 0x28) <= iVar5)) {
          _DAT_1442a0a40 = 0;
          uRam00000001442a0a44 = 0;
          uRam00000001442a0a48 = 0;
          uRam00000001442a0a4c = 0;
          pfVar6 = (float *)&DAT_1442a0a40;
          _DAT_1442a0a50 = 0;
          uRam00000001442a0a54 = 0;
          uRam00000001442a0a58 = 0;
          uRam00000001442a0a5c = 0;
        }
        else {
          pfVar6 = (float *)((longlong)iVar5 * 0x40 + *(longlong *)(param_1 + 0x1e0 + uVar4 * 0x28))
          ;
        }
        lVar1 = param_1 + (ulonglong)(uVar3 & 3) * 0x28;
        if ((iVar10 < 0) || (*(int *)(lVar1 + 0x1e8) <= iVar10)) {
          _DAT_1442a0a40 = 0;
          uRam00000001442a0a44 = 0;
          uRam00000001442a0a48 = 0;
          uRam00000001442a0a4c = 0;
          pfVar11 = (float *)&DAT_1442a0a40;
          _DAT_1442a0a50 = 0;
          uRam00000001442a0a54 = 0;
          uRam00000001442a0a58 = 0;
          uRam00000001442a0a5c = 0;
        }
        else {
          pfVar11 = (float *)((longlong)iVar10 * 0x40 + *(longlong *)(lVar1 + 0x1e0));
          fVar16 = *pfVar11;
          fVar17 = pfVar11[1];
          fVar18 = pfVar11[2];
          fVar19 = pfVar11[3];
        }
        auVar15._0_4_ = pfVar11[4] - *pfVar6;
        auVar15._4_4_ = pfVar11[5] - pfVar6[1];
        auVar15._8_4_ = pfVar11[6] - pfVar6[2];
        auVar15._12_4_ = pfVar11[7] - pfVar6[3];
        auVar2._4_4_ = pfVar6[5] - fVar17;
        auVar2._0_4_ = pfVar6[4] - fVar16;
        auVar2._8_4_ = pfVar6[6] - fVar18;
        auVar2._12_4_ = pfVar6[7] - fVar19;
        uVar3 = movmskps((int)lVar1,auVar15 | auVar2);
        if ((uVar3 & 7) == 0) {
          if ((*(char *)(lVar13 + 0xb0) != '\x02') && (*(char *)(lVar14 + 0xb0) != '\x02')) {
            FUN_142cc56b0(lVar12,param_1,0,0);
          }
        }
        else if (iVar9 != -1) {
          FUN_142cc53a0((longlong)iVar9 * 0x58 + *(longlong *)(param_1 + 0x348),param_1);
          *(undefined4 *)(*(longlong *)(param_1 + 0x348) + 0xc + uVar8) =
               *(undefined4 *)(param_1 + 0x35c);
          *(int *)(param_1 + 0x350) = *(int *)(param_1 + 0x350) + -1;
          *(int *)(param_1 + 0x35c) = iVar9;
        }
      }
      uVar8 = uVar8 + 0x58;
      lVar7 = lVar7 + -1;
      uVar4 = (ulonglong)(iVar9 + 1);
    } while (lVar7 != 0);
  }
  return;
}

