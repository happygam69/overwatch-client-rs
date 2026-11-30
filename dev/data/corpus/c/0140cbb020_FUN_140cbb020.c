
// WARNING: Instruction at (ram,0x000140cbb176) overlaps instruction at (ram,0x000140cbb172)
// 
// WARNING: Removing unreachable block (ram,0x000140cbb1c9)
// WARNING: Removing unreachable block (ram,0x000140cbb176)
// WARNING: Removing unreachable block (ram,0x000140cbb1e0)
// WARNING: Removing unreachable block (ram,0x000140cbb1dd)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_140cbb020(longlong param_1,char param_2,char param_3,char param_4)

{
  uint uVar1;
  ulonglong in_RAX;
  ulonglong uVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  int iVar5;
  float fVar6;
  byte abStackX_8 [8];
  uint auStackX_18 [2];
  ulonglong uStack_20;
  ulonglong auStack_18 [2];
  
  if (param_3 == '\0') {
    if (((param_2 == '\0') || (param_4 == '\0')) || ((*(uint *)(param_1 + 0x10d0) & 0x80000c) != 0))
    goto LAB_140cbb24a;
    uVar1 = *(uint *)(param_1 + 0x1520);
    in_RAX = (ulonglong)uVar1;
    if (((uVar1 != _DAT_1441880e8) &&
        (in_RAX = (ulonglong)(uVar1 & 0x1fffffff), (uVar1 & 0x1fffffff) != 0x1fffffff)) ||
       (fVar6 = *(float *)(param_1 + 0x494) * 0.5,
       *(float *)(param_1 + 0x5f4) <= fVar6 && fVar6 != *(float *)(param_1 + 0x5f4)))
    goto LAB_140cbb24a;
  }
  uVar3 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar3 = (uVar3 >> 0x22 | uVar3 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar4 = uVar3 >> 0x2b | uVar3 << 0x15;
  func_0x000140d4d010(&uStack_20,auStack_18,abStackX_8,auStackX_18);
  uVar3 = *(ulonglong *)(uVar4 + 0x110 + (ulonglong)auStackX_18[0] * 8);
  auStack_18[0] = uVar3 & auStack_18[0];
  auStack_18[0] = auStack_18[0] - (auStack_18[0] >> 1 & 0x5555555555555555);
  uVar2 = (auStack_18[0] >> 2 & 0x3333333333333333) + (auStack_18[0] & 0x3333333333333333);
  uVar2 = *(ulonglong *)
           (*(longlong *)(uVar4 + 0x80) +
           ((((uVar2 >> 4) + uVar2 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)auStackX_18[0] + 0x130 + uVar4)) * 8);
  uVar4 = ((uVar2 >> 0x38 | uVar2 << 8) + 0x4d79452d486f9431 ^
           *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91;
  uVar2 = (ulonglong)DAT_1438480f3;
  func_0x000140543440();
  iVar5 = -(int)((uVar3 & uStack_20) >> (abStackX_8[0] & 0x3f));
  in_RAX = (ulonglong)iVar5;
  uVar3 = ((uVar4 ^ uVar2) << 0x2b | uVar4 >> 0x15) & in_RAX;
  if (uVar3 == 0) {
    return CONCAT71((int7)(int3)((uint)iVar5 >> 8),1);
  }
  if ((*(char *)(uVar3 + 0xd41) == '\0') &&
     ((in_RAX = uVar3 + 0xc60, in_RAX == 0 || ((*(byte *)(uVar3 + 0xc90) & 1) == 0)))) {
    return (ulonglong)
           CONCAT31((int3)((uint)*(int *)(param_1 + 0x10d8) >> 8),
                    *(int *)(uVar3 + 0x60) == *(int *)(param_1 + 0x10d8));
  }
LAB_140cbb24a:
  return in_RAX & 0xffffffffffffff00;
}

