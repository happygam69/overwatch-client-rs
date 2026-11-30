
void FUN_142cbe430(longlong param_1,int param_2,int param_3)

{
  char cVar1;
  int iVar2;
  int iVar3;
  char cVar4;
  char cVar5;
  uint uVar6;
  longlong lVar7;
  longlong lVar8;
  
  if ((((-1 < param_2) && (param_2 < *(int *)(param_1 + 0x2c4))) && (-1 < param_3)) &&
     (param_3 < *(int *)(param_1 + 0x2c4))) {
    lVar8 = (longlong)param_2 * 0xc0 + *(longlong *)(param_1 + 0x2b8);
    cVar5 = *(char *)(lVar8 + 0xb0);
    lVar7 = (longlong)param_3 * 0xc0 + *(longlong *)(param_1 + 0x2b8);
    iVar2 = *(int *)(lVar8 + 0x50);
    cVar1 = *(char *)(lVar7 + 0xb0);
    iVar3 = *(int *)(lVar7 + 0x50);
    if (((cVar5 != cVar1) || (iVar2 != iVar3)) &&
       (cVar4 = func_0x000142cbb2f0(lVar8 + 0x98,lVar7 + 0x98), cVar4 != '\0')) {
      if (*(int *)(lVar8 + 0x4c) < *(int *)(lVar7 + 0x4c)) {
        uVar6 = *(uint *)(lVar8 + 0x48);
        if (uVar6 != 0xffffffff) {
          do {
            lVar7 = ((longlong)(int)uVar6 >> 1) * 0x58 + *(longlong *)(param_1 + 0x348);
            if (*(int *)(lVar7 + (ulonglong)(uVar6 & 1) * -0xc + 0x20) == param_3) {
              return;
            }
            uVar6 = *(uint *)((ulonglong)(uVar6 & 1) * 0xc + 0x1c + lVar7);
          } while (uVar6 != 0xffffffff);
        }
      }
      else {
        uVar6 = *(uint *)(lVar7 + 0x48);
        if (uVar6 != 0xffffffff) {
          do {
            lVar7 = ((longlong)(int)uVar6 >> 1) * 0x58 + *(longlong *)(param_1 + 0x348);
            if (*(int *)(lVar7 + (ulonglong)(uVar6 & 1) * -0xc + 0x20) == param_2) {
              return;
            }
            uVar6 = *(uint *)((ulonglong)(uVar6 & 1) * 0xc + 0x1c + lVar7);
          } while (uVar6 != 0xffffffff);
        }
      }
      if (((cVar5 != '\x01') || (cVar1 != '\x01')) ||
         (cVar5 = func_0x000142cb2710(param_1,(longlong)iVar2 * 0x1c0 +
                                              *(longlong *)(param_1 + 0x288),
                                      (longlong)iVar3 * 0x1c0 + *(longlong *)(param_1 + 0x288)),
         cVar5 != '\0')) {
        FUN_142cc00d0(param_1,param_2,param_3);
      }
    }
  }
  return;
}

