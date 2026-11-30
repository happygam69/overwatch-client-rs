
undefined8 FUN_1406536e0(longlong param_1,longlong param_2,longlong *param_3)

{
  ulonglong uVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  uint uVar4;
  longlong lVar5;
  undefined4 *puVar6;
  uint uVar7;
  
  uVar3 = FUN_140cab000(param_3);
  *(undefined4 *)(param_2 + 0x28) = uVar3;
  uVar2 = FUN_1406232f0(param_3,4);
  *(undefined1 *)(param_2 + 0x30) = uVar2;
  lVar5 = FUN_14056beb0(*(longlong *)(param_1 + -8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481);
  uVar4 = *(uint *)((longlong)param_3 + 0x1c);
  if (*(uint *)(param_3 + 3) <= uVar4) goto LAB_1406537fd;
  uVar1 = param_3[1];
  *(uint *)((longlong)param_3 + 0x1c) = uVar4 + 1;
  uVar7 = uVar4 + 1 >> 6;
  if ((uVar4 >> 6 != uVar7) && (uVar7 < *(uint *)(param_3 + 3) + 0x3f >> 6)) {
    param_3[1] = *(longlong *)(*param_3 + (ulonglong)uVar7 * 8);
  }
  if ((uVar1 >> ((byte)uVar4 & 0x3f) & 1) == 0) goto LAB_1406537fd;
  if (lVar5 == 0) {
    uVar4 = FUN_1406232f0(param_3,0x10);
    *(double *)(param_1 + 0x60) = (double)uVar4 * 0.001;
LAB_1406537ec:
    puVar6 = (undefined4 *)&DAT_1441880e8;
  }
  else {
    lVar5 = FUN_140c5ca50(lVar5);
    uVar4 = FUN_1406232f0(param_3,0x10);
    *(double *)(param_1 + 0x60) = (double)uVar4 * 0.001;
    if (lVar5 == 0) goto LAB_1406537ec;
    puVar6 = (undefined4 *)(lVar5 + 0x138);
  }
  *(undefined4 *)(param_1 + 0x54) = *puVar6;
LAB_1406537fd:
  FUN_140656750(param_1 + -0x10,*(undefined4 *)(param_2 + 0x24),*(undefined4 *)(param_2 + 0x28),
                *(undefined1 *)(param_2 + 0x30),0);
  return 0;
}

