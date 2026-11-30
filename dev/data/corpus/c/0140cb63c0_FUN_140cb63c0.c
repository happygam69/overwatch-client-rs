
// WARNING: Instruction at (ram,0x000140cb66b7) overlaps instruction at (ram,0x000140cb66b4)
// 
// WARNING: Control flow encountered bad instruction data
// WARNING: Removing unreachable block (ram,0x000140cc8f9d)
// WARNING: Removing unreachable block (ram,0x000140cc8fa9)
// WARNING: Removing unreachable block (ram,0x000140cc8fc5)
// WARNING: Removing unreachable block (ram,0x000140cb6506)
// WARNING: Removing unreachable block (ram,0x000140cc8f85)
// WARNING: Removing unreachable block (ram,0x000140cc8ff6)
// WARNING: Removing unreachable block (ram,0x000140cc8ffa)
// WARNING: Removing unreachable block (ram,0x000140cc9002)
// WARNING: Removing unreachable block (ram,0x000140cc9006)
// WARNING: Removing unreachable block (ram,0x000140cb6511)
// WARNING: Removing unreachable block (ram,0x000140cb6513)
// WARNING: Removing unreachable block (ram,0x000140ccbe67)
// WARNING: Removing unreachable block (ram,0x000140cb6525)
// WARNING: Removing unreachable block (ram,0x000140cc46a2)
// WARNING: Removing unreachable block (ram,0x000140cb6534)
// WARNING: Removing unreachable block (ram,0x000140cb652e)
// WARNING: Removing unreachable block (ram,0x000140cb6530)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_140cb63c0(longlong param_1,undefined8 param_2)

{
  char *pcVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  ulonglong uVar5;
  int *piVar6;
  int iVar7;
  ulonglong uVar9;
  ulonglong uVar10;
  ulonglong uVar11;
  longlong *plVar12;
  uint uVar13;
  bool bVar14;
  char cVar15;
  char cVar16;
  undefined4 extraout_XMM0_Da;
  undefined4 extraout_XMM0_Da_00;
  undefined8 uVar17;
  undefined4 extraout_XMM0_Db;
  uint local_res8 [2];
  ulonglong local_res18;
  ulonglong local_res20;
  longlong lStack_98;
  byte local_68 [8];
  ulonglong local_60;
  ulonglong local_58;
  ulonglong local_50;
  ulonglong local_48 [2];
  ulonglong *puVar8;
  
  uVar9 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar9 = (uVar9 >> 0x22 | uVar9 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar10 = uVar9 >> 0x2b | uVar9 << 0x15;
  func_0x000142018990(&local_60,&local_58,&local_res18,local_res8);
  uVar9 = *(ulonglong *)(uVar10 + 0x110 + (ulonglong)local_res8[0] * 8);
  local_58 = uVar9 & local_58;
  local_58 = local_58 - (local_58 >> 1 & 0x5555555555555555);
  uVar5 = (local_58 >> 2 & 0x3333333333333333) + (local_58 & 0x3333333333333333);
  uVar5 = *(ulonglong *)
           (*(longlong *)(uVar10 + 0x80) +
           ((((uVar5 >> 4) + uVar5 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + uVar10)) * 8);
  local_res20 = ((uVar5 >> 0x38 | uVar5 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
  uVar17 = func_0x000140543440();
                    // WARNING: Read-only address (ram,0x000142f841e8) is written
  uVar9 = (local_res20 << 0x2b | local_res20 >> 0x15) &
          (longlong)-(int)((uVar9 & local_60) >> ((byte)local_res18 & 0x3f));
  if (uVar9 == 0) {
    uVar2 = 1;
  }
  else {
    uVar2 = *(undefined2 *)(uVar9 + 0xbc);
  }
  local_res8[0] = CONCAT22(local_res8[0]._2_2_,uVar2);
  if ((*(uint *)(param_1 + 0x10d0) >> 0x17 & 1) != 0) {
    return uVar17;
  }
  uVar5 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar13 = *(uint *)(param_1 + 0x10d0) & 0x80000c;
  uVar5 = (uVar5 >> 0x22 | uVar5 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar11 = uVar5 >> 0x2b | uVar5 << 0x15;
  func_0x000140d4d010(&local_50,local_48,local_68,&local_res20);
  uVar5 = *(ulonglong *)(uVar11 + 0x110 + (local_res20 & 0xffffffff) * 8);
  local_48[0] = uVar5 & local_48[0];
  local_48[0] = local_48[0] - (local_48[0] >> 1 & 0x5555555555555555);
  uVar10 = (local_48[0] >> 2 & 0x3333333333333333) + (local_48[0] & 0x3333333333333333);
  uVar10 = *(ulonglong *)
            (*(longlong *)(uVar11 + 0x80) +
            ((((uVar10 >> 4) + uVar10 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((local_res20 & 0xffffffff) + 0x130 + uVar11)) * 8);
  puVar8 = &local_res18;
  cVar16 = '\0';
  local_res18 = ((uVar10 >> 0x38 | uVar10 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
  cVar15 = (longlong)local_res18 < 0;
  bVar14 = local_res18 == 0;
  piVar6 = (int *)func_0x000140543440(puVar8);
  iVar7 = (int)puVar8;
  iVar3 = (int)piVar6;
  if (bVar14 || cVar16 != cVar15) {
    if (!bVar14 && cVar16 == cVar15) {
      *piVar6 = *piVar6 + iVar3;
      goto code_r0x000140cb669b;
    }
LAB_140cb66cb_1:
    iVar3 = (int)local_res18;
  }
  else if (bVar14 || cVar16 != cVar15) {
code_r0x000140cb669b:
    uVar9 = (ulonglong)((int)uVar9 + 0x40);
    func_0x000140cc8c27(extraout_XMM0_Da,0x8178cf60);
    iVar3 = func_0x000140cb9881(iVar7 + 0x66b0fab9);
    iVar3 = iVar3 + -0x127f90bc;
  }
  else if (!bVar14 && cVar16 == cVar15) goto LAB_140cb66cb_1;
  pcVar1 = (char *)((ulonglong)(iVar3 + 0x89387cccU) - 0x50f634b6);
  *pcVar1 = *pcVar1 >> 0x18;
  uVar4 = iVar3 + 0x89387cccU & 0x50458b48;
  plVar12 = (longlong *)
            (((ulonglong)uVar4 << 0x2b | (ulonglong)(uVar4 >> 0x15)) &
            (longlong)-(int)((uVar5 & local_50) >> (local_68[0] & 0x3f)));
  if ((plVar12 == (longlong *)0x0) || (*(int *)(param_1 + 0x1ad0) < 1)) {
    bVar14 = false;
  }
  else {
    bVar14 = true;
  }
  if ((((uVar13 == 0) && (!bVar14)) && (plVar12 != (longlong *)0x0)) &&
     ((char)plVar12[0x1a8] != '\0')) {
    cVar15 = (**(code **)(*plVar12 + 0x58))(plVar12,*(undefined4 *)(param_1 + 0xe4));
    uVar17 = CONCAT44(extraout_XMM0_Db,extraout_XMM0_Da_00);
    if (cVar15 != '\0') goto LAB_140cb6767;
  }
  uVar17 = func_0x000140cb86c0(param_1,param_2,lStack_98 + 0x40,0);
  if (uVar9 != 0) {
    *(undefined2 *)(uVar9 + 0xbc) = *(undefined2 *)(lStack_98 + 0x40);
  }
  if (plVar12 != (longlong *)0x0) {
    uVar17 = (**(code **)(*plVar12 + 0x60))(plVar12,param_2);
  }
  if (uVar13 != 0) {
    return uVar17;
  }
  if (bVar14) {
    return uVar17;
  }
LAB_140cb6767:
  if ((plVar12 != (longlong *)0x0) && ((char)plVar12[0x1a8] != '\0')) {
    uVar17 = (**(code **)(*plVar12 + 0x68))(plVar12,param_2,*(undefined4 *)(param_1 + 0xe4));
  }
                    // WARNING: Read-only address (ram,0x000142f841e8) is written
  return uVar17;
}

