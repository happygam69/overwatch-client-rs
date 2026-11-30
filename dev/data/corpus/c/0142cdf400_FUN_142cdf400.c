
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cdf400(longlong param_1,longlong *param_2,float *param_3)

{
  float *pfVar1;
  int iVar2;
  undefined8 uVar3;
  float fVar4;
  char cVar5;
  longlong lVar6;
  longlong lVar7;
  longlong lVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  undefined1 auStack_d8 [32];
  float fStack_b8;
  float fStack_b4;
  float fStack_b0;
  float fStack_ac;
  float fStack_a8;
  float fStack_a4;
  float fStack_a0;
  float fStack_9c;
  ulonglong local_98;
  
  local_98 = _DAT_143ac5f40 ^ (ulonglong)auStack_d8;
  if (*(char *)(param_1 + 0x88) != '\0') {
    iVar2 = *(int *)(param_1 + 0x24);
    lVar6 = (longlong)iVar2;
    if (iVar2 != 0) {
      if (*(char *)(param_1 + 0x89) == '\0') {
        if (0 < iVar2) {
          lVar8 = 0;
          do {
            lVar7 = *(longlong *)(param_1 + 0x18);
            uVar3 = *(undefined8 *)(lVar8 + 0x34 + lVar7);
            cVar5 = func_0x000142cb4920(uVar3);
            if (cVar5 != '\x02') {
              fVar14 = param_3[4];
              fVar13 = param_3[5];
              fVar15 = param_3[6];
              fVar4 = param_3[7];
              lVar7 = (longlong)((int)*(short *)(lVar8 + 0x30 + lVar7) * (int)param_2[3]);
              pfVar1 = (float *)(lVar7 + *param_2);
              fVar17 = *pfVar1 * param_3[8];
              fVar18 = pfVar1[1] * param_3[9];
              fVar19 = pfVar1[2] * param_3[10];
              fVar20 = pfVar1[3] * param_3[0xb];
              pfVar1 = (float *)(lVar7 + param_2[1]);
              fVar16 = *pfVar1;
              fVar9 = pfVar1[1];
              fVar10 = pfVar1[2];
              fVar11 = pfVar1[3];
              fStack_a8 = fVar4 * fVar16 + fVar11 * fVar14 + -fVar15 * fVar9 + fVar13 * fVar10;
              fStack_a4 = fVar15 * fVar16 + fVar11 * fVar13 + fVar4 * fVar9 + -fVar14 * fVar10;
              fStack_a0 = -fVar13 * fVar16 + fVar11 * fVar15 + fVar14 * fVar9 + fVar4 * fVar10;
              fVar16 = -fVar14 * fVar16 + fVar11 * fVar4 + -fVar13 * fVar9 + -fVar15 * fVar10;
              fStack_9c = 1.0 / SQRT(fVar16 * fVar16 + fStack_a0 * fStack_a0 +
                                     fStack_a4 * fStack_a4 + fStack_a8 * fStack_a8);
              fStack_a8 = fStack_9c * fStack_a8;
              fStack_a4 = fStack_9c * fStack_a4;
              fStack_a0 = fStack_9c * fStack_a0;
              fStack_9c = fStack_9c * fVar16;
              fVar16 = fVar4 * fVar17 + (fVar19 * fVar13 - fVar18 * fVar15);
              fVar9 = fVar4 * fVar18 + (fVar17 * fVar15 - fVar19 * fVar14);
              fVar10 = fVar4 * fVar19 + (fVar18 * fVar14 - fVar17 * fVar13);
              fVar11 = fVar4 * fVar20 + (fVar20 * fVar4 - fVar20 * fVar4);
              fVar12 = fVar9 * fVar14 - fVar16 * fVar13;
              fVar13 = fVar10 * fVar13 - fVar9 * fVar15;
              fVar14 = fVar16 * fVar15 - fVar10 * fVar14;
              fVar15 = fVar11 * fVar4 - fVar11 * fVar4;
              fStack_b8 = fVar13 + fVar13 + fVar17 + *param_3;
              fStack_b4 = fVar14 + fVar14 + fVar18 + param_3[1];
              fStack_b0 = fVar12 + fVar12 + fVar19 + param_3[2];
              fStack_ac = fVar15 + fVar15 + fVar20 + param_3[3];
              func_0x000142cb53e0(uVar3,&fStack_b8);
            }
            lVar8 = lVar8 + 0x40;
            lVar6 = lVar6 + -1;
          } while (lVar6 != 0);
        }
      }
      else {
        uVar3 = *(undefined8 *)(param_3 + 2);
        *(undefined8 *)(param_1 + 0x90) = *(undefined8 *)param_3;
        *(undefined8 *)(param_1 + 0x98) = uVar3;
        uVar3 = *(undefined8 *)(param_3 + 6);
        *(undefined8 *)(param_1 + 0xa0) = *(undefined8 *)(param_3 + 4);
        *(undefined8 *)(param_1 + 0xa8) = uVar3;
        uVar3 = *(undefined8 *)(param_3 + 10);
        *(undefined8 *)(param_1 + 0xb0) = *(undefined8 *)(param_3 + 8);
        *(undefined8 *)(param_1 + 0xb8) = uVar3;
        uVar3 = *(undefined8 *)(param_3 + 2);
        *(undefined8 *)(param_1 + 0xc0) = *(undefined8 *)param_3;
        *(undefined8 *)(param_1 + 200) = uVar3;
        uVar3 = *(undefined8 *)(param_3 + 6);
        *(undefined8 *)(param_1 + 0xd0) = *(undefined8 *)(param_3 + 4);
        *(undefined8 *)(param_1 + 0xd8) = uVar3;
        uVar3 = *(undefined8 *)(param_3 + 10);
        *(undefined8 *)(param_1 + 0xe0) = *(undefined8 *)(param_3 + 8);
        *(undefined8 *)(param_1 + 0xe8) = uVar3;
        uVar3 = *(undefined8 *)(param_3 + 2);
        *(undefined8 *)(param_1 + 0xf0) = *(undefined8 *)param_3;
        *(undefined8 *)(param_1 + 0xf8) = uVar3;
        uVar3 = *(undefined8 *)(param_3 + 6);
        *(undefined8 *)(param_1 + 0x100) = *(undefined8 *)(param_3 + 4);
        *(undefined8 *)(param_1 + 0x108) = uVar3;
        fVar14 = param_3[9];
        fVar13 = param_3[10];
        fVar15 = param_3[0xb];
        *(float *)(param_1 + 0x110) = param_3[8];
        *(float *)(param_1 + 0x114) = fVar14;
        *(float *)(param_1 + 0x118) = fVar13;
        *(float *)(param_1 + 0x11c) = fVar15;
        if (0 < iVar2) {
          lVar8 = 0;
          do {
            lVar7 = *(longlong *)(param_1 + 0x18);
            uVar3 = *(undefined8 *)(lVar8 + 0x34 + lVar7);
            cVar5 = func_0x000142cb4920(uVar3);
            if (cVar5 != '\x02') {
              lVar7 = (longlong)((int)*(short *)(lVar8 + 0x30 + lVar7) * (int)param_2[3]);
              pfVar1 = (float *)(lVar7 + *param_2);
              fStack_b8 = *pfVar1;
              fStack_b4 = pfVar1[1];
              fStack_b0 = pfVar1[2];
              fStack_ac = pfVar1[3];
              pfVar1 = (float *)(lVar7 + param_2[1]);
              fStack_a8 = *pfVar1;
              fStack_a4 = pfVar1[1];
              fStack_a0 = pfVar1[2];
              fStack_9c = pfVar1[3];
              func_0x000142cb53e0(uVar3,&fStack_b8);
            }
            lVar8 = lVar8 + 0x40;
            lVar6 = lVar6 + -1;
          } while (lVar6 != 0);
        }
      }
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_98 ^ (ulonglong)auStack_d8);
}

