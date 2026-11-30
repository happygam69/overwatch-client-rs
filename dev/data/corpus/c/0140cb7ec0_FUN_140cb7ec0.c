
// WARNING: Control flow encountered bad instruction data
// WARNING: Instruction at (ram,0x000140cb82bc) overlaps instruction at (ram,0x000140cb82b8)
// 
// WARNING: Removing unreachable block (ram,0x000140cb7fe9)
// WARNING: Removing unreachable block (ram,0x000140cb7fdb)
// WARNING: Removing unreachable block (ram,0x000140cb7ff3)
// WARNING: Removing unreachable block (ram,0x000140cb813c)
// WARNING: Removing unreachable block (ram,0x000140cc9493)
// WARNING: Removing unreachable block (ram,0x000140cb8142)
// WARNING: Removing unreachable block (ram,0x000140cbfa77)
// WARNING: Removing unreachable block (ram,0x000140cbfa80)
// WARNING: Removing unreachable block (ram,0x000140cbfa90)
// WARNING: Removing unreachable block (ram,0x000140cbfbad)
// WARNING: Removing unreachable block (ram,0x000140cbfae0)
// WARNING: Removing unreachable block (ram,0x000140cbfaf7)
// WARNING: Removing unreachable block (ram,0x000140cbfafa)
// WARNING: Removing unreachable block (ram,0x000140cbfafc)
// WARNING: Removing unreachable block (ram,0x000140cbfb57)
// WARNING: Removing unreachable block (ram,0x000140cbfb5b)
// WARNING: Removing unreachable block (ram,0x000140cbfb88)
// WARNING: Removing unreachable block (ram,0x000140cbfc06)
// WARNING: Removing unreachable block (ram,0x000140cbfb92)
// WARNING: Removing unreachable block (ram,0x000140cbfbc3)
// WARNING: Removing unreachable block (ram,0x000140cbfb9c)
// WARNING: Removing unreachable block (ram,0x000140cbfbc7)
// WARNING: Removing unreachable block (ram,0x000140cbfc4c)
// WARNING: Removing unreachable block (ram,0x000140cbfc57)
// WARNING: Removing unreachable block (ram,0x000140cbfc68)
// WARNING: Removing unreachable block (ram,0x000140cbfc78)
// WARNING: Removing unreachable block (ram,0x000140cbfc7c)
// WARNING: Removing unreachable block (ram,0x000140cbfc81)
// WARNING: Removing unreachable block (ram,0x000140cbfc8c)
// WARNING: Removing unreachable block (ram,0x000140cbfc91)
// WARNING: Removing unreachable block (ram,0x000140cbfc99)
// WARNING: Removing unreachable block (ram,0x000140cbfca0)
// WARNING: Removing unreachable block (ram,0x000140cbfcaa)
// WARNING: Removing unreachable block (ram,0x000140cbfca5)
// WARNING: Removing unreachable block (ram,0x000140cbfcad)
// WARNING: Removing unreachable block (ram,0x000140cbfcd9)
// WARNING: Removing unreachable block (ram,0x000140cbfce2)
// WARNING: Removing unreachable block (ram,0x000140cbfd12)
// WARNING: Removing unreachable block (ram,0x000140cbff6a)
// WARNING: Removing unreachable block (ram,0x000140cbffbe)
// WARNING: Removing unreachable block (ram,0x000140cbffc7)
// WARNING: Removing unreachable block (ram,0x000140cbfff6)
// WARNING: Removing unreachable block (ram,0x000140cc002c)
// WARNING: Removing unreachable block (ram,0x000140cc0059)
// WARNING: Removing unreachable block (ram,0x000140cc00b6)
// WARNING: Removing unreachable block (ram,0x000140cc00fc)
// WARNING: Removing unreachable block (ram,0x000140cc0112)
// WARNING: Removing unreachable block (ram,0x000140cb8158)
// WARNING: Removing unreachable block (ram,0x000140cb82e5)
// WARNING: Removing unreachable block (ram,0x000140cb82e7)
// WARNING: Removing unreachable block (ram,0x000140cb8352)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// WARNING: Restarted to delay deadcode elimination for space: stack

undefined8 * FUN_140cb7ec0(undefined8 *param_1,longlong param_2,longlong param_3)

{
  byte bVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  int *piVar5;
  undefined8 uVar6;
  int iVar7;
  ulonglong *puVar8;
  ulonglong uVar9;
  ulonglong uVar10;
  bool bVar11;
  float10 in_ST0;
  uint local_res10 [4];
  byte local_res20 [8];
  ulonglong local_a8 [2];
  ulonglong local_98;
  ulonglong local_90;
  undefined1 auStack_88 [16];
  undefined1 auStack_78 [64];
  
  func_0x000142001f80(&local_98,&local_90,local_res20,local_res10);
  uVar10 = *(ulonglong *)(param_2 + 0x110 + (ulonglong)local_res10[0] * 8) & local_90;
  uVar10 = uVar10 - (uVar10 >> 1 & 0x5555555555555555);
  uVar10 = (uVar10 >> 2 & 0x3333333333333333) + (uVar10 & 0x3333333333333333);
  uVar10 = *(ulonglong *)
            (*(longlong *)(param_2 + 0x80) +
            ((((uVar10 >> 4) + uVar10 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)local_res10[0] + 0x130 + param_2)) * 8);
  puVar8 = local_a8;
  local_a8[0] = ((uVar10 >> 0x38 | uVar10 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
  func_0x000140543440();
  if (((longlong)(*(int *)((longlong)puVar8 + (longlong)param_1 * 4 + 0x694b71a9) * 0x48ba74b8) &
      (local_a8[0] << 0x2b | local_a8[0] >> 0x15)) == 0) {
    *param_1 = 0;
    param_1[1] = 0;
  }
  else {
    func_0x000140ca9220(&local_90,&local_98,local_res20,local_res10);
    uVar10 = *(ulonglong *)(param_2 + 0x110 + (ulonglong)local_res10[0] * 8);
    uVar9 = uVar10 & local_98;
    uVar10 = uVar10 & local_90;
    bVar1 = local_res20[0] & 0x3f;
    uVar9 = uVar9 - (uVar9 >> 1 & 0x5555555555555555);
    uVar9 = (uVar9 >> 2 & 0x3333333333333333) + (uVar9 & 0x3333333333333333);
    uVar9 = *(ulonglong *)
             (*(longlong *)(param_2 + 0x80) +
             ((((uVar9 >> 4) + uVar9 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
             (ulonglong)*(byte *)((ulonglong)local_res10[0] + 0x130 + param_2)) * 8);
    local_a8[0] = ((uVar9 >> 0x38 | uVar9 << 8) + 0x4d79452d486f9431 ^
                   *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91
                  ^ (ulonglong)DAT_1438480f3;
    func_0x000140543440();
    uVar10 = (local_a8[0] << 0x2b | local_a8[0] >> 0x15) & (longlong)-(int)(uVar10 >> bVar1);
    if ((uVar10 != 0) && ((param_3 != 0 || (param_3 = uVar10 + 0x10d0, param_3 != 0)))) {
                    // WARNING: Subroutine does not return
      FUN_140c9e670(param_3,auStack_88);
    }
    func_0x000142001f80(&local_90,&local_98,local_res20,local_res10);
    uVar10 = *(ulonglong *)(param_2 + 0x110 + (ulonglong)local_res10[0] * 8);
    local_98 = local_98 & uVar10;
    local_98 = local_98 - (local_98 >> 1 & 0x5555555555555555);
    uVar9 = (local_98 >> 2 & 0x3333333333333333) + (local_98 & 0x3333333333333333);
    uVar9 = *(ulonglong *)
             (*(longlong *)(param_2 + 0x80) +
             ((((uVar9 >> 4) + uVar9 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
             (ulonglong)*(byte *)((ulonglong)local_res10[0] + 0x130 + param_2)) * 8);
    iVar7 = (int)local_a8;
    local_a8[0] = ((uVar9 >> 0x38 | uVar9 << 8) + 0x4d79452d486f9431 ^
                   *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91
                  ^ (ulonglong)DAT_1438480f3;
    bVar11 = (POPCOUNT(local_a8[0] & 0xff) & 1U) == 0;
    piVar5 = (int *)func_0x000140543440();
    if (bVar11) {
      if (!bVar11) {
        iVar7 = iVar7 + 0x24eb57ee;
        uVar6 = func_0x000140cbb066();
        piVar5 = (int *)CONCAT71((int7)((ulonglong)uVar6 >> 8),0x75);
        if (0x21 < iVar7) {
                    // WARNING: Bad instruction - Truncating control flow here
          halt_baddata();
        }
code_r0x000140cb82d5:
        *(short *)((ulonglong)((int)piVar5 + 0x7c067a90) - 0x75) = (short)in_ST0;
        func_0x0001248ccb10();
                    // WARNING: Bad instruction - Truncating control flow here
        halt_baddata();
                    // WARNING: Bad instruction - Truncating control flow here
      }
    }
    else if (bVar11) {
      *piVar5 = *piVar5 + (int)piVar5;
      goto code_r0x000140cb82d5;
    }
    uVar10 = (local_a8[0] << 0x2b | local_a8[0] >> 0x15) &
             (longlong)-(int)((local_90 & uVar10) >> (local_res20[0] & 0x3f));
    if (*(longlong *)(uVar10 + 0x298) != 0) {
                    // WARNING: Subroutine does not return
      FUN_141ffab90(uVar10,auStack_78);
    }
    uVar2 = *(undefined4 *)(uVar10 + 0xf4);
    uVar3 = *(undefined4 *)(uVar10 + 0xf8);
    uVar4 = *(undefined4 *)(uVar10 + 0xfc);
    *(undefined4 *)param_1 = *(undefined4 *)(uVar10 + 0xf0);
    *(undefined4 *)((longlong)param_1 + 4) = uVar2;
    *(undefined4 *)(param_1 + 1) = uVar3;
    *(undefined4 *)((longlong)param_1 + 0xc) = uVar4;
  }
  return param_1;
}

