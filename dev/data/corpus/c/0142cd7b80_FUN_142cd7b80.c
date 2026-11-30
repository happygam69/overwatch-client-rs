
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cd7b80(longlong param_1,longlong param_2,longlong param_3)

{
  undefined4 uVar1;
  longlong lVar2;
  undefined8 uVar3;
  undefined1 *puVar4;
  longlong lVar5;
  uint uVar6;
  int *piVar7;
  int iVar8;
  int iVar9;
  longlong lVar10;
  uint uVar11;
  undefined4 *puVar12;
  uint uVar13;
  longlong lVar14;
  int iVar15;
  undefined1 auStack_178 [32];
  undefined *local_158;
  longlong local_148;
  undefined8 local_140;
  undefined8 uStack_138;
  longlong local_130;
  undefined8 local_128;
  int local_120;
  int local_11c;
  longlong local_118;
  uint local_110;
  uint local_10c;
  int local_108;
  longlong local_100;
  longlong local_f8;
  longlong local_f0;
  longlong local_e8;
  int local_d8 [32];
  int *local_58;
  undefined8 local_50;
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_178;
  iVar8 = *(int *)(param_1 + 0x30) + *(int *)(param_1 + 0x2c) + -2;
  local_118 = CONCAT44(local_118._4_4_,iVar8);
  local_158 = &DAT_142f7aa00;
  *(int *)(param_1 + 0x34) = iVar8 * 2;
  local_100 = param_1;
  local_f8 = param_3;
  local_e8 = param_2;
  uVar3 = func_0x000142cadee0(iVar8 * 8,0x10,&DAT_142f7aa00,0);
  *(undefined8 *)(param_1 + 0x10) = uVar3;
  local_158 = &DAT_142f7aa00;
  uVar3 = func_0x000142cadee0(*(undefined4 *)(param_1 + 0x30),0x10,&DAT_142f7aa00,0);
  *(undefined8 *)(param_1 + 0x18) = uVar3;
  FUN_142efe950(uVar3,0xff,(longlong)*(int *)(param_1 + 0x30));
  local_148 = 0;
  local_140 = 0;
  uStack_138 = 0xffffffff00000000;
  local_130 = 0;
  local_128 = 0;
  FUN_142cd70c0();
  iVar15 = 0;
  local_11c = 0;
  if (0 < *(int *)(param_1 + 0x30)) {
    do {
      lVar14 = 0;
      local_108 = *(int *)(param_2 + (longlong)iVar15 * 4);
      local_f0 = param_3 + (longlong)local_11c * 4;
      if (0 < local_108) {
        local_120 = 1;
        do {
          local_110 = *(uint *)(local_f0 + lVar14 * 4);
          uVar13 = (int)local_128 - 1;
          local_10c = *(uint *)(local_f0 + (longlong)(local_120 % local_108) * 4);
          uVar11 = local_10c << 0x10 | local_110;
          uVar6 = uVar11 * 0x8000 + ~uVar11;
          uVar6 = (uVar6 >> 0xc ^ uVar6) * 5;
          uVar6 = (uVar6 >> 4 ^ uVar6) * 0x809;
          iVar8 = *(int *)(local_130 + (ulonglong)((uVar6 >> 0x10 ^ uVar6) & uVar13) * 4);
          while (iVar8 != -1) {
            lVar5 = (longlong)iVar8 * 0x10 + local_148;
            if (*(uint *)(lVar5 + 8) == uVar11) {
              if (lVar5 != 0) {
                *(char *)(lVar5 + 6) = (char)iVar15;
                goto LAB_142cd7f2d;
              }
              break;
            }
            iVar8 = *(int *)(lVar5 + 0xc);
          }
          uVar11 = local_110 << 0x10 | local_10c;
          uVar6 = uVar11 * 0x8000 + ~uVar11;
          uVar6 = (uVar6 >> 0xc ^ uVar6) * 5;
          uVar6 = (uVar6 >> 4 ^ uVar6) * 0x809;
          iVar8 = *(int *)(local_130 + (ulonglong)((uVar6 >> 0x10 ^ uVar6) & uVar13) * 4);
          while (iVar8 != -1) {
            puVar4 = (undefined1 *)((longlong)iVar8 * 0x10 + local_148);
            if (*(uint *)(puVar4 + 8) == uVar11) {
              if (puVar4 != (undefined1 *)0x0) goto LAB_142cd7f0b;
              break;
            }
            iVar8 = *(int *)(puVar4 + 0xc);
          }
          iVar8 = uStack_138._4_4_;
          if (uStack_138._4_4_ == -1) {
            iVar8 = local_140._4_4_;
            if (local_140 < 0) {
              iVar8 = local_140._4_4_ + 1;
            }
            iVar8 = (iVar8 >> 1) + local_140._4_4_;
            if (iVar8 < 2) {
              iVar8 = 2;
            }
            local_158 = &DAT_142f7aa00;
            uVar3 = func_0x000142cadee0(iVar8 << 4,0x10,&DAT_142f7aa00,0);
            FUN_142efe950(uVar3,0,(longlong)iVar8 << 4);
                    // WARNING: Subroutine does not return
            FUN_142efe2b0(uVar3,local_148,(longlong)local_140._4_4_ << 4);
          }
          lVar5 = (ulonglong)((uVar6 >> 0x10 ^ uVar6) & uVar13) * 4;
          uVar1 = *(undefined4 *)(local_148 + 0xc + (longlong)uStack_138._4_4_ * 0x10);
          *(int *)(local_148 + 0xc + (longlong)uStack_138._4_4_ * 0x10) = uStack_138._4_4_;
          local_140 = CONCAT44(local_140._4_4_,(int)local_140 + 1);
          iVar9 = uStack_138._4_4_ + 1;
          if (uStack_138._4_4_ + 1 < (int)uStack_138) {
            iVar9 = (int)uStack_138;
          }
          puVar4 = (undefined1 *)(local_148 + (longlong)uStack_138._4_4_ * 0x10);
          uStack_138 = CONCAT44(uVar1,iVar9);
          *(uint *)(puVar4 + 8) = uVar11;
          *(undefined4 *)(puVar4 + 0xc) = *(undefined4 *)(lVar5 + local_130);
          *(int *)(lVar5 + local_130) = iVar8;
          local_128 = CONCAT44(local_128._4_4_ + 1,(int)local_128);
LAB_142cd7f0b:
          *(uint *)(puVar4 + 8) = uVar11;
          *(undefined2 *)(puVar4 + 3) = 0xffff;
          puVar4[1] = (char)local_110;
          puVar4[2] = (char)iVar15;
          *puVar4 = 1;
          *(undefined2 *)(puVar4 + 6) = 0xffff;
          puVar4[5] = (char)local_10c;
LAB_142cd7f2d:
          local_120 = local_120 + 1;
          lVar14 = lVar14 + 1;
          param_2 = local_e8;
          param_3 = local_f8;
          param_1 = local_100;
        } while (lVar14 < local_108);
      }
      local_11c = local_11c + local_108;
      iVar15 = iVar15 + 1;
    } while (iVar15 < *(int *)(param_1 + 0x30));
    iVar8 = (int)local_118;
  }
  iVar15 = 0;
  if (0 < (int)local_128) {
    do {
      if (*(int *)(local_130 + (longlong)iVar15 * 4) != -1) break;
      iVar15 = iVar15 + 1;
    } while (iVar15 < (int)local_128);
  }
  if (iVar15 != (int)local_128) {
    lVar14 = (longlong)*(int *)(local_130 + (longlong)iVar15 * 4);
    puVar12 = (undefined4 *)(lVar14 * 0x10 + local_148);
    if (puVar12 != (undefined4 *)0x0) {
      lVar5 = 0;
      do {
        *(undefined4 *)(lVar5 + *(longlong *)(param_1 + 0x10)) = *puVar12;
        *(undefined4 *)(lVar5 + 4 + *(longlong *)(param_1 + 0x10)) = puVar12[1];
        if (((int)lVar14 == -1) ||
           (iVar9 = *(int *)(local_148 + 0xc + (longlong)(int)lVar14 * 0x10), iVar9 == -1)) {
          do {
            iVar15 = iVar15 + 1;
            if ((int)local_128 <= iVar15) {
              if (iVar15 == (int)local_128) goto LAB_142cd801e;
              break;
            }
          } while (*(int *)(local_130 + (longlong)iVar15 * 4) == -1);
          iVar9 = *(int *)(local_130 + (longlong)iVar15 * 4);
        }
        lVar14 = (longlong)iVar9;
        puVar12 = (undefined4 *)(lVar14 * 0x10 + local_148);
        lVar5 = lVar5 + 8;
      } while (puVar12 != (undefined4 *)0x0);
    }
  }
LAB_142cd801e:
  uVar6 = 0;
  if (0 < *(int *)(param_1 + 0x30)) {
    lVar14 = (longlong)iVar8;
    local_118 = 0;
    local_f8 = lVar14;
    do {
      lVar2 = local_100;
      lVar5 = local_118;
      iVar15 = 0;
      piVar7 = local_d8;
      lVar10 = 0;
      local_58 = piVar7;
      iVar8 = 0x20;
      local_50 = 0x20;
      if (0 < lVar14) {
        iVar9 = 0;
        do {
          if (*(byte *)(*(longlong *)(param_1 + 0x10) + 2 + lVar10 * 8) == uVar6) {
            if (iVar15 == iVar8) {
              local_50._0_4_ = iVar8 * 2;
              local_158 = &DAT_142f7aa00;
              uVar3 = func_0x000142cadee0(iVar8 << 3,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
              FUN_142efe2b0(uVar3,local_58,(longlong)local_50._4_4_ << 2);
            }
            piVar7[iVar15] = iVar9;
LAB_142cd8147:
            iVar15 = local_50._4_4_ + 1;
            local_50 = CONCAT44(iVar15,(int)local_50);
            piVar7 = local_58;
            iVar8 = (int)local_50;
          }
          else if (*(byte *)(*(longlong *)(param_1 + 0x10) + lVar10 * 8 + 6) == uVar6) {
            if (iVar15 == iVar8) {
              local_50._0_4_ = iVar8 * 2;
              local_158 = &DAT_142f7aa00;
              uVar3 = func_0x000142cadee0(iVar8 << 3,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
              FUN_142efe2b0(uVar3,local_58,(longlong)local_50._4_4_ << 2);
            }
            piVar7[iVar15] = iVar9 + 1;
            goto LAB_142cd8147;
          }
          iVar9 = iVar9 + 2;
          lVar10 = lVar10 + 1;
        } while (lVar10 < lVar14);
      }
      iVar15 = 1;
      iVar8 = *piVar7;
      *(char *)(*(longlong *)(param_1 + 0x18) + local_118) = (char)iVar8;
      if (1 < local_50._4_4_) {
        do {
          lVar14 = *(longlong *)(local_100 + 0x10);
          lVar10 = 0;
          if (0 < local_50._4_4_) {
            do {
              iVar9 = local_58[lVar10];
              if (*(char *)(lVar14 + 1 + (longlong)iVar9 * 4) ==
                  *(char *)(lVar14 + 1 +
                           (longlong)(*(char *)(lVar14 + (longlong)iVar8 * 4) + iVar8) * 4)) {
                *(char *)(lVar14 + (longlong)iVar8 * 4 + 3) = (char)iVar9;
                iVar15 = iVar15 + 1;
                iVar8 = iVar9;
                break;
              }
              lVar10 = lVar10 + 1;
            } while (lVar10 < local_50._4_4_);
          }
          lVar14 = local_f8;
        } while (iVar15 < local_50._4_4_);
      }
      *(char *)(*(longlong *)(local_100 + 0x10) + 3 + (longlong)iVar8 * 4) = (char)*local_58;
      if (local_58 != local_d8) {
        func_0x000142cadf00();
      }
      local_118 = lVar5 + 1;
      uVar6 = uVar6 + 1;
      param_1 = lVar2;
    } while ((int)uVar6 < *(int *)(lVar2 + 0x30));
  }
  func_0x000142cadf00(local_130);
  func_0x000142cadf00(local_148);
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_178);
}

