
undefined8 * FUN_140ca8c40(longlong *param_1,undefined8 *param_2,int param_3)

{
  longlong lVar1;
  undefined8 *puVar2;
  undefined8 *puVar3;
  ulonglong uVar4;
  longlong lVar5;
  longlong lVar6;
  
  lVar1 = *param_1;
  lVar6 = (longlong)param_3 * 0x30;
  *param_2 = &PTR_FUN_143110100;
  *(undefined4 *)(param_2 + 1) = *(undefined4 *)(lVar6 + 8 + lVar1);
  param_2[2] = *(undefined8 *)(lVar6 + 0x10 + lVar1);
  *(undefined4 *)(param_2 + 3) = *(undefined4 *)(lVar6 + 0x18 + lVar1);
  *(undefined4 *)((longlong)param_2 + 0x1c) = *(undefined4 *)(lVar6 + 0x1c + lVar1);
  *(undefined4 *)(param_2 + 4) = *(undefined4 *)(lVar6 + 0x20 + lVar1);
  *param_2 = &PTR_FUN_143110110;
  param_2[5] = *(undefined8 *)(lVar6 + 0x28 + lVar1);
  lVar6 = *param_1 + lVar6;
  uVar4 = (ulonglong)(((int)param_1[1] - param_3) + -1);
  lVar1 = lVar6 + 0x30;
  if (lVar6 != lVar1) {
    if (3 < uVar4) {
      lVar5 = (uVar4 - 4 >> 2) + 1;
      uVar4 = uVar4 + lVar5 * -4;
      do {
        *(undefined4 *)(lVar6 + 8) = *(undefined4 *)(lVar1 + 8);
        *(undefined8 *)(lVar6 + 0x10) = *(undefined8 *)(lVar1 + 0x10);
        *(undefined4 *)(lVar6 + 0x18) = *(undefined4 *)(lVar1 + 0x18);
        *(undefined4 *)(lVar6 + 0x1c) = *(undefined4 *)(lVar1 + 0x1c);
        *(undefined4 *)(lVar6 + 0x20) = *(undefined4 *)(lVar1 + 0x20);
        *(undefined8 *)(lVar6 + 0x28) = *(undefined8 *)(lVar1 + 0x28);
        *(undefined4 *)(lVar6 + 0x38) = *(undefined4 *)(lVar1 + 0x38);
        *(undefined8 *)(lVar6 + 0x40) = *(undefined8 *)(lVar1 + 0x40);
        *(undefined4 *)(lVar6 + 0x48) = *(undefined4 *)(lVar1 + 0x48);
        *(undefined4 *)(lVar6 + 0x4c) = *(undefined4 *)(lVar1 + 0x4c);
        *(undefined4 *)(lVar6 + 0x50) = *(undefined4 *)(lVar1 + 0x50);
        *(undefined8 *)(lVar6 + 0x58) = *(undefined8 *)(lVar1 + 0x58);
        *(undefined4 *)(lVar6 + 0x68) = *(undefined4 *)(lVar1 + 0x68);
        *(undefined8 *)(lVar6 + 0x70) = *(undefined8 *)(lVar1 + 0x70);
        *(undefined4 *)(lVar6 + 0x78) = *(undefined4 *)(lVar1 + 0x78);
        *(undefined4 *)(lVar6 + 0x7c) = *(undefined4 *)(lVar1 + 0x7c);
        *(undefined4 *)(lVar6 + 0x80) = *(undefined4 *)(lVar1 + 0x80);
        *(undefined8 *)(lVar6 + 0x88) = *(undefined8 *)(lVar1 + 0x88);
        *(undefined4 *)(lVar6 + 0x98) = *(undefined4 *)(lVar1 + 0x98);
        *(undefined8 *)(lVar6 + 0xa0) = *(undefined8 *)(lVar1 + 0xa0);
        *(undefined4 *)(lVar6 + 0xa8) = *(undefined4 *)(lVar1 + 0xa8);
        *(undefined4 *)(lVar6 + 0xac) = *(undefined4 *)(lVar1 + 0xac);
        *(undefined4 *)(lVar6 + 0xb0) = *(undefined4 *)(lVar1 + 0xb0);
        puVar2 = (undefined8 *)(lVar1 + 0xb8);
        lVar1 = lVar1 + 0xc0;
        *(undefined8 *)(lVar6 + 0xb8) = *puVar2;
        lVar6 = lVar6 + 0xc0;
        lVar5 = lVar5 + -1;
      } while (lVar5 != 0);
    }
    if (uVar4 != 0) {
      puVar2 = (undefined8 *)(lVar1 + 0x10);
      puVar3 = (undefined8 *)(lVar6 + 0x10);
      do {
        *(undefined4 *)(puVar3 + -1) = *(undefined4 *)(puVar2 + -1);
        *puVar3 = *puVar2;
        *(undefined4 *)(puVar3 + 1) = *(undefined4 *)(puVar2 + 1);
        *(undefined4 *)((longlong)puVar3 + 0xc) = *(undefined4 *)((longlong)puVar2 + 0xc);
        *(undefined4 *)(puVar3 + 2) = *(undefined4 *)(puVar2 + 2);
        puVar3[3] = puVar2[3];
        uVar4 = uVar4 - 1;
        puVar2 = puVar2 + 6;
        puVar3 = puVar3 + 6;
      } while (uVar4 != 0);
    }
  }
  puVar3 = (undefined8 *)((longlong)(int)param_1[1] * 0x30 + *param_1);
  for (puVar2 = puVar3 + -6; puVar2 != puVar3; puVar2 = puVar2 + 6) {
    (**(code **)*puVar2)(puVar2,0);
  }
  *(int *)(param_1 + 1) = (int)param_1[1] + -1;
  return param_2;
}

