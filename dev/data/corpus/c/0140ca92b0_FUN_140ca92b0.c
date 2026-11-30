
void FUN_140ca92b0(longlong param_1,ulonglong param_2,undefined8 *param_3)

{
  undefined8 *puVar1;
  int iVar2;
  longlong lVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  uint uVar7;
  ulonglong uVar8;
  longlong lVar9;
  longlong *plVar10;
  longlong lVar11;
  int iVar12;
  undefined8 *puVar13;
  longlong *plVar14;
  uint uVar15;
  uint uVar16;
  longlong lVar17;
  
  if ((*(longlong *)(param_1 + 0x1b18) != 0) &&
     (uVar8 = param_2 * 0x40000 + ~param_2, uVar8 = (uVar8 >> 0x1f ^ uVar8) * 0x15,
     uVar8 = (uVar8 >> 0xb ^ uVar8) * 0x41,
     uVar7 = *(uint *)(*(longlong *)(param_1 + 0x1b18) +
                      (ulonglong)
                      (((uint)(uVar8 >> 0x16) ^ (uint)uVar8) & *(int *)(param_1 + 0x1b30) - 1U &
                      0x7fffffff) * 4), -1 < (int)uVar7)) {
    do {
      lVar9 = (ulonglong)uVar7 * 0x10;
      if (*(ulonglong *)(lVar9 + 8 + *(longlong *)(param_1 + 0x1b20)) == param_2) {
        plVar14 = (longlong *)(*(longlong *)(param_1 + 0x1b28) + lVar9);
        if (plVar14 != (longlong *)0x0) {
          iVar2 = (int)plVar14[1];
          iVar12 = 0;
          if (iVar2 < 1) goto LAB_140ca9448;
          plVar10 = (longlong *)(*plVar14 + 8);
          goto LAB_140ca9387;
        }
        break;
      }
      uVar7 = *(uint *)(lVar9 + *(longlong *)(param_1 + 0x1b20) + 4);
    } while (-1 < (int)uVar7);
  }
  goto LAB_140ca9452;
  while( true ) {
    iVar12 = iVar12 + 1;
    plVar10 = plVar10 + 5;
    if (iVar2 <= iVar12) break;
LAB_140ca9387:
    if (((((int)plVar10[2] == *(int *)(param_3 + 3)) && (*plVar10 == param_3[1])) &&
        ((short)plVar10[1] == *(short *)(param_3 + 2))) && (plVar10[3] == param_3[4])) {
      if (-1 < iVar12) {
        lVar17 = (longlong)((iVar2 - iVar12) + -1);
        lVar3 = *plVar14 + (longlong)iVar12 * 0x28;
        lVar9 = lVar3 + 0x28;
        if (lVar3 != lVar9) {
          for (; lVar17 != 0; lVar17 = lVar17 + -1) {
            uVar4 = *(undefined4 *)(lVar9 + 0xc);
            uVar5 = *(undefined4 *)(lVar9 + 0x10);
            uVar6 = *(undefined4 *)(lVar9 + 0x14);
            *(undefined4 *)(lVar3 + 8) = *(undefined4 *)(lVar9 + 8);
            *(undefined4 *)(lVar3 + 0xc) = uVar4;
            *(undefined4 *)(lVar3 + 0x10) = uVar5;
            *(undefined4 *)(lVar3 + 0x14) = uVar6;
            *(undefined4 *)(lVar3 + 0x18) = *(undefined4 *)(lVar9 + 0x18);
            *(undefined8 *)(lVar3 + 0x20) = *(undefined8 *)(lVar9 + 0x20);
            lVar3 = lVar3 + 0x28;
            lVar9 = lVar9 + 0x28;
          }
        }
        puVar1 = (undefined8 *)(*plVar14 + (longlong)(int)plVar14[1] * 0x28);
        for (puVar13 = puVar1 + -5; puVar13 != puVar1; puVar13 = puVar13 + 5) {
          (**(code **)*puVar13)(puVar13,0);
        }
        *(int *)(plVar14 + 1) = (int)plVar14[1] + -1;
      }
      break;
    }
  }
LAB_140ca9448:
  if ((int)plVar14[1] != 0) goto LAB_140ca957b;
LAB_140ca9452:
  lVar9 = *(longlong *)(param_1 + 0x1b18);
  if (lVar9 != 0) {
    uVar8 = param_2 * 0x40000 + ~param_2;
    uVar8 = (uVar8 >> 0x1f ^ uVar8) * 0x15;
    uVar8 = (uVar8 >> 0xb ^ uVar8) * 0x41;
    uVar8 = (ulonglong)
            (((uint)(uVar8 >> 0x16) ^ (uint)uVar8) & *(int *)(param_1 + 0x1b30) - 1U & 0x7fffffff);
    uVar7 = *(uint *)(lVar9 + uVar8 * 4);
    if (-1 < (int)uVar7) {
      lVar3 = *(longlong *)(param_1 + 0x1b20);
      uVar16 = 0xffffffff;
      do {
        uVar15 = uVar7;
        lVar11 = (ulonglong)uVar15 * 0x10;
        lVar17 = lVar11 + lVar3;
        if (*(ulonglong *)(lVar11 + 8 + lVar3) == param_2) {
          if ((int)uVar16 < 0) {
            *(undefined4 *)(lVar9 + uVar8 * 4) = *(undefined4 *)(lVar17 + 4);
          }
          else {
            *(undefined4 *)(lVar3 + 4 + (longlong)(int)uVar16 * 0x10) = *(undefined4 *)(lVar17 + 4);
          }
          *(undefined4 *)(lVar11 + lVar3) = 0xffffffff;
          *(undefined4 *)(lVar17 + 4) = *(undefined4 *)(param_1 + 0x1b38);
          plVar14 = (longlong *)(*(longlong *)(param_1 + 0x1b28) + lVar11);
          puVar13 = (undefined8 *)*plVar14;
          if (puVar13 != (undefined8 *)0x0) {
            puVar1 = puVar13 + (longlong)(int)plVar14[1] * 5;
            for (; puVar13 != puVar1; puVar13 = puVar13 + 5) {
              (**(code **)*puVar13)(puVar13,0);
            }
            if (-1 < *(int *)((longlong)plVar14 + 0xc)) {
              func_0x000140578190(&PTR_PTR_143a01d18,*plVar14);
              *(uint *)((longlong)plVar14 + 0xc) = *(uint *)((longlong)plVar14 + 0xc) & 0x80000000;
              *plVar14 = 0;
            }
          }
          *(undefined4 *)(plVar14 + 1) = 0;
          *(int *)(param_1 + 0x1b3c) = *(int *)(param_1 + 0x1b3c) + 1;
          *(uint *)(param_1 + 0x1b38) = uVar15;
          break;
        }
        uVar7 = *(uint *)(lVar17 + 4);
        uVar16 = uVar15;
      } while (-1 < (int)*(uint *)(lVar17 + 4));
    }
  }
LAB_140ca957b:
  *param_3 = &PTR_FUN_142f7d750;
  return;
}

