
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_141b91290(longlong param_1,undefined8 *param_2)

{
  short sVar1;
  bool bVar2;
  longlong lVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  int iVar6;
  int *piVar7;
  ulonglong uVar8;
  int iVar9;
  ulonglong uVar10;
  longlong lVar11;
  short sVar12;
  ushort uVar13;
  ushort uVar14;
  ulonglong uVar15;
  ulonglong uVar16;
  longlong *plVar17;
  undefined8 *puVar18;
  int iVar19;
  float fVar20;
  undefined1 auVar21 [16];
  float fVar22;
  float afStack_160 [5];
  float fStack_14c;
  longlong lStack_148;
  longlong lStack_140;
  undefined8 uStack_138;
  undefined8 uStack_130;
  undefined8 uStack_128;
  undefined8 uStack_120;
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  longlong lStack_f0;
  ushort uStack_e8;
  undefined2 uStack_e6;
  undefined4 uStack_e4;
  undefined8 *puStack_d8;
  undefined8 *puStack_d0;
  undefined4 local_c8;
  undefined4 uStack_c4;
  undefined4 uStack_c0;
  undefined4 uStack_bc;
  undefined4 local_b8;
  undefined4 uStack_b4;
  undefined4 uStack_b0;
  undefined4 uStack_ac;
  undefined8 local_a8;
  undefined8 uStack_a0;
  
  iVar9 = _DAT_144137d78;
  uVar15 = 0;
  piVar7 = (int *)(param_1 + 0x68);
  uVar8 = uVar15;
  uVar16 = uVar15;
  do {
    if ((*(longlong *)(piVar7 + -8) != 0) && (*piVar7 != _DAT_144137d78)) {
      uVar10 = (longlong)(int)uVar16 * 0x30 + 0x48 + param_1;
      break;
    }
    uVar16 = (ulonglong)((int)uVar16 + 1);
    uVar8 = uVar8 + 1;
    piVar7 = piVar7 + 0xc;
    uVar10 = uVar15;
  } while ((longlong)uVar8 < 2);
  if (((*(byte *)(param_2 + 10) & 0x10) == 0) || (*(longlong *)(param_1 + 0x48) != 0)) {
    if ((uVar10 != 0) &&
       (fVar20 = *(float *)(uVar10 + 0x24) - 0.00011920929,
       fVar20 < *(float *)(uVar10 + 0x28) || fVar20 == *(float *)(uVar10 + 0x28))) {
      FUN_141b92d40(param_1,param_2,uVar10);
      return;
    }
    lStack_f0 = func_0x000141b863f0(param_1);
    uStack_110 = param_2[5];
    uStack_138 = _DAT_143a1aa40;
    uStack_130 = _DAT_143a1aa48;
    uStack_108 = 0;
    uStack_100 = 0;
    uStack_128 = 0;
    uStack_120 = 0;
    uStack_118 = 0;
    uStack_f8 = 0;
    uStack_e6 = *(undefined2 *)(lStack_f0 + 0xf4);
    uStack_e4 = 0x3f800000;
    uStack_e8 = *(ushort *)(param_2 + 10) & 0xffc | 3;
    if (((*(ushort *)(param_2 + 10) >> 0xc & 1) == 0) && (param_2[4] == 0)) {
      uVar4 = 0xf00;
    }
    else {
      uVar4 = 0xf01;
    }
    FUN_141b80810(&uStack_138,uVar4);
    FUN_141b807d0(&uStack_138,(byte)((ushort)*(undefined2 *)(param_2 + 10) >> 0xd) & 1);
    FUN_141b80790(&uStack_138,(byte)((ushort)*(undefined2 *)(param_2 + 10) >> 0xe) & 1);
    if ((uStack_e8 & 2) != 0) {
      FUN_141b80750(&uStack_138,*(ushort *)(param_2 + 10) >> 0xf);
    }
    iVar19 = -1;
    afStack_160[3] = 1.0;
    if ((*(longlong *)(param_1 + 0x48) == 0) || (*(int *)(param_1 + 0x68) == iVar9)) {
      afStack_160[0] = 0.0;
    }
    else {
      fVar20 = *(float *)(param_1 + 0x6c);
      afStack_160[0] = 1.0;
      if (*(float *)(param_1 + 0x70) < fVar20 - 0.00011920929) {
        if (fVar20 <= 0.00011920929) {
          afStack_160[0] = 1.0;
        }
        else {
          auVar21 = rcpss(ZEXT416((uint)fVar20),ZEXT416((uint)fVar20));
          fVar22 = auVar21._0_4_;
          afStack_160[0] = (fVar22 * 2.0 - fVar22 * fVar22 * fVar20) * *(float *)(param_1 + 0x70);
          if (1.0 <= afStack_160[0]) {
            afStack_160[0] = 1.0;
          }
          if (afStack_160[0] <= 0.0) {
            afStack_160[0] = 0.0;
          }
        }
      }
      if (afStack_160[0] >= 0.004) {
        afStack_160[3] = 1.0 - afStack_160[0];
      }
      iVar19 = (afStack_160[0] < 0.004 ^ 1) - 1;
    }
    iVar6 = iVar19;
    if ((*(longlong *)(param_1 + 0x78) == 0) || (*(int *)(param_1 + 0x98) == iVar9)) {
      afStack_160[1] = 0.0;
    }
    else {
      fVar20 = *(float *)(param_1 + 0x9c);
      afStack_160[1] = afStack_160[3];
      if (*(float *)(param_1 + 0xa0) < fVar20 - 0.00011920929) {
        if (fVar20 <= 0.00011920929) {
          afStack_160[1] = 1.0;
        }
        else {
          auVar21 = rcpss(ZEXT416((uint)fVar20),ZEXT416((uint)fVar20));
          fVar22 = auVar21._0_4_;
          afStack_160[1] = (fVar22 * 2.0 - fVar22 * fVar22 * fVar20) * *(float *)(param_1 + 0xa0);
          if (1.0 <= afStack_160[1]) {
            afStack_160[1] = 1.0;
          }
          if (afStack_160[1] <= 0.0) {
            afStack_160[1] = 0.0;
          }
        }
        afStack_160[1] = afStack_160[1] * afStack_160[3];
      }
      if (0.004 <= afStack_160[1]) {
        afStack_160[3] = afStack_160[3] - afStack_160[1];
        iVar6 = 1;
        if (iVar19 < 0) {
          iVar19 = 1;
        }
      }
    }
    if ((*(longlong *)(param_1 + 0xa8) == 0) || (*(int *)(param_1 + 200) == iVar9)) {
      afStack_160[2] = 0.0;
    }
    else {
      fVar20 = *(float *)(param_1 + 0xcc);
      afStack_160[2] = afStack_160[3];
      if (*(float *)(param_1 + 0xd0) < fVar20 - 0.00011920929) {
        if (fVar20 <= 0.00011920929) {
          afStack_160[2] = 1.0;
        }
        else {
          auVar21 = rcpss(ZEXT416((uint)fVar20),ZEXT416((uint)fVar20));
          fVar22 = auVar21._0_4_;
          afStack_160[2] = (fVar22 * 2.0 - fVar22 * fVar22 * fVar20) * *(float *)(param_1 + 0xd0);
          if (1.0 <= afStack_160[2]) {
            afStack_160[2] = 1.0;
          }
          if (afStack_160[2] <= 0.0) {
            afStack_160[2] = 0.0;
          }
        }
        afStack_160[2] = afStack_160[2] * afStack_160[3];
      }
      if (0.004 <= afStack_160[2]) {
        afStack_160[3] = afStack_160[3] - afStack_160[2];
        iVar6 = 2;
        if (iVar19 < 0) {
          iVar19 = 2;
        }
      }
    }
    if ((*(longlong *)(param_1 + 0xd8) == 0) || (*(int *)(param_1 + 0xf8) == iVar9)) {
      afStack_160[3] = 0.0;
    }
    else if (0.004 <= afStack_160[3]) {
      iVar6 = 3;
      if (iVar19 < 0) {
        iVar19 = 3;
      }
    }
    bVar2 = false;
    if (iVar19 < 0) {
      if (uVar10 == 0) {
        FUN_141b83d60(*(undefined8 *)(param_1 + 0x38),param_2,0,0);
      }
      else {
        FUN_141b92d40(param_1,param_2,uVar10);
      }
    }
    else {
      lVar11 = (longlong)iVar19;
      lVar3 = (longlong)iVar6;
      fVar20 = 0.0;
      lStack_140 = lVar11;
      lStack_148 = lVar3;
      if (lVar11 <= lVar3) {
        plVar17 = (longlong *)(lVar11 * 0x30 + 0x48 + param_1);
        iVar9 = iVar19;
        do {
          fVar22 = afStack_160[lVar11];
          if (0.004 <= fVar22) {
            puVar18 = &uStack_138;
            if (iVar9 == iVar19) {
              puVar18 = param_2;
            }
            if (*plVar17 == 0) {
              FUN_141b83d60(*(undefined8 *)(param_1 + 0x38),puVar18,0,0);
            }
            else {
              FUN_141b92d40(param_1,puVar18,plVar17);
            }
            if (lVar11 != lStack_140) {
              puStack_d0 = &uStack_138;
              bVar2 = true;
              afStack_160[4] = fVar20;
              fStack_14c = fVar22;
              puStack_d8 = param_2;
              FUN_141b812c0(&puStack_d8,afStack_160 + 4,2,1,0);
              if ((*(ushort *)(param_2 + 10) & 0x8000) != 0) {
                uVar4 = FUN_141b81150(param_2);
                FUN_141b6f370(uVar4);
                if ((uStack_e8 & 0x8000) != 0) {
                  uVar4 = FUN_141b81150(param_2);
                  fVar20 = fStack_14c;
                  uVar5 = FUN_141b81150(&uStack_138);
                  FUN_141b6ee80(uVar4,uVar5,fVar20);
                }
              }
              fVar22 = 1.0;
            }
            *(ushort *)(param_2 + 10) =
                 *(ushort *)(param_2 + 10) | *(ushort *)(puVar18 + 10) & 0xf00;
            lVar3 = lStack_148;
            fVar20 = fVar22;
          }
          iVar9 = iVar9 + 1;
          lVar11 = lVar11 + 1;
          plVar17 = plVar17 + 6;
        } while (lVar11 <= lVar3);
        if (bVar2) {
          if (((*(ushort *)(param_2 + 10) & 0x1000) == 0) && (param_2[4] == 0)) {
            FUN_141b82d70(param_2);
          }
          else {
            FUN_141b82d70(param_2);
          }
        }
      }
    }
    FUN_141b79d10(&uStack_138);
    return;
  }
  if (uVar10 == 0) {
    FUN_141b83d60(*(undefined8 *)(param_1 + 0x38),param_2,0,0);
    return;
  }
  FUN_141b92d40(param_1,param_2,uVar10);
  fVar20 = *(float *)(uVar10 + 0x24) - 0.00011920929;
  if (fVar20 < *(float *)(uVar10 + 0x28) || fVar20 == *(float *)(uVar10 + 0x28)) {
    return;
  }
  if (((*(ushort *)(param_2 + 10) & 0x1000) == 0) && (param_2[4] == 0)) {
    return;
  }
  fVar20 = *(float *)(param_1 + 0x6c);
  if (fVar20 <= 0.00011920929) {
    fVar20 = 1.0;
  }
  else {
    auVar21 = rcpss(ZEXT416((uint)fVar20),ZEXT416((uint)fVar20));
    fVar22 = auVar21._0_4_;
    fVar20 = (fVar22 * 2.0 - fVar22 * fVar22 * fVar20) * *(float *)(param_1 + 0x70);
    if (1.0 <= fVar20) {
      fVar20 = 1.0;
    }
    if (fVar20 <= 0.0) {
      fVar20 = 0.0;
    }
  }
  sVar1 = *(short *)((longlong)param_2 + 0x52);
  local_c8 = 0;
  uStack_c4 = 0;
  uStack_c0 = 0;
  uStack_bc = 0x3f800000;
  local_b8 = 0x3f800000;
  uStack_b4 = 0x3f800000;
  uStack_b0 = 0x3f800000;
  uStack_ac = 0x3f800000;
  local_a8 = 0;
  uStack_a0 = 0;
  if ((short)(sVar1 + 1U) <= sVar1) {
    uVar15 = (ulonglong)(ushort)(sVar1 + 1U);
  }
  lVar3 = FUN_141b81240(param_2);
  if ((short)uVar15 < sVar1) {
    do {
      sVar12 = (short)uVar15;
      if (((longlong *)param_2[5] == (longlong *)0x0) ||
         ((*(ulonglong *)(*(longlong *)param_2[5] + ((longlong)sVar12 >> 6) * 8) >>
           ((int)sVar12 & 0x3fU) & 1) != 0)) goto LAB_141b91480;
      uVar15 = (ulonglong)(ushort)(sVar12 + 1U);
    } while ((short)(sVar12 + 1U) < sVar1);
  }
LAB_141b91510:
  if ((*(ushort *)(param_2 + 10) & 0x2000) != 0) {
    uVar4 = FUN_141b811f0(param_2);
    FUN_141b6f370(uVar4,1.0 - fVar20,param_2[5]);
  }
  if ((*(ushort *)(param_2 + 10) & 0x4000) != 0) {
    uVar4 = FUN_141b811a0(param_2);
    FUN_141b6f370(uVar4);
  }
  return;
LAB_141b91480:
  while( true ) {
    lVar11 = (longlong)(short)uVar15 * 0x30 + lVar3;
    func_0x000140678cd0(lVar11);
    uVar13 = (short)uVar15 + 1;
    uVar14 = 0;
    if ((short)uVar13 <= sVar1) {
      uVar14 = uVar13;
    }
    *(float *)(lVar11 + 0x10) =
         (1.0 - *(float *)(lVar11 + 0x10)) * fVar20 + *(float *)(lVar11 + 0x10);
    *(float *)(lVar11 + 0x14) =
         (1.0 - *(float *)(lVar11 + 0x14)) * fVar20 + *(float *)(lVar11 + 0x14);
    *(float *)(lVar11 + 0x18) =
         (1.0 - *(float *)(lVar11 + 0x18)) * fVar20 + *(float *)(lVar11 + 0x18);
    *(float *)(lVar11 + 0x1c) =
         (1.0 - *(float *)(lVar11 + 0x1c)) * fVar20 + *(float *)(lVar11 + 0x1c);
    *(float *)(lVar11 + 0x20) =
         (0.0 - *(float *)(lVar11 + 0x20)) * fVar20 + *(float *)(lVar11 + 0x20);
    *(float *)(lVar11 + 0x24) =
         (0.0 - *(float *)(lVar11 + 0x24)) * fVar20 + *(float *)(lVar11 + 0x24);
    *(float *)(lVar11 + 0x28) =
         (0.0 - *(float *)(lVar11 + 0x28)) * fVar20 + *(float *)(lVar11 + 0x28);
    *(float *)(lVar11 + 0x2c) =
         (0.0 - *(float *)(lVar11 + 0x2c)) * fVar20 + *(float *)(lVar11 + 0x2c);
    if (sVar1 <= (short)uVar14) break;
    while( true ) {
      uVar15 = (ulonglong)uVar14;
      if (((longlong *)param_2[5] == (longlong *)0x0) ||
         ((*(ulonglong *)(*(longlong *)param_2[5] + ((longlong)(short)uVar14 >> 6) * 8) >>
           ((int)(short)uVar14 & 0x3fU) & 1) != 0)) break;
      uVar14 = uVar14 + 1;
      if (sVar1 <= (short)uVar14) goto LAB_141b91510;
    }
  }
  goto LAB_141b91510;
}

