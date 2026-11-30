
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Walks the mover body's timed inline vectors and removes records whose +0x20 frame stamp is older
// than the current frame: 0x30-byte entries at +0x690, 0x38-byte modifiers at +0x870, 0x40-byte
// entries at +0x960, and 0x188-byte entries at +0xa70.

void ExpireMoverRecords(longlong *param_1,uint param_2)

{
  int iVar1;
  int iVar2;
  undefined8 *puVar3;
  longlong lVar4;
  longlong lVar5;
  undefined8 *puVar6;
  longlong lVar7;
  longlong lVar8;
  undefined1 auStack_218 [32];
  char cStack_1f8;
  uint uStack_1f4;
  undefined1 auStack_1f0 [48];
  undefined1 auStack_1c0 [392];
  ulonglong local_38;
  
  local_38 = _DAT_143ac5f40 ^ (ulonglong)auStack_218;
  iVar2 = (int)param_1[0xd3] + -1;
  uStack_1f4 = param_2;
  if (-1 < iVar2) {
    lVar5 = (longlong)iVar2 * 0x30;
    do {
      if (*(uint *)(lVar5 + 0x20 + param_1[0xd2]) < param_2) {
        func_0x00014057f7a0(*(undefined8 *)(lVar5 + 0x28 + param_1[0xd2]));
        FUN_140ca8c40(param_1 + 0xd2,auStack_1f0,iVar2);
        param_2 = uStack_1f4;
      }
      lVar5 = lVar5 + -0x30;
      iVar2 = iVar2 + -1;
    } while (-1 < iVar2);
  }
  iVar2 = (int)param_1[0x10f] + -1;
  cStack_1f8 = '\0';
  if (-1 < iVar2) {
    lVar5 = (longlong)iVar2 * 0x38;
    do {
      if (*(uint *)(lVar5 + 0x20 + param_1[0x10e]) < param_2) {
        cStack_1f8 = '\x01';
        RemoveStateModifierRange(param_1 + 0x10e,iVar2,1);
        param_2 = uStack_1f4;
      }
      lVar5 = lVar5 + -0x38;
      iVar2 = iVar2 + -1;
    } while (-1 < iVar2);
  }
  iVar2 = (int)param_1[0x12d] + -1;
  if (-1 < iVar2) {
    lVar5 = (longlong)iVar2 << 6;
    do {
      if (*(uint *)(lVar5 + 0x20 + param_1[300]) < param_2) {
        cStack_1f8 = '\x01';
        FUN_140ca6870(param_1 + 300,iVar2,1);
        param_2 = uStack_1f4;
      }
      lVar5 = lVar5 + -0x40;
      iVar2 = iVar2 + -1;
    } while (-1 < iVar2);
  }
  iVar2 = (int)param_1[0x14f] + -1;
  if (-1 < iVar2) {
    lVar5 = (longlong)iVar2 * 0x188;
    do {
      if (*(uint *)(param_1[0x14e] + lVar5 + 0x20) < param_2) {
        cStack_1f8 = '\x01';
        func_0x000140ca3d10(auStack_1c0,param_1[0x14e] + lVar5);
        lVar4 = param_1[0x14e] + lVar5;
        iVar1 = ((int)param_1[0x14f] - iVar2) + -1;
        lVar7 = (longlong)iVar1;
        lVar8 = lVar4 + 0x188;
        if ((lVar4 != lVar8) && (iVar1 != 0)) {
          do {
            *(undefined4 *)(lVar4 + 8) = *(undefined4 *)(lVar8 + 8);
            *(undefined8 *)(lVar4 + 0x10) = *(undefined8 *)(lVar8 + 0x10);
            *(undefined4 *)(lVar4 + 0x18) = *(undefined4 *)(lVar8 + 0x18);
            *(undefined4 *)(lVar4 + 0x1c) = *(undefined4 *)(lVar8 + 0x1c);
            *(undefined4 *)(lVar4 + 0x20) = *(undefined4 *)(lVar8 + 0x20);
            CopyMoverComponentFields();
            *(undefined1 *)(lVar4 + 0x158) = *(undefined1 *)(lVar8 + 0x158);
            *(undefined1 *)(lVar4 + 0x159) = *(undefined1 *)(lVar8 + 0x159);
            *(undefined4 *)(lVar4 + 0x15c) = *(undefined4 *)(lVar8 + 0x15c);
            *(undefined4 *)(lVar4 + 0x160) = *(undefined4 *)(lVar8 + 0x160);
            *(undefined4 *)(lVar4 + 0x164) = *(undefined4 *)(lVar8 + 0x164);
            *(undefined4 *)(lVar4 + 0x168) = *(undefined4 *)(lVar8 + 0x168);
            *(undefined4 *)(lVar4 + 0x16c) = *(undefined4 *)(lVar8 + 0x16c);
            *(undefined4 *)(lVar4 + 0x170) = *(undefined4 *)(lVar8 + 0x170);
            *(undefined4 *)(lVar4 + 0x174) = *(undefined4 *)(lVar8 + 0x174);
            *(undefined4 *)(lVar4 + 0x178) = *(undefined4 *)(lVar8 + 0x178);
            *(undefined4 *)(lVar4 + 0x17c) = *(undefined4 *)(lVar8 + 0x17c);
            *(undefined4 *)(lVar4 + 0x180) = *(undefined4 *)(lVar8 + 0x180);
            lVar7 = lVar7 + -1;
            lVar4 = lVar4 + 0x188;
            lVar8 = lVar8 + 0x188;
          } while (lVar7 != 0);
        }
        puVar6 = (undefined8 *)((longlong)(int)param_1[0x14f] * 0x188 + param_1[0x14e]);
        for (puVar3 = puVar6 + -0x31; puVar3 != puVar6; puVar3 = puVar3 + 0x31) {
          (**(code **)*puVar3)(puVar3,0);
        }
        *(int *)(param_1 + 0x14f) = (int)param_1[0x14f] + -1;
        param_2 = uStack_1f4;
      }
      lVar5 = lVar5 + -0x188;
      iVar2 = iVar2 + -1;
    } while (-1 < iVar2);
  }
  if (cStack_1f8 != '\0') {
    (**(code **)(*param_1 + 0x68))(param_1,1);
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_38 ^ (ulonglong)auStack_218);
}

