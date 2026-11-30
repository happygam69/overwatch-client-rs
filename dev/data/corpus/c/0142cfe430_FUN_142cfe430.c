
void FUN_142cfe430(longlong param_1,longlong param_2)

{
  undefined4 uVar1;
  longlong lVar2;
  undefined4 *puVar3;
  longlong lVar4;
  longlong lVar5;
  longlong lVar6;
  uint *puVar7;
  undefined4 *puVar8;
  undefined1 auVar9 [16];
  bool bVar10;
  uint *puVar11;
  int iVar12;
  uint uVar13;
  ulonglong *puVar14;
  ulonglong uVar15;
  ulonglong uVar16;
  longlong lVar17;
  uint uVar18;
  undefined8 *puVar20;
  longlong *plVar21;
  longlong lVar22;
  ulonglong uVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar27;
  float fStack_48;
  float fStack_44;
  float fStack_40;
  undefined4 uStack_3c;
  ulonglong uVar19;
  
  uVar23 = 0;
  *(undefined8 *)(param_1 + 0xc70) = 0;
  lVar2 = *(longlong *)(param_2 + 0x18);
  if (param_2 == *(longlong *)(lVar2 + 0x10)) {
    *(undefined8 *)(lVar2 + 0x10) = *(undefined8 *)(param_2 + 0x10);
  }
  else {
    *(undefined8 *)(*(longlong *)(param_2 + 8) + 0x10) = *(undefined8 *)(param_2 + 0x10);
    if (*(longlong *)(param_2 + 0x10) != 0) {
      *(undefined8 *)(*(longlong *)(param_2 + 0x10) + 8) = *(undefined8 *)(param_2 + 8);
    }
  }
  *(undefined8 *)(param_2 + 0x18) = 0;
  *(undefined4 *)(param_1 + 0xc58) = 0;
  *(undefined4 *)(param_1 + 0x450) = 0;
  fVar24 = *(float *)(param_2 + 0x30);
  fVar26 = *(float *)(param_2 + 0x34);
  fVar27 = *(float *)(param_2 + 0x38);
  uVar1 = *(undefined4 *)(param_2 + 0x3c);
  *(undefined4 *)(lVar2 + 100) = 2;
  *(longlong *)(param_1 + 0x858 + (longlong)*(int *)(param_1 + 0xc58) * 8) = lVar2;
  *(int *)(param_1 + 0xc58) = *(int *)(param_1 + 0xc58) + 1;
  lVar2 = *(longlong *)(lVar2 + 8);
  lVar17 = lVar2;
  do {
    lVar22 = *(longlong *)(*(longlong *)(lVar17 + 0x28) + 0x10);
    if (*(int *)(lVar22 + 100) == 0) {
      fVar25 = (fVar24 - *(float *)(lVar22 + 0x40)) * *(float *)(lVar22 + 0x30) +
               (fVar26 - *(float *)(lVar22 + 0x44)) * *(float *)(lVar22 + 0x34) +
               (fVar27 - *(float *)(lVar22 + 0x48)) * *(float *)(lVar22 + 0x38);
      if (fVar25 < *(float *)(param_1 + 0xcac) || fVar25 == *(float *)(param_1 + 0xcac)) {
        *(longlong *)(param_1 + 0x50 + (longlong)*(int *)(param_1 + 0x450) * 8) = lVar17;
        *(int *)(param_1 + 0x450) = *(int *)(param_1 + 0x450) + 1;
      }
      else {
        fStack_48 = fVar24;
        fStack_44 = fVar26;
        fStack_40 = fVar27;
        uStack_3c = uVar1;
        FUN_142d01990(param_1,&fStack_48);
      }
    }
    lVar17 = *(longlong *)(lVar17 + 0x20);
  } while (lVar17 != lVar2);
  FUN_142d002c0(param_1,param_2);
  if (0 < *(int *)(param_1 + 0xc58)) {
    puVar20 = (undefined8 *)(param_1 + 0x858);
    uVar19 = uVar23;
    do {
      puVar3 = (undefined4 *)*puVar20;
      lVar2 = *(longlong *)(puVar3 + 4);
      if (lVar2 != 0) {
        lVar17 = lVar2;
        for (lVar22 = *(longlong *)(lVar2 + 0x10); lVar22 != 0;
            lVar22 = *(longlong *)(lVar22 + 0x10)) {
          lVar17 = lVar22;
        }
        *(undefined8 *)(lVar17 + 0x10) = *(undefined8 *)(param_1 + 0xc70);
        *(longlong *)(param_1 + 0xc70) = lVar2;
        *(undefined8 *)(puVar3 + 4) = 0;
      }
      if (*(longlong *)(puVar3 + 6) != 0) {
        *(undefined8 *)(*(longlong *)(puVar3 + 6) + 0x20) = *(undefined8 *)(puVar3 + 8);
      }
      if (*(longlong *)(puVar3 + 8) != 0) {
        *(undefined8 *)(*(longlong *)(puVar3 + 8) + 0x18) = *(undefined8 *)(puVar3 + 6);
      }
      if (puVar3 == *(undefined4 **)(param_1 + 0x48)) {
        *(undefined8 *)(param_1 + 0x48) = *(undefined8 *)(puVar3 + 8);
      }
      func_0x000142d014e0(puVar3);
      *puVar3 = 0xffffffff;
      uVar18 = (int)uVar19 + 1;
      uVar19 = (ulonglong)uVar18;
      *(undefined8 *)(puVar3 + 2) = 0;
      *(undefined8 *)(puVar3 + 4) = 0;
      *(undefined8 *)(puVar3 + 6) = 0;
      *(undefined8 *)(puVar3 + 8) = 0;
      puVar3[0x19] = 4;
      *puVar20 = 0;
      puVar20 = puVar20 + 1;
    } while ((int)uVar18 < *(int *)(param_1 + 0xc58));
  }
  iVar12 = *(int *)(param_1 + 0x450);
  if (0 < iVar12) {
    plVar21 = (longlong *)(param_1 + 0x458);
    uVar19 = uVar23;
    do {
      lVar2 = *plVar21;
      if (*(int *)(lVar2 + 100) == 0) {
LAB_142cfe640:
        bVar10 = false;
        lVar17 = *(longlong *)(lVar2 + 8);
        do {
          lVar22 = *(longlong *)(lVar17 + 0x10);
          lVar4 = *(longlong *)(*(longlong *)(lVar17 + 0x28) + 0x10);
          lVar5 = *(longlong *)(*(longlong *)(lVar17 + 0x28) + 0x28);
          lVar6 = *(longlong *)(lVar5 + 0x10);
          fVar27 = (*(float *)(lVar4 + 0x40) - *(float *)(lVar22 + 0x40)) *
                   *(float *)(lVar22 + 0x30) +
                   (*(float *)(lVar4 + 0x44) - *(float *)(lVar22 + 0x44)) *
                   *(float *)(lVar22 + 0x34) +
                   (*(float *)(lVar4 + 0x48) - *(float *)(lVar22 + 0x48)) *
                   *(float *)(lVar22 + 0x38);
          fVar24 = -*(float *)(param_1 + 0xcac);
          fVar26 = (*(float *)(lVar6 + 0x40) - *(float *)(lVar4 + 0x40)) * *(float *)(lVar4 + 0x30)
                   + (*(float *)(lVar6 + 0x44) - *(float *)(lVar4 + 0x44)) *
                     *(float *)(lVar4 + 0x34) +
                   (*(float *)(lVar6 + 0x48) - *(float *)(lVar4 + 0x48)) * *(float *)(lVar4 + 0x38);
          auVar9._4_4_ = -(uint)(*(float *)(lVar4 + 0x54) < *(float *)(lVar2 + 0x54));
          auVar9._0_4_ = -(uint)(*(float *)(lVar4 + 0x50) < *(float *)(lVar2 + 0x50));
          auVar9._8_4_ = -(uint)(*(float *)(lVar4 + 0x58) < *(float *)(lVar2 + 0x58));
          auVar9._12_4_ = -(uint)(*(float *)(lVar4 + 0x5c) < *(float *)(lVar2 + 0x5c));
          iVar12 = movmskps((int)lVar5,auVar9);
          if (iVar12 == 0xf) {
            if (fVar24 < fVar27) goto LAB_142cfe8ea;
            if (fVar24 < fVar26) {
              bVar10 = true;
            }
          }
          else {
            if (fVar24 < fVar26) goto LAB_142cfe8ea;
            if (fVar24 < fVar27) {
              bVar10 = true;
            }
          }
          lVar17 = *(longlong *)(lVar17 + 0x20);
          if (lVar17 == *(longlong *)(lVar2 + 8)) {
            if (bVar10) {
              *(undefined4 *)(lVar2 + 100) = 3;
            }
            break;
          }
        } while( true );
      }
      iVar12 = *(int *)(param_1 + 0x450);
      uVar18 = (int)uVar19 + 1;
      uVar19 = (ulonglong)uVar18;
      plVar21 = plVar21 + 1;
    } while ((int)uVar18 < iVar12);
  }
  if (0 < iVar12) {
    plVar21 = (longlong *)(param_1 + 0x458);
    uVar19 = uVar23;
    do {
      lVar2 = *plVar21;
      if (*(int *)(lVar2 + 100) == 3) {
        *(undefined4 *)(lVar2 + 100) = 0;
        do {
          lVar17 = *(longlong *)(lVar2 + 8);
          while( true ) {
            lVar22 = *(longlong *)(lVar17 + 0x10);
            lVar4 = *(longlong *)(*(longlong *)(lVar17 + 0x28) + 0x10);
            lVar5 = *(longlong *)(*(longlong *)(*(longlong *)(lVar17 + 0x28) + 0x28) + 0x10);
            if ((-*(float *)(param_1 + 0xcac) <
                 (*(float *)(lVar4 + 0x40) - *(float *)(lVar22 + 0x40)) * *(float *)(lVar22 + 0x30)
                 + (*(float *)(lVar4 + 0x44) - *(float *)(lVar22 + 0x44)) *
                   *(float *)(lVar22 + 0x34) +
                 (*(float *)(lVar4 + 0x48) - *(float *)(lVar22 + 0x48)) * *(float *)(lVar22 + 0x38))
               || (-*(float *)(param_1 + 0xcac) <
                   (*(float *)(lVar5 + 0x40) - *(float *)(lVar4 + 0x40)) * *(float *)(lVar4 + 0x30)
                   + (*(float *)(lVar5 + 0x44) - *(float *)(lVar4 + 0x44)) *
                     *(float *)(lVar4 + 0x34) +
                   (*(float *)(lVar5 + 0x48) - *(float *)(lVar4 + 0x48)) * *(float *)(lVar4 + 0x38))
               ) break;
            lVar17 = *(longlong *)(lVar17 + 0x20);
            if (lVar17 == *(longlong *)(lVar2 + 8)) goto LAB_142cfe7e3;
          }
          FUN_142d017e0(param_1,lVar17);
        } while( true );
      }
LAB_142cfe7e3:
      uVar18 = (int)uVar19 + 1;
      uVar19 = (ulonglong)uVar18;
      plVar21 = plVar21 + 1;
    } while ((int)uVar18 < *(int *)(param_1 + 0x450));
  }
  puVar11 = *(uint **)(param_1 + 0xc70);
  do {
    while( true ) {
      if (puVar11 == (uint *)0x0) {
        *(undefined8 *)(param_1 + 0xc70) = 0;
        *(undefined4 *)(param_1 + 0x450) = 0;
        puVar3 = *(undefined4 **)(param_1 + 0xc60);
        while (puVar3 != (undefined4 *)0x0) {
          puVar8 = *(undefined4 **)(puVar3 + 8);
          func_0x000142d014e0(puVar3);
          *puVar3 = 0xffffffff;
          *(undefined8 *)(puVar3 + 2) = 0;
          *(undefined8 *)(puVar3 + 4) = 0;
          *(undefined8 *)(puVar3 + 6) = 0;
          *(undefined8 *)(puVar3 + 8) = 0;
          puVar3[0x19] = 4;
          puVar3 = puVar8;
        }
        *(undefined8 *)(param_1 + 0xc60) = 0;
        return;
      }
      puVar7 = *(uint **)(puVar11 + 4);
      fVar24 = *(float *)(param_1 + 0xcb0);
      uVar19 = uVar23;
      if (0 < (int)*(uint *)(param_1 + 0x450)) {
        puVar14 = (ulonglong *)(param_1 + 0x458);
        uVar15 = (ulonglong)*(uint *)(param_1 + 0x450);
        do {
          uVar16 = *puVar14;
          if ((*(int *)(uVar16 + 100) != 1) &&
             (fVar26 = ((float)puVar11[0xc] - *(float *)(uVar16 + 0x40)) * *(float *)(uVar16 + 0x30)
                       + ((float)puVar11[0xd] - *(float *)(uVar16 + 0x44)) *
                         *(float *)(uVar16 + 0x34) +
                       ((float)puVar11[0xe] - *(float *)(uVar16 + 0x48)) * *(float *)(uVar16 + 0x38)
             , fVar24 < fVar26)) {
            uVar19 = uVar16;
            fVar24 = fVar26;
          }
          puVar14 = puVar14 + 1;
          uVar15 = uVar15 - 1;
        } while (uVar15 != 0);
      }
      plVar21 = *(longlong **)(param_1 + 0xc78);
      uVar18 = *puVar11;
      uVar15 = (ulonglong)(int)uVar18;
      if (uVar19 != 0) break;
      iVar12 = *(int *)((longlong)plVar21 + 0xc);
      lVar2 = *plVar21;
      uVar13 = iVar12 - 1;
      puVar3 = *(undefined4 **)(lVar2 + uVar15 * 8);
      *(uint *)((longlong)plVar21 + 0xc) = uVar13;
      if ((uVar13 == 0) || (uVar18 == uVar13)) {
        *(undefined8 *)(lVar2 + -8 + (longlong)iVar12 * 8) = 0;
      }
      else {
        *(undefined8 *)(lVar2 + uVar15 * 8) = *(undefined8 *)(lVar2 + -8 + (longlong)iVar12 * 8);
        **(uint **)(*plVar21 + uVar15 * 8) = uVar18;
        lVar2 = *(longlong *)(*plVar21 + uVar15 * 8);
        uVar1 = *(undefined4 *)(lVar2 + 4);
        *(undefined4 *)(lVar2 + 4) = puVar3[1];
        FUN_142d01a70(plVar21,uVar18,uVar1);
        *(undefined8 *)(*plVar21 + (longlong)*(int *)((longlong)plVar21 + 0xc) * 8) = 0;
        *puVar3 = 0xffffffff;
      }
      puVar11[6] = 0;
      puVar11[7] = 0;
      puVar11[2] = 0;
      puVar11[3] = 0;
      puVar11[4] = 0;
      puVar11[5] = 0;
      puVar11 = puVar7;
    }
    fVar24 = -fVar24;
    lVar2 = *(longlong *)(*plVar21 + uVar15 * 8);
    if (*(float *)(lVar2 + 4) <= fVar24) {
      if (fVar24 != *(float *)(lVar2 + 4)) {
        *(float *)(lVar2 + 4) = fVar24;
        FUN_142d01700(plVar21,uVar18);
      }
    }
    else {
      *(float *)(lVar2 + 4) = fVar24;
      while (0 < (int)uVar18) {
        lVar2 = *plVar21;
        uVar18 = ((int)uVar15 + -1) / 2;
        lVar22 = (longlong)(int)uVar18;
        lVar17 = *(longlong *)(lVar2 + lVar22 * 8);
        if (*(float *)(lVar17 + 4) <= fVar24) break;
        uVar16 = uVar15 & 0xffffffff;
        *(undefined8 *)(lVar2 + lVar22 * 8) = *(undefined8 *)(lVar2 + uVar16 * 8);
        *(longlong *)(*plVar21 + uVar16 * 8) = lVar17;
        **(uint **)(*plVar21 + lVar22 * 8) = uVar18;
        **(int **)(*plVar21 + uVar16 * 8) = (int)uVar15;
        uVar15 = (ulonglong)uVar18;
      }
    }
    *(ulonglong *)(puVar11 + 6) = uVar19;
    puVar11[2] = 0;
    puVar11[3] = 0;
    *(undefined8 *)(puVar11 + 4) = *(undefined8 *)(uVar19 + 0x10);
    if (*(longlong *)(uVar19 + 0x10) != 0) {
      *(uint **)(*(longlong *)(uVar19 + 0x10) + 8) = puVar11;
    }
    *(uint **)(uVar19 + 0x10) = puVar11;
    puVar11 = puVar7;
  } while( true );
LAB_142cfe8ea:
  FUN_142d017e0(param_1,lVar17);
  goto LAB_142cfe640;
}

