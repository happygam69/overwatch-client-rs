
void FUN_140cb4980(longlong param_1,int *param_2,undefined8 *param_3,undefined4 param_4)

{
  longlong *plVar1;
  int iVar2;
  int iVar3;
  longlong lVar4;
  longlong lVar5;
  longlong lVar6;
  int iVar7;
  undefined4 uVar8;
  undefined4 auStackX_8 [2];
  undefined **ppuStack_98;
  int iStack_90;
  longlong lStack_88;
  undefined4 uStack_80;
  int iStack_7c;
  undefined4 uStack_78;
  undefined8 *puStack_70;
  undefined1 auStack_68 [64];
  
  if (*(longlong *)(param_1 + 0x1ad8) == 0) {
    if (param_3 != (undefined8 *)0x0) {
                    // WARNING: Could not recover jumptable at 0x000140cb49c5. Too many branches
                    // WARNING: Treating indirect jump as call
      (**(code **)*param_3)(param_3,5);
      return;
    }
  }
  else {
    iVar2 = *param_2;
    iVar3 = param_2[4];
    plVar1 = (longlong *)(param_1 + 0x690);
    iVar7 = *(int *)(param_1 + 0x698) + -1;
    lVar4 = *(longlong *)(param_2 + 2);
    ppuStack_98 = &PTR_FUN_143110110;
    uStack_78 = 0xffffffff;
    iStack_90 = iVar2;
    lStack_88 = lVar4;
    uStack_80 = param_4;
    iStack_7c = iVar3;
    puStack_70 = param_3;
    if (-1 < iVar7) {
      lVar5 = (longlong)iVar7;
      lVar6 = lVar5 * 0x30 + *plVar1;
      do {
        if ((*(int *)(lVar6 + 8) == iVar2) && (*(longlong *)(lVar6 + 0x10) == lVar4)) {
          if (*(int *)(lVar6 + 0x1c) == iVar3) {
            if (*(longlong *)(lVar6 + 0x28) != 0) {
              func_0x00014057f7a0();
            }
            *(undefined4 *)(lVar6 + 0x18) = param_4;
            *(int *)(lVar6 + 8) = iVar2;
            *(longlong *)(lVar6 + 0x10) = lVar4;
            *(int *)(lVar6 + 0x1c) = iVar3;
            *(undefined4 *)(lVar6 + 0x20) = 0xffffffff;
            *(undefined8 **)(lVar6 + 0x28) = param_3;
            return;
          }
          if (*(longlong *)(lVar6 + 0x28) != 0) {
            func_0x00014057f7a0();
            *(undefined8 *)(lVar6 + 0x28) = 0;
          }
          FUN_140ca8c40(plVar1,auStack_68,iVar7);
          break;
        }
        iVar7 = iVar7 + -1;
        lVar6 = lVar6 + -0x30;
        lVar5 = lVar5 + -1;
      } while (-1 < lVar5);
    }
    uVar8 = 0;
    if (*(int *)(param_1 + 0x698) != 0) {
      FUN_1407837a0(auStackX_8,*plVar1,(longlong)*(int *)(param_1 + 0x698) * 0x30 + *plVar1,
                    &ppuStack_98,auStackX_8);
      uVar8 = auStackX_8[0];
    }
    FUN_140caefa0(plVar1,uVar8,&ppuStack_98);
  }
  return;
}

