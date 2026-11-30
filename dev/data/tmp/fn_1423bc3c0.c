
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1423bc3c0(int *param_1,uint *param_2,byte *param_3,int param_4,int param_5,uint param_6,
                  int *param_7,uint param_8)

{
  byte *pbVar1;
  ushort uVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined1 uVar5;
  int iVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  byte *pbVar10;
  uint uVar11;
  int *piVar12;
  byte *pbVar13;
  byte *pbVar14;
  int *piVar15;
  int *piVar16;
  uint uVar17;
  longlong lVar18;
  byte bVar19;
  ulonglong uVar20;
  byte *pbVar21;
  undefined *puVar22;
  ulonglong uVar23;
  ulonglong uVar24;
  bool bVar25;
  undefined1 auStack_228 [32];
  undefined8 local_208;
  undefined8 local_200;
  undefined4 local_1f8;
  byte local_1e8;
  byte local_1e7;
  int *local_1e0;
  byte local_1d8;
  uint local_1d4;
  int local_1d0;
  uint local_1cc;
  int local_1c8;
  int *local_1c0;
  uint local_1b8;
  int local_1b4;
  uint local_1b0;
  uint local_1ac;
  uint *local_1a8;
  longlong local_1a0;
  byte *local_198;
  byte *local_190;
  longlong local_188;
  byte *local_180;
  longlong local_178;
  byte *local_170;
  undefined4 local_168;
  uint local_164;
  uint local_160;
  int *local_158;
  uint local_150;
  uint local_14c;
  int local_148;
  uint local_144;
  uint local_140;
  uint local_13c;
  undefined4 local_138;
  undefined4 local_134;
  longlong local_130;
  undefined2 local_128;
  undefined *local_120;
  undefined *local_118;
  undefined *local_110;
  uint local_108;
  uint local_104;
  uint local_100;
  uint local_fc;
  uint local_f8;
  uint local_f4;
  uint local_f0;
  uint local_ec;
  int local_e8;
  uint local_e4;
  uint local_e0;
  longlong local_d8;
  byte *local_d0;
  byte *local_c8;
  byte *local_c0;
  int local_b8;
  byte *local_b0;
  uint local_a8;
  int local_a4;
  uint local_a0;
  int local_9c;
  undefined4 local_98;
  undefined8 local_80;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 local_68;
  ulonglong local_58;
  
  local_58 = _DAT_143ac5f40 ^ (ulonglong)auStack_228;
  lVar18 = (longlong)param_5;
  pbVar10 = param_3 + lVar18;
  local_1c0 = param_7;
  pbVar14 = pbVar10 + -1;
  local_1d4 = 0;
  local_1b4 = 0;
  local_1d8 = 0;
  local_1e8 = 0;
  local_1e7 = 0;
  local_188 = 0;
  local_198 = (byte *)0x0;
  local_180 = (byte *)0x0;
  local_1e0 = param_1;
  local_1a8 = param_2;
  local_190 = param_3;
  local_178 = lVar18;
  local_170 = pbVar10;
  if ((((param_1 == (int *)0x0) && (param_2 == (uint *)0x0)) && (param_3 == (byte *)0x0)) &&
     ((param_4 == -999 && (param_5 == -999)))) {
    local_1f8 = 0;
    local_200 = 0;
    local_208 = (undefined4 *)0x0;
    FUN_1423add80(0);
    goto LAB_1423bd19b;
  }
  if ((((((param_6 & 0xe20f5a6f) != 0) || (param_1 == (int *)0x0)) ||
       ((param_3 == (byte *)0x0 ||
        ((((param_7 == (int *)0x0 && (0 < (int)param_8)) || ((int)param_8 < 0)) ||
         ((param_4 < 0 || (param_5 < 0)))))))) || (param_4 < param_5)) ||
     ((*param_1 != 0x50435245 || ((*(byte *)(param_1 + 3) & 1) == 0)))) goto LAB_1423bd19b;
  local_1cc = param_1[2] & 0x800;
  local_a8 = param_6 >> 0xf & 1;
  uVar11 = (uint)(local_1cc != 0);
  if ((param_6 >> 0x1b & 1) != 0) {
    local_a8 = 2;
  }
  local_100 = uVar11;
  if ((local_1cc != 0) && ((param_6 >> 0xd & 1) == 0)) {
    iVar6 = FUN_1423bf290(param_3,param_4,&local_1d0);
    if (iVar6 != 0) {
      if (1 < (int)param_8) {
        *param_7 = local_1d0;
        param_7[1] = iVar6;
      }
      goto LAB_1423bd19b;
    }
    if (((0 < param_5) && (param_5 < param_4)) && ((local_190[lVar18] & 0xc0) == 0x80))
    goto LAB_1423bd19b;
  }
  piVar16 = local_1e0;
  puVar22 = *(undefined **)(local_1e0 + 0xc);
  local_130 = (longlong)local_1e0 + (ulonglong)*(ushort *)((longlong)local_1e0 + 0x22);
  local_140 = (uint)*(ushort *)((longlong)local_1e0 + 0x26);
  local_1a0 = 0;
  local_78 = 0;
  local_13c = (uint)*(ushort *)(local_1e0 + 9);
  local_164 = 10000000;
  local_160 = 10000000;
  if (local_1a8 != (uint *)0x0) {
    uVar3 = *local_1a8;
    if ((uVar3 & 1) != 0) {
      local_1a0 = *(longlong *)(local_1a8 + 2);
    }
    if ((uVar3 & 2) != 0) {
      local_164 = local_1a8[4];
    }
    if ((uVar3 & 0x10) != 0) {
      local_160 = local_1a8[10];
    }
    if ((uVar3 & 4) != 0) {
      local_78 = *(undefined8 *)(local_1a8 + 6);
    }
    if ((uVar3 & 8) != 0) {
      puVar22 = *(undefined **)(local_1a8 + 8);
    }
  }
  uVar3 = local_1e0[3];
  if (((uVar3 >> 0xd & 1) != 0) && ((uint)local_1e0[4] < local_164)) {
    local_164 = local_1e0[4];
  }
  if (((uVar3 >> 0xe & 1) != 0) && ((uint)local_1e0[5] < local_160)) {
    local_160 = local_1e0[5];
  }
  local_d0 = local_190;
  local_120 = &DAT_14344e420;
  if (puVar22 != (undefined *)0x0) {
    local_120 = puVar22;
  }
  local_9c = param_5;
  uVar17 = local_1e0[2];
  local_1ac = (uVar17 | param_6) & 0x10;
  local_1b8 = uVar3 & 0x100;
  local_1b0 = uVar17 & 0x40000;
  local_134 = 0;
  local_d8 = (longlong)(int)(local_13c * local_140) +
             (ulonglong)*(ushort *)((longlong)local_1e0 + 0x22) + (longlong)local_1e0;
  local_e8 = 0;
  pbVar1 = local_190 + param_4;
  local_f4 = uVar17 >> 5 & 1;
  local_68 = 0;
  local_f8 = uVar17 >> 0x1d & 1;
  local_70 = 0;
  local_fc = uVar17 >> 0x19 & 1;
  local_80 = 0;
  local_108 = param_6 >> 7 & 1;
  local_104 = param_6 >> 8 & 1;
  local_f0 = param_6 >> 10 & 1;
  local_ec = param_6 >> 0x1c & 1;
  local_e0 = uVar3 >> 0xc & 1;
  local_118 = local_120 + 0x100;
  local_110 = local_120 + 0x340;
  uVar7 = param_6 & 0x1800000;
  local_c8 = pbVar1;
  if (uVar7 == 0) {
    if ((uVar17 & 0x1800000) == 0) {
LAB_1423bc7ad:
      local_e4 = 0;
    }
    else {
      local_e4 = uVar17 >> 0x17 & 1;
    }
  }
  else {
    if (uVar7 != 0x800000) {
      if (uVar7 != 0x1000000) goto LAB_1423bd19b;
      goto LAB_1423bc7ad;
    }
    local_e4 = 1;
  }
  uVar7 = param_6;
  if ((param_6 & 0x700000) == 0) {
    uVar7 = uVar17;
  }
  uVar7 = uVar7 & 0x700000;
  if (uVar7 < 0x300001) {
    if (uVar7 == 0x300000) {
      uVar23 = 2;
      local_148 = 0;
      local_144 = 2;
      local_128 = 0xa0d;
    }
    else {
      if (uVar7 == 0) {
LAB_1423bc7de:
        uVar5 = 10;
      }
      else {
        if (uVar7 != 0x100000) {
          if (uVar7 != 0x200000) goto LAB_1423bd19b;
          goto LAB_1423bc7de;
        }
        uVar5 = 0xd;
      }
      uVar23 = 1;
      local_148 = 0;
      local_144 = 1;
      local_128 = CONCAT11(local_128._1_1_,uVar5);
    }
  }
  else {
    if (uVar7 == 0x400000) {
      local_148 = 1;
    }
    else {
      if (uVar7 != 0x500000) goto LAB_1423bd19b;
      local_148 = 2;
    }
    uVar23 = (ulonglong)local_144;
  }
  if ((local_a8 != 0) && ((uVar3 >> 9 & 1) != 0)) {
LAB_1423bd19b:
    FUN_1426c3d40(local_58 ^ (ulonglong)auStack_228);
    return;
  }
  uVar3 = param_8 / 3;
  uVar17 = uVar3 * 3;
  iVar6 = uVar3 * 6;
  uVar2 = *(ushort *)(local_1e0 + 8);
  local_1d0 = (int)(((longlong)iVar6 / 3 + ((longlong)iVar6 >> 0x3f) & 0xffffffffU) >> 0x1f) +
              iVar6 / 3 + (iVar6 >> 0x1f);
  if ((uVar2 == 0) ||
     ((int)(uint)uVar2 <
      (int)uVar17 / 3 + ((int)uVar17 >> 0x1f) +
      (int)(((longlong)(int)uVar17 / 3 + ((longlong)(int)uVar17 >> 0x3f) & 0xffffffffU) >> 0x1f))) {
    iVar6 = uVar3 * 6;
    local_158 = local_1c0;
    local_1c8 = 0;
    local_14c = iVar6 / 3 + (iVar6 >> 0x1f) +
                (int)(((longlong)iVar6 / 3 + ((longlong)iVar6 >> 0x3f) & 0xffffffffU) >> 0x1f);
    local_150 = uVar17;
    if (local_1c0 != (int *)0x0) goto LAB_1423bc954;
  }
  else {
    iVar6 = uVar2 + 1;
    uVar17 = iVar6 * 3;
    local_158 = (int *)(*(code *)PTR_LAB_143aab320)((ulonglong)uVar17 << 2);
    if (local_158 == (int *)0x0) goto LAB_1423bd19b;
    uVar23 = (ulonglong)local_144;
    local_14c = (uint)(iVar6 * 6) / 3;
    local_1c8 = 1;
LAB_1423bc954:
    piVar15 = local_158 + ((longlong)(int)uVar17 - (ulonglong)*(ushort *)((longlong)piVar16 + 0x1e))
    ;
    if (local_158 + ((longlong)(int)uVar17 - (ulonglong)*(ushort *)((longlong)piVar16 + 0x1e)) <
        local_158 + 2) {
      piVar15 = local_158 + 2;
    }
    piVar12 = local_158 + (longlong)(int)uVar17 + -1;
    if (piVar15 <= piVar12) {
      do {
        *piVar12 = -1;
        piVar12 = piVar12 + -1;
      } while (piVar15 <= piVar12);
      uVar23 = (ulonglong)local_144;
    }
    if (0 < (int)param_8) {
      *local_158 = -1;
      uVar23 = (ulonglong)local_144;
    }
    local_150 = uVar17;
    if (1 < (int)param_8) {
      local_158[1] = -1;
      uVar23 = (ulonglong)local_144;
    }
  }
  local_a0 = 0;
  if (local_1ac == 0) {
    if ((piVar16[3] & 0x10U) == 0) {
      if (((local_1b8 == 0) && (local_1a0 != 0)) && ((*(byte *)(local_1a0 + 4) & 1) != 0)) {
        local_188 = local_1a0 + 8;
      }
      goto LAB_1423bca1a;
    }
    local_1d8 = *(byte *)(piVar16 + 6);
    uVar20 = (ulonglong)local_1d8;
    local_1d4 = 1;
    local_1e8 = local_1d8;
    if ((piVar16[3] & 0x20U) != 0) {
      local_1e8 = local_118[uVar20];
    }
  }
  else {
LAB_1423bca1a:
    uVar20 = 0;
  }
  if ((piVar16[3] & 0x40U) == 0) {
    uVar24 = 0;
  }
  else {
    local_1e7 = *(byte *)((longlong)piVar16 + 0x1a);
    uVar24 = (ulonglong)local_1e7;
    local_1b4 = 1;
    if ((char)piVar16[3] < '\0') {
      local_1e7 = local_118[uVar24];
    }
  }
LAB_1423bca50:
  pbVar13 = pbVar1;
  if (local_1b0 != 0) {
    pbVar13 = pbVar10;
    if (local_1cc == 0) {
      pbVar21 = local_c8;
      if (pbVar10 < local_c8) {
        do {
          if (local_148 == 0) {
            if (((pbVar13 <= pbVar21 + -(longlong)(int)uVar23) && (*pbVar13 == (byte)local_128)) &&
               ((piVar16 = local_1e0, (int)uVar23 == 1 || (pbVar13[1] == local_128._1_1_)))) break;
          }
          else if (pbVar13 < pbVar21) {
            local_208 = (undefined4 *)CONCAT44(local_208._4_4_,uVar11);
            iVar6 = FUN_1423beeb0(pbVar13,local_148,pbVar21,&local_144);
            uVar23 = (ulonglong)local_144;
            piVar16 = local_1e0;
            pbVar21 = local_c8;
            if (iVar6 != 0) break;
          }
          pbVar13 = pbVar13 + 1;
          piVar16 = local_1e0;
        } while (pbVar13 < pbVar21);
      }
    }
    else {
      pbVar21 = local_c8;
      if (pbVar10 < local_c8) {
        do {
          if (local_148 == 0) {
            if (((pbVar13 <= pbVar21 + -(longlong)(int)uVar23) && (*pbVar13 == (byte)local_128)) &&
               ((piVar16 = local_1e0, (int)uVar23 == 1 || (pbVar13[1] == local_128._1_1_)))) break;
          }
          else if (pbVar13 < pbVar21) {
            local_208 = (undefined4 *)CONCAT44(local_208._4_4_,uVar11);
            iVar6 = FUN_1423beeb0(pbVar13,local_148,pbVar21,&local_144);
            uVar23 = (ulonglong)local_144;
            piVar16 = local_1e0;
            pbVar21 = local_c8;
            if (iVar6 != 0) break;
          }
          do {
            pbVar13 = pbVar13 + 1;
            if (pbVar1 <= pbVar13) break;
          } while ((*pbVar13 & 0xc0) == 0x80);
          piVar16 = local_1e0;
        } while (pbVar13 < pbVar21);
      }
    }
  }
  if (((param_6 | piVar16[2]) >> 0x1a & 1) == 0) {
    if (local_1d4 == 0) {
      if (local_1b8 == 0) {
        if (local_188 != 0) {
          while ((pbVar10 < pbVar13 &&
                 ((*(byte *)((ulonglong)(*pbVar10 >> 3) + local_188) & (byte)(1 << (*pbVar10 & 7)))
                  == 0))) {
            pbVar10 = pbVar10 + 1;
          }
        }
      }
      else if (local_d0 + local_178 < pbVar10) {
        uVar4 = local_128;
        if (local_1cc == 0) {
          for (; local_128 = uVar4, pbVar10 < pbVar13; pbVar10 = pbVar10 + 1) {
            if (local_148 == 0) {
              iVar6 = (int)uVar23;
              if (local_d0 + iVar6 <= pbVar10) {
                local_128._0_1_ = (byte)uVar4;
                bVar25 = pbVar10[-(longlong)iVar6] == (byte)local_128;
                if ((bVar25) &&
                   ((iVar6 == 1 ||
                    (local_128._1_1_ = (byte)((ushort)uVar4 >> 8),
                    bVar25 = (pbVar10 + -(longlong)iVar6)[1] == local_128._1_1_, bVar25)))) break;
              }
            }
            else if (local_d0 < pbVar10) {
              local_208._4_4_ = (undefined4)((ulonglong)local_208 >> 0x20);
              local_208 = (undefined4 *)CONCAT44(local_208._4_4_,uVar11);
              iVar6 = FUN_1423bf060(pbVar10,local_148,local_d0,&local_144);
              if (iVar6 != 0) break;
              uVar23 = (ulonglong)local_144;
            }
            uVar4 = local_128;
          }
        }
        else if (pbVar10 < pbVar13) {
          do {
            if (local_148 == 0) {
              iVar6 = (int)uVar23;
              if (local_d0 + iVar6 <= pbVar10) {
                if ((pbVar10[-(longlong)iVar6] == (byte)local_128) &&
                   ((iVar6 == 1 ||
                    (bVar25 = (pbVar10 + -(longlong)iVar6)[1] == local_128._1_1_, bVar25)))) break;
              }
            }
            else if (local_d0 < pbVar10) {
              local_208 = (undefined4 *)CONCAT44(local_208._4_4_,uVar11);
              iVar6 = FUN_1423bf060(pbVar10,local_148,local_d0,&local_144);
              if (iVar6 != 0) break;
              uVar23 = (ulonglong)local_144;
            }
            do {
              pbVar10 = pbVar10 + 1;
              if (pbVar13 <= pbVar10) goto LAB_1423bccf7;
            } while ((*pbVar10 & 0xc0) == 0x80);
            if (pbVar13 <= pbVar10) break;
          } while( true );
        }
LAB_1423bccf7:
        if ((((pbVar10[-1] == 0xd) && (local_148 - 1U < 2)) && (pbVar10 < pbVar13)) &&
           (*pbVar10 == 10)) {
          pbVar10 = pbVar10 + 1;
        }
      }
    }
    else {
      bVar19 = (byte)uVar20;
      if (bVar19 == local_1e8) {
        for (; (pbVar10 < pbVar13 && (*pbVar10 != bVar19)); pbVar10 = pbVar10 + 1) {
        }
      }
      else {
        for (; ((pbVar10 < pbVar13 && (*pbVar10 != bVar19)) && (*pbVar10 != local_1e8));
            pbVar10 = pbVar10 + 1) {
        }
      }
    }
  }
  if ((((param_6 | local_1e0[2]) >> 0x1a & 1) == 0) && (local_a8 == 0)) {
    if ((local_1a0 == 0) ||
       (((*(byte *)(local_1a0 + 4) & 2) == 0 ||
        (*(uint *)(local_1a0 + 0x28) <= (uint)((int)pbVar1 - (int)pbVar10))))) {
      if ((local_1b4 == 0) ||
         ((999 < (longlong)pbVar1 - (longlong)pbVar10 ||
          (pbVar13 = pbVar10 + local_1d4, pbVar13 <= pbVar14)))) goto LAB_1423bce2c;
      if (pbVar13 < pbVar1) {
        bVar19 = (byte)uVar24;
        if (bVar19 == local_1e7) {
          while (pbVar14 = pbVar13 + 1, *pbVar13 != bVar19) {
            pbVar13 = pbVar14;
            if (pbVar1 <= pbVar14) goto LAB_1423bcde7;
          }
        }
        else {
          while( true ) {
            pbVar14 = pbVar13 + 1;
            if ((*pbVar13 == bVar19) || (*pbVar13 == local_1e7)) break;
            pbVar13 = pbVar14;
            if (pbVar1 <= pbVar14) goto LAB_1423bcde7;
          }
        }
        pbVar14 = pbVar13;
        if (pbVar13 < pbVar1) goto LAB_1423bce2c;
      }
    }
LAB_1423bcde7:
    iVar6 = 0;
    goto LAB_1423bcde9;
  }
LAB_1423bce2c:
  local_208 = &local_168;
  iVar6 = 0;
  local_1f8 = 0;
  local_200 = 0;
  local_168 = 0;
  local_98 = 0;
  local_a4 = 0;
  local_138 = 0;
  local_c0 = pbVar10;
  local_b0 = pbVar10;
  iVar8 = FUN_1423add80(pbVar10,local_d8,pbVar10,2);
  piVar16 = local_158;
  iVar9 = local_1d0;
  if ((local_e8 != 0) && (local_198 == (byte *)0x0)) {
    local_198 = local_b0;
    local_180 = pbVar10;
  }
  if (iVar8 < -0x3e0) {
    if (iVar8 != -0x3e1) {
      if (iVar8 != -0x3e4) {
        if (iVar8 != -0x3e3) {
          if (iVar8 != -0x3e2) goto LAB_1423bcfb8;
          pbVar13 = local_c0;
          if (pbVar10 < local_c0) goto LAB_1423bcef1;
        }
        goto LAB_1423bcec5;
      }
      goto LAB_1423bcde9;
    }
    local_134 = local_138;
    pbVar13 = pbVar10;
  }
  else {
    if ((iVar8 != -0x3e0) && (iVar8 != 0)) {
      if (iVar8 != 1) {
LAB_1423bcfb8:
        iVar6 = iVar8;
        if (iVar8 != -999) goto LAB_1423bcde9;
      }
      if (local_1c8 != 0) {
        if (3 < local_1d0) {
          FUN_142efe2b0(local_1c0 + 2,local_158 + 2,(longlong)(local_1d0 + -2) << 2);
        }
        if (iVar9 < local_a4) {
          local_a0 = local_a0 | 0x10000;
        }
        (*(code *)PTR_SUB_143aab328)(piVar16);
      }
      if ((local_a4 / 2 <= (int)(uint)*(ushort *)((longlong)local_1e0 + 0x1e)) &&
         (local_1c0 != (int *)0x0)) {
        piVar16 = local_1c0 + local_a4;
        uVar11 = (uint)*(ushort *)((longlong)local_1e0 + 0x1e) * 2 + 2;
        if ((int)param_8 < (int)uVar11) {
          uVar11 = param_8;
        }
        uVar23 = (ulonglong)((longlong)(local_1c0 + uVar11) + (3 - (longlong)piVar16)) >> 2;
        if (local_1c0 + uVar11 < piVar16) {
          uVar23 = 0;
        }
        if (uVar23 != 0) {
          FUN_142efe950(piVar16,0xffffffff,uVar23 << 2);
        }
      }
      if (1 < (int)param_8) {
        *local_1c0 = (int)local_c0 - (int)local_d0;
        local_1c0[1] = local_b8 - (int)local_d0;
      }
      if ((local_1a8 != (uint *)0x0) && ((*local_1a8 & 0x20) != 0)) {
        **(undefined8 **)(local_1a8 + 0xc) = local_70;
      }
      goto LAB_1423bd19b;
    }
LAB_1423bcec5:
    local_134 = 0;
    pbVar13 = pbVar10 + 1;
    if (local_1cc != 0) {
      for (; (pbVar13 < pbVar1 && ((*pbVar13 & 0xc0) == 0x80)); pbVar13 = pbVar13 + 1) {
      }
    }
  }
LAB_1423bcef1:
  iVar6 = 0;
  if (local_1b0 != 0) {
    if (local_148 == 0) {
      uVar23 = (ulonglong)(int)local_144;
      if (((pbVar10 <= local_c8 + -uVar23) && (*pbVar10 == (byte)local_128)) &&
         ((local_144 == 1 || (pbVar10[1] == local_128._1_1_)))) goto LAB_1423bcde9;
      goto LAB_1423bcf32;
    }
    if (pbVar10 < local_c8) {
      local_208 = (undefined4 *)CONCAT44(local_208._4_4_,uVar11);
      iVar9 = FUN_1423beeb0();
      if (iVar9 == 0) goto LAB_1423bcf2e;
      goto LAB_1423bcde9;
    }
  }
LAB_1423bcf2e:
  uVar23 = (ulonglong)local_144;
LAB_1423bcf32:
  if ((local_1ac != 0) || (pbVar1 < pbVar13)) goto LAB_1423bcde9;
  if ((((local_170 < pbVar13) && (pbVar13[-1] == 0xd)) && (pbVar13 < pbVar1)) &&
     (((*pbVar13 == 10 && ((local_1e0[3] & 0x800U) == 0)) &&
      ((local_148 - 1U < 2 || ((int)uVar23 == 2)))))) {
    pbVar13 = pbVar13 + 1;
  }
  uVar20 = (ulonglong)local_1d8;
  local_70 = 0;
  piVar16 = local_1e0;
  pbVar10 = pbVar13;
  goto LAB_1423bca50;
LAB_1423bcde9:
  if (local_1c8 != 0) {
    (*(code *)PTR_SUB_143aab328)(local_158);
  }
  if ((iVar6 == 0) || (iVar6 == -0xc)) {
    if ((local_180 != (byte *)0x0) && (1 < (int)param_8)) {
      iVar6 = (int)local_190;
      *local_1c0 = (int)local_198 - iVar6;
      local_1c0[1] = (int)pbVar1 - iVar6;
      if (2 < (int)param_8) {
        local_1c0[2] = (int)local_180 - iVar6;
      }
    }
    if ((local_1a8 != (uint *)0x0) && ((*local_1a8 & 0x20) != 0)) {
      **(undefined8 **)(local_1a8 + 0xc) = local_68;
    }
  }
  goto LAB_1423bd19b;
}

