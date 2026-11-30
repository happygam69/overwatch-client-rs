
// WARNING: Instruction at (ram,0x000140cbc1bc) overlaps instruction at (ram,0x000140cbc1b9)
// 
// WARNING: Control flow encountered bad instruction data
// WARNING: Removing unreachable block (ram,0x000140cbc1b9)
// WARNING: Removing unreachable block (ram,0x000140cd7d58)
// WARNING: Removing unreachable block (ram,0x000140cbc1bf)
// WARNING: Removing unreachable block (ram,0x000140cbc1c5)
// WARNING: Removing unreachable block (ram,0x000140cbc1c8)
// WARNING: Removing unreachable block (ram,0x000140cbc1c9)
// WARNING: Removing unreachable block (ram,0x000140cbc1ca)
// WARNING: Removing unreachable block (ram,0x000140cbc1d5)
// WARNING: Removing unreachable block (ram,0x000140cbc1bc)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cbc050(longlong param_1,undefined4 param_2,undefined8 param_3)

{
  ulonglong uVar1;
  longlong *plVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  uint local_res8 [2];
  byte local_res20 [8];
  ulonglong local_48;
  ulonglong local_40;
  ulonglong local_38;
  undefined4 local_30;
  undefined2 local_2c;
  undefined4 local_2a;
  undefined2 local_26;
  undefined4 local_24;
  undefined2 local_20;
  
  local_20 = 0x100;
  local_30 = 0;
  local_2a = 0;
  local_24 = 0;
  local_2c = 0;
  local_26 = 0;
  uVar3 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar3 = (uVar3 >> 0x22 | uVar3 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar4 = uVar3 >> 0x2b | uVar3 << 0x15;
  func_0x000140d4d010(&local_40,&local_38,local_res20,local_res8);
  uVar3 = *(ulonglong *)(uVar4 + 0x110 + (ulonglong)local_res8[0] * 8);
  local_38 = uVar3 & local_38;
  local_38 = local_38 - (local_38 >> 1 & 0x5555555555555555);
  uVar1 = (local_38 >> 2 & 0x3333333333333333) + (local_38 & 0x3333333333333333);
  uVar1 = *(ulonglong *)
           (*(longlong *)(uVar4 + 0x80) +
           ((((uVar1 >> 4) + uVar1 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + uVar4)) * 8);
  local_48 = ((uVar1 >> 0x38 | uVar1 << 8) + 0x4d79452d486f9431 ^
              *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
             (ulonglong)DAT_1438480f3;
  func_0x000140543440(&local_48);
  plVar2 = (longlong *)
           ((local_48 << 0x2b | local_48 >> 0x15) &
           (longlong)-(int)((uVar3 & local_40) >> (local_res20[0] & 0x3f)));
  if (plVar2 != (longlong *)0x0) {
    (**(code **)(*plVar2 + 0x50))(plVar2,&local_30);
  }
  FUN_140cbb260(param_1,&local_30,param_2,param_3);
  return;
}

