
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cb8620(longlong param_1)

{
  float fVar1;
  float fVar2;
  float fVar3;
  longlong lVar4;
  float local_18;
  float fStack_14;
  float fStack_10;
  float fStack_c;
  
  if ((*(uint *)(param_1 + 0x1520) != _DAT_1441880e8) &&
     ((*(uint *)(param_1 + 0x1520) & 0x1fffffff) != 0x1fffffff)) {
    lVar4 = FUN_140c9f000(param_1 + 0x10d0);
    if (lVar4 == 0) {
      fVar1 = *(float *)(param_1 + 0x1140);
      fVar2 = *(float *)(param_1 + 0x1144);
      fVar3 = *(float *)(param_1 + 0x1148);
      local_18 = fVar2 * *(float *)(param_1 + 0x1aa0) + fVar1 * *(float *)(param_1 + 0x1a90) +
                 fVar3 * *(float *)(param_1 + 0x1ab0) + *(float *)(param_1 + 0x1ac0);
      fStack_14 = fVar2 * *(float *)(param_1 + 0x1aa4) + fVar1 * *(float *)(param_1 + 0x1a94) +
                  fVar3 * *(float *)(param_1 + 0x1ab4) + *(float *)(param_1 + 0x1ac4);
      fStack_10 = fVar2 * *(float *)(param_1 + 0x1aa8) + fVar1 * *(float *)(param_1 + 0x1a98) +
                  fVar3 * *(float *)(param_1 + 0x1ab8) + *(float *)(param_1 + 0x1ac8);
      fStack_c = fVar2 * *(float *)(param_1 + 0x1aac) + fVar1 * *(float *)(param_1 + 0x1a9c) +
                 fVar3 * *(float *)(param_1 + 0x1abc) + *(float *)(param_1 + 0x1acc);
      func_0x000140c9a620(param_1 + 0x10d0);
      FUN_140ca2520(param_1 + 0x10d0,&local_18);
    }
  }
  return;
}

