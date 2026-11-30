
void FUN_140ca6870(longlong *param_1,int param_2,int param_3)

{
  undefined4 *puVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined8 uVar5;
  longlong lVar6;
  longlong lVar7;
  undefined8 *puVar8;
  undefined8 *puVar9;
  longlong lVar10;
  ulonglong uVar11;
  
  uVar11 = (ulonglong)(((int)param_1[1] - param_2) - param_3);
  lVar7 = (longlong)param_2 * 0x40 + *param_1;
  lVar6 = ((longlong)param_2 + (longlong)param_3) * 0x40 + *param_1;
  if (lVar7 != lVar6) {
    if (3 < uVar11) {
      lVar10 = (uVar11 - 4 >> 2) + 1;
      uVar11 = uVar11 + lVar10 * -4;
      do {
        *(undefined4 *)(lVar7 + 8) = *(undefined4 *)(lVar6 + 8);
        *(undefined8 *)(lVar7 + 0x10) = *(undefined8 *)(lVar6 + 0x10);
        *(undefined4 *)(lVar7 + 0x18) = *(undefined4 *)(lVar6 + 0x18);
        *(undefined4 *)(lVar7 + 0x1c) = *(undefined4 *)(lVar6 + 0x1c);
        *(undefined4 *)(lVar7 + 0x20) = *(undefined4 *)(lVar6 + 0x20);
        *(undefined4 *)(lVar7 + 0x28) = *(undefined4 *)(lVar6 + 0x28);
        *(undefined4 *)(lVar7 + 0x2c) = *(undefined4 *)(lVar6 + 0x2c);
        uVar5 = *(undefined8 *)(lVar6 + 0x38);
        *(undefined8 *)(lVar7 + 0x30) = *(undefined8 *)(lVar6 + 0x30);
        *(undefined8 *)(lVar7 + 0x38) = uVar5;
        *(undefined4 *)(lVar7 + 0x48) = *(undefined4 *)(lVar6 + 0x48);
        *(undefined8 *)(lVar7 + 0x50) = *(undefined8 *)(lVar6 + 0x50);
        *(undefined4 *)(lVar7 + 0x58) = *(undefined4 *)(lVar6 + 0x58);
        *(undefined4 *)(lVar7 + 0x5c) = *(undefined4 *)(lVar6 + 0x5c);
        *(undefined4 *)(lVar7 + 0x60) = *(undefined4 *)(lVar6 + 0x60);
        *(undefined4 *)(lVar7 + 0x68) = *(undefined4 *)(lVar6 + 0x68);
        *(undefined4 *)(lVar7 + 0x6c) = *(undefined4 *)(lVar6 + 0x6c);
        uVar5 = *(undefined8 *)(lVar6 + 0x78);
        *(undefined8 *)(lVar7 + 0x70) = *(undefined8 *)(lVar6 + 0x70);
        *(undefined8 *)(lVar7 + 0x78) = uVar5;
        *(undefined4 *)(lVar7 + 0x88) = *(undefined4 *)(lVar6 + 0x88);
        *(undefined8 *)(lVar7 + 0x90) = *(undefined8 *)(lVar6 + 0x90);
        *(undefined4 *)(lVar7 + 0x98) = *(undefined4 *)(lVar6 + 0x98);
        *(undefined4 *)(lVar7 + 0x9c) = *(undefined4 *)(lVar6 + 0x9c);
        *(undefined4 *)(lVar7 + 0xa0) = *(undefined4 *)(lVar6 + 0xa0);
        *(undefined4 *)(lVar7 + 0xa8) = *(undefined4 *)(lVar6 + 0xa8);
        *(undefined4 *)(lVar7 + 0xac) = *(undefined4 *)(lVar6 + 0xac);
        uVar5 = *(undefined8 *)(lVar6 + 0xb8);
        *(undefined8 *)(lVar7 + 0xb0) = *(undefined8 *)(lVar6 + 0xb0);
        *(undefined8 *)(lVar7 + 0xb8) = uVar5;
        *(undefined4 *)(lVar7 + 200) = *(undefined4 *)(lVar6 + 200);
        *(undefined8 *)(lVar7 + 0xd0) = *(undefined8 *)(lVar6 + 0xd0);
        *(undefined4 *)(lVar7 + 0xd8) = *(undefined4 *)(lVar6 + 0xd8);
        *(undefined4 *)(lVar7 + 0xdc) = *(undefined4 *)(lVar6 + 0xdc);
        *(undefined4 *)(lVar7 + 0xe0) = *(undefined4 *)(lVar6 + 0xe0);
        *(undefined4 *)(lVar7 + 0xe8) = *(undefined4 *)(lVar6 + 0xe8);
        *(undefined4 *)(lVar7 + 0xec) = *(undefined4 *)(lVar6 + 0xec);
        puVar1 = (undefined4 *)(lVar6 + 0xf0);
        uVar2 = *(undefined4 *)(lVar6 + 0xf4);
        uVar3 = *(undefined4 *)(lVar6 + 0xf8);
        uVar4 = *(undefined4 *)(lVar6 + 0xfc);
        lVar6 = lVar6 + 0x100;
        *(undefined4 *)(lVar7 + 0xf0) = *puVar1;
        *(undefined4 *)(lVar7 + 0xf4) = uVar2;
        *(undefined4 *)(lVar7 + 0xf8) = uVar3;
        *(undefined4 *)(lVar7 + 0xfc) = uVar4;
        lVar7 = lVar7 + 0x100;
        lVar10 = lVar10 + -1;
      } while (lVar10 != 0);
    }
    if (uVar11 != 0) {
      puVar9 = (undefined8 *)(lVar6 + 0x10);
      puVar8 = (undefined8 *)(lVar7 + 0x10);
      do {
        *(undefined4 *)(puVar8 + -1) = *(undefined4 *)(puVar9 + -1);
        *puVar8 = *puVar9;
        *(undefined4 *)(puVar8 + 1) = *(undefined4 *)(puVar9 + 1);
        *(undefined4 *)((longlong)puVar8 + 0xc) = *(undefined4 *)((longlong)puVar9 + 0xc);
        *(undefined4 *)(puVar8 + 2) = *(undefined4 *)(puVar9 + 2);
        *(undefined4 *)(puVar8 + 3) = *(undefined4 *)(puVar9 + 3);
        *(undefined4 *)((longlong)puVar8 + 0x1c) = *(undefined4 *)((longlong)puVar9 + 0x1c);
        uVar2 = *(undefined4 *)((longlong)puVar9 + 0x24);
        uVar3 = *(undefined4 *)(puVar9 + 5);
        uVar4 = *(undefined4 *)((longlong)puVar9 + 0x2c);
        *(undefined4 *)(puVar8 + 4) = *(undefined4 *)(puVar9 + 4);
        *(undefined4 *)((longlong)puVar8 + 0x24) = uVar2;
        *(undefined4 *)(puVar8 + 5) = uVar3;
        *(undefined4 *)((longlong)puVar8 + 0x2c) = uVar4;
        uVar11 = uVar11 - 1;
        puVar9 = puVar9 + 8;
        puVar8 = puVar8 + 8;
      } while (uVar11 != 0);
    }
  }
  lVar7 = param_1[1];
  lVar6 = *param_1;
  for (puVar9 = (undefined8 *)(((longlong)(int)lVar7 - (longlong)param_3) * 0x40 + *param_1);
      puVar9 != (undefined8 *)((longlong)(int)lVar7 * 0x40 + lVar6); puVar9 = puVar9 + 8) {
    (**(code **)*puVar9)(puVar9,0);
  }
  *(int *)(param_1 + 1) = (int)param_1[1] - param_3;
  return;
}

