
// WARNING: Instruction at (ram,0x000140b3d5fc) overlaps instruction at (ram,0x000140b3d5f7)
// 
// WARNING: Removing unreachable block (ram,0x000140b3d5ca)
// WARNING: Removing unreachable block (ram,0x000140b3d5e1)
// WARNING: Removing unreachable block (ram,0x000140b3d5e3)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140b3d4a0(undefined8 param_1,undefined4 *param_2)

{
  longlong lVar1;
  ulonglong uVar2;
  ulonglong uVar3;
  uint local_res18 [2];
  byte abStackX_20 [8];
  ulonglong uStack_28;
  ulonglong uStack_20;
  ulonglong auStack_18 [2];
  
  lVar1 = FUN_140c5c980(param_1,0);
  if (lVar1 != 0) {
    func_0x000140789e40(&uStack_20,auStack_18,abStackX_20,local_res18);
    uVar3 = *(ulonglong *)(lVar1 + 0x110 + (ulonglong)local_res18[0] * 8);
    auStack_18[0] = uVar3 & auStack_18[0];
    auStack_18[0] = auStack_18[0] - (auStack_18[0] >> 1 & 0x5555555555555555);
    uVar2 = (auStack_18[0] >> 2 & 0x3333333333333333) + (auStack_18[0] & 0x3333333333333333);
    uVar2 = *(ulonglong *)
             (*(longlong *)(lVar1 + 0x80) +
             ((((uVar2 >> 4) + uVar2 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
             (ulonglong)*(byte *)((ulonglong)local_res18[0] + 0x130 + lVar1)) * 8);
    uStack_28 = ((uVar2 >> 0x38 | uVar2 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
    func_0x000140543440(&uStack_28);
    uVar3 = (uStack_28 << 0x2b | uStack_28 >> 0x15) &
            (longlong)-(int)((uVar3 & uStack_20) >> (abStackX_20[0] & 0x3f));
    if (uVar3 != 0) {
      FUN_140788b60(uVar3,*param_2,param_2[1]);
    }
  }
  return;
}

