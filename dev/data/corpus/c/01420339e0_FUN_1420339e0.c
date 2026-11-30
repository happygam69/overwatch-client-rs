
// WARNING: Instruction at (ram,0x000142033b1a) overlaps instruction at (ram,0x000142033b19)
// 
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_1420339e0(longlong param_1,longlong param_2,byte param_3,int param_4)

{
  int *piVar1;
  code *pcVar2;
  longlong lVar3;
  undefined8 uVar4;
  ulonglong uVar5;
  byte *pbVar6;
  uint uVar7;
  undefined8 ****ppppuVar8;
  int iVar9;
  undefined8 ****ppppuVar10;
  ulonglong uVar11;
  longlong *plVar12;
  longlong *plVar13;
  longlong *plVar14;
  byte *pbVar15;
  uint unaff_R13D;
  bool bVar16;
  char cVar17;
  char cVar18;
  undefined8 ***local_res8;
  ulonglong local_res10;
  uint local_res18 [2];
  byte local_res20 [8];
  longlong lStack_58;
  undefined1 auStack_50 [24];
  ulonglong local_38;
  undefined8 uStack_30;
  
  plVar12 = &lStack_58;
  plVar13 = &lStack_58;
  plVar14 = &lStack_58;
  pbVar15 = local_res20;
  func_0x000142001f80(&local_res10,&local_38);
  uVar11 = *(ulonglong *)(param_2 + 0x110 + (ulonglong)local_res18[0] * 8);
  local_38 = uVar11 & local_38;
  local_38 = local_38 - (local_38 >> 1 & 0x5555555555555555);
  uVar5 = (local_38 >> 2 & 0x3333333333333333) + (local_38 & 0x3333333333333333);
  uVar5 = *(ulonglong *)
           (*(longlong *)(param_2 + 0x80) +
           ((((uVar5 >> 4) + uVar5 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res18[0] + 0x130 + param_2)) * 8);
  ppppuVar8 = &local_res8;
  cVar18 = '\0';
  ppppuVar10 = (undefined8 ****)
               (((uVar5 >> 0x38 | uVar5 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
               (ulonglong)DAT_1438480f3);
  cVar17 = (longlong)ppppuVar10 < 0;
  bVar16 = ppppuVar10 == (undefined8 ****)0x0;
  local_res8 = ppppuVar10;
  pbVar6 = (byte *)func_0x000140543440();
  iVar9 = (int)ppppuVar10;
  if (bVar16 || cVar18 != cVar17) {
    lStack_58 = param_1;
    if (bVar16 || cVar18 != cVar17) {
LAB_142033b2f:
      pbVar6 = (byte *)func_0x000141c4b270(param_1 + 0x100);
      ppppuVar8 = (undefined8 ****)local_res8;
      ppppuVar10 = (undefined8 ****)local_res8;
      pbVar15 = pbVar6;
      goto LAB_142033b46;
    }
code_r0x000142033b0f:
    cVar17 = -(char)(iVar9 + -0x59);
    ppppuVar10 = (undefined8 ****)(ulonglong)CONCAT31((int3)((uint)(iVar9 + -0x59) >> 8),cVar17);
    plVar13 = plVar12;
    plVar14 = plVar12;
    param_1 = lStack_58;
    if ((POPCOUNT(cVar17) & 1U) == 0) goto LAB_142033b46;
code_r0x000142033b16:
    param_2 = *plVar13;
    uVar7 = (uint)CONCAT11(-(char)((ulonglong)ppppuVar8 >> 8),(char)ppppuVar8);
    *plVar13 = 0x142033b1e;
    pbVar6 = (byte *)func_0x000142044c9d();
    ppppuVar8 = (undefined8 ****)(ulonglong)(uVar7 + 0x410c7f55);
    unaff_R13D = (uint)param_3;
    param_3 = param_3 + 0xa9;
    plVar13 = plVar13 + 1;
  }
  else {
    if (bVar16 || cVar18 != cVar17) {
      func_0x0001420356a8();
      iVar9 = -0x1de02fdd;
      plVar12 = (longlong *)auStack_50;
      pbVar6 = (byte *)0x207e9131;
      goto code_r0x000142033b0f;
    }
    if (bVar16 || cVar18 != cVar17) {
      *(int *)pbVar6 = *(int *)pbVar6 + (int)pbVar6;
      goto code_r0x000142033b16;
    }
    plVar13 = &lStack_58;
    if (!bVar16 && cVar18 == cVar17) goto LAB_142033b2f;
  }
  plVar14 = plVar13;
  *(char *)(param_2 + 0x48f2eb83) =
       (*(char *)(param_2 + 0x48f2eb83) + 's') - (unaff_R13D < 0xfa10a957);
  *(int *)pbVar6 = *(int *)pbVar6 + (int)pbVar6;
  pbVar6 = (byte *)(ulonglong)
                   ((uint)CONCAT71((int7)((ulonglong)pbVar6 >> 8),
                                   (char)pbVar6 + (char)((ulonglong)ppppuVar8 >> 8)) ^ 0x48ffc177);
  ppppuVar8 = (undefined8 ****)(ulonglong)*(uint *)((longlong)plVar14 + 0x60);
  ppppuVar10 = (undefined8 ****)(ulonglong)*(uint *)((longlong)plVar14 + 0x60);
  pbVar15 = pbVar6;
LAB_142033b46:
  pbVar6[8] = 0;
  pbVar6[9] = 0;
  pbVar6[10] = 0;
  pbVar6[0xb] = 0;
  pbVar6[0xc] = 0;
  pbVar6[0xd] = 0;
  pbVar6[0xe] = 0;
  pbVar6[0xf] = 0;
  uVar11 = ((longlong)ppppuVar10 << 0x2b | (ulonglong)ppppuVar8 >> 0x15) &
           (longlong)-(int)((uVar11 & local_res10) >> (local_res20[0] & 0x3f));
  *(undefined ***)pbVar15 = &PTR_tls_callback_0_142f83808;
  *(ulonglong *)(pbVar15 + 0x10) = uVar11;
  LOCK();
  piVar1 = (int *)(uVar11 + 0x2e0);
  *piVar1 = *piVar1 + 1;
  UNLOCK();
  pbVar15[0x18] = 2;
  pbVar15[0x19] = 0;
  pbVar15[0x1a] = 0;
  pbVar15[0x1b] = 0;
  pbVar15[0x1c] = 0;
  pbVar15[0x1d] = 0;
  pbVar15[0x1e] = 0;
  pbVar15[0x1f] = 0;
  *(undefined ***)pbVar15 = &PTR_tls_callback_0_1433675a8;
  pbVar15[0x20] = param_3;
  *(int *)(pbVar15 + 0x1c) = *(int *)(param_1 + 0x6d8) + param_4;
  *(undefined8 *)((longlong)plVar14 + 0x68) = *(undefined8 *)((longlong)plVar14 + 0x50);
  *(undefined8 *)((longlong)plVar14 + 0x70) = *(undefined8 *)((longlong)plVar14 + 0x40);
  *(undefined8 *)((longlong)plVar14 + 0x50) = *(undefined8 *)((longlong)plVar14 + 0x38);
  LOCK();
  bVar16 = *(int *)(param_1 + 0x7e8) == 0;
  if (bVar16) {
    *(int *)(param_1 + 0x7e8) = 0x400;
  }
  UNLOCK();
  if (!bVar16) {
    *(undefined8 *)((longlong)plVar14 + 0x28) = 0x142028502;
    FUN_141c5c3d0(param_1 + 0x7e8);
  }
  pcVar2 = *(code **)(*(longlong *)pbVar15 + 0x28);
  *(undefined8 *)((longlong)plVar14 + 0x28) = 0x14202850b;
  lVar3 = (*pcVar2)(pbVar15);
  if ((lVar3 == 0) || ((*(ushort *)(lVar3 + 0x248) & 0x180) == 0)) {
    pcVar2 = (code *)**(undefined8 **)pbVar15;
    *(undefined8 *)((longlong)plVar14 + 0x28) = 0x142028536;
    (*pcVar2)(pbVar15,param_1);
    *(int *)(param_1 + 0x800) = *(int *)(param_1 + 0x800) + 1;
    if (*(longlong *)(param_1 + 0x7f0) == 0) {
      *(byte **)(param_1 + 0x7f0) = pbVar15;
    }
    else {
      *(byte **)(*(longlong *)(param_1 + 0x7f8) + 8) = pbVar15;
    }
    *(byte **)(param_1 + 0x7f8) = pbVar15;
    uVar4 = 1;
  }
  else {
    pcVar2 = *(code **)(*(longlong *)pbVar15 + 0x20);
    *(undefined8 *)((longlong)plVar14 + 0x28) = 0x142028527;
    (*pcVar2)();
    uVar4 = 0;
  }
  LOCK();
  *(undefined4 *)(param_1 + 0x7e8) = 0;
  UNLOCK();
  return uVar4;
}

