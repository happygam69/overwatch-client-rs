
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cb00e0(longlong *param_1,int *param_2)

{
  longlong *plVar1;
  longlong lVar2;
  undefined8 *puVar3;
  int iVar4;
  undefined8 *puVar5;
  longlong lVar6;
  longlong lVar7;
  undefined1 auStack_1c8 [32];
  undefined1 auStack_1a8 [392];
  ulonglong local_20;
  
  local_20 = _DAT_143ac5f40 ^ (ulonglong)auStack_1c8;
  iVar4 = (int)param_1[1] + -1;
  if (-1 < iVar4) {
    lVar2 = (longlong)iVar4;
    plVar1 = (longlong *)(lVar2 * 0x188 + *param_1);
    do {
      if (((int)plVar1[1] == *param_2) && (plVar1[2] == *(longlong *)(param_2 + 2))) {
        (**(code **)(*plVar1 + 8))();
        func_0x000140ca3d10(auStack_1a8,*param_1 + (longlong)iVar4 * 0x188);
        lVar2 = *param_1 + (longlong)iVar4 * 0x188;
        iVar4 = ((int)param_1[1] - iVar4) + -1;
        lVar7 = (longlong)iVar4;
        if ((lVar2 != lVar2 + 0x188) && (lVar6 = lVar2 + 0x188, iVar4 != 0)) {
          do {
            *(undefined4 *)(lVar2 + 8) = *(undefined4 *)(lVar6 + 8);
            *(undefined8 *)(lVar2 + 0x10) = *(undefined8 *)(lVar6 + 0x10);
            *(undefined4 *)(lVar2 + 0x18) = *(undefined4 *)(lVar6 + 0x18);
            *(undefined4 *)(lVar2 + 0x1c) = *(undefined4 *)(lVar6 + 0x1c);
            *(undefined4 *)(lVar2 + 0x20) = *(undefined4 *)(lVar6 + 0x20);
            CopyMoverComponentFields();
            *(undefined1 *)(lVar2 + 0x158) = *(undefined1 *)(lVar6 + 0x158);
            *(undefined1 *)(lVar2 + 0x159) = *(undefined1 *)(lVar6 + 0x159);
            *(undefined4 *)(lVar2 + 0x15c) = *(undefined4 *)(lVar6 + 0x15c);
            *(undefined4 *)(lVar2 + 0x160) = *(undefined4 *)(lVar6 + 0x160);
            *(undefined4 *)(lVar2 + 0x164) = *(undefined4 *)(lVar6 + 0x164);
            *(undefined4 *)(lVar2 + 0x168) = *(undefined4 *)(lVar6 + 0x168);
            *(undefined4 *)(lVar2 + 0x16c) = *(undefined4 *)(lVar6 + 0x16c);
            *(undefined4 *)(lVar2 + 0x170) = *(undefined4 *)(lVar6 + 0x170);
            *(undefined4 *)(lVar2 + 0x174) = *(undefined4 *)(lVar6 + 0x174);
            *(undefined4 *)(lVar2 + 0x178) = *(undefined4 *)(lVar6 + 0x178);
            *(undefined4 *)(lVar2 + 0x17c) = *(undefined4 *)(lVar6 + 0x17c);
            *(undefined4 *)(lVar2 + 0x180) = *(undefined4 *)(lVar6 + 0x180);
            lVar7 = lVar7 + -1;
            lVar2 = lVar2 + 0x188;
            lVar6 = lVar6 + 0x188;
          } while (lVar7 != 0);
        }
        puVar5 = (undefined8 *)((longlong)(int)param_1[1] * 0x188 + *param_1);
        for (puVar3 = puVar5 + -0x31; puVar3 != puVar5; puVar3 = puVar3 + 0x31) {
          (**(code **)*puVar3)(puVar3,0);
        }
        *(int *)(param_1 + 1) = (int)param_1[1] + -1;
        break;
      }
      iVar4 = iVar4 + -1;
      plVar1 = plVar1 + -0x31;
      lVar2 = lVar2 + -1;
    } while (-1 < lVar2);
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_20 ^ (ulonglong)auStack_1c8);
}

