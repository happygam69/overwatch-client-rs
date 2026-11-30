
// WARNING: Instruction at (ram,0x000140cbac7a) overlaps instruction at (ram,0x000140cbac79)
// 
// WARNING: Removing unreachable block (ram,0x000140cbac67)
// WARNING: Removing unreachable block (ram,0x000140cbac59)
// WARNING: Removing unreachable block (ram,0x000140cbac7c)
// WARNING: Removing unreachable block (ram,0x000140cbac6d)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// WARNING: Restarted to delay deadcode elimination for space: stack

void FUN_140cbab20(longlong param_1,undefined2 param_2)

{
  ulonglong uVar1;
  ulonglong uVar2;
  ulonglong uVar3;
  uint local_res8 [4];
  byte local_res18 [8];
  ulonglong local_res20;
  ulonglong local_28;
  ulonglong local_20;
  
  uVar2 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar2 = (uVar2 >> 0x22 | uVar2 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar3 = uVar2 >> 0x2b | uVar2 << 0x15;
  func_0x000142018990(&local_28,&local_20,local_res18,local_res8);
  uVar2 = *(ulonglong *)(uVar3 + 0x110 + (ulonglong)local_res8[0] * 8);
  local_20 = uVar2 & local_20;
  local_20 = local_20 - (local_20 >> 1 & 0x5555555555555555);
  uVar1 = (local_20 >> 2 & 0x3333333333333333) + (local_20 & 0x3333333333333333);
  uVar1 = *(ulonglong *)
           (*(longlong *)(uVar3 + 0x80) +
           ((((uVar1 >> 4) + uVar1 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + uVar3)) * 8);
  local_res20 = ((uVar1 >> 0x38 | uVar1 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
  func_0x000140543440();
  uVar2 = (local_res20 << 0x2b | local_res20 >> 0x15) &
          (longlong)-(int)((uVar2 & local_28) >> (local_res18[0] & 0x3f));
  if (uVar2 != 0) {
    *(undefined2 *)(uVar2 + 0xbc) = param_2;
  }
  return;
}

