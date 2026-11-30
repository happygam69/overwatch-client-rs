
/* Converts one source mesh (0x20 vertices */

void MeshToColliderFaces(undefined8 param_1,longlong *param_2,float param_3,undefined2 param_4)

{
  float *pfVar1;
  int iVar2;
  longlong lVar3;
  undefined8 uVar4;
  int iVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  longlong lVar13;
  undefined4 *puVar14;
  int *piVar15;
  longlong lVar16;
  longlong lVar17;
  longlong lVar18;
  longlong lVar19;
  longlong local_58;
  longlong local_50;
  int local_48;
  
  iVar10 = (int)param_2[3];
  lVar18 = (longlong)iVar10;
  iVar2 = (int)param_2[1];
  if (0.005 <= param_3) {
    iVar12 = 0;
    if (0 < iVar10) {
      piVar15 = (int *)(param_2[2] + 0xc);
      lVar16 = lVar18;
      iVar12 = 0;
      do {
        iVar11 = iVar12 + 1;
        if (piVar15[-2] != -1) {
          iVar11 = iVar12;
        }
        iVar5 = iVar11 + 1;
        if (*piVar15 != -1) {
          iVar5 = iVar11;
        }
        iVar12 = iVar5 + 1;
        if (piVar15[2] != -1) {
          iVar12 = iVar5;
        }
        lVar16 = lVar16 + -1;
        piVar15 = piVar15 + 6;
      } while (lVar16 != 0);
    }
    iVar10 = iVar12 + iVar10;
  }
  local_48 = iVar10 * 2;
  local_50 = func_0x000142cadee0(iVar10 * 0x28,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  local_58 = func_0x000142cadee0(iVar2 << 5,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  lVar17 = 0;
  lVar16 = lVar17;
  lVar13 = (longlong)iVar2;
  if (0 < iVar2) {
    do {
      pfVar1 = (float *)(lVar16 + *param_2);
      fVar6 = *pfVar1;
      fVar7 = pfVar1[1];
      fVar8 = pfVar1[2];
      fVar9 = pfVar1[3];
      pfVar1 = (float *)(lVar16 + local_58);
      *pfVar1 = fVar6 + 0.0;
      pfVar1[1] = fVar7 + 0.0;
      pfVar1[2] = fVar8 + param_3;
      pfVar1[3] = fVar9 + 0.0;
      lVar19 = lVar16 + (longlong)iVar2 * 0x10;
      lVar16 = lVar16 + 0x10;
      pfVar1 = (float *)(lVar19 + local_58);
      *pfVar1 = fVar6 - 0.0;
      pfVar1[1] = fVar7 - 0.0;
      pfVar1[2] = fVar8 - param_3;
      pfVar1[3] = fVar9 - 0.0;
      lVar13 = lVar13 + -1;
    } while (lVar13 != 0);
  }
  lVar13 = lVar18;
  lVar16 = lVar17;
  lVar19 = lVar17;
  if (0 < lVar18) {
    do {
      lVar3 = param_2[2];
      lVar16 = lVar16 + 0x18;
      puVar14 = (undefined4 *)(local_50 + lVar19);
      *puVar14 = *(undefined4 *)(lVar3 + -0x18 + lVar16);
      puVar14[1] = *(undefined4 *)(lVar3 + -0x10 + lVar16);
      puVar14[2] = *(undefined4 *)(lVar3 + -8 + lVar16);
      *(undefined2 *)(puVar14 + 4) = param_4;
      puVar14[3] = 0;
      puVar14[lVar18 * 5] = *(int *)(lVar3 + -8 + lVar16) + iVar2;
      puVar14[lVar18 * 5 + 1] = *(int *)(lVar3 + -0x10 + lVar16) + iVar2;
      iVar10 = *(int *)(lVar3 + -0x18 + lVar16);
      *(undefined2 *)(puVar14 + lVar18 * 5 + 4) = param_4;
      puVar14[lVar18 * 5 + 2] = iVar10 + iVar2;
      puVar14[lVar18 * 5 + 3] = 0;
      lVar13 = lVar13 + -1;
      lVar19 = lVar19 + 0x14;
    } while (lVar13 != 0);
  }
  param_2 = param_2 + 2;
  if ((0.005 <= param_3) && (0 < lVar18)) {
    lVar16 = lVar18 * 0x28;
    do {
      uVar4 = *(undefined8 *)(lVar17 + *param_2);
      if ((int)((ulonglong)uVar4 >> 0x20) == -1) {
        iVar10 = *(int *)(lVar17 + 8 + *param_2);
        iVar12 = (int)uVar4;
        piVar15 = (int *)(local_50 + lVar16);
        lVar16 = lVar16 + 0x28;
        iVar11 = iVar10 + iVar2;
        *piVar15 = iVar12;
        piVar15[1] = iVar12 + iVar2;
        piVar15[2] = iVar11;
        *(undefined2 *)(piVar15 + 4) = param_4;
        piVar15[3] = 0;
        piVar15[5] = iVar11;
        piVar15[6] = iVar10;
        piVar15[7] = iVar12;
        *(undefined2 *)(piVar15 + 9) = param_4;
        piVar15[8] = 0;
      }
      uVar4 = *(undefined8 *)(lVar17 + 8 + *param_2);
      if ((int)((ulonglong)uVar4 >> 0x20) == -1) {
        iVar12 = (int)uVar4;
        iVar10 = *(int *)(lVar17 + 0x10 + *param_2);
        piVar15 = (int *)(local_50 + lVar16);
        lVar16 = lVar16 + 0x28;
        *piVar15 = iVar12;
        iVar11 = iVar10 + iVar2;
        piVar15[1] = iVar12 + iVar2;
        piVar15[2] = iVar11;
        *(undefined2 *)(piVar15 + 4) = param_4;
        piVar15[3] = 0;
        piVar15[5] = iVar11;
        piVar15[6] = iVar10;
        piVar15[7] = iVar12;
        *(undefined2 *)(piVar15 + 9) = param_4;
        piVar15[8] = 0;
      }
      uVar4 = *(undefined8 *)(lVar17 + 0x10 + *param_2);
      if ((int)((ulonglong)uVar4 >> 0x20) == -1) {
        iVar12 = (int)uVar4;
        iVar10 = *(int *)(lVar17 + *param_2);
        piVar15 = (int *)(local_50 + lVar16);
        lVar16 = lVar16 + 0x28;
        *piVar15 = iVar12;
        iVar11 = iVar10 + iVar2;
        piVar15[1] = iVar12 + iVar2;
        piVar15[2] = iVar11;
        *(undefined2 *)(piVar15 + 4) = param_4;
        piVar15[3] = 0;
        piVar15[5] = iVar11;
        piVar15[6] = iVar10;
        piVar15[7] = iVar12;
        *(undefined2 *)(piVar15 + 9) = param_4;
        piVar15[8] = 0;
      }
      lVar17 = lVar17 + 0x18;
      lVar18 = lVar18 + -1;
    } while (lVar18 != 0);
  }
  ColliderMeshEmit(param_1,&local_58);
  func_0x000142cadf00(local_50);
  func_0x000142cadf00(local_58);
  return;
}

