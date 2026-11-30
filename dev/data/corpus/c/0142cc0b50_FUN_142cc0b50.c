
void FUN_142cc0b50(longlong param_1)

{
  int iVar1;
  int iVar2;
  longlong lVar3;
  undefined8 uVar4;
  int iVar5;
  uint uVar6;
  ulonglong uVar7;
  int iVar8;
  int *piVar9;
  undefined1 auStackX_8 [8];
  
  iVar2 = *(int *)(param_1 + 0x49c);
  if (iVar2 != 0) {
    lVar3 = FUN_142cee0e0(param_1 + 0x90,0x600);
    iVar8 = 0x20;
    if (0x800 < iVar2) {
      iVar8 = (int)((iVar2 + 0x3f >> 0x1f & 0x3fU) + iVar2 + 0x3f) >> 6;
    }
    FUN_142694c30();
    iVar5 = 0;
    uVar7 = 0;
    piVar9 = (int *)(lVar3 + 0x14);
    do {
      if (iVar2 <= iVar5) break;
      iVar1 = iVar5 + iVar8;
      piVar9[-1] = iVar5;
      *(longlong *)(piVar9 + -5) = param_1;
      *(undefined1 **)(piVar9 + -3) = auStackX_8;
      iVar5 = iVar1;
      if (iVar2 < iVar1) {
        iVar5 = iVar2;
      }
      *piVar9 = iVar5;
      (**(code **)(**(longlong **)(param_1 + 0x170) + 0x10))
                (*(longlong **)(param_1 + 0x170),&LAB_142cc0a10,lVar3 + uVar7 * 0x18);
      uVar6 = (int)uVar7 + 1;
      uVar7 = (ulonglong)uVar6;
      piVar9 = piVar9 + 6;
    } while ((int)uVar6 < 0x40);
    (**(code **)(**(longlong **)(param_1 + 0x170) + 0x30))();
    tls_callback_0(auStackX_8);
    FUN_142cee300(param_1 + 0x90,lVar3);
    *(undefined4 *)(param_1 + 0x49c) = 0;
    if (*(int *)(param_1 + 0x498) < 0) {
      *(undefined4 *)(param_1 + 0x498) = 0;
      func_0x000142cadf00(*(undefined8 *)(param_1 + 0x490));
      uVar4 = func_0x000142cadee0(*(int *)(param_1 + 0x498) << 2,0x10,&DAT_142f7aa00,0,
                                  &DAT_142f7aa00);
      *(undefined8 *)(param_1 + 0x490) = uVar4;
    }
  }
  return;
}

