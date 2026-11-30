
// WARNING: Instruction at (ram,0x0001406576ba) overlaps instruction at (ram,0x0001406576b9)
// 
// WARNING: Control flow encountered bad instruction data
// WARNING: Removing unreachable block (ram,0x000140652bc6)
// WARNING: Removing unreachable block (ram,0x000140652bb6)
// WARNING: Removing unreachable block (ram,0x000140652bc2)
// WARNING: Removing unreachable block (ram,0x000140652bea)
// WARNING: Removing unreachable block (ram,0x000140652bca)
// WARNING: Removing unreachable block (ram,0x00014066e62d)
// WARNING: Removing unreachable block (ram,0x000140652bd0)
// WARNING: Removing unreachable block (ram,0x000140652bdb)
// WARNING: Removing unreachable block (ram,0x00014065766b)
// WARNING: Removing unreachable block (ram,0x0001406576a5)
// WARNING: Removing unreachable block (ram,0x00014065766d)
// WARNING: Removing unreachable block (ram,0x0001406576ab)
// WARNING: Removing unreachable block (ram,0x0001406576ae)
// WARNING: Removing unreachable block (ram,0x0001406576b0)
// WARNING: Removing unreachable block (ram,0x0001406576b2)
// WARNING: Removing unreachable block (ram,0x0001406576b8)
// WARNING: Removing unreachable block (ram,0x0001406576cc)
// WARNING: Removing unreachable block (ram,0x0001406576e7)
// WARNING: Removing unreachable block (ram,0x0001406576ff)
// WARNING: Removing unreachable block (ram,0x00014065789e)
// WARNING: Removing unreachable block (ram,0x000140657708)
// WARNING: Removing unreachable block (ram,0x000140657720)
// WARNING: Removing unreachable block (ram,0x000140657749)
// WARNING: Removing unreachable block (ram,0x000140657881)
// WARNING: Removing unreachable block (ram,0x00014065788a)
// WARNING: Removing unreachable block (ram,0x000140657756)
// WARNING: Removing unreachable block (ram,0x000140657770)
// WARNING: Removing unreachable block (ram,0x000140657778)
// WARNING: Removing unreachable block (ram,0x00014065779e)
// WARNING: Removing unreachable block (ram,0x0001406577ba)
// WARNING: Removing unreachable block (ram,0x0001406577ae)
// WARNING: Removing unreachable block (ram,0x0001406577c2)
// WARNING: Removing unreachable block (ram,0x0001406577c8)
// WARNING: Removing unreachable block (ram,0x0001406577d8)
// WARNING: Removing unreachable block (ram,0x0001406577f0)
// WARNING: Removing unreachable block (ram,0x000140657816)
// WARNING: Removing unreachable block (ram,0x00014065781d)
// WARNING: Removing unreachable block (ram,0x000140657830)
// WARNING: Removing unreachable block (ram,0x000140657855)
// WARNING: Removing unreachable block (ram,0x000140657859)
// WARNING: Removing unreachable block (ram,0x000140657892)
// WARNING: Removing unreachable block (ram,0x00014065770e)
// WARNING: Removing unreachable block (ram,0x00014065771b)
// WARNING: Removing unreachable block (ram,0x0001406578a7)
// WARNING: Removing unreachable block (ram,0x0001406578af)
// WARNING: Removing unreachable block (ram,0x0001406576c8)
// WARNING: Removing unreachable block (ram,0x0001406576ce)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

longlong * FUN_140652b60(longlong *param_1,longlong param_2)

{
  byte bVar1;
  longlong lVar2;
  byte *pbVar3;
  longlong local_res8;
  
  *(undefined4 *)(param_1 + 2) = 0x7fffffff;
  *(undefined4 *)((longlong)param_1 + 0x14) = 0x7fffffff;
  pbVar3 = (byte *)func_0x000140789e60();
  bVar1 = *pbVar3;
  local_res8 = ((ulonglong)DAT_143848113 ^
                (*(ulonglong *)(param_2 + 0xb0) >> 0x17 | *(ulonglong *)(param_2 + 0xb0) << 0x29) ^
                *(ulonglong *)(_DAT_143b79598 + 0x4c) ^ 0x86779f8c87e4f016) + 0x309bbf8525c62fd2;
  func_0x000140543370(&local_res8);
  *param_1 = (ulonglong)bVar1 * 0x10 + local_res8;
  lVar2 = *(longlong *)(param_2 + 0xf0);
  pbVar3 = (byte *)func_0x000140789e60(&local_res8);
  param_1[1] = (ulonglong)*pbVar3 * 0x10 + lVar2;
  return param_1;
}

