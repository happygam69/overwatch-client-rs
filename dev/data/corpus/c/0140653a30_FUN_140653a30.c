
// WARNING: Instruction at (ram,0x000140653b4d) overlaps instruction at (ram,0x000140653b4b)
// 
// WARNING: Removing unreachable block (ram,0x000140653b7d)
// WARNING: Removing unreachable block (ram,0x000140653b62)
// WARNING: Removing unreachable block (ram,0x000140653b4b)
// WARNING: Removing unreachable block (ram,0x000140653b74)
// WARNING: Removing unreachable block (ram,0x000140653b4d)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140653a30(longlong param_1,longlong param_2)

{
  code *pcVar1;
  ulonglong uVar2;
  ulonglong uVar3;
  uint local_res8 [2];
  byte local_res10 [8];
  ulonglong local_res18;
  ulonglong local_res20;
  ulonglong local_38 [3];
  
  pcVar1 = (code *)**(undefined8 **)(param_1 + 0x18);
  func_0x000140c7b380(&local_res20,local_38,local_res10,local_res8);
  uVar2 = *(ulonglong *)(param_2 + 0x110 + (ulonglong)local_res8[0] * 8);
  local_38[0] = uVar2 & local_38[0];
  local_38[0] = local_38[0] - (local_38[0] >> 1 & 0x5555555555555555);
  uVar3 = (local_38[0] >> 2 & 0x3333333333333333) + (local_38[0] & 0x3333333333333333);
  uVar3 = *(ulonglong *)
           (*(longlong *)(param_2 + 0x80) +
           ((((uVar3 >> 4) + uVar3 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + param_2)) * 8);
  local_res18 = ((uVar3 >> 0x38 | uVar3 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
  func_0x000140543440();
  (*pcVar1)(param_1 + 0x18,
            (local_res18 << 0x2b | local_res18 >> 0x15) &
            (longlong)-(int)((uVar2 & local_res20) >> (local_res10[0] & 0x3f)));
  return;
}

