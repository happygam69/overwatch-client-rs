
// Erases a range of 0x38-byte state-modifier records from the mover body's inline vector at +0x870
// and shifts the tail down.

void RemoveStateModifierRange(longlong *param_1,int param_2,int param_3)

{
  undefined4 *puVar1;
  longlong lVar2;
  longlong lVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  longlong lVar6;
  ulonglong uVar7;
  
  uVar7 = (ulonglong)(((int)param_1[1] - param_2) - param_3);
  lVar2 = ((longlong)param_2 + (longlong)param_3) * 0x38 + *param_1;
  lVar3 = (longlong)param_2 * 0x38 + *param_1;
  if (lVar3 != lVar2) {
    if (3 < uVar7) {
      lVar6 = (uVar7 - 4 >> 2) + 1;
      uVar7 = uVar7 + lVar6 * -4;
      do {
        *(undefined4 *)(lVar3 + 8) = *(undefined4 *)(lVar2 + 8);
        *(undefined8 *)(lVar3 + 0x10) = *(undefined8 *)(lVar2 + 0x10);
        *(undefined4 *)(lVar3 + 0x18) = *(undefined4 *)(lVar2 + 0x18);
        *(undefined4 *)(lVar3 + 0x1c) = *(undefined4 *)(lVar2 + 0x1c);
        *(undefined4 *)(lVar3 + 0x20) = *(undefined4 *)(lVar2 + 0x20);
        *(undefined4 *)(lVar3 + 0x28) = *(undefined4 *)(lVar2 + 0x28);
        *(undefined4 *)(lVar3 + 0x2c) = *(undefined4 *)(lVar2 + 0x2c);
        *(undefined4 *)(lVar3 + 0x30) = *(undefined4 *)(lVar2 + 0x30);
        *(undefined4 *)(lVar3 + 0x34) = *(undefined4 *)(lVar2 + 0x34);
        *(undefined4 *)(lVar3 + 0x40) = *(undefined4 *)(lVar2 + 0x40);
        *(undefined8 *)(lVar3 + 0x48) = *(undefined8 *)(lVar2 + 0x48);
        *(undefined4 *)(lVar3 + 0x50) = *(undefined4 *)(lVar2 + 0x50);
        *(undefined4 *)(lVar3 + 0x54) = *(undefined4 *)(lVar2 + 0x54);
        *(undefined4 *)(lVar3 + 0x58) = *(undefined4 *)(lVar2 + 0x58);
        *(undefined4 *)(lVar3 + 0x60) = *(undefined4 *)(lVar2 + 0x60);
        *(undefined4 *)(lVar3 + 100) = *(undefined4 *)(lVar2 + 100);
        *(undefined4 *)(lVar3 + 0x68) = *(undefined4 *)(lVar2 + 0x68);
        *(undefined4 *)(lVar3 + 0x6c) = *(undefined4 *)(lVar2 + 0x6c);
        *(undefined4 *)(lVar3 + 0x78) = *(undefined4 *)(lVar2 + 0x78);
        *(undefined8 *)(lVar3 + 0x80) = *(undefined8 *)(lVar2 + 0x80);
        *(undefined4 *)(lVar3 + 0x88) = *(undefined4 *)(lVar2 + 0x88);
        *(undefined4 *)(lVar3 + 0x8c) = *(undefined4 *)(lVar2 + 0x8c);
        *(undefined4 *)(lVar3 + 0x90) = *(undefined4 *)(lVar2 + 0x90);
        *(undefined4 *)(lVar3 + 0x98) = *(undefined4 *)(lVar2 + 0x98);
        *(undefined4 *)(lVar3 + 0x9c) = *(undefined4 *)(lVar2 + 0x9c);
        *(undefined4 *)(lVar3 + 0xa0) = *(undefined4 *)(lVar2 + 0xa0);
        *(undefined4 *)(lVar3 + 0xa4) = *(undefined4 *)(lVar2 + 0xa4);
        *(undefined4 *)(lVar3 + 0xb0) = *(undefined4 *)(lVar2 + 0xb0);
        *(undefined8 *)(lVar3 + 0xb8) = *(undefined8 *)(lVar2 + 0xb8);
        *(undefined4 *)(lVar3 + 0xc0) = *(undefined4 *)(lVar2 + 0xc0);
        *(undefined4 *)(lVar3 + 0xc4) = *(undefined4 *)(lVar2 + 0xc4);
        *(undefined4 *)(lVar3 + 200) = *(undefined4 *)(lVar2 + 200);
        *(undefined4 *)(lVar3 + 0xd0) = *(undefined4 *)(lVar2 + 0xd0);
        *(undefined4 *)(lVar3 + 0xd4) = *(undefined4 *)(lVar2 + 0xd4);
        *(undefined4 *)(lVar3 + 0xd8) = *(undefined4 *)(lVar2 + 0xd8);
        puVar1 = (undefined4 *)(lVar2 + 0xdc);
        lVar2 = lVar2 + 0xe0;
        *(undefined4 *)(lVar3 + 0xdc) = *puVar1;
        lVar3 = lVar3 + 0xe0;
        lVar6 = lVar6 + -1;
      } while (lVar6 != 0);
    }
    if (uVar7 != 0) {
      puVar5 = (undefined8 *)(lVar2 + 0x10);
      puVar4 = (undefined8 *)(lVar3 + 0x10);
      do {
        *(undefined4 *)(puVar4 + -1) = *(undefined4 *)(puVar5 + -1);
        *puVar4 = *puVar5;
        *(undefined4 *)(puVar4 + 1) = *(undefined4 *)(puVar5 + 1);
        *(undefined4 *)((longlong)puVar4 + 0xc) = *(undefined4 *)((longlong)puVar5 + 0xc);
        *(undefined4 *)(puVar4 + 2) = *(undefined4 *)(puVar5 + 2);
        *(undefined4 *)(puVar4 + 3) = *(undefined4 *)(puVar5 + 3);
        *(undefined4 *)((longlong)puVar4 + 0x1c) = *(undefined4 *)((longlong)puVar5 + 0x1c);
        *(undefined4 *)(puVar4 + 4) = *(undefined4 *)(puVar5 + 4);
        *(undefined4 *)((longlong)puVar4 + 0x24) = *(undefined4 *)((longlong)puVar5 + 0x24);
        uVar7 = uVar7 - 1;
        puVar5 = puVar5 + 7;
        puVar4 = puVar4 + 7;
      } while (uVar7 != 0);
    }
  }
  lVar3 = param_1[1];
  lVar2 = *param_1;
  for (puVar5 = (undefined8 *)(((longlong)(int)lVar3 - (longlong)param_3) * 0x38 + *param_1);
      puVar5 != (undefined8 *)((longlong)(int)lVar3 * 0x38 + lVar2); puVar5 = puVar5 + 7) {
    (**(code **)*puVar5)(puVar5,0);
  }
  *(int *)(param_1 + 1) = (int)param_1[1] - param_3;
  return;
}

