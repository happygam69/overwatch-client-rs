
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_141febba0(undefined8 param_1)

{
  longlong *plVar1;
  longlong lVar2;
  undefined1 auStack_58 [32];
  undefined1 local_38 [24];
  longlong *local_20;
  ulonglong local_18;
  
  local_18 = _DAT_143ac5f40 ^ (ulonglong)auStack_58;
  local_20 = (longlong *)0x0;
  ManifestQueryAsset(&DAT_1441b81e0,param_1,local_38);
  if (local_20 != (longlong *)0x0) {
    LOCK();
    plVar1 = local_20 + 1;
    lVar2 = *plVar1;
    *(int *)plVar1 = (int)*plVar1 + -1;
    UNLOCK();
    if ((int)lVar2 < 2) {
      (**(code **)(*local_20 + 8))();
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_18 ^ (ulonglong)auStack_58);
}

