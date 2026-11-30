// TreeDepthWalk @ 0x142005ec0 (v2b 0x7ff7c6d25ec0), extent 0x2005ec0-0x2005ed9
// signature: undefined FUN_142005ec0(void)
// Fetched from the Ghidra bridge; do not hand-edit the body.


void FUN_142005ec0(longlong param_1,int param_2)

{
  longlong lVar1;
  
  lVar1 = *(longlong *)(param_1 + 0x2a8);
  *(short *)(param_1 + 0x2e8) = (short)param_2;
  if (lVar1 != 0) {
    do {
      FUN_142005ec0(lVar1,param_2 + 1);
      lVar1 = *(longlong *)(lVar1 + 0x2a0);
    } while (lVar1 != 0);
  }
  return;
}

