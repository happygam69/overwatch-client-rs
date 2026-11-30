
// WARNING: Instruction at (ram,0x000140bc7637) overlaps instruction at (ram,0x000140bc7636)
// 
// WARNING: Removing unreachable block (ram,0x000140bc7657)
// WARNING: Removing unreachable block (ram,0x000140bc7640)
// WARNING: Removing unreachable block (ram,0x000140bd98bb)
// WARNING: Removing unreachable block (ram,0x000140bd98f4)
// WARNING: Removing unreachable block (ram,0x000140bd9906)
// WARNING: Removing unreachable block (ram,0x000140bd9929)
// WARNING: Removing unreachable block (ram,0x000140bd9932)
// WARNING: Removing unreachable block (ram,0x000140bd993b)
// WARNING: Removing unreachable block (ram,0x000140bd9946)
// WARNING: Removing unreachable block (ram,0x000140bd9952)
// WARNING: Removing unreachable block (ram,0x000140bd994c)
// WARNING: Removing unreachable block (ram,0x000140bd9955)
// WARNING: Removing unreachable block (ram,0x000140bd995d)
// WARNING: Removing unreachable block (ram,0x000140bd996b)
// WARNING: Removing unreachable block (ram,0x000140bd9970)
// WARNING: Removing unreachable block (ram,0x000140bd999a)
// WARNING: Removing unreachable block (ram,0x000140bd99a0)
// WARNING: Removing unreachable block (ram,0x000140bd9c82)
// WARNING: Removing unreachable block (ram,0x000140bd9c8a)
// WARNING: Removing unreachable block (ram,0x000140bd9c96)
// WARNING: Removing unreachable block (ram,0x000140bd9ca0)
// WARNING: Removing unreachable block (ram,0x000140bd9cca)
// WARNING: Removing unreachable block (ram,0x000140bd9cd1)
// WARNING: Removing unreachable block (ram,0x000140bc7644)
// WARNING: Removing unreachable block (ram,0x000140bc764e)
// WARNING: Removing unreachable block (ram,0x000140bc7646)
// WARNING: Removing unreachable block (ram,0x000140be61ce)
// WARNING: Removing unreachable block (ram,0x000140be61d0)
// WARNING: Removing unreachable block (ram,0x000140be61d9)
// WARNING: Removing unreachable block (ram,0x000140be61e9)
// WARNING: Removing unreachable block (ram,0x000140be61fc)
// WARNING: Removing unreachable block (ram,0x000140be620d)
// WARNING: Removing unreachable block (ram,0x000140be6217)
// WARNING: Removing unreachable block (ram,0x000140be623b)
// WARNING: Removing unreachable block (ram,0x000140be623f)
// WARNING: Removing unreachable block (ram,0x000140be6150)
// WARNING: Removing unreachable block (ram,0x000140be6167)
// WARNING: Removing unreachable block (ram,0x000140be616b)
// WARNING: Removing unreachable block (ram,0x000140be6173)
// WARNING: Removing unreachable block (ram,0x000140be6176)
// WARNING: Removing unreachable block (ram,0x000140be6178)
// WARNING: Removing unreachable block (ram,0x000140be61a1)
// WARNING: Removing unreachable block (ram,0x000140be6197)
// WARNING: Removing unreachable block (ram,0x000140be61b5)
// WARNING: Removing unreachable block (ram,0x000140be61c1)
// WARNING: Removing unreachable block (ram,0x000140be61c4)
// WARNING: Removing unreachable block (ram,0x000140bc762f)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140bc7590(longlong param_1,ulonglong param_2)

{
  longlong *plVar1;
  longlong *plVar2;
  longlong lVar3;
  longlong lVar4;
  char cVar5;
  int iVar6;
  ulonglong uVar7;
  undefined1 *puVar8;
  longlong local_res8;
  undefined1 auStack_38 [32];
  
  puVar8 = auStack_38;
  local_res8 = ((param_2 ^ 0xce31957cf8a4f069) >> 0x2a | (param_2 ^ 0xce31957cf8a4f069) << 0x16) +
               0x2cf339fca5602af3;
  func_0x000140bc7280(&local_res8);
  lVar4 = local_res8;
  iVar6 = *(int *)(param_1 + 0x230) + 1;
  if ((iVar6 <= *(int *)(param_1 + 0x234) * 2 >> 1) ||
     (cVar5 = FUN_140bc76f0((longlong *)(param_1 + 0x228)), cVar5 != '\0')) {
    lVar3 = *(longlong *)(param_1 + 0x228);
    plVar2 = (longlong *)(lVar3 + (longlong)*(int *)(param_1 + 0x230) * 8);
    if ((uint)auStack_38 < 0x3e01) {
      puVar8 = (undefined1 *)(ulonglong)((uint)auStack_38 - 0x30);
    }
    *(longlong *)(puVar8 + -8) = lVar3;
    plVar1 = plVar2 + 0x6690302;
    *(char *)plVar1 = (char)*plVar1 >> 0x1d;
    *(longlong *)(puVar8 + 0x40) = lVar4;
    *(undefined **)(puVar8 + -8) = &UNK_140bc7678;
    func_0x000140bc7260(puVar8 + 0x40,iVar6 + -0x7c62ab31);
    uVar7 = (ulonglong)DAT_143848313 ^ *(ulonglong *)(_DAT_143b79598 + 0x7d) ^
            (*(longlong *)(puVar8 + 0x40) + 0xd30cc6035a9fd50dU >> 0x16 |
            *(longlong *)(puVar8 + 0x40) + 0xd30cc6035a9fd50dU << 0x2a) ^ 0xce31957cf8a4f069;
    *(ulonglong *)(puVar8 + 0x40) = (uVar7 >> 0x2a | uVar7 << 0x16) + 0x2cf339fca5602af3;
    *(undefined **)(puVar8 + -8) = &UNK_140bc76ba;
    func_0x000140bc7280(puVar8 + 0x40);
    *plVar2 = (*(ulonglong *)(puVar8 + 0x40) ^ 0xf1ceb9b2a03ed26b) + 0xcd043be4c3e77ef4;
    *(int *)(param_1 + 0x230) = *(int *)(param_1 + 0x230) + 1;
  }
  return;
}

