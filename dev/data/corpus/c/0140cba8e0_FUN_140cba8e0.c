
undefined8 FUN_140cba8e0(longlong *param_1,undefined8 param_2,int param_3)

{
  int iVar1;
  undefined8 *puVar2;
  longlong lVar3;
  undefined8 *puVar4;
  longlong lVar5;
  longlong lVar6;
  
  func_0x000140ca3d10(param_2,*param_1 + (longlong)param_3 * 0x188);
  lVar3 = *param_1 + (longlong)param_3 * 0x188;
  iVar1 = ((int)param_1[1] - param_3) + -1;
  lVar6 = (longlong)iVar1;
  if ((lVar3 != lVar3 + 0x188) && (lVar5 = lVar3 + 0x188, iVar1 != 0)) {
    do {
      *(undefined4 *)(lVar3 + 8) = *(undefined4 *)(lVar5 + 8);
      *(undefined8 *)(lVar3 + 0x10) = *(undefined8 *)(lVar5 + 0x10);
      *(undefined4 *)(lVar3 + 0x18) = *(undefined4 *)(lVar5 + 0x18);
      *(undefined4 *)(lVar3 + 0x1c) = *(undefined4 *)(lVar5 + 0x1c);
      *(undefined4 *)(lVar3 + 0x20) = *(undefined4 *)(lVar5 + 0x20);
      CopyMoverComponentFields();
      *(undefined1 *)(lVar3 + 0x158) = *(undefined1 *)(lVar5 + 0x158);
      *(undefined1 *)(lVar3 + 0x159) = *(undefined1 *)(lVar5 + 0x159);
      *(undefined4 *)(lVar3 + 0x15c) = *(undefined4 *)(lVar5 + 0x15c);
      *(undefined4 *)(lVar3 + 0x160) = *(undefined4 *)(lVar5 + 0x160);
      *(undefined4 *)(lVar3 + 0x164) = *(undefined4 *)(lVar5 + 0x164);
      *(undefined4 *)(lVar3 + 0x168) = *(undefined4 *)(lVar5 + 0x168);
      *(undefined4 *)(lVar3 + 0x16c) = *(undefined4 *)(lVar5 + 0x16c);
      *(undefined4 *)(lVar3 + 0x170) = *(undefined4 *)(lVar5 + 0x170);
      *(undefined4 *)(lVar3 + 0x174) = *(undefined4 *)(lVar5 + 0x174);
      *(undefined4 *)(lVar3 + 0x178) = *(undefined4 *)(lVar5 + 0x178);
      *(undefined4 *)(lVar3 + 0x17c) = *(undefined4 *)(lVar5 + 0x17c);
      *(undefined4 *)(lVar3 + 0x180) = *(undefined4 *)(lVar5 + 0x180);
      lVar6 = lVar6 + -1;
      lVar3 = lVar3 + 0x188;
      lVar5 = lVar5 + 0x188;
    } while (lVar6 != 0);
  }
  puVar4 = (undefined8 *)((longlong)(int)param_1[1] * 0x188 + *param_1);
  for (puVar2 = puVar4 + -0x31; puVar2 != puVar4; puVar2 = puVar2 + 0x31) {
    (**(code **)*puVar2)(puVar2,0);
  }
  *(int *)(param_1 + 1) = (int)param_1[1] + -1;
  return param_2;
}

