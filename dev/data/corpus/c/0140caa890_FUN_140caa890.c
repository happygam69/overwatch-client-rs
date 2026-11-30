
// WARNING: Instruction at (ram,0x000140caa9f8) overlaps instruction at (ram,0x000140caa9f6)
// 
// WARNING: Removing unreachable block (ram,0x000140caa9fa)
// WARNING: Removing unreachable block (ram,0x000140caaa03)
// WARNING: Removing unreachable block (ram,0x000140caa9ea)
// WARNING: Removing unreachable block (ram,0x000140cab172)
// WARNING: Removing unreachable block (ram,0x000140caa9fc)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// WARNING: Restarted to delay deadcode elimination for space: stack

void FUN_140caa890(longlong param_1)

{
  ulonglong uVar1;
  ulonglong uVar2;
  ulonglong uVar3;
  undefined8 uVar4;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dd;
  undefined1 auStack_b8 [32];
  uint local_98;
  byte local_94 [4];
  ulonglong local_90;
  ulonglong uStack_88;
  ulonglong local_80;
  float fStack_78;
  float fStack_74;
  float local_70;
  float fStack_6c;
  float fStack_68;
  float fStack_64;
  float local_60;
  float fStack_5c;
  undefined4 uStack_58;
  undefined8 uStack_48;
  undefined8 local_40;
  float fStack_38;
  float fStack_34;
  float local_30;
  float fStack_2c;
  undefined4 uStack_28;
  undefined4 uStack_24;
  ulonglong local_18;
  
  local_18 = _DAT_143ac5f40 ^ (ulonglong)auStack_b8;
  uVar2 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar2 = (uVar2 >> 0x22 | uVar2 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar3 = uVar2 >> 0x2b | uVar2 << 0x15;
  func_0x000142018990(&uStack_88,&local_80,local_94,&local_98);
  uVar2 = *(ulonglong *)(uVar3 + 0x110 + (ulonglong)local_98 * 8);
  local_80 = uVar2 & local_80;
  local_80 = local_80 - (local_80 >> 1 & 0x5555555555555555);
  uVar1 = (local_80 >> 2 & 0x3333333333333333) + (local_80 & 0x3333333333333333);
  uVar1 = *(ulonglong *)
           (*(longlong *)(uVar3 + 0x80) +
           ((((uVar1 >> 4) + uVar1 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_98 + 0x130 + uVar3)) * 8);
  local_90 = ((uVar1 >> 0x38 | uVar1 << 8) + 0x4d79452d486f9431 ^
              *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
             (ulonglong)DAT_1438480f3;
  func_0x000140543440();
  uVar2 = (local_90 << 0x2b | local_90 >> 0x15) &
          (longlong)-(int)((uVar2 & uStack_88) >> (local_94[0] & 0x3f));
  if ((uVar2 != 0) && (*(longlong *)(param_1 + 0x1ad8) != 0)) {
    fStack_38 = 0.0;
    fStack_34 = 0.0;
    local_30 = 0.0;
    fStack_2c = 0.0;
    uStack_48 = 0;
    local_40 = 0;
    uStack_28 = 0;
    uStack_24 = 0xffffffff;
    func_0x000142cbcea0(*(longlong *)(param_1 + 0x1ad8),&uStack_48);
    uVar4 = func_0x000142cbcec0(*(undefined8 *)(param_1 + 0x1ad8));
    fStack_74 = (float)((ulonglong)uVar4 >> 0x20);
    fStack_68 = (float)uVar4 + fStack_38;
    fStack_64 = fStack_74 + fStack_34;
    local_60 = extraout_XMM0_Dc + local_30;
    fStack_5c = extraout_XMM0_Dd + fStack_2c;
    fStack_78 = (float)uVar4 + (float)uStack_48;
    fStack_74 = fStack_74 + uStack_48._4_4_;
    local_70 = extraout_XMM0_Dc + (float)local_40;
    fStack_6c = extraout_XMM0_Dd + local_40._4_4_;
    uStack_58 = uStack_28;
    func_0x0001420173f0(uVar2,&fStack_78);
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_18 ^ (ulonglong)auStack_b8);
}

