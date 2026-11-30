
void FUN_141fea840(longlong param_1,longlong *param_2,longlong *param_3)

{
  undefined4 *puVar1;
  ulonglong uVar2;
  undefined8 *puVar3;
  longlong lVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined8 uVar8;
  char cVar9;
  longlong lVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  ulonglong uVar14;
  longlong lVar15;
  undefined4 *puVar16;
  int iVar17;
  int iVar18;
  longlong lVar19;
  ulonglong uVar20;
  int iVar21;
  int local_res20;
  longlong lStack_58;
  
  *(undefined4 *)(param_3 + 1) = 0;
  local_res20 = 0;
  if (0 < (int)param_2[1]) {
    lStack_58 = 0;
    do {
      uVar20 = 0;
      uVar2 = *(ulonglong *)(lStack_58 + *param_2);
      if ((uVar2 != 0) && (*(int *)(param_1 + 0x174) != 0)) {
        uVar14 = uVar2 * 0x200000 + ~uVar2;
        uVar14 = (uVar14 >> 0x18 ^ uVar14) * 0x109;
        uVar14 = (uVar14 >> 0xe ^ uVar14) * 0x15;
        uVar11 = 0;
        if (*(int *)(param_1 + 0x170) != 0) {
          uVar11 = ((uint)(uVar14 >> 0x1c) ^ (uint)uVar14) * -0x7fffffff &
                   *(int *)(param_1 + 0x170) - 1U;
        }
        for (puVar3 = *(undefined8 **)(*(longlong *)(param_1 + 0x178) + (longlong)(int)uVar11 * 8);
            uVar14 = uVar20, puVar3 != (undefined8 *)0x0; puVar3 = (undefined8 *)*puVar3) {
          if (puVar3[3] == uVar2) {
            uVar14 = puVar3[1];
            break;
          }
        }
        if (uVar14 != 0) {
          puVar16 = (undefined4 *)(uVar14 + 0x28);
          iVar21 = (int)param_3[1];
          if (*(short *)(uVar14 + 0x24) != 0) {
            do {
              cVar9 = func_0x000141fcbf40(*(undefined8 *)(puVar16 + 4));
              if (cVar9 != '\0') {
                iVar18 = *(int *)((longlong)param_3 + 0xc) * 2;
                iVar12 = iVar18 >> 1;
                iVar17 = (int)param_3[1] + 1;
                if (iVar12 < iVar17) {
                  iVar13 = iVar17;
                  if ((iVar12 != 0) && (iVar13 = iVar12 + (iVar18 >> 2), iVar13 < iVar17)) {
                    iVar13 = iVar17;
                  }
                  lVar10 = func_0x000141c23490(&PTR_PTR_143a01d18,iVar13 << 5,1);
                  if (lVar10 != 0) {
LAB_141fea9d3:
                    iVar21 = (int)param_3[1];
                    if (iVar13 < (int)param_3[1]) {
                      iVar21 = iVar13;
                    }
                    // WARNING: Subroutine does not return
                    FUN_142efe2b0(lVar10,*param_3,(longlong)iVar21 << 5);
                  }
                  lVar10 = *param_3;
                  iVar13 = *(int *)((longlong)param_3 + 0xc) * 2 >> 1;
                  if (lVar10 != 0) goto LAB_141fea9d3;
                }
                else {
                  uVar5 = puVar16[1];
                  uVar6 = puVar16[2];
                  uVar7 = puVar16[3];
                  lVar10 = *param_3;
                  lVar19 = (longlong)(int)param_3[1] * 0x20;
                  puVar1 = (undefined4 *)(lVar19 + lVar10);
                  *puVar1 = *puVar16;
                  puVar1[1] = uVar5;
                  puVar1[2] = uVar6;
                  puVar1[3] = uVar7;
                  uVar8 = *(undefined8 *)(puVar16 + 6);
                  puVar3 = (undefined8 *)(lVar19 + 0x10 + lVar10);
                  *puVar3 = *(undefined8 *)(puVar16 + 4);
                  puVar3[1] = uVar8;
                  *(int *)(param_3 + 1) = (int)param_3[1] + 1;
                }
              }
              uVar11 = (int)uVar20 + 1;
              uVar20 = (ulonglong)uVar11;
              puVar16 = puVar16 + 8;
            } while ((int)uVar11 < (int)(uint)*(ushort *)(uVar14 + 0x24));
          }
          lVar19 = 0;
          lVar10 = (longlong)iVar21;
          if (0 < iVar21) {
            do {
              if (iVar21 < (int)param_3[1]) {
                lVar15 = (longlong)iVar21 << 5;
                iVar18 = iVar21;
                do {
                  lVar4 = *param_3;
                  if (*(longlong *)(lVar4 + lVar19 + 8) == *(longlong *)(lVar4 + lVar15)) {
                    *(undefined4 *)(lVar4 + lVar19 + 0x1c) = *(undefined4 *)(lVar4 + lVar15 + 0x1c);
                    *(undefined8 *)(*param_3 + 8 + lVar19) = *(undefined8 *)(*param_3 + 8 + lVar15);
                    *(undefined4 *)(*param_3 + 0x18 + lVar19) =
                         *(undefined4 *)(*param_3 + 0x18 + lVar15);
                    *(undefined8 *)(*param_3 + 0x10 + lVar19) =
                         *(undefined8 *)(*param_3 + 0x10 + lVar15);
                  }
                  iVar18 = iVar18 + 1;
                  lVar15 = lVar15 + 0x20;
                } while (iVar18 < (int)param_3[1]);
              }
              lVar19 = lVar19 + 0x20;
              lVar10 = lVar10 + -1;
            } while (lVar10 != 0);
          }
        }
      }
      local_res20 = local_res20 + 1;
      lStack_58 = lStack_58 + 8;
    } while (local_res20 < (int)param_2[1]);
  }
  return;
}

