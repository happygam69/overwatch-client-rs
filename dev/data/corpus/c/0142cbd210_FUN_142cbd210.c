
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cbd210(longlong param_1,longlong *param_2,float *param_3,byte param_4)

{
  float *pfVar1;
  float *pfVar2;
  int iVar3;
  longlong lVar4;
  undefined1 auVar5 [16];
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  int *piVar14;
  char cVar15;
  uint uVar16;
  int iVar17;
  longlong lVar18;
  int iVar19;
  int *piVar20;
  undefined1 auVar21 [16];
  undefined1 auStack_4c8 [32];
  undefined *local_4a8;
  byte local_498;
  int local_490;
  undefined2 local_48c;
  undefined2 local_48a;
  float *local_488;
  longlong local_480;
  int *local_478;
  int local_470 [256];
  int local_70;
  int local_6c;
  ulonglong local_68;
  
  local_68 = _DAT_143ac5f40 ^ (ulonglong)auStack_4c8;
  local_480 = 4;
  piVar20 = (int *)(param_1 + 0x44);
  local_488 = param_3;
  do {
    lVar18 = local_480;
    if ((param_4 & 1) != 0) {
      fVar6 = *param_3;
      fVar7 = param_3[1];
      fVar8 = param_3[2];
      fVar9 = param_3[3];
      fVar10 = param_3[4];
      fVar11 = param_3[5];
      fVar12 = param_3[6];
      fVar13 = param_3[7];
      param_3 = local_488;
      if (*piVar20 != -1) {
        lVar4 = *(longlong *)(piVar20 + -5);
        local_478 = local_470;
        iVar17 = 0x100;
        local_6c = 0x100;
        local_70 = 1;
        local_498 = param_4;
        local_470[0] = *piVar20;
        do {
          piVar14 = local_478;
          iVar19 = local_70 + -1;
          lVar18 = (longlong)local_478[iVar19] * 0x40;
          pfVar2 = (float *)(lVar18 + 0x10 + lVar4);
          pfVar1 = (float *)(lVar18 + lVar4);
          auVar21._0_4_ = *pfVar2 - fVar6;
          auVar21._4_4_ = pfVar2[1] - fVar7;
          auVar21._8_4_ = pfVar2[2] - fVar8;
          auVar21._12_4_ = pfVar2[3] - fVar9;
          auVar5._4_4_ = fVar11 - pfVar1[1];
          auVar5._0_4_ = fVar10 - *pfVar1;
          auVar5._8_4_ = fVar12 - pfVar1[2];
          auVar5._12_4_ = fVar13 - pfVar1[3];
          uVar16 = movmskps((int)local_478,auVar21 | auVar5);
          if ((uVar16 & 7) == 0) {
            if (*(int *)(lVar18 + 0x34 + lVar4) == 0) {
              iVar3 = *(int *)(lVar18 + 0x20 + lVar4);
              lVar18 = (longlong)iVar3 * 0xc0;
              local_70 = iVar19;
              cVar15 = func_0x000142cbb350(param_2 + 1,
                                           *(longlong *)(*param_2 + 0x2b8) + 0x98 + lVar18);
              iVar19 = local_70;
              iVar17 = local_6c;
              if (cVar15 != '\0') {
                local_48a = *(undefined2 *)(*param_2 + 0x194);
                local_48c = *(undefined2 *)(*(longlong *)(*param_2 + 0x2b8) + 0xa8 + lVar18);
                local_490 = iVar3;
                FUN_142cc1390(param_2[5],&local_490);
                iVar19 = local_70;
                iVar17 = local_6c;
              }
            }
            else {
              if (iVar19 == iVar17) {
                local_6c = (iVar17 >> 1) + iVar17;
                local_4a8 = &DAT_142f7aa00;
                if (local_6c < 2) {
                  local_6c = 2;
                }
                local_70 = iVar19;
                local_478 = (int *)func_0x000142cadee0(local_6c * 4,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
                FUN_142efe2b0(local_478,piVar14,(longlong)local_70 << 2);
              }
              local_478[iVar19] = *(int *)(lVar18 + 0x2c + lVar4);
              if (local_70 == local_6c) {
                local_6c = local_6c + (local_6c >> 1);
                local_4a8 = &DAT_142f7aa00;
                if (local_6c < 2) {
                  local_6c = 2;
                }
                local_478 = (int *)func_0x000142cadee0(local_6c * 4,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
                FUN_142efe2b0(local_478,piVar14,(longlong)local_70 << 2);
              }
              local_478[local_70] = *(int *)(lVar18 + 0x30 + lVar4);
              iVar19 = local_70 + 1;
              iVar17 = local_6c;
            }
          }
          local_70 = iVar19;
          lVar18 = local_480;
          param_4 = local_498;
        } while (0 < local_70);
        param_3 = local_488;
        if (local_478 != local_470) {
          func_0x000142cadf00();
          param_3 = local_488;
        }
      }
    }
    param_4 = param_4 >> 1;
    piVar20 = piVar20 + 10;
    local_480 = lVar18 + -1;
    if (local_480 == 0) {
      local_498 = param_4;
                    // WARNING: Subroutine does not return
      FUN_1426c3d40(local_68 ^ (ulonglong)auStack_4c8);
    }
  } while( true );
}

