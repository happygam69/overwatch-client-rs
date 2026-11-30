
void FUN_140654e20(undefined8 param_1,longlong param_2,longlong *param_3,int param_4,
                  undefined4 param_5,undefined4 *param_6,undefined1 param_7,undefined4 param_8,
                  undefined4 param_9,longlong param_10)

{
  int iVar1;
  longlong lVar2;
  int iVar3;
  undefined4 *puVar4;
  ulonglong uVar5;
  uint uVar6;
  ulonglong uVar7;
  ulonglong uVar8;
  uint uVar9;
  
  uVar6 = *(uint *)((longlong)param_3 + 0x1c);
  if (uVar6 < *(uint *)(param_3 + 3)) {
    uVar8 = param_3[1];
    *(uint *)((longlong)param_3 + 0x1c) = uVar6 + 1;
    uVar9 = uVar6 + 1 >> 6;
    if ((uVar6 >> 6 != uVar9) && (uVar9 < *(uint *)(param_3 + 3) + 0x3f >> 6)) {
      param_3[1] = *(longlong *)(*param_3 + (ulonglong)uVar9 * 8);
    }
    if ((uVar8 >> ((byte)uVar6 & 0x3f) & 1) != 0) {
      uVar5 = 0;
      uVar8 = *(longlong *)(param_2 + 0x18) + 0x150;
      if (*(longlong *)(param_2 + 0x18) == 0) {
        uVar8 = uVar5;
      }
      if (uVar8 != 0) {
        if (0 < *(int *)(uVar8 + 0x10)) {
          uVar7 = uVar5;
          do {
            if (*(int *)(*(longlong *)(*(longlong *)(uVar8 + 8) + uVar5 * 8) + 0x110) == param_4) {
              lVar2 = *(longlong *)(*(longlong *)(uVar8 + 8) + (longlong)(int)uVar7 * 8);
              if (lVar2 != 0) {
                if (*(int *)(lVar2 + 8) == 0) {
                  FUN_140caaca0(lVar2 + 0xe0,param_3);
                  *(undefined4 *)(lVar2 + 0x108) = param_5;
                  *(undefined4 *)(lVar2 + 0xd8) = param_5;
                  *(undefined4 *)(lVar2 + 0x10c) = param_8;
                  *(undefined1 *)(lVar2 + 0x118) = param_7;
                  *(undefined4 *)(lVar2 + 0x114) = param_9;
                  *(int *)(lVar2 + 0x110) = param_4;
                }
                puVar4 = (undefined4 *)FUN_140653370(lVar2);
                *puVar4 = *param_6;
                puVar4[1] = *(undefined4 *)((longlong)param_3 + 0x1c);
                iVar3 = FUN_1406232f0(param_3,0xc);
                iVar1 = puVar4[1];
                puVar4[2] = iVar3;
                *(int *)((longlong)param_3 + 0x1c) = iVar1 + iVar3;
                uVar6 = (uint)(iVar1 + iVar3) >> 6;
                if ((int)param_3[3] + 0x3fU >> 6 <= uVar6) {
                  param_3[1] = 0;
                  return;
                }
                param_3[1] = *(longlong *)(*param_3 + (ulonglong)uVar6 * 8);
                return;
              }
              break;
            }
            uVar7 = (ulonglong)((int)uVar7 + 1);
            uVar5 = uVar5 + 1;
          } while ((longlong)uVar5 < (longlong)*(int *)(uVar8 + 0x10));
        }
                    // WARNING: Subroutine does not return
        FUN_141baff30(0x120,0);
      }
      if (param_10 != 0) {
        *(undefined1 *)(param_10 + 0x54) = 1;
        return;
      }
    }
  }
  return;
}

