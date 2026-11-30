
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

char FUN_142cfea70(longlong param_1,longlong *param_2)

{
  float *pfVar1;
  float *pfVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  char cVar6;
  undefined1 (*pauVar7) [16];
  longlong lVar8;
  ulonglong uVar9;
  ulonglong uVar10;
  uint uVar11;
  ulonglong uVar12;
  undefined1 auVar13 [16];
  float fVar14;
  float fVar16;
  float fVar17;
  undefined1 auVar15 [16];
  float fVar18;
  longlong local_48;
  longlong lStack_40;
  longlong local_38;
  longlong lStack_30;
  undefined4 local_28;
  undefined4 uStack_24;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  
  auVar13 = _DAT_1435ed3c0;
  uVar11 = DAT_1435ed3c0._12_4_;
  *(longlong *)(param_1 + 0xcb8) = param_2[5];
  auVar15._0_8_ = auVar13._0_8_ ^ 0x8000000080000000;
  auVar15._8_4_ = auVar13._8_4_ ^ 0x80000000;
  auVar15._12_4_ = uVar11 ^ 0x80000000;
  uVar11 = *(uint *)(param_2 + 1);
  if (0 < (int)uVar11) {
    pauVar7 = (undefined1 (*) [16])*param_2;
    uVar9 = (ulonglong)uVar11;
    do {
      auVar13 = minps(auVar13,*pauVar7);
      auVar15 = maxps(auVar15,*pauVar7);
      pauVar7 = pauVar7 + 1;
      uVar9 = uVar9 - 1;
    } while (uVar9 != 0);
  }
  fVar14 = (auVar15._0_4_ + auVar13._0_4_) * 0.5;
  fVar16 = (auVar15._4_4_ + auVar13._4_4_) * 0.5;
  fVar17 = (auVar15._8_4_ + auVar13._8_4_) * 0.5;
  fVar18 = (auVar15._12_4_ + auVar13._12_4_) * 0.5;
  lVar8 = func_0x000142cadee0(uVar11 << 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  uVar10 = 0;
  uVar9 = uVar10;
  uVar12 = uVar10;
  if (0 < (int)param_2[1]) {
    do {
      uVar11 = (int)uVar12 + 1;
      pfVar1 = (float *)(uVar9 + *param_2);
      fVar3 = pfVar1[1];
      fVar4 = pfVar1[2];
      fVar5 = pfVar1[3];
      pfVar2 = (float *)(uVar9 + lVar8);
      *pfVar2 = *pfVar1 - fVar14;
      pfVar2[1] = fVar3 - fVar16;
      pfVar2[2] = fVar4 - fVar17;
      pfVar2[3] = fVar5 - fVar18;
      uVar9 = uVar9 + 0x10;
      uVar12 = (ulonglong)uVar11;
    } while ((int)uVar11 < (int)param_2[1]);
  }
  lStack_40 = param_2[1];
  local_38 = param_2[2];
  lStack_30 = param_2[3];
  local_28 = (undefined4)param_2[4];
  uStack_24 = *(undefined4 *)((longlong)param_2 + 0x24);
  uStack_20 = (undefined4)param_2[5];
  uStack_1c = *(undefined4 *)((longlong)param_2 + 0x2c);
  local_48 = lVar8;
  if ((char)param_2[2] == '\0') {
    cVar6 = FUN_142cfec00(param_1,&local_48);
  }
  else {
    cVar6 = FUN_142cfef20();
  }
  func_0x000142cadf00(lVar8);
  if (cVar6 != '\0') {
    uVar9 = uVar10;
    if (0 < *(int *)(param_1 + 0x10)) {
      do {
        uVar11 = (int)uVar9 + 1;
        pfVar1 = (float *)(*(longlong *)(param_1 + 8) + 0x30 + uVar10);
        fVar3 = pfVar1[1];
        fVar4 = pfVar1[2];
        fVar5 = pfVar1[3];
        pfVar2 = (float *)(*(longlong *)(param_1 + 8) + 0x30 + uVar10);
        *pfVar2 = fVar14 + *pfVar1;
        pfVar2[1] = fVar16 + fVar3;
        pfVar2[2] = fVar17 + fVar4;
        pfVar2[3] = fVar18 + fVar5;
        uVar10 = uVar10 + 0x50;
        uVar9 = (ulonglong)uVar11;
      } while ((int)uVar11 < *(int *)(param_1 + 0x10));
    }
    for (lVar8 = *(longlong *)(param_1 + 0x48); lVar8 != 0; lVar8 = *(longlong *)(lVar8 + 0x20)) {
      *(float *)(lVar8 + 0x40) = fVar14 + *(float *)(lVar8 + 0x40);
      *(float *)(lVar8 + 0x44) = fVar16 + *(float *)(lVar8 + 0x44);
      *(float *)(lVar8 + 0x48) = fVar17 + *(float *)(lVar8 + 0x48);
      *(float *)(lVar8 + 0x4c) = fVar18 + *(float *)(lVar8 + 0x4c);
    }
    *(float *)(param_1 + 0xc80) = fVar14 + *(float *)(param_1 + 0xc80);
    *(float *)(param_1 + 0xc84) = fVar16 + *(float *)(param_1 + 0xc84);
    *(float *)(param_1 + 0xc88) = fVar17 + *(float *)(param_1 + 0xc88);
    *(float *)(param_1 + 0xc8c) = fVar18 + *(float *)(param_1 + 0xc8c);
  }
  return cVar6;
}

