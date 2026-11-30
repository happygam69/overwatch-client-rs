
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140653fb0(longlong param_1,longlong param_2)

{
  longlong lVar1;
  longlong lVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  ulonglong uVar8;
  float fVar9;
  
  lVar1 = *(longlong *)(param_1 + 8);
  iVar6 = *(int *)(param_1 + 0x4c);
  lVar2 = param_2 + 0xdf0;
  if (param_2 == 0) {
    lVar2 = 0;
  }
  fVar9 = (float)FUN_14054cce0(_DAT_143b796a8);
  uVar5 = (uint)(longlong)((1e+06 / (float)_DAT_143871e08) * fVar9);
  if (0x10 < uVar5) {
    uVar5 = 0x10;
  }
  iVar6 = uVar5 + iVar6;
  lVar1 = FUN_14054abf0(lVar1 + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481);
  if ((lVar2 != 0) && (*(int *)(lVar1 + 0x60) != iVar6)) {
    *(int *)(lVar2 + 0x24) = iVar6;
  }
  uVar5 = *(uint *)(lVar1 + 0x70);
  *(undefined4 *)(lVar1 + 0x70) = 0;
  *(int *)(lVar1 + 0x60) = iVar6;
  if (0 < (int)uVar5) {
    uVar8 = (ulonglong)uVar5;
    do {
      *(int *)(lVar1 + 0x60) = *(int *)(lVar1 + 0x60) + 1;
      iVar6 = *(int *)(lVar1 + 0x74) * 2;
      iVar3 = iVar6 >> 1;
      iVar7 = *(int *)(lVar1 + 0x70) + 1;
      if (iVar3 < iVar7) {
        iVar4 = iVar7;
        if ((iVar3 != 0) && (iVar4 = iVar3 + (iVar6 >> 2), iVar4 < iVar7)) {
          iVar4 = iVar7;
        }
        lVar2 = func_0x000141c23490(&PTR_PTR_143a01d18,iVar4 * 4,1);
        if (lVar2 != 0) {
LAB_140be61b5:
          iVar6 = *(int *)(lVar1 + 0x70);
          if (iVar4 < *(int *)(lVar1 + 0x70)) {
            iVar6 = iVar4;
          }
                    // WARNING: Subroutine does not return
          FUN_142efe2b0(lVar2,*(undefined8 *)(lVar1 + 0x68),(longlong)iVar6 << 2);
        }
        lVar2 = *(longlong *)(lVar1 + 0x68);
        iVar4 = *(int *)(lVar1 + 0x74) * 2 >> 1;
        if (lVar2 != 0) goto LAB_140be61b5;
      }
      else {
        *(undefined4 *)(*(longlong *)(lVar1 + 0x68) + (longlong)*(int *)(lVar1 + 0x70) * 4) =
             *(undefined4 *)(lVar1 + 0x60);
        *(int *)(lVar1 + 0x70) = *(int *)(lVar1 + 0x70) + 1;
      }
      uVar8 = uVar8 - 1;
    } while (uVar8 != 0);
  }
  iVar3 = *(int *)(lVar1 + 0x60) - *(int *)(lVar1 + 0xdc);
  iVar6 = 0;
  if (0 < iVar3) {
    iVar6 = iVar3;
  }
  *(int *)(lVar1 + 0xe0) = iVar6;
  return;
}

