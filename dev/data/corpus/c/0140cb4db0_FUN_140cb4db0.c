
void FUN_140cb4db0(longlong *param_1,int *param_2,undefined4 param_3,undefined4 param_4,
                  undefined4 *param_5,undefined4 param_6)

{
  longlong *plVar1;
  longlong lVar2;
  longlong lVar3;
  int iVar4;
  uint auStackX_8 [2];
  undefined **local_48;
  int local_40;
  longlong lStack_38;
  undefined4 uStack_30;
  int iStack_2c;
  undefined4 uStack_28;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined4 uStack_18;
  undefined4 uStack_14;
  undefined4 uStack_10;
  undefined4 uStack_c;
  
  if (param_1[0x35b] != 0) {
    local_40 = *param_2;
    local_48 = &PTR_FUN_143110130;
    plVar1 = param_1 + 300;
    lStack_38 = *(longlong *)(param_2 + 2);
    iStack_2c = param_2[4];
    iVar4 = (int)param_1[0x12d] + -1;
    uStack_18 = *param_5;
    uStack_14 = param_5[1];
    uStack_10 = param_5[2];
    uStack_c = param_5[3];
    uStack_30 = param_6;
    uStack_28 = 0xffffffff;
    uStack_20 = param_3;
    uStack_1c = param_4;
    if (-1 < iVar4) {
      lVar3 = (longlong)iVar4;
      lVar2 = lVar3 * 0x40 + *plVar1;
      do {
        if ((*(int *)(lVar2 + 8) == local_40) && (*(longlong *)(lVar2 + 0x10) == lStack_38)) {
          if (*(int *)(lVar2 + 0x1c) == iStack_2c) {
            *(undefined4 *)(lVar2 + 0x18) = param_6;
            *(int *)(lVar2 + 8) = local_40;
            *(longlong *)(lVar2 + 0x10) = lStack_38;
            *(int *)(lVar2 + 0x1c) = iStack_2c;
            *(undefined4 *)(lVar2 + 0x20) = 0xffffffff;
            *(undefined4 *)(lVar2 + 0x28) = param_3;
            *(undefined4 *)(lVar2 + 0x2c) = param_4;
            *(undefined4 *)(lVar2 + 0x30) = uStack_18;
            *(undefined4 *)(lVar2 + 0x34) = uStack_14;
            *(undefined4 *)(lVar2 + 0x38) = uStack_10;
            *(undefined4 *)(lVar2 + 0x3c) = uStack_c;
            goto LAB_140cb4ede;
          }
          FUN_140ca6870(plVar1,param_6,1);
          break;
        }
        lVar2 = lVar2 + -0x40;
        lVar3 = lVar3 + -1;
      } while (-1 < lVar3);
    }
    if ((int)param_1[0x12d] == 0) {
      auStackX_8[0] = 0;
    }
    else {
      FUN_140cb0bc0(auStackX_8,*plVar1,(longlong)(int)param_1[0x12d] * 0x40 + *plVar1,&local_48,
                    auStackX_8);
    }
    FUN_140cafb40(plVar1,auStackX_8[0],&local_48);
LAB_140cb4ede:
    (**(code **)(*param_1 + 0x68))(param_1,1);
  }
  return;
}

