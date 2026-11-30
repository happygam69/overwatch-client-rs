
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc38a0(longlong param_1,code *param_2,ulonglong *param_3)

{
  float *pfVar1;
  undefined1 auVar2 [16];
  char cVar3;
  uint uVar4;
  int iVar5;
  undefined1 (*pauVar6) [16];
  ulonglong uVar7;
  longlong lVar8;
  longlong lVar9;
  longlong lVar10;
  longlong lVar11;
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar22;
  undefined1 auStack_5f8 [32];
  float *pfStack_5d8;
  undefined2 uStack_5d0;
  float fStack_5c8;
  float fStack_5c4;
  float fStack_5c0;
  float fStack_5bc;
  longlong lStack_5b8;
  ulonglong uStack_5b0;
  undefined8 uStack_5a8;
  undefined8 uStack_5a0;
  undefined8 uStack_598;
  undefined1 *puStack_590;
  float fStack_588;
  float fStack_584;
  float fStack_580;
  float fStack_57c;
  float fStack_578;
  float fStack_574;
  float fStack_570;
  float fStack_56c;
  undefined1 auStack_568 [256];
  undefined1 *puStack_468;
  undefined8 uStack_460;
  undefined1 auStack_458 [1024];
  undefined1 *puStack_58;
  int iStack_50;
  int iStack_4c;
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_5f8;
  fStack_5c8 = *(float *)((longlong)param_3 + 0x14);
  iVar5 = (int)param_3[2];
  pauVar6 = (undefined1 (*) [16])param_3[1];
  auVar12 = *pauVar6;
  auVar13 = auVar12;
  if (1 < iVar5) {
    uVar7 = (ulonglong)(iVar5 - 1);
    do {
      pauVar6 = pauVar6 + 1;
      auVar13 = minps(auVar13,*pauVar6);
      auVar12 = maxps(auVar12,*pauVar6);
      uVar7 = uVar7 - 1;
    } while (uVar7 != 0);
  }
  fStack_588 = auVar13._0_4_ - fStack_5c8;
  fStack_584 = auVar13._4_4_ - fStack_5c8;
  fStack_580 = auVar13._8_4_ - fStack_5c8;
  fStack_57c = auVar13._12_4_ - fStack_5c8;
  fStack_578 = auVar12._0_4_ + fStack_5c8;
  fStack_574 = auVar12._4_4_ + fStack_5c8;
  fStack_570 = auVar12._8_4_ + fStack_5c8;
  fStack_56c = auVar12._12_4_ + fStack_5c8;
  auVar12._4_4_ = -(uint)(fStack_584 <= fStack_574);
  auVar12._0_4_ = -(uint)(fStack_588 <= fStack_578);
  auVar12._8_4_ = -(uint)(fStack_580 <= fStack_570);
  auVar12._12_4_ = -(uint)(fStack_57c <= fStack_56c);
  uVar4 = movmskps(iVar5,auVar12);
  if ((((char)(uVar4 & 7) != '\a') ||
      (auVar13._4_4_ = -(uint)((float)((uint)fStack_584 & 0x7f800000) == INFINITY),
      auVar13._0_4_ = -(uint)((float)((uint)fStack_588 & 0x7f800000) == INFINITY),
      auVar13._8_4_ = -(uint)((float)((uint)fStack_580 & 0x7f800000) == INFINITY),
      auVar13._12_4_ = -(uint)((float)((uint)fStack_57c & 0x7f800000) == INFINITY),
      uVar4 = movmskps(uVar4 & 7,auVar13), (uVar4 & 7) != 0)) ||
     (auVar2._4_4_ = -(uint)((float)((uint)fStack_574 & 0x7f800000) == INFINITY),
     auVar2._0_4_ = -(uint)((float)((uint)fStack_578 & 0x7f800000) == INFINITY),
     auVar2._8_4_ = -(uint)((float)((uint)fStack_570 & 0x7f800000) == INFINITY),
     auVar2._12_4_ = -(uint)((float)((uint)fStack_56c & 0x7f800000) == INFINITY),
     uVar4 = movmskps(uVar4,auVar2), (uVar4 & 7) != 0)) {
    fStack_588 = fStack_588 + fStack_5c8;
    fStack_584 = fStack_584 + fStack_5c8;
    fStack_580 = fStack_580 + fStack_5c8;
    fStack_57c = fStack_57c + fStack_5c8;
    fStack_578 = fStack_578 - fStack_5c8;
    fStack_574 = fStack_574 - fStack_5c8;
    fStack_570 = fStack_570 - fStack_5c8;
    fStack_56c = fStack_56c - fStack_5c8;
  }
  uStack_5b0 = *param_3;
  puStack_468 = auStack_568;
  puStack_590 = auStack_568;
  lVar10 = 0;
  uStack_5a8 = 0;
  uStack_460 = 0x20;
  uStack_5a0 = 0;
  uStack_598 = 0;
  fStack_5c4 = fStack_5c8;
  fStack_5c0 = fStack_5c8;
  fStack_5bc = fStack_5c8;
  lStack_5b8 = param_1;
  FUN_142cbd210(param_1 + 0x1b0,&lStack_5b8,&fStack_588,uStack_5b0 >> 0x30);
  lVar9 = (longlong)uStack_460._4_4_;
  if (0 < uStack_460._4_4_) {
    iStack_4c = (int)param_3[2];
    puStack_58 = auStack_458;
    iStack_50 = 0x40;
    if (0x40 < iStack_4c) {
      pfStack_5d8 = (float *)&DAT_142f7aa00;
      iStack_50 = iStack_4c;
      puStack_58 = (undefined1 *)func_0x000142cadee0(iStack_4c << 4,0x10,&DAT_142f7aa00,0);
    }
    do {
      lVar11 = (longlong)*(int *)(puStack_468 + lVar10 * 8) * 0xc0 + *(longlong *)(param_1 + 0x2b8);
      FUN_142cb8b80(lVar11,&fStack_588,param_1);
      iVar5 = 0;
      if (0 < (int)param_3[2]) {
        lVar8 = 0;
        do {
          iVar5 = iVar5 + 1;
          pfVar1 = (float *)(lVar8 + param_3[1]);
          fVar19 = *pfVar1 - fStack_588;
          fVar20 = pfVar1[1] - fStack_584;
          fVar21 = pfVar1[2] - fStack_580;
          fVar22 = pfVar1[3] - fStack_57c;
          fVar14 = fStack_56c * fVar19 + (fVar20 * fStack_570 - fVar21 * fStack_574);
          fVar16 = fStack_56c * fVar20 + (fVar21 * fStack_578 - fVar19 * fStack_570);
          fVar17 = fStack_56c * fVar21 + (fVar19 * fStack_574 - fVar20 * fStack_578);
          fVar18 = fStack_56c * fVar22 + (fVar22 * fStack_56c - fVar22 * fStack_56c);
          fVar15 = fVar14 * fStack_574 - fVar16 * fStack_578;
          fVar16 = fVar16 * fStack_570 - fVar17 * fStack_574;
          fVar14 = fVar17 * fStack_578 - fVar14 * fStack_570;
          fVar17 = fVar18 * fStack_56c - fVar18 * fStack_56c;
          pfVar1 = (float *)(puStack_58 + lVar8);
          *pfVar1 = fVar16 + fVar16 + fVar19;
          pfVar1[1] = fVar14 + fVar14 + fVar20;
          pfVar1[2] = fVar15 + fVar15 + fVar21;
          pfVar1[3] = fVar17 + fVar17 + fVar22;
          lVar8 = lVar8 + 0x10;
        } while (iVar5 < (int)param_3[2]);
      }
      uStack_5d0 = (undefined2)*param_3;
      pfStack_5d8 = &fStack_5c8;
      cVar3 = FUN_142cb8e70(lVar11,param_1,puStack_58,param_3 + 2);
    } while (((cVar3 == '\0') ||
             (cVar3 = (*param_2)(*(undefined8 *)(puStack_468 + lVar10 * 8),param_3[3]),
             cVar3 != '\0')) && (lVar10 = lVar10 + 1, lVar10 < lVar9));
    if (puStack_58 != auStack_458) {
      func_0x000142cadf00();
    }
  }
  if (puStack_468 != auStack_568) {
    func_0x000142cadf00();
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_5f8);
}

