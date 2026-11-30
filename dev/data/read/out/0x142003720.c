// FUN_142003720 undefined FUN_142003720(void)
// size 12
// callers: []
// callees: []


undefined8 FUN_142003720(longlong param_1,longlong *param_2)

{
  undefined4 *puVar1;
  byte bVar2;
  undefined4 *puVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined4 uVar9;
  undefined4 uVar10;
  char cVar11;
  longlong lVar12;
  ulonglong uVar13;
  undefined4 uVar14;
  undefined4 uVar15;
  undefined4 uVar16;
  undefined4 uVar17;
  
  lVar12 = (**(code **)(*param_2 + 0x10))(param_2,1);
  if ((lVar12 != 0) && (puVar3 = *(undefined4 **)(lVar12 + 0x10), puVar3 != (undefined4 *)0x0)) {
    uVar14 = *(undefined4 *)(param_1 + 0x150);
    uVar15 = *(undefined4 *)(param_1 + 0x154);
    uVar16 = *(undefined4 *)(param_1 + 0x158);
    uVar17 = *(undefined4 *)(param_1 + 0x15c);
    puVar1 = puVar3 + 4;
    uVar4 = puVar3[9];
    uVar5 = puVar3[10];
    uVar6 = puVar3[0xb];
    uVar7 = *puVar3;
    uVar8 = puVar3[1];
    uVar9 = puVar3[2];
    uVar10 = puVar3[3];
    if (puVar1 != (undefined4 *)0x0) {
      uVar14 = *puVar1;
      uVar15 = puVar3[5];
      uVar16 = puVar3[6];
      uVar17 = puVar3[7];
    }
    *(undefined4 *)(param_1 + 0x140) = puVar3[8];
    *(undefined4 *)(param_1 + 0x144) = uVar4;
    *(undefined4 *)(param_1 + 0x148) = uVar5;
    *(undefined4 *)(param_1 + 0x14c) = uVar6;
    *(undefined4 *)(param_1 + 0x150) = uVar14;
    *(undefined4 *)(param_1 + 0x154) = uVar15;
    *(undefined4 *)(param_1 + 0x158) = uVar16;
    *(undefined4 *)(param_1 + 0x15c) = uVar17;
    *(undefined4 *)(param_1 + 0x160) = uVar7;
    *(undefined4 *)(param_1 + 0x164) = uVar8;
    *(undefined4 *)(param_1 + 0x168) = uVar9;
    *(undefined4 *)(param_1 + 0x16c) = uVar10;
    FUN_142000620(param_1,puVar3 + 8,puVar3,puVar1,0);
    if (*(char *)(puVar3 + 0xc) != '\0') {
      *(int *)(param_1 + 0x1e0) = *(int *)(param_1 + 0x1e0) + 1;
      *(ushort *)(param_1 + 0x248) = *(ushort *)(param_1 + 0x248) | 0x800;
      func_0x000141e7a4c0(*(undefined8 *)(param_1 + 600),param_1);
    }
  }
  cVar11 = (**(code **)(*param_2 + 0x48))(param_2);
  if ((cVar11 == '\0') || (bVar2 = *(byte *)(param_1 + 0x24a), (bVar2 & 1) != 0))
  goto LAB_142003829;
  *(byte *)(param_1 + 0x24a) = bVar2 | 1;
  if ((bVar2 & 0xc) == 0) {
    if ((bVar2 & 0x20) == 0) goto LAB_1420038ae;
LAB_1420037ee:
    FUN_142006210(param_1);
  }
  else {
    if ((bVar2 & 0xc) != 4) goto LAB_1420037ee;
LAB_1420038ae:
    FUN_142004ee0(param_1);
  }
  if ((*(ulonglong *)(param_1 + 0x230) & 0x80000000000000) != 0) {
    for (lVar12 = *(longlong *)(param_1 + 0x2a8); lVar12 != 0;
        lVar12 = *(longlong *)(lVar12 + 0x2a0)) {
      FUN_1420063d0(lVar12);
    }
  }
LAB_142003829:
  cVar11 = (**(code **)(*param_2 + 0x60))(param_2);
  if (cVar11 != '\0') {
    FUN_1405cc1d0(param_1,0x2000000000000000);
  }
  uVar13 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar13 = (uVar13 >> 0x22 | uVar13 * 0x40000000) ^ 0xe1379e3cb308170d;
  lVar12 = (**(code **)(*param_2 + 0xa0))(param_2,uVar13 >> 0x2b | uVar13 << 0x15);
  *(longlong *)(param_1 + 0x250) = lVar12;
  if (lVar12 == 0) {
    *(undefined **)(param_1 + 600) = &DAT_143aa0168;
    return 0x143aa0101;
  }
  *(longlong *)(param_1 + 600) = lVar12 + 0x548;
  return CONCAT71((int7)((ulonglong)(lVar12 + 0x548) >> 8),1);
}

