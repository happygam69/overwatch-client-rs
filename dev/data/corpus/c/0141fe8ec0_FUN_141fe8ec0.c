
longlong FUN_141fe8ec0(longlong param_1)

{
  longlong lVar1;
  bool bVar2;
  
  lVar1 = 0;
  LOCK();
  bVar2 = *(int *)(param_1 + 0x248) == 0;
  if (bVar2) {
    *(int *)(param_1 + 0x248) = 0x400;
  }
  UNLOCK();
  if (!bVar2) {
    FUN_141c5c3d0(param_1 + 0x248);
  }
  if (0 < *(int *)(param_1 + 600)) {
    lVar1 = *(longlong *)
             (*(longlong *)(param_1 + 0x250) + -8 + (longlong)*(int *)(param_1 + 600) * 8);
    *(int *)(param_1 + 600) = *(int *)(param_1 + 600) + -1;
  }
  LOCK();
  *(undefined4 *)(param_1 + 0x248) = 0;
  UNLOCK();
  if (lVar1 != 0) {
    return lVar1;
  }
                    // WARNING: Subroutine does not return
  FUN_141baff30(0x270,0);
}

