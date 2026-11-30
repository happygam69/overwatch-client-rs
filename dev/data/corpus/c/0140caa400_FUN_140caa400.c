
// WARNING: Instruction at (ram,0x000140caa555) overlaps instruction at (ram,0x000140caa553)
// 
// WARNING: Removing unreachable block (ram,0x000140caa557)
// WARNING: Removing unreachable block (ram,0x000140caa535)
// WARNING: Removing unreachable block (ram,0x000140cbfe89)
// WARNING: Removing unreachable block (ram,0x000140caa54d)
// WARNING: Removing unreachable block (ram,0x000140cab9cb)
// WARNING: Removing unreachable block (ram,0x000140caba59)
// WARNING: Removing unreachable block (ram,0x000140caba7b)
// WARNING: Removing unreachable block (ram,0x000140caba8e)
// WARNING: Removing unreachable block (ram,0x000140caba46)
// WARNING: Removing unreachable block (ram,0x000140cabaca)
// WARNING: Removing unreachable block (ram,0x000140caa559)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_140caa400(longlong param_1)

{
  ulonglong uVar1;
  ulonglong uVar2;
  ulonglong uVar3;
  uint local_res8 [2];
  byte local_res10 [8];
  ulonglong local_res18;
  ulonglong local_res20;
  ulonglong local_28 [3];
  
  uVar2 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar2 = (uVar2 >> 0x22 | uVar2 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar3 = uVar2 >> 0x2b | uVar2 << 0x15;
  func_0x000142018990(&local_res20,local_28,local_res10,local_res8);
  uVar2 = *(ulonglong *)(uVar3 + 0x110 + (ulonglong)local_res8[0] * 8);
  local_28[0] = uVar2 & local_28[0];
  local_28[0] = local_28[0] - (local_28[0] >> 1 & 0x5555555555555555);
  uVar1 = (local_28[0] >> 2 & 0x3333333333333333) + (local_28[0] & 0x3333333333333333);
  uVar1 = *(ulonglong *)
           (*(longlong *)(uVar3 + 0x80) +
           ((((uVar1 >> 4) + uVar1 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + uVar3)) * 8);
  local_res18 = ((uVar1 >> 0x38 | uVar1 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
  func_0x000140543440();
  uVar2 = (ulonglong)-(int)((uVar2 & local_res20) >> (local_res10[0] & 0x3f));
  if (((local_res18 << 0x2b | local_res18 >> 0x15) & uVar2) != 0) {
    uVar2 = func_0x000142011a00();
  }
  return uVar2;
}

