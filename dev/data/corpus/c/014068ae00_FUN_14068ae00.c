
// WARNING: Instruction at (ram,0x0001406a1326) overlaps instruction at (ram,0x0001406a1321)
// 
// WARNING: Control flow encountered bad instruction data
// WARNING: Removing unreachable block (ram,0x00014068af87)
// WARNING: Removing unreachable block (ram,0x00014068af79)
// WARNING: Removing unreachable block (ram,0x00014068af83)
// WARNING: Removing unreachable block (ram,0x0001406a1321)
// WARNING: Removing unreachable block (ram,0x0001406a1329)
// WARNING: Removing unreachable block (ram,0x0001406a1310)
// WARNING: Removing unreachable block (ram,0x0001406a1338)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// WARNING: Restarted to delay deadcode elimination for space: stack

void FUN_14068ae00(int param_1,longlong param_2,longlong param_3)

{
  uint uVar1;
  uint uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  byte bVar7;
  char cVar8;
  int iVar9;
  int iVar10;
  ulonglong uVar11;
  longlong lVar12;
  undefined8 uVar13;
  longlong *plVar14;
  int iVar15;
  ulonglong *puVar16;
  ulonglong uVar17;
  ulonglong uVar18;
  longlong *plVar19;
  uint *puVar20;
  undefined8 *puVar21;
  ulonglong uVar22;
  float fVar23;
  undefined1 local_538 [32];
  undefined4 uStack_518;
  undefined4 local_508;
  uint local_504;
  ulonglong local_500;
  ulonglong local_4f8;
  ulonglong local_4f0;
  undefined1 auStack_4e8 [8];
  undefined4 uStack_4e0;
  longlong lStack_380;
  int iStack_374;
  undefined1 auStack_338 [704];
  ulonglong local_78;
  
  local_78 = _DAT_143ac5f40 ^ (ulonglong)local_538;
  uVar17 = *(longlong *)(param_3 + 8) + 0x1e2421a4798a328;
  uVar17 = (uVar17 >> 0x22 | uVar17 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar18 = uVar17 >> 0x2b | uVar17 << 0x15;
  uVar22 = (ulonglong)(*(uint *)(param_2 + 0x4f0) >> 0xd) & 0xffffffffffffff01;
  func_0x000140c7df60(&local_4f0,&local_500,&local_508,&local_504);
  uVar17 = *(ulonglong *)(uVar18 + 0x110 + (ulonglong)local_504 * 8);
  local_500 = local_500 & uVar17;
  local_500 = local_500 - (local_500 >> 1 & 0x5555555555555555);
  uVar11 = (local_500 >> 2 & 0x3333333333333333) + (local_500 & 0x3333333333333333);
  uVar11 = *(ulonglong *)
            (*(longlong *)(uVar18 + 0x80) +
            ((((uVar11 >> 4) + uVar11 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)local_504 + 0x130 + uVar18)) * 8);
  puVar16 = &local_4f8;
  local_4f8 = ((uVar11 >> 0x38 | uVar11 << 8) + 0x4d79452d486f9431 ^
               *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
              (ulonglong)DAT_1438480f3;
  func_0x000140543440(puVar16);
  func_0x000140696db9(-(char)puVar16);
  uVar11 = *(longlong *)(uVar22 + 0x48b8c999) * 0x4024448b;
  if (((uVar11 << 0x2b | uVar11 >> 0x15) &
      (longlong)-(int)((local_4f0 & uVar17) >> ((byte)local_508 & 0x3f))) != 0) {
    bVar7 = FUN_140c7cf80();
    uVar22 = (ulonglong)(byte)((byte)uVar22 | bVar7);
  }
  local_500 = param_3 + 0x10d0;
  FUN_140688cb0(auStack_4e8,local_500);
  local_508 = *(undefined4 *)(param_2 + 0xe20);
  uVar3 = *(undefined8 *)(param_2 + 0xe00);
  uVar4 = *(undefined8 *)(param_2 + 0xe08);
  uVar2 = *(uint *)(param_2 + 0xe14);
  uVar5 = *(undefined8 *)(param_2 + 0xe10);
  uVar6 = *(undefined8 *)(param_2 + 0xe18);
  plVar19 = (longlong *)
            (*(longlong *)((ulonglong)(param_1 + 0x6afe8138) + 8) + 0x622b95327b2e6d1eU ^
            0xd6c0ac78d0e44481);
  cVar8 = (**(code **)(*plVar19 + 8))(plVar19,&DAT_143c01ea0);
  plVar14 = (longlong *)0x0;
  if (cVar8 != '\0') {
    plVar14 = plVar19;
  }
  cVar8 = (char)uVar22;
  if ((*(int *)(param_2 + 0x4e0) == 0) && (cVar8 == '\0')) {
    uVar17 = *(longlong *)((ulonglong)(param_1 + 0x6afe8138) + 8) + 0x622b95327b2e6d1eU ^
             0xd6c0ac78d0e44481;
    lVar12 = FUN_14054abf0(uVar17);
    iVar15 = uVar2 - *(int *)(param_2 + 0x964);
    fVar23 = *(float *)(lVar12 + 0x18) + *(float *)(param_2 + 0x968);
    *(float *)(param_2 + 0x968) = fVar23;
    iVar10 = 0;
    if (0 < iVar15) {
      iVar10 = iVar15;
    }
    fVar23 = (999.99994 / (float)*(uint *)(uVar17 + 0x1f0)) * fVar23;
    if (1.0 <= fVar23) {
      fVar23 = 1.0;
    }
    if (fVar23 <= 0.0) {
      fVar23 = 0.0;
    }
    iVar9 = (int)(fVar23 * (float)iVar10);
    iVar15 = iVar9 + 1;
    if (fVar23 * (float)iVar10 <= (float)iVar9) {
      iVar15 = iVar9;
    }
    iVar10 = 0;
    if (0 < iVar15) {
      iVar10 = iVar15;
    }
    uVar1 = iVar10 + *(int *)(param_2 + 0x964);
    if (uVar1 < *(uint *)(param_2 + 0x960)) {
      uVar1 = *(uint *)(param_2 + 0x960);
    }
    if (uVar1 < uVar2) goto LAB_14068b11d;
  }
  uVar1 = uVar2;
LAB_14068b11d:
  puVar20 = (uint *)(param_2 + 0x960);
  plVar19 = (longlong *)(**(code **)(*plVar14 + 0x98))(plVar14);
  uVar13 = (**(code **)(*plVar19 + 0x58))(plVar19);
  FUN_140c65f90(uVar13,*(undefined4 *)(param_2 + 0x4f8));
  *(undefined4 *)(param_3 + 0x1b78) = 1;
  MoverStateMachine(param_3,param_2 + 0x4f0);
  plVar19 = (longlong *)(**(code **)(*plVar14 + 0x98))(plVar14);
  uVar13 = (**(code **)(*plVar19 + 0x58))(plVar19);
  FUN_140c65f90(uVar13,*puVar20);
  lVar12 = FUN_1407875e0(param_2);
  if ((((lVar12 == 0) || (*(int *)(lVar12 + 0x30) < 1)) && (cVar8 == '\0')) && (*puVar20 <= uVar1))
  {
    uStack_518 = 1;
    *(undefined1 *)(*(longlong *)(*(longlong *)(param_3 + 0x1b70) + 0x4c0) + 0x12c68) = 1;
    uVar17 = *(longlong *)(param_2 + 8) + 0x1e2421a4798a328;
    uVar17 = (uVar17 >> 0x22 | uVar17 * 0x40000000) ^ 0xe1379e3cb308170d;
    FUN_140ce7fc0(param_2 + 0xdf0,uVar17 >> 0x2b | uVar17 << 0x15,*puVar20,uVar1);
    *(undefined1 *)(*(longlong *)(*(longlong *)(param_3 + 0x1b70) + 0x4c0) + 0x12c68) = 0;
    *puVar20 = uVar1 + 1;
    FUN_140652e70(param_2 + 0x4f0,param_3 + 0x10d0);
  }
  *(undefined4 *)(param_3 + 0x1b78) = 0;
  if (uVar1 == uVar2) {
    if ((_DAT_14385bb24 <= 0.0) || (cVar8 != '\0')) {
      *(undefined4 *)(param_2 + 0x50) = 0;
      *(undefined4 *)(param_2 + 0x60) = 0;
    }
    else {
      FUN_140c99490(param_2 + 0x30,auStack_4e8);
      FUN_140c99950(param_2 + 0x30,local_500,auStack_4e8);
      *(undefined4 *)(param_2 + 0x60) = 0;
    }
  }
  else {
    plVar14 = (longlong *)(**(code **)(*plVar14 + 0x98))(plVar14);
    uVar13 = (**(code **)(*plVar14 + 0x58))(plVar14);
    FUN_140c65f90(uVar13,uStack_4e0);
    MoverStateMachine(param_3,auStack_4e8);
    puVar21 = (undefined8 *)(param_2 + 0xe00);
    if (param_2 == -0xdf0) {
      puVar21 = (undefined8 *)0x0;
    }
    *puVar21 = uVar3;
    puVar21[1] = uVar4;
    puVar21[2] = uVar5;
    puVar21[3] = uVar6;
    *(undefined4 *)(puVar21 + 4) = local_508;
  }
  FUN_140620ee0(auStack_338);
  if ((lStack_380 != 0) && (-1 < iStack_374)) {
    func_0x000140578190(&PTR_PTR_143a01d18);
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_78 ^ (ulonglong)local_538);
}

