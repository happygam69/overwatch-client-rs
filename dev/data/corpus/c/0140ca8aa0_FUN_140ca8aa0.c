
void FUN_140ca8aa0(longlong param_1,ulonglong param_2,undefined8 *param_3)

{
  undefined8 *puVar1;
  int iVar2;
  undefined8 uVar3;
  char cVar4;
  uint uVar5;
  longlong *plVar6;
  longlong lVar7;
  longlong *plVar8;
  int iVar9;
  ulonglong uVar10;
  undefined1 local_res8 [8];
  ulonglong local_res10;
  
  local_res10 = param_2;
  if ((*(longlong *)(param_1 + 0x1b18) != 0) &&
     (uVar10 = param_2 * 0x40000 + ~param_2, uVar10 = (uVar10 >> 0x1f ^ uVar10) * 0x15,
     uVar10 = (uVar10 >> 0xb ^ uVar10) * 0x41,
     uVar5 = *(uint *)(*(longlong *)(param_1 + 0x1b18) +
                      (ulonglong)
                      (((uint)(uVar10 >> 0x16) ^ (uint)uVar10) & *(int *)(param_1 + 0x1b30) - 1U &
                      0x7fffffff) * 4), -1 < (int)uVar5)) {
    do {
      lVar7 = (ulonglong)uVar5 * 0x10;
      if (*(ulonglong *)(*(longlong *)(param_1 + 0x1b20) + 8 + lVar7) == param_2) {
        plVar6 = (longlong *)(*(longlong *)(param_1 + 0x1b28) + lVar7);
        if (plVar6 != (longlong *)0x0) goto LAB_140ca8b5f;
        break;
      }
      uVar5 = *(uint *)(*(longlong *)(param_1 + 0x1b20) + lVar7 + 4);
    } while (-1 < (int)uVar5);
  }
  plVar6 = (longlong *)FUN_140ca50a0(param_1 + 0x1b18,&local_res10,local_res8);
LAB_140ca8b5f:
  if (plVar6 != (longlong *)0x0) {
    iVar2 = (int)plVar6[1];
    iVar9 = 0;
    if (0 < iVar2) {
      plVar8 = (longlong *)(*plVar6 + 8);
      do {
        if (((((int)plVar8[2] == *(int *)(param_3 + 3)) && (*plVar8 == param_3[1])) &&
            ((short)plVar8[1] == *(short *)(param_3 + 2))) && (plVar8[3] == param_3[4])) {
          if (iVar9 != -1) goto LAB_140ca8c1f;
          break;
        }
        iVar9 = iVar9 + 1;
        plVar8 = plVar8 + 5;
      } while (iVar9 < iVar2);
    }
    if ((iVar2 + 1 <= *(int *)((longlong)plVar6 + 0xc) * 2 >> 1) ||
       (cVar4 = FUN_1409cd1d0(plVar6), cVar4 != '\0')) {
      puVar1 = (undefined8 *)(*plVar6 + (longlong)(int)plVar6[1] * 0x28);
      *puVar1 = &PTR_FUN_142f7d750;
      uVar3 = param_3[2];
      puVar1[1] = param_3[1];
      puVar1[2] = uVar3;
      *(undefined4 *)(puVar1 + 3) = *(undefined4 *)(param_3 + 3);
      puVar1[4] = param_3[4];
      *puVar1 = &PTR_FUN_142f7d750;
      *(int *)(plVar6 + 1) = (int)plVar6[1] + 1;
      *param_3 = &PTR_FUN_142f7d750;
      return;
    }
  }
LAB_140ca8c1f:
  *param_3 = &PTR_FUN_142f7d750;
  return;
}

