
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cb4b60(longlong *param_1,int *param_2,undefined8 param_3,undefined4 param_4)

{
  longlong *plVar1;
  longlong lVar2;
  longlong lVar3;
  int iVar4;
  undefined1 auStack_368 [32];
  undefined1 *puStack_348;
  undefined1 auStack_338 [4];
  uint uStack_334;
  undefined **local_330;
  int iStack_328;
  longlong lStack_320;
  undefined4 uStack_318;
  int iStack_314;
  undefined4 local_310;
  undefined **local_308;
  undefined **ppuStack_300;
  undefined **ppuStack_2c0;
  undefined8 uStack_2a0;
  undefined1 auStack_1a8 [392];
  ulonglong local_20;
  
  local_20 = _DAT_143ac5f40 ^ (ulonglong)auStack_368;
  if (param_1[0x35b] != 0) {
    local_310 = 0xffffffff;
    local_330 = &PTR_FUN_1431101d8;
    ppuStack_300 = &PTR_tls_callback_0_14310ff38;
    ppuStack_2c0 = &PTR_tls_callback_0_14310ffd0;
    uStack_2a0 = 0xffffffffffffffff;
    local_308 = &PTR_tls_callback_0_143110140;
    iStack_328 = *param_2;
    lStack_320 = *(longlong *)(param_2 + 2);
    iStack_314 = param_2[4];
    FUN_140ca4980(&local_308,param_3);
    plVar1 = param_1 + 0x14e;
    iVar4 = (int)param_1[0x14f] + -1;
    local_310 = 0xffffffff;
    uStack_318 = param_4;
    if (-1 < iVar4) {
      lVar2 = (longlong)iVar4;
      lVar3 = lVar2 * 0x188 + *plVar1;
      do {
        if ((*(int *)(lVar3 + 8) == iStack_328) && (*(longlong *)(lVar3 + 0x10) == lStack_320)) {
          if (*(int *)(lVar3 + 0x1c) == iStack_314) {
            *(int *)(lVar3 + 8) = iStack_328;
            *(undefined4 *)(lVar3 + 0x18) = param_4;
            *(longlong *)(lVar3 + 0x10) = lStack_320;
            *(int *)(lVar3 + 0x1c) = iStack_314;
            *(undefined4 *)(lVar3 + 0x20) = 0xffffffff;
            FUN_140ca4980(lVar3 + 0x28,&local_308);
            goto LAB_140cb4cd6;
          }
          FUN_140cba8e0(plVar1,auStack_1a8,iVar4);
          break;
        }
        iVar4 = iVar4 + -1;
        lVar3 = lVar3 + -0x188;
        lVar2 = lVar2 + -1;
      } while (-1 < lVar2);
    }
    if ((int)param_1[0x14f] == 0) {
      uStack_334 = 0;
    }
    else {
      puStack_348 = auStack_338;
      FUN_140cb07a0(&uStack_334,*plVar1,(longlong)(int)param_1[0x14f] * 0x188 + *plVar1,&local_330);
    }
    FUN_140caf3a0(plVar1,uStack_334,&local_330);
LAB_140cb4cd6:
    (**(code **)(*param_1 + 0x68))(param_1,1);
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_20 ^ (ulonglong)auStack_368);
}

