
// WARNING: Instruction at (ram,0x00014068a3d5) overlaps instruction at (ram,0x00014068a3d2)
// 
// WARNING: Control flow encountered bad instruction data
// WARNING: Removing unreachable block (ram,0x00014068a120)
// WARNING: Removing unreachable block (ram,0x00014068a122)
// WARNING: Removing unreachable block (ram,0x00014068a126)
// WARNING: Removing unreachable block (ram,0x00014068a128)
// WARNING: Removing unreachable block (ram,0x00014068a104)
// WARNING: Removing unreachable block (ram,0x00014068a10c)
// WARNING: Removing unreachable block (ram,0x00014069223e)
// WARNING: Removing unreachable block (ram,0x00014068a112)
// WARNING: Removing unreachable block (ram,0x00014069c596)
// WARNING: Removing unreachable block (ram,0x00014068a124)
// WARNING: Removing unreachable block (ram,0x00014068a139)
// WARNING: Removing unreachable block (ram,0x00014068a089)
// WARNING: Removing unreachable block (ram,0x00014069b491)
// WARNING: Removing unreachable block (ram,0x00014069b4ad)
// WARNING: Removing unreachable block (ram,0x00014069b4c0)
// WARNING: Removing unreachable block (ram,0x00014069b4ea)
// WARNING: Removing unreachable block (ram,0x00014069b4f1)
// WARNING: Removing unreachable block (ram,0x00014068a0a6)
// WARNING: Removing unreachable block (ram,0x00014068a0ab)
// WARNING: Removing unreachable block (ram,0x00014068a13f)
// WARNING: Removing unreachable block (ram,0x00014068a141)
// WARNING: Removing unreachable block (ram,0x00014068a374)
// WARNING: Removing unreachable block (ram,0x00014068a388)
// WARNING: Removing unreachable block (ram,0x00014069d94a)
// WARNING: Removing unreachable block (ram,0x00014069d94d)
// WARNING: Removing unreachable block (ram,0x00014069d941)
// WARNING: Removing unreachable block (ram,0x00014069d952)
// WARNING: Removing unreachable block (ram,0x00014069d95f)
// WARNING: Removing unreachable block (ram,0x00014069d979)
// WARNING: Removing unreachable block (ram,0x00014069d98f)
// WARNING: Removing unreachable block (ram,0x00014069d9a0)
// WARNING: Removing unreachable block (ram,0x00014069d9b1)
// WARNING: Removing unreachable block (ram,0x00014069d9b5)
// WARNING: Removing unreachable block (ram,0x00014069d9bb)
// WARNING: Removing unreachable block (ram,0x00014069d9ca)
// WARNING: Removing unreachable block (ram,0x00014068a2e9)
// WARNING: Removing unreachable block (ram,0x00014068a43b)
// WARNING: Removing unreachable block (ram,0x00014068a407)
// WARNING: Removing unreachable block (ram,0x0001406939da)
// WARNING: Removing unreachable block (ram,0x0001406939e2)
// WARNING: Removing unreachable block (ram,0x0001406939e9)
// WARNING: Removing unreachable block (ram,0x0001406939f2)
// WARNING: Removing unreachable block (ram,0x0001406939fb)
// WARNING: Removing unreachable block (ram,0x000140693a02)
// WARNING: Removing unreachable block (ram,0x000140693a11)
// WARNING: Removing unreachable block (ram,0x00014068a2e3)
// WARNING: Removing unreachable block (ram,0x00014068a42c)
// WARNING: Removing unreachable block (ram,0x00014068a42e)
// WARNING: Removing unreachable block (ram,0x00014068a3d5)
// WARNING: Removing unreachable block (ram,0x00014068a417)
// WARNING: Removing unreachable block (ram,0x00014068a41a)
// WARNING: Removing unreachable block (ram,0x00014068b1a1)
// WARNING: Removing unreachable block (ram,0x00014068b1a7)
// WARNING: Removing unreachable block (ram,0x00014068b229)
// WARNING: Removing unreachable block (ram,0x00014068b27b)
// WARNING: Removing unreachable block (ram,0x00014068b2b7)
// WARNING: Removing unreachable block (ram,0x00014068b2bb)
// WARNING: Removing unreachable block (ram,0x00014068b237)
// WARNING: Removing unreachable block (ram,0x00014068b244)
// WARNING: Removing unreachable block (ram,0x00014068b271)
// WARNING: Removing unreachable block (ram,0x00014068b249)
// WARNING: Removing unreachable block (ram,0x00014068b2c6)
// WARNING: Removing unreachable block (ram,0x00014068b2e0)
// WARNING: Removing unreachable block (ram,0x00014068b2ea)
// WARNING: Removing unreachable block (ram,0x00014068b2f6)
// WARNING: Removing unreachable block (ram,0x00014068a434)
// WARNING: Removing unreachable block (ram,0x00014068a436)
// WARNING: Removing unreachable block (ram,0x00014068a430)
// WARNING: Removing unreachable block (ram,0x00014068a0ba)
// WARNING: Removing unreachable block (ram,0x00014068a2ba)
// WARNING: Removing unreachable block (ram,0x00014068a2c4)
// WARNING: Removing unreachable block (ram,0x00014068ab5d)
// WARNING: Heritage AFTER dead removal. Example location: s0x00000008 : 0x00014068a1bb
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// WARNING: Restarted to delay deadcode elimination for space: stack

longlong FUN_140689fe0(longlong param_1)

{
  longlong lVar1;
  ulonglong uVar2;
  ulonglong uVar3;
  int iVar4;
  int iVar5;
  uint uStackX_8;
  undefined1 auStackX_10 [8];
  ulonglong uStackX_18;
  undefined1 auStackX_20 [8];
  ulonglong uStack_68;
  longlong *local_60;
  longlong *local_58;
  
  lVar1 = FUN_140652b60(&local_60,
                        *(longlong *)(param_1 + -8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481);
  iVar5 = 0;
  if ((int)local_60[1] == 0) {
    if ((int)local_58[1] == 0) {
      return lVar1;
    }
    uVar3 = *(ulonglong *)*local_58;
    iVar4 = iVar5;
    iVar5 = 1;
  }
  else {
    uVar2 = (*(ulonglong *)*local_60 ^ 0xba397115a070ffa9) + 0x4094aaa9c7911a89;
    uVar3 = (ulonglong)DAT_1438486cb;
    uVar2 = (uVar2 << 0x38 | uVar2 >> 8) + 0x1119a990fa47dd38;
    func_0x0001405434b0();
    iVar4 = 1;
    uVar3 = (uVar2 >> 0x1f | (uVar2 ^ uVar3) << 0x21) ^ *(ulonglong *)(_DAT_143b79598 + 0xac);
    lVar1 = _DAT_143b79598;
  }
  if (uVar3 != 0) {
    do {
      *(undefined4 *)(uVar3 + 0x1370) = *(undefined4 *)(uVar3 + 0x1350);
      *(undefined4 *)(uVar3 + 0x1374) = *(undefined4 *)(uVar3 + 0x1354);
      *(undefined4 *)(uVar3 + 0x1378) = *(undefined4 *)(uVar3 + 0x1358);
      *(undefined4 *)(uVar3 + 0x137c) = *(undefined4 *)(uVar3 + 0x135c);
      *(undefined1 *)(uVar3 + 0xde1) = 0;
      lVar1 = FUN_140786360(uVar3);
      if (lVar1 != 0) {
        func_0x000140ca9220(auStackX_20,&uStack_68,auStackX_10);
        uVar2 = *(ulonglong *)(lVar1 + 0x110 + (ulonglong)uStackX_8 * 8) & uStack_68;
        uVar2 = uVar2 - (uVar2 >> 1 & 0x5555555555555555);
        uVar2 = (uVar2 >> 2 & 0x3333333333333333) + (uVar2 & 0x3333333333333333);
        uVar2 = *(ulonglong *)
                 (*(longlong *)(lVar1 + 0x80) +
                 ((((uVar2 >> 4) + uVar2 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
                 (ulonglong)*(byte *)((ulonglong)uStackX_8 + 0x130 + lVar1)) * 8);
        uStackX_18 = ((uVar2 >> 0x38 | uVar2 << 8) + 0x4d79452d486f9431 ^
                      *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) +
                     0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3;
        func_0x000140543440();
                    // WARNING: Bad instruction - Truncating control flow here
        uVar2 = (uStackX_18 << 0x2b | uStackX_18 >> 0x15) &
                (longlong)(*(int *)(uStackX_18 + 0x274df878) * 0x24848b48);
        if (uVar2 != 0) {
          MoverStateMachine(uVar2,uVar2 + 0x1540);
        }
      }
      lVar1 = FUN_14068c310(param_1 + -0x10,uVar3);
      if (iVar4 == (int)local_60[1]) {
        if (iVar5 == (int)local_58[1]) {
          return lVar1;
        }
        lVar1 = (longlong)iVar5;
        uVar3 = *(ulonglong *)(*local_58 + lVar1 * 8);
        iVar5 = iVar5 + 1;
      }
      else {
        lVar1 = (longlong)iVar4;
        iVar4 = iVar4 + 1;
        uVar3 = (*(ulonglong *)(*local_60 + lVar1 * 8) ^ 0xba397115a070ffa9) + 0x4094aaa9c7911a89;
        uStackX_18 = (uVar3 << 0x38 | uVar3 >> 8) + 0x1119a990fa47dd38 ^ (ulonglong)DAT_1438486cb;
        func_0x0001405434b0();
        uVar3 = (uStackX_18 >> 0x1f | uStackX_18 << 0x21) ^ *(ulonglong *)(_DAT_143b79598 + 0xac);
        lVar1 = _DAT_143b79598;
      }
    } while (uVar3 != 0);
  }
  return lVar1;
}

