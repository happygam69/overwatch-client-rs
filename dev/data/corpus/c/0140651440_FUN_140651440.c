
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140651440(longlong *param_1,longlong param_2)

{
  int iVar1;
  longlong lVar2;
  bool bVar3;
  char cVar4;
  char cVar5;
  char cVar6;
  undefined8 uVar7;
  char cVar8;
  
  if (param_2 == 0) {
    return;
  }
  lVar2 = *(longlong *)(_DAT_143b7f410 + 0x290);
  if (lVar2 == 0) {
    return;
  }
  iVar1 = *(int *)(param_2 + 0x18);
  cVar4 = (**(code **)(*param_1 + 0xf0))();
  cVar6 = *(char *)(param_2 + 0x21);
  if ((((*(int *)((longlong)param_1 + 0x44) == 0x1e) || (*(int *)((longlong)param_1 + 0x44) == 0x1f)
       ) || (*(char *)(lVar2 + 0x18) != '\0')) || (iVar1 == 0x28)) {
    cVar8 = '\0';
LAB_1406514c5:
    bVar3 = false;
  }
  else {
    cVar8 = '\x01';
    if (iVar1 != 0) goto LAB_1406514c5;
    bVar3 = true;
  }
  cVar5 = FUN_140bf0aa0(param_2,cVar8);
  if ((cVar5 != '\0') || (bVar3)) {
    if ((cVar4 == '\0') || (*(char *)((longlong)param_1 + 0x754) != '\0')) {
      if (cVar8 == '\0') goto LAB_1406515ec;
LAB_1406515d3:
      uVar7 = 1;
    }
    else {
      if (cVar8 == '\0') {
LAB_1406515ec:
        uVar7 = 0xb;
        if (cVar6 == '\0') goto LAB_1406515f6;
        goto LAB_1406515fb;
      }
      if (cVar6 == '\0') goto LAB_1406515d3;
      cVar6 = FUN_140bc8d60(param_1);
      uVar7 = 1;
      if (cVar6 == '\0') {
        uVar7 = 0xd;
      }
    }
    func_0x000140bf0a20(param_2,uVar7);
    func_0x000140bf0890(param_2,0);
  }
  else {
    if (iVar1 == 1) {
      FUN_140bc8f30(param_1);
      FUN_140611e30(lVar2,0);
      FUN_140611bc0(lVar2);
      uVar7 = 2;
    }
    else if (iVar1 == 2) {
      if (*(int *)((longlong)param_1 + 0x44) != 0) {
        return;
      }
      if (*(char *)(*(longlong *)(_DAT_143b7f410 + 0x290) + 0x18) == '\0') {
        *(undefined1 *)(*(longlong *)(_DAT_143b7f410 + 0x2e8) + 0x2e8) = 1;
        FUN_140bc9580(param_1);
      }
      uVar7 = 3;
    }
    else if (iVar1 == 3) {
      if (*(int *)((longlong)param_1 + 0x44) == 0) {
        return;
      }
      func_0x000140bf0890(param_2,1);
LAB_1406515f6:
      uVar7 = 4;
    }
    else {
      if (iVar1 != 4) {
        return;
      }
      if (*(int *)((longlong)param_1 + 0x44) == 0) {
        uVar7 = 1;
      }
      else {
        cVar6 = func_0x000140bd4910(param_1);
        if (cVar6 == '\0') {
          return;
        }
        uVar7 = 0xf;
      }
    }
LAB_1406515fb:
    func_0x000140bf0a20(param_2,uVar7);
  }
  return;
}

