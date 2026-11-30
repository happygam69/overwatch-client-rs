// FUN_14209aed0 undefined FUN_14209aed0(void)
// size 194
// callers: []
// callees: [{"name": "FUN_1407a2610", "address": "1407a2610"}]


// WARNING: Instruction at (ram,0x0001420ab44e) overlaps instruction at (ram,0x0001420ab449)
// 
// WARNING: Control flow encountered bad instruction data
// WARNING: Removing unreachable block (ram,0x00014209b0d2)
// WARNING: Removing unreachable block (ram,0x00014209b0c0)
// WARNING: Removing unreachable block (ram,0x00014209af7d)
// WARNING: Removing unreachable block (ram,0x00014209af8d)
// WARNING: Removing unreachable block (ram,0x00014209af90)
// WARNING: Removing unreachable block (ram,0x00014209b0d7)
// WARNING: Removing unreachable block (ram,0x00014209b0a9)
// WARNING: Removing unreachable block (ram,0x00014209b0b4)
// WARNING: Removing unreachable block (ram,0x0001420ab449)
// WARNING: Removing unreachable block (ram,0x0001420ab452)
// WARNING: Removing unreachable block (ram,0x0001420ab487)
// WARNING: Removing unreachable block (ram,0x0001420ab490)
// WARNING: Removing unreachable block (ram,0x0001420ab4e3)
// WARNING: Removing unreachable block (ram,0x0001420ab4e8)
// WARNING: Removing unreachable block (ram,0x0001420ab49a)
// WARNING: Removing unreachable block (ram,0x0001420ab4a6)
// WARNING: Removing unreachable block (ram,0x0001420ab4ab)
// WARNING: Removing unreachable block (ram,0x0001420ab4d0)
// WARNING: Removing unreachable block (ram,0x0001420ab4f9)
// WARNING: Removing unreachable block (ram,0x0001420ab4de)
// WARNING: Removing unreachable block (ram,0x0001420ab4fc)
// WARNING: Removing unreachable block (ram,0x0001420ab509)
// WARNING: Removing unreachable block (ram,0x0001420ab522)
// WARNING: Removing unreachable block (ram,0x0001420ab532)
// WARNING: Removing unreachable block (ram,0x0001420ab537)
// WARNING: Removing unreachable block (ram,0x0001420ab539)
// WARNING: Removing unreachable block (ram,0x0001420ab54a)
// WARNING: Removing unreachable block (ram,0x0001420ab583)
// WARNING: Removing unreachable block (ram,0x0001420ab586)
// WARNING: Removing unreachable block (ram,0x0001420ab5d8)
// WARNING: Removing unreachable block (ram,0x0001420ab5dd)
// WARNING: Removing unreachable block (ram,0x0001420ab590)
// WARNING: Removing unreachable block (ram,0x0001420ab59c)
// WARNING: Removing unreachable block (ram,0x0001420ab5a1)
// WARNING: Removing unreachable block (ram,0x0001420ab5c6)
// WARNING: Removing unreachable block (ram,0x0001420ab5f1)
// WARNING: Removing unreachable block (ram,0x0001420ab5d4)
// WARNING: Removing unreachable block (ram,0x0001420ab5f3)
// WARNING: Removing unreachable block (ram,0x0001420ab600)
// WARNING: Removing unreachable block (ram,0x0001420ab615)
// WARNING: Removing unreachable block (ram,0x0001420ab642)
// WARNING: Removing unreachable block (ram,0x0001420ab647)
// WARNING: Removing unreachable block (ram,0x0001420ab658)
// WARNING: Removing unreachable block (ram,0x0001420ab673)
// WARNING: Removing unreachable block (ram,0x0001420ab682)
// WARNING: Removing unreachable block (ram,0x0001420ab68f)
// WARNING: Removing unreachable block (ram,0x0001420ab604)
// WARNING: Removing unreachable block (ram,0x0001420ab440)
// WARNING: Removing unreachable block (ram,0x0001420ab44e)
// WARNING: Removing unreachable block (ram,0x00014209b0d4)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_14209aed0(longlong param_1,longlong param_2,undefined8 param_3)

{
  uint uVar1;
  longlong lVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  uint *puVar5;
  uint *puVar6;
  ulonglong uVar7;
  longlong lVar8;
  uint auStackX_8 [2];
  byte abStackX_10 [8];
  int aiStackX_20 [2];
  ulonglong uStack_d0;
  ulonglong auStack_c8 [6];
  longlong alStack_98 [2];
  undefined4 uStack_88;
  longlong lStack_80;
  undefined8 uStack_78;
  undefined8 uStack_70;
  undefined2 uStack_68;
  undefined2 uStack_66;
  
  if (*(char *)(param_2 + 8) != '\0') {
                    // WARNING: Subroutine does not return
    FUN_1407a2610(param_2 + 0xc);
  }
  uVar4 = (*(ulonglong *)(param_2 + 0x18) ^ 0x73cc01350b9bc072) + 0x704e4dbd364c5bd3;
  lVar8 = 0;
  uVar4 = uVar4 >> 0x26 | uVar4 * 0x4000000;
  lVar2 = (ulonglong)(*(uint *)(param_1 + 0x10) & 0xfff) * 0x10;
  uVar1 = *(uint *)(lVar2 + 0x18317a531d116c14 + uVar4);
  if (uVar1 != 0) {
    puVar5 = *(uint **)(lVar2 + 0x18317a531d116c0c + uVar4);
    puVar6 = puVar5 + (ulonglong)(uVar1 - 1) * 4;
    for (; puVar5 <= puVar6; puVar5 = puVar5 + 4) {
      if (*puVar5 == *(uint *)(param_1 + 0x10)) {
        lVar8 = *(longlong *)(puVar5 + 2);
        break;
      }
    }
  }
  uVar4 = (ulonglong)uVar1;
  if (lVar8 != 0) {
    func_0x000142063ad0(&uStack_d0,auStack_c8,abStackX_10,auStackX_8);
    uVar4 = *(ulonglong *)(lVar8 + 0x110 + (ulonglong)auStackX_8[0] * 8);
    auStack_c8[0] = uVar4 & auStack_c8[0];
    auStack_c8[0] = auStack_c8[0] - (auStack_c8[0] >> 1 & 0x5555555555555555);
    uVar3 = (auStack_c8[0] >> 2 & 0x3333333333333333) + (auStack_c8[0] & 0x3333333333333333);
    uVar3 = *(ulonglong *)
             (*(longlong *)(lVar8 + 0x80) +
             ((((uVar3 >> 4) + uVar3 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
             (ulonglong)*(byte *)((ulonglong)auStackX_8[0] + 0x130 + lVar8)) * 8);
    uVar7 = ((uVar3 >> 0x38 | uVar3 << 8) + 0x4d79452d486f9431 ^
             *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91;
    uVar3 = (ulonglong)DAT_1438480f3;
    func_0x000140543440();
    uVar4 = (ulonglong)-(int)((uVar4 & uStack_d0) >> (abStackX_10[0] & 0x3f));
    uVar3 = ((uVar7 ^ uVar3) << 0x2b | uVar7 >> 0x15) & uVar4;
    if (uVar3 != 0) {
      uStack_68 = *(undefined2 *)(param_1 + 0x54);
      alStack_98[1] = 0;
      uStack_78 = 0;
      uStack_70 = 0;
      uStack_66 = 0;
      uStack_88 = 4;
      alStack_98[0] = *(longlong *)(uVar3 + 0x20);
      if (*(longlong *)(param_1 + 8) != 0) {
        alStack_98[0] = *(longlong *)(param_1 + 8);
      }
      lStack_80 = lVar8;
      uVar4 = FUN_142071790(param_3,alStack_98,aiStackX_20,0,0);
      if (aiStackX_20[0] != -1) {
                    // WARNING: Subroutine does not return
        FUN_141c524c0();
      }
    }
  }
  return uVar4 & 0xffffffffffffff00;
}

