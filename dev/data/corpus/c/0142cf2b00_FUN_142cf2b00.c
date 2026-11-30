
// WARNING: Removing unreachable block (ram,0x000142cf2dfe)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cf2b00(longlong *param_1,longlong param_2,float *param_3)

{
  float fVar1;
  longlong lVar2;
  undefined1 auVar3 [16];
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  uint uVar12;
  undefined8 uVar13;
  int iVar14;
  uint uVar15;
  float *pfVar16;
  undefined1 auVar17 [16];
  undefined1 auStack_4a8 [32];
  undefined *puStack_488;
  uint uStack_478;
  uint uStack_474;
  undefined8 uStack_468;
  float afStack_460 [256];
  int iStack_60;
  int iStack_5c;
  ulonglong local_58;
  
  local_58 = _DAT_143ac5f40 ^ (ulonglong)auStack_4a8;
  fVar4 = *param_3;
  fVar5 = param_3[1];
  fVar6 = param_3[2];
  fVar7 = param_3[3];
  fVar8 = param_3[4];
  fVar9 = param_3[5];
  fVar10 = param_3[6];
  fVar11 = param_3[7];
  if (*(float *)((longlong)param_1 + 0x14) != -NAN) {
    iVar14 = 0x100;
    iStack_60 = 1;
    lVar2 = *param_1;
    iStack_5c = 0x100;
    afStack_460[0] = *(float *)((longlong)param_1 + 0x14);
    do {
      iStack_60 = iStack_60 + -1;
      fVar1 = afStack_460[iStack_60];
      pfVar16 = (float *)((longlong)(int)fVar1 * 0x40 + lVar2);
      auVar17._0_4_ = pfVar16[4] - fVar4;
      auVar17._4_4_ = pfVar16[5] - fVar5;
      auVar17._8_4_ = pfVar16[6] - fVar6;
      auVar17._12_4_ = pfVar16[7] - fVar7;
      auVar3._4_4_ = fVar9 - pfVar16[1];
      auVar3._0_4_ = fVar8 - *pfVar16;
      auVar3._8_4_ = fVar10 - pfVar16[2];
      auVar3._12_4_ = fVar11 - pfVar16[3];
      uVar12 = movmskps(iStack_60,auVar17 | auVar3);
      uStack_468 = afStack_460;
      if ((uVar12 & 7) == 0) {
        if (pfVar16[0xd] == 0.0) {
          uVar15 = (uint)(((longlong)param_1 + (-0x30 - param_2)) / 0x28) | (int)fVar1 * 4;
          uVar12 = *(uint *)(param_2 + 0x20);
          if (uVar15 != uVar12) {
            uStack_478 = uVar12;
            uStack_474 = uVar15;
            if ((int)uVar15 < (int)uVar12) {
              uStack_478 = uVar15;
              uStack_474 = uVar12;
            }
            iVar14 = *(int *)(param_2 + 0x18);
            if (*(int *)(param_2 + 0x1c) == iVar14) {
              puStack_488 = &DAT_142f7aa00;
              iVar14 = iVar14 + (iVar14 >> 1);
              if (iVar14 < 2) {
                iVar14 = 2;
              }
              *(int *)(param_2 + 0x18) = iVar14;
              uVar13 = func_0x000142cadee0(iVar14 * 8,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
              FUN_142efe2b0(uVar13,*(undefined8 *)(param_2 + 0x10),
                            (longlong)*(int *)(param_2 + 0x1c) << 3);
            }
            *(ulonglong *)(*(longlong *)(param_2 + 0x10) + (longlong)*(int *)(param_2 + 0x1c) * 8) =
                 CONCAT44(uStack_474,uStack_478);
            *(int *)(param_2 + 0x1c) = *(int *)(param_2 + 0x1c) + 1;
            iVar14 = iStack_5c;
          }
        }
        else {
          if (iStack_60 == iVar14) {
            puStack_488 = &DAT_142f7aa00;
            iStack_5c = (iVar14 >> 1) + iVar14;
            if (iStack_5c < 2) {
              iStack_5c = 2;
            }
            uStack_468 = (float *)func_0x000142cadee0(iStack_5c * 4,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
            FUN_142efe2b0(uStack_468,afStack_460,(longlong)iStack_60 << 2);
          }
          afStack_460[iStack_60] = pfVar16[0xb];
          iVar14 = iStack_60 + 1;
          if (iVar14 == iStack_5c) {
            iStack_5c = iStack_5c + (iStack_5c >> 1);
            puStack_488 = &DAT_142f7aa00;
            if (iStack_5c < 2) {
              iStack_5c = 2;
            }
            iStack_60 = iVar14;
            uStack_468 = (float *)func_0x000142cadee0(iStack_5c * 4,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
            FUN_142efe2b0(uStack_468,afStack_460,(longlong)iStack_60 << 2);
          }
          afStack_460[iVar14] = pfVar16[0xc];
          iStack_60 = iStack_60 + 2;
          iVar14 = iStack_5c;
        }
      }
    } while (0 < iStack_60);
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_58 ^ (ulonglong)auStack_4a8);
}

