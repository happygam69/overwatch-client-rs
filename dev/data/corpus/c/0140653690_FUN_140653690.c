
// WARNING: Removing unreachable block (ram,0x000140849347)

void FUN_140653690(longlong param_1)

{
  float fVar1;
  longlong lVar2;
  longlong *plVar3;
  
  lVar2 = FUN_14054abf0(*(longlong *)(param_1 + -8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481);
  FUN_140be5c30(lVar2 + 0x50);
  fVar1 = *(float *)(lVar2 + 0x100);
  *(undefined4 *)(lVar2 + 0x100) = 0x3f800000;
  if ((fVar1 == 0.0) &&
     (plVar3 = (longlong *)func_0x000140c28eb0(*(undefined8 *)(lVar2 + 8)),
     plVar3 != (longlong *)0x0)) {
                    // WARNING: Could not recover jumptable at 0x000140849370. Too many branches
                    // WARNING: Treating indirect jump as call
    (**(code **)(*plVar3 + 0x18))(plVar3,0x61,*(code **)(*plVar3 + 0x18));
    return;
  }
  return;
}

