
// WARNING: Control flow encountered bad instruction data
// WARNING: Instruction at (ram,0x00014065445e) overlaps instruction at (ram,0x000140654457)
// 
// WARNING: Removing unreachable block (ram,0x00014065446a)
// WARNING: Removing unreachable block (ram,0x000140654475)
// WARNING: Removing unreachable block (ram,0x000140668203)
// WARNING: Removing unreachable block (ram,0x00014065445e)
// WARNING: Removing unreachable block (ram,0x00014065448b)
// WARNING: Removing unreachable block (ram,0x00014065448d)
// WARNING: Removing unreachable block (ram,0x0001406544eb)
// WARNING: Removing unreachable block (ram,0x00014065449a)
// WARNING: Removing unreachable block (ram,0x0001406544b5)
// WARNING: Removing unreachable block (ram,0x000140654516)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_140654420(longlong param_1)

{
  ulonglong uVar1;
  ulonglong local_res8 [4];
  
                    // WARNING: Bad instruction - Truncating control flow here
  local_res8[0] =
       ((ulonglong)DAT_14384870c ^
       *(ulonglong *)
        ((*(longlong *)(param_1 + 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481) + 0x260) ^
       *(ulonglong *)(_DAT_143b79598 + 0x1b4)) + 0x972f967bbf1b6f34;
  func_0x0001405434f0(local_res8);
                    // WARNING: Bad instruction - Truncating control flow here
  uVar1 = (local_res8[0] << 0x2c | local_res8[0] >> 0x14) ^ 0xe5b0505f170a8f0b;
  (**(code **)(*(longlong *)(uVar1 >> 0x3b | uVar1 << 5) + 0x10))();
  return 1;
}

