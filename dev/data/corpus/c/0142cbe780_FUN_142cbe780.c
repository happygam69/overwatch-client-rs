
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cbe780(longlong param_1,int param_2,int param_3,longlong param_4)

{
  longlong lVar1;
  int iVar2;
  undefined1 auVar3 [16];
  uint uVar4;
  ulonglong uVar5;
  int iVar6;
  float *pfVar7;
  longlong lVar8;
  int iVar9;
  float *pfVar10;
  longlong lVar11;
  longlong lVar12;
  longlong lVar13;
  longlong lVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  undefined1 auVar19 [16];
  
  for (lVar8 = (longlong)param_2; lVar8 < param_3; lVar8 = lVar8 + 1) {
    iVar2 = *(int *)(*(longlong *)(param_1 + 0x490) + lVar8 * 4);
    if (iVar2 != -1) {
      lVar14 = (longlong)iVar2 * 0x58;
      lVar12 = *(longlong *)(param_1 + 0x348) + lVar14;
      if (*(int *)(lVar12 + 0xc) == iVar2) {
        *(undefined4 *)(*(longlong *)(param_1 + 0x490) + lVar8 * 4) = 0xffffffff;
        *(undefined4 *)(lVar12 + 0x4c) = 0xffffffff;
        fVar15 = 0.0;
        fVar16 = 0.0;
        fVar17 = 0.0;
        fVar18 = 0.0;
        lVar13 = (longlong)*(int *)(lVar12 + 0x14) * 0xc0 + *(longlong *)(param_1 + 0x2b8);
        lVar11 = (longlong)*(int *)(lVar12 + 0x20) * 0xc0 + *(longlong *)(param_1 + 0x2b8);
        uVar5 = (ulonglong)(*(uint *)(lVar13 + 0xa4) & 3);
        iVar6 = (int)*(uint *)(lVar13 + 0xa4) >> 2;
        iVar9 = (int)*(uint *)(lVar11 + 0xa4) >> 2;
        if ((iVar6 < 0) || (*(int *)(param_1 + 0x1e8 + uVar5 * 0x28) <= iVar6)) {
          _DAT_1442a0a40 = 0;
          uRam00000001442a0a44 = 0;
          uRam00000001442a0a48 = 0;
          uRam00000001442a0a4c = 0;
          pfVar7 = (float *)&DAT_1442a0a40;
          _DAT_1442a0a50 = 0;
          uRam00000001442a0a54 = 0;
          uRam00000001442a0a58 = 0;
          uRam00000001442a0a5c = 0;
        }
        else {
          pfVar7 = (float *)((longlong)iVar6 * 0x40 + *(longlong *)(param_1 + 0x1e0 + uVar5 * 0x28))
          ;
        }
        lVar1 = param_1 + (ulonglong)(*(uint *)(lVar11 + 0xa4) & 3) * 0x28;
        if ((iVar9 < 0) || (*(int *)(lVar1 + 0x1e8) <= iVar9)) {
          _DAT_1442a0a40 = 0;
          uRam00000001442a0a44 = 0;
          uRam00000001442a0a48 = 0;
          uRam00000001442a0a4c = 0;
          pfVar10 = (float *)&DAT_1442a0a40;
          _DAT_1442a0a50 = 0;
          uRam00000001442a0a54 = 0;
          uRam00000001442a0a58 = 0;
          uRam00000001442a0a5c = 0;
        }
        else {
          pfVar10 = (float *)((longlong)iVar9 * 0x40 + *(longlong *)(lVar1 + 0x1e0));
          fVar15 = *pfVar10;
          fVar16 = pfVar10[1];
          fVar17 = pfVar10[2];
          fVar18 = pfVar10[3];
        }
        auVar19._0_4_ = pfVar7[4] - fVar15;
        auVar19._4_4_ = pfVar7[5] - fVar16;
        auVar19._8_4_ = pfVar7[6] - fVar17;
        auVar19._12_4_ = pfVar7[7] - fVar18;
        auVar3._4_4_ = pfVar10[5] - pfVar7[1];
        auVar3._0_4_ = pfVar10[4] - *pfVar7;
        auVar3._8_4_ = pfVar10[6] - pfVar7[2];
        auVar3._12_4_ = pfVar10[7] - pfVar7[3];
        uVar4 = movmskps((int)lVar1,auVar19 | auVar3);
        if ((uVar4 & 7) == 0) {
          if (((*(char *)(lVar13 + 0xb0) != '\x02') && (*(char *)(lVar11 + 0xb0) != '\x02')) &&
             ((*(char *)((longlong)*(int *)(lVar13 + 0x50) * 0x1c0 + 0x1ae +
                        *(longlong *)(param_1 + 0x288)) != '\0' ||
              (*(char *)((longlong)*(int *)(lVar11 + 0x50) * 0x1c0 + 0x1ae +
                        *(longlong *)(param_1 + 0x288)) != '\0')))) {
            FUN_142cc56b0(lVar12,param_1,param_4,0);
          }
        }
        else {
          if (param_4 != 0) {
            func_0x000142694c20(param_4);
          }
          FUN_142cc53a0(*(longlong *)(param_1 + 0x348) + lVar14,param_1);
          *(undefined4 *)(*(longlong *)(param_1 + 0x348) + 0xc + lVar14) =
               *(undefined4 *)(param_1 + 0x35c);
          *(int *)(param_1 + 0x350) = *(int *)(param_1 + 0x350) + -1;
          *(int *)(param_1 + 0x35c) = iVar2;
          if (param_4 != 0) {
            func_0x000142694c50(param_4);
          }
        }
      }
    }
  }
  return;
}

