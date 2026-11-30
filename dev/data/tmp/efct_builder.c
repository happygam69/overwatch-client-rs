
undefined8 FUN_142e4a780(longlong param_1,longlong param_2,longlong param_3)

{
  uint *puVar1;
  undefined4 *puVar2;
  byte bVar3;
  short sVar4;
  ushort uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined8 uVar9;
  char cVar10;
  undefined1 uVar11;
  int *piVar12;
  ulonglong uVar13;
  ulonglong uVar14;
  longlong lVar15;
  longlong lVar16;
  uint uVar17;
  int iVar18;
  longlong lVar19;
  uint uVar20;
  undefined8 *puVar21;
  longlong *plVar22;
  int iVar23;
  uint local_res8 [2];
  
  lVar19 = *(longlong *)(param_1 + 8);
  *(undefined8 *)(param_3 + 0x60) = *(undefined8 *)(lVar19 + 0x20);
  *(undefined8 *)(param_3 + 0x68) = *(undefined8 *)(lVar19 + 0x28);
  *(undefined8 *)(param_3 + 0x70) = *(undefined8 *)(lVar19 + 0x30);
  *(undefined4 *)(param_3 + 0x78) = *(undefined4 *)(lVar19 + 0x50);
  *(undefined4 *)(param_3 + 0x7c) = *(undefined4 *)(lVar19 + 0x38);
  *(undefined4 *)(param_3 + 0x80) = *(undefined4 *)(lVar19 + 0x3c);
  *(undefined4 *)(param_3 + 0x84) = *(undefined4 *)(lVar19 + 0x40);
  *(undefined4 *)(param_3 + 0x88) = *(undefined4 *)(lVar19 + 0x44);
  *(undefined2 *)(param_3 + 0x90) = *(undefined2 *)(lVar19 + 0x48);
  *(undefined2 *)(param_3 + 0x92) = *(undefined2 *)(lVar19 + 0x4a);
  *(undefined2 *)(param_3 + 0x94) = *(undefined2 *)(lVar19 + 0x4c);
  *(undefined2 *)(param_3 + 0x96) = *(undefined2 *)(lVar19 + 0x4e);
  *(undefined2 *)(param_3 + 0x98) = *(undefined2 *)(lVar19 + 0x54);
  *(undefined2 *)(param_3 + 0x9c) = *(undefined2 *)(lVar19 + 0x56);
  *(undefined2 *)(param_3 + 0x9e) = *(undefined2 *)(lVar19 + 0x58);
  *(undefined2 *)(param_3 + 0xa0) = *(undefined2 *)(lVar19 + 0x5a);
  *(undefined2 *)(param_3 + 0xa2) = *(undefined2 *)(lVar19 + 0x5c);
  *(undefined2 *)(param_3 + 0xa4) = *(undefined2 *)(lVar19 + 0x5e);
  *(undefined2 *)(param_3 + 0xa6) = *(undefined2 *)(lVar19 + 0x60);
  *(undefined2 *)(param_3 + 0xa8) = *(undefined2 *)(lVar19 + 0x62);
  *(undefined2 *)(param_3 + 0xaa) = *(undefined2 *)(lVar19 + 100);
  *(undefined2 *)(param_3 + 0xac) = *(undefined2 *)(lVar19 + 0x66);
  *(undefined2 *)(param_3 + 0xae) = *(undefined2 *)(lVar19 + 0x68);
  *(undefined4 *)(param_3 + 0xb0) = *(undefined4 *)(lVar19 + 0x6c);
  *(undefined1 *)(param_3 + 0xb4) = *(undefined1 *)(lVar19 + 0x70);
  *(undefined1 *)(param_3 + 0xb5) = *(undefined1 *)(lVar19 + 0x71);
  bVar3 = *(byte *)(lVar19 + 0x76);
  *(byte *)(param_3 + 0xb6) = bVar3;
  *(undefined1 *)(param_3 + 0xb7) = *(undefined1 *)(lVar19 + 0x72);
  *(undefined1 *)(param_3 + 0xb9) = *(undefined1 *)(lVar19 + 0x73);
  *(undefined1 *)(param_3 + 0xba) = *(undefined1 *)(lVar19 + 0x74);
  *(undefined1 *)(param_3 + 0xbb) = *(undefined1 *)(lVar19 + 0x75);
  *(longlong *)(param_3 + 0x50) = param_3 + 0xc0;
  uVar17 = (uint)bVar3 * 4 + 0xc0;
  uVar20 = uVar17 + (uint)bVar3 * 4;
  *(ulonglong *)(param_3 + 0x58) = (ulonglong)uVar17 + param_3;
  ScaleFloatRunToQ12(param_3 + 0xc0,*(undefined8 *)(lVar19 + 0x10),bVar3);
  ScaleFloatRunToQ12(*(undefined8 *)(param_3 + 0x58),*(undefined8 *)(lVar19 + 0x18));
  if (*(longlong *)(param_1 + 0x18) != 0) {
    local_res8[0] = uVar20 + 0xf & 0xfffffff0;
    cVar10 = FUN_142e4fbe0(param_2,*(longlong *)(param_1 + 0x18) + 0x10,param_3,local_res8);
    uVar20 = local_res8[0];
    if (cVar10 == '\0') {
      return 0;
    }
  }
  lVar16 = *(longlong *)(param_1 + 0x20);
  if (lVar16 != 0) {
    *(undefined4 *)(param_3 + 0x48) = *(undefined4 *)(lVar16 + 0x20);
    iVar18 = (uVar20 + 0xf & 0xfffffff0) - 0x38;
    lVar15 = (longlong)iVar18 + 0x38 + param_3;
    *(longlong *)(param_3 + 0x38) = lVar15;
    iVar18 = *(int *)(lVar16 + 0x20) * 4 + iVar18;
    func_0x000141c232f0(lVar15,*(undefined8 *)(lVar16 + 0x10));
    lVar15 = (longlong)iVar18 + 0x38 + param_3;
    *(longlong *)(param_3 + 0x40) = lVar15;
    iVar23 = *(int *)(lVar16 + 0x20);
    func_0x000141c232f0(lVar15,*(undefined8 *)(lVar16 + 0x18));
    uVar20 = iVar23 * 2 + 0x38 + iVar18;
  }
  uVar17 = uVar20 + 0xf & 0xfffffff0;
  uVar13 = (ulonglong)uVar17;
  *(uint *)(param_3 + 0x8c) = uVar17;
  uVar20 = **(uint **)(param_1 + 0x10);
  if (uVar20 < 0x45435246) {
    if (uVar20 == 0x45435245) {
      uVar20 = 0;
      piVar12 = (int *)&DAT_143610490;
      do {
        if (*piVar12 == 0x45435245) {
          uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
          goto LAB_142e4bdf7;
        }
        uVar20 = uVar20 + 1;
        piVar12 = piVar12 + 2;
      } while (uVar20 < 0x35);
      uVar11 = 0x35;
LAB_142e4bdf7:
      *(undefined1 *)(param_3 + 0xb8) = uVar11;
      lVar19 = *(longlong *)(param_1 + 0x10);
      *(undefined4 *)(uVar13 + param_3) = *(undefined4 *)(lVar19 + 0x10);
      *(undefined2 *)(uVar13 + 4 + param_3) = *(undefined2 *)(lVar19 + 0x14);
      *(undefined2 *)(uVar13 + 6 + param_3) = *(undefined2 *)(lVar19 + 0x16);
      *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x18);
      *(undefined2 *)(uVar13 + 10 + param_3) = *(undefined2 *)(lVar19 + 0x1a);
      *(undefined2 *)(uVar13 + 0xc + param_3) = *(undefined2 *)(lVar19 + 0x1c);
      *(undefined1 *)(uVar13 + 0xe + param_3) = *(undefined1 *)(lVar19 + 0x1e);
      *(undefined1 *)(uVar13 + 0xf + param_3) = *(undefined1 *)(lVar19 + 0x1f);
      return 1;
    }
    if (uVar20 < 0x45434554) {
      if (uVar20 == 0x45434553) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45434553) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto LAB_142e4b4f1;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4b4f1:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        *(undefined4 *)(uVar13 + 8 + param_3) = *(undefined4 *)(lVar19 + 0x18);
        *(undefined2 *)(uVar13 + 0xc + param_3) = *(undefined2 *)(lVar19 + 0x1c);
        return 1;
      }
      if (uVar20 < 0x4543444d) {
        if (uVar20 == 0x4543444c) {
          uVar20 = 0;
          piVar12 = (int *)&DAT_143610490;
          do {
            if (*piVar12 == 0x4543444c) {
              uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
              goto LAB_142e4ae72;
            }
            uVar20 = uVar20 + 1;
            piVar12 = piVar12 + 2;
          } while (uVar20 < 0x35);
          uVar11 = 0x35;
LAB_142e4ae72:
          *(undefined1 *)(param_3 + 0xb8) = uVar11;
          lVar19 = *(longlong *)(param_1 + 0x10);
          lVar16 = *(longlong *)(param_1 + 0x28);
          param_3 = (ulonglong)uVar17 + param_3;
          *(undefined4 *)(param_3 + 0x78) = *(undefined4 *)(lVar19 + 0x10);
          *(undefined2 *)(param_3 + 0x7c) = *(undefined2 *)(lVar19 + 0x14);
          *(undefined2 *)(param_3 + 0x7e) = *(undefined2 *)(lVar19 + 0x16);
          *(undefined2 *)(param_3 + 0x80) = *(undefined2 *)(lVar19 + 0x18);
          *(undefined2 *)(param_3 + 0x82) = *(undefined2 *)(lVar19 + 0x1a);
          *(undefined2 *)(param_3 + 0x84) = *(undefined2 *)(lVar19 + 0x1c);
          *(undefined2 *)(param_3 + 0x86) = *(undefined2 *)(lVar19 + 0x1e);
          *(undefined2 *)(param_3 + 0x88) = *(undefined2 *)(lVar19 + 0x20);
          *(undefined2 *)(param_3 + 0x8a) = *(undefined2 *)(lVar19 + 0x22);
          *(undefined2 *)(param_3 + 0x8c) = *(undefined2 *)(lVar19 + 0x24);
          *(undefined1 *)(param_3 + 0x8e) = *(undefined1 *)(lVar19 + 0x26);
          lVar19 = *(longlong *)(lVar16 + 0x20);
          if (lVar19 == 0) {
            *(undefined4 *)(param_3 + 0x50) = 0xffffffff;
            return 1;
          }
          local_res8[0] = 0x90;
          cVar10 = FUN_142e50110(param_2,lVar19 + 0x10,param_3,local_res8);
          if (cVar10 != '\0') {
            lVar19 = *(longlong *)(lVar16 + 0x28);
            if (lVar19 == 0) {
              return 1;
            }
            *(undefined8 *)(param_3 + 8) = *(undefined8 *)(lVar19 + 0x10);
            return 1;
          }
          return 0;
        }
        if (uVar20 < 0x4543436e) {
          if (uVar20 == 0x4543436d) {
            uVar20 = 0;
            piVar12 = (int *)&DAT_143610490;
            do {
              if (*piVar12 == 0x4543436d) {
                uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
                goto LAB_142e4ad11;
              }
              uVar20 = uVar20 + 1;
              piVar12 = piVar12 + 2;
            } while (uVar20 < 0x35);
            uVar11 = 0x35;
LAB_142e4ad11:
            *(undefined1 *)(param_3 + 0xb8) = uVar11;
            lVar19 = *(longlong *)(param_1 + 0x10);
            *(undefined2 *)(uVar13 + param_3) = *(undefined2 *)(lVar19 + 0x10);
            *(undefined1 *)(uVar13 + 4 + param_3) = *(undefined1 *)(lVar19 + 0x14);
            *(undefined2 *)(uVar13 + 2 + param_3) = *(undefined2 *)(lVar19 + 0x12);
            return 1;
          }
          if (uVar20 == 0x424c4e44) {
            uVar14 = 0;
            piVar12 = (int *)&DAT_143610490;
            uVar13 = uVar14;
            do {
              if (*piVar12 == 0x424c4e44) {
                uVar11 = (&UNK_143610494)[uVar13 * 8];
                goto LAB_142e4ab9c;
              }
              uVar20 = (int)uVar13 + 1;
              uVar13 = (ulonglong)uVar20;
              piVar12 = piVar12 + 2;
            } while (uVar20 < 0x35);
            uVar11 = 0x35;
LAB_142e4ab9c:
            *(undefined1 *)(param_3 + 0xb8) = uVar11;
            lVar19 = *(longlong *)(param_1 + 0x10);
            plVar22 = (longlong *)((ulonglong)uVar17 + param_3);
            uVar13 = lVar19 + 0x10 + *(longlong *)(lVar19 + 0x10);
            if (*(longlong *)(lVar19 + 0x10) == 0) {
              uVar13 = uVar14;
            }
            *(ulonglong *)(lVar19 + 0x10) = uVar13;
            uVar13 = lVar19 + 0x10 + *(longlong *)(lVar19 + 0x18);
            if (*(longlong *)(lVar19 + 0x18) == 0) {
              uVar13 = uVar14;
            }
            *(ulonglong *)(lVar19 + 0x18) = uVar13;
            uVar13 = lVar19 + 0x10 + *(longlong *)(lVar19 + 0x20);
            if (*(longlong *)(lVar19 + 0x20) == 0) {
              uVar13 = uVar14;
            }
            *(ulonglong *)(lVar19 + 0x20) = uVar13;
            uVar13 = lVar19 + 0x10 + *(longlong *)(lVar19 + 0x28);
            if (*(longlong *)(lVar19 + 0x28) == 0) {
              uVar13 = uVar14;
            }
            *(ulonglong *)(lVar19 + 0x28) = uVar13;
            uVar13 = lVar19 + 0x10 + *(longlong *)(lVar19 + 0x30);
            if (*(longlong *)(lVar19 + 0x30) == 0) {
              uVar13 = uVar14;
            }
            *(ulonglong *)(lVar19 + 0x30) = uVar13;
            *(undefined4 *)(plVar22 + 5) = *(undefined4 *)(lVar19 + 0x38);
            *(undefined4 *)((longlong)plVar22 + 0x2c) = *(undefined4 *)(lVar19 + 0x3c);
            *(undefined4 *)(plVar22 + 6) = *(undefined4 *)(lVar19 + 0x40);
            *(undefined4 *)((longlong)plVar22 + 0x34) = *(undefined4 *)(lVar19 + 0x44);
            *(undefined4 *)(plVar22 + 7) = *(undefined4 *)(lVar19 + 0x48);
            *(undefined4 *)((longlong)plVar22 + 0x3c) = *(undefined4 *)(lVar19 + 0x4c);
            *plVar22 = (longlong)(plVar22 + 9);
            iVar18 = *(int *)(lVar19 + 0x38) * 8 + 0x48;
            func_0x000141c232f0(plVar22 + 9,*(undefined8 *)(lVar19 + 0x10));
            lVar16 = (longlong)iVar18 + (longlong)plVar22;
            plVar22[1] = lVar16;
            iVar18 = iVar18 + *(int *)(lVar19 + 0x3c) * 8;
            func_0x000141c232f0(lVar16,*(undefined8 *)(lVar19 + 0x18));
            lVar16 = (longlong)iVar18 + (longlong)plVar22;
            plVar22[2] = lVar16;
            iVar18 = *(int *)(lVar19 + 0x40) * 4 + iVar18;
            func_0x000141c232f0(lVar16,*(undefined8 *)(lVar19 + 0x20));
            lVar16 = (longlong)iVar18 + (longlong)plVar22;
            plVar22[3] = lVar16;
            iVar23 = *(int *)(lVar19 + 0x44) * 4;
            func_0x000141c232f0(lVar16,*(undefined8 *)(lVar19 + 0x28),iVar23);
            lVar16 = (longlong)(iVar23 + iVar18) + (longlong)plVar22;
            plVar22[4] = lVar16;
            lVar15 = *(longlong *)(lVar19 + 0x30);
            iVar23 = *(int *)(lVar19 + 0x48) << 2;
          }
          else if (uVar20 == 0x434c424e) {
            uVar20 = 0;
            piVar12 = (int *)&DAT_143610490;
            do {
              if (*piVar12 == 0x434c424e) {
                uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
                goto LAB_142e4ab11;
              }
              uVar20 = uVar20 + 1;
              piVar12 = piVar12 + 2;
            } while (uVar20 < 0x35);
            uVar11 = 0x35;
LAB_142e4ab11:
            *(undefined1 *)(param_3 + 0xb8) = uVar11;
            lVar19 = *(longlong *)(param_1 + 0x10);
            plVar22 = (longlong *)((ulonglong)uVar17 + param_3);
            *(undefined4 *)(plVar22 + 1) = *(undefined4 *)(lVar19 + 0x20);
            *(undefined4 *)(plVar22 + 3) = *(undefined4 *)(lVar19 + 0x24);
            *plVar22 = (longlong)(plVar22 + 4);
            iVar23 = *(int *)(lVar19 + 0x20) * 4;
            func_0x000141c232f0(plVar22 + 4,*(undefined8 *)(lVar19 + 0x10),iVar23);
            lVar16 = (longlong)(iVar23 + 0x20) + (longlong)plVar22;
            plVar22[2] = lVar16;
            lVar15 = *(longlong *)(lVar19 + 0x18);
            iVar23 = *(int *)(lVar19 + 0x24) << 2;
          }
          else {
            if (uVar20 != 0x434c544e) {
              return 0;
            }
            uVar20 = 0;
            piVar12 = (int *)&DAT_143610490;
            do {
              if (*piVar12 == 0x434c544e) {
                uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
                goto LAB_142e4aaa1;
              }
              uVar20 = uVar20 + 1;
              piVar12 = piVar12 + 2;
            } while (uVar20 < 0x35);
            uVar11 = 0x35;
LAB_142e4aaa1:
            *(undefined1 *)(param_3 + 0xb8) = uVar11;
            lVar19 = *(longlong *)(param_1 + 0x10);
            lVar16 = param_3 + 0x20 + (ulonglong)uVar17;
            *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x20);
            *(undefined4 *)(uVar13 + 0x18 + param_3) = *(undefined4 *)(lVar19 + 0x18);
            *(longlong *)(uVar13 + 0x10 + param_3) = lVar16;
            lVar15 = *(longlong *)(lVar19 + 0x10);
            iVar23 = *(int *)(lVar19 + 0x18) << 2;
          }
        }
        else {
          if (uVar20 != 0x45434446) {
            if (uVar20 != 0x4543444a) {
              return 0;
            }
            uVar20 = 0;
            piVar12 = (int *)&DAT_143610490;
            do {
              if (*piVar12 == 0x4543444a) {
                uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
                goto LAB_142e4ad81;
              }
              uVar20 = uVar20 + 1;
              piVar12 = piVar12 + 2;
            } while (uVar20 < 0x35);
            uVar11 = 0x35;
LAB_142e4ad81:
            *(undefined1 *)(param_3 + 0xb8) = uVar11;
            lVar19 = *(longlong *)(param_1 + 0x10);
            *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
            *(undefined4 *)(uVar13 + 8 + param_3) = *(undefined4 *)(lVar19 + 0x18);
            return 1;
          }
          uVar20 = 0;
          piVar12 = (int *)&DAT_143610490;
          do {
            if (*piVar12 == 0x45434446) {
              uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
              goto LAB_142e4add1;
            }
            uVar20 = uVar20 + 1;
            piVar12 = piVar12 + 2;
          } while (uVar20 < 0x35);
          uVar11 = 0x35;
LAB_142e4add1:
          *(undefined1 *)(param_3 + 0xb8) = uVar11;
          lVar19 = *(longlong *)(param_1 + 0x10);
          plVar22 = (longlong *)((ulonglong)uVar17 + param_3);
          *(undefined4 *)(plVar22 + 3) = *(undefined4 *)(lVar19 + 0x28);
          *(undefined1 *)((longlong)plVar22 + 0x1c) = *(undefined1 *)(lVar19 + 0x2c);
          *plVar22 = (longlong)(plVar22 + 4);
          iVar18 = *(int *)(lVar19 + 0x28) * 4 + 0x20;
          func_0x000141c232f0(plVar22 + 4,*(undefined8 *)(lVar19 + 0x10));
          lVar16 = (longlong)iVar18 + (longlong)plVar22;
          plVar22[1] = lVar16;
          iVar23 = *(int *)(lVar19 + 0x28) * 2;
          func_0x000141c232f0(lVar16,*(undefined8 *)(lVar19 + 0x18),iVar23);
          lVar16 = (longlong)(iVar23 + iVar18) + (longlong)plVar22;
          plVar22[2] = lVar16;
          iVar23 = *(int *)(lVar19 + 0x28);
          lVar15 = *(longlong *)(lVar19 + 0x20);
        }
        goto LAB_142e4cbff;
      }
      switch(uVar20) {
      case 0x45434541:
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45434541) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto LAB_142e4b104;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4b104:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined2 *)(uVar13 + param_3) = *(undefined2 *)(lVar19 + 0x10);
        *(undefined2 *)(uVar13 + 2 + param_3) = *(undefined2 *)(lVar19 + 0x12);
        *(undefined2 *)(uVar13 + 4 + param_3) = *(undefined2 *)(lVar19 + 0x14);
        *(undefined2 *)(uVar13 + 6 + param_3) = *(undefined2 *)(lVar19 + 0x16);
        *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x18);
        *(undefined2 *)(uVar13 + 10 + param_3) = *(undefined2 *)(lVar19 + 0x1a);
        *(undefined2 *)(uVar13 + 0xc + param_3) = *(undefined2 *)(lVar19 + 0x1c);
        *(undefined2 *)(uVar13 + 0xe + param_3) = *(undefined2 *)(lVar19 + 0x1e);
        *(undefined2 *)(uVar13 + 0x10 + param_3) = *(undefined2 *)(lVar19 + 0x20);
        *(undefined2 *)(uVar13 + 0x12 + param_3) = *(undefined2 *)(lVar19 + 0x22);
        return 1;
      default:
        goto switchD_142e4af67_caseD_45434542;
      case 0x45434543:
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45434543) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto LAB_142e4b301;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4b301:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        iVar23 = 4;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        *(undefined8 *)(uVar13 + 8 + param_3) = *(undefined8 *)(lVar19 + 0x18);
        *(undefined8 *)(uVar13 + 0x10 + param_3) = *(undefined8 *)(lVar19 + 0x20);
        *(undefined8 *)(uVar13 + 0x18 + param_3) = *(undefined8 *)(lVar19 + 0x28);
        *(undefined4 *)(uVar13 + 0x20 + param_3) = *(undefined4 *)(lVar19 + 0x30);
        *(undefined2 *)(uVar13 + 0x24 + param_3) = *(undefined2 *)(lVar19 + 0x34);
        *(undefined2 *)(uVar13 + 0x26 + param_3) = *(undefined2 *)(lVar19 + 0x36);
        *(undefined2 *)(uVar13 + 0x28 + param_3) = *(undefined2 *)(lVar19 + 0x38);
        *(undefined2 *)(uVar13 + 0x2a + param_3) = *(undefined2 *)(lVar19 + 0x3a);
        *(undefined2 *)(uVar13 + 0x2c + param_3) = *(undefined2 *)(lVar19 + 0x3c);
        *(undefined2 *)(uVar13 + 0x2e + param_3) = *(undefined2 *)(lVar19 + 0x3e);
        *(undefined2 *)(uVar13 + 0x30 + param_3) = *(undefined2 *)(lVar19 + 0x40);
        *(undefined2 *)(uVar13 + 0x32 + param_3) = *(undefined2 *)(lVar19 + 0x42);
        lVar15 = lVar19 + 0x46;
        lVar16 = (ulonglong)uVar17 + 0x36 + param_3;
        *(undefined2 *)(uVar13 + 0x34 + param_3) = *(undefined2 *)(lVar19 + 0x44);
        break;
      case 0x45434545:
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45434545) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto LAB_142e4af97;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4af97:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        lVar16 = *(longlong *)(param_1 + 0x28);
        plVar22 = (longlong *)((ulonglong)uVar17 + param_3);
        *(undefined2 *)(plVar22 + 3) = *(undefined2 *)(lVar19 + 0x10);
        *(undefined2 *)((longlong)plVar22 + 0x1a) = *(undefined2 *)(lVar19 + 0x12);
        *(undefined2 *)((longlong)plVar22 + 0x1c) = *(undefined2 *)(lVar19 + 0x14);
        *(undefined2 *)((longlong)plVar22 + 0x1e) = *(undefined2 *)(lVar19 + 0x16);
        *(undefined2 *)(plVar22 + 4) = *(undefined2 *)(lVar19 + 0x18);
        *(undefined2 *)((longlong)plVar22 + 0x22) = *(undefined2 *)(lVar19 + 0x1a);
        *(undefined2 *)((longlong)plVar22 + 0x24) = *(undefined2 *)(lVar19 + 0x1c);
        *(undefined2 *)((longlong)plVar22 + 0x26) = *(undefined2 *)(lVar19 + 0x1e);
        *(undefined2 *)(plVar22 + 5) = *(undefined2 *)(lVar19 + 0x20);
        *(undefined2 *)((longlong)plVar22 + 0x2a) = *(undefined2 *)(lVar19 + 0x22);
        *(undefined2 *)((longlong)plVar22 + 0x2c) = *(undefined2 *)(lVar19 + 0x24);
        *(undefined2 *)((longlong)plVar22 + 0x2e) = *(undefined2 *)(lVar19 + 0x26);
        *(undefined2 *)(plVar22 + 6) = *(undefined2 *)(lVar19 + 0x28);
        lVar19 = *(longlong *)(lVar16 + 0x18);
        if (lVar19 == 0) {
          return 1;
        }
        uVar6 = *(undefined4 *)(lVar19 + 0x20);
        *plVar22 = (longlong)(plVar22 + 8);
        *(undefined4 *)(plVar22 + 2) = uVar6;
        iVar23 = *(int *)(lVar19 + 0x20) * 4;
        func_0x000141c232f0(plVar22 + 8,*(undefined8 *)(lVar19 + 0x10),iVar23);
        lVar16 = (longlong)(iVar23 + 0x40) + (longlong)plVar22;
        plVar22[1] = lVar16;
        uVar20 = *(uint *)(lVar19 + 0x20);
        lVar15 = *(longlong *)(lVar19 + 0x18);
        goto LAB_142e4cbfc;
      case 0x45434546:
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45434546) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto LAB_142e4b091;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4b091:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        *(undefined1 *)(uVar13 + 8 + param_3) = *(undefined1 *)(lVar19 + 0x18);
        *(undefined1 *)(uVar13 + 9 + param_3) = *(undefined1 *)(lVar19 + 0x19);
code_r0x000142e4b0b6:
        *(undefined1 *)(uVar13 + 10 + param_3) = *(undefined1 *)(lVar19 + 0x1a);
        *(undefined1 *)(uVar13 + 0xb + param_3) = *(undefined1 *)(lVar19 + 0x1b);
        *(undefined1 *)(uVar13 + 0xc + param_3) = *(undefined1 *)(lVar19 + 0x1c);
        return 1;
      case 0x4543454e:
        uVar14 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x4543454e) {
            uVar11 = (&UNK_143610494)[uVar14 * 8];
            goto LAB_142e4b1a3;
          }
          uVar20 = (int)uVar14 + 1;
          uVar14 = (ulonglong)uVar20;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4b1a3:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        lVar16 = *(longlong *)(param_1 + 0x28);
        *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        *(undefined8 *)(uVar13 + 8 + param_3) = 0;
        *(undefined8 *)(uVar13 + 0x38 + param_3) = 0xffffffffffffffff;
        *(undefined8 *)(uVar13 + 0x10 + param_3) = 0;
        *(undefined8 *)(uVar13 + 0x18 + param_3) = 0;
        *(undefined8 *)(uVar13 + 0x28 + param_3) = *(undefined8 *)(lVar19 + 0x18);
        *(undefined8 *)(uVar13 + 0x30 + param_3) = *(undefined8 *)(lVar19 + 0x20);
        *(undefined8 *)(uVar13 + 0x50 + param_3) = *(undefined8 *)(lVar19 + 0x28);
        *(undefined8 *)(uVar13 + 0x40 + param_3) = *(undefined8 *)(lVar19 + 0x30);
        *(undefined8 *)(uVar13 + 0x48 + param_3) = 0xffffffffffffffff;
        *(undefined2 *)(uVar13 + 0x5c + param_3) = *(undefined2 *)(lVar19 + 0x3c);
        *(undefined2 *)(uVar13 + 0x5e + param_3) = *(undefined2 *)(lVar19 + 0x3e);
        *(undefined2 *)(uVar13 + 0x60 + param_3) = *(undefined2 *)(lVar19 + 0x40);
        *(undefined2 *)(uVar13 + 0x62 + param_3) = *(undefined2 *)(lVar19 + 0x42);
        *(undefined2 *)(uVar13 + 0x68 + param_3) = *(undefined2 *)(lVar19 + 0x44);
        *(undefined2 *)(uVar13 + 0x6a + param_3) = *(undefined2 *)(lVar19 + 0x4a);
        *(undefined2 *)(uVar13 + 0x6c + param_3) = *(undefined2 *)(lVar19 + 0x4c);
        *(undefined1 *)(uVar13 + 0x6e + param_3) = *(undefined1 *)(lVar19 + 0x4e);
        *(undefined1 *)(uVar13 + 0x6f + param_3) = *(undefined1 *)(lVar19 + 0x4f);
        *(undefined4 *)(uVar13 + 0x58 + param_3) = *(undefined4 *)(lVar19 + 0x38);
        *(undefined2 *)(uVar13 + 100 + param_3) = *(undefined2 *)(lVar19 + 0x46);
        *(undefined2 *)(uVar13 + 0x66 + param_3) = *(undefined2 *)(lVar19 + 0x48);
        *(undefined1 *)(uVar13 + 0x70 + param_3) = *(undefined1 *)(lVar19 + 0x50);
        *(undefined1 *)(uVar13 + 0x71 + param_3) = *(undefined1 *)(lVar19 + 0x51);
        *(undefined1 *)(uVar13 + 0x72 + param_3) = *(undefined1 *)(lVar19 + 0x52);
        *(undefined1 *)(uVar13 + 0x73 + param_3) = *(undefined1 *)(lVar19 + 0x53);
        *(undefined1 *)(uVar13 + 0x74 + param_3) = *(undefined1 *)(lVar19 + 0x54);
        lVar19 = *(longlong *)(lVar16 + 0x30);
        if (lVar19 == 0) {
          return 1;
        }
        lVar16 = param_3 + 0x88 + (ulonglong)uVar17;
        *(undefined2 *)(uVar13 + 0x80 + param_3) = *(undefined2 *)(lVar19 + 0x18);
        *(longlong *)(uVar13 + 0x78 + param_3) = lVar16;
        goto LAB_142e4cbf3;
      case 0x45434550:
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45434550) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto LAB_142e4b3d8;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4b3d8:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        puVar21 = (undefined8 *)((ulonglong)uVar17 + param_3);
        *puVar21 = *(undefined8 *)(lVar19 + 0x28);
        puVar21[1] = *(undefined8 *)(lVar19 + 0x30);
        puVar21[2] = *(undefined8 *)(lVar19 + 0x38);
        *(undefined4 *)(puVar21 + 4) = *(undefined4 *)(lVar19 + 0x40);
        *(undefined4 *)(puVar21 + 6) = *(undefined4 *)(lVar19 + 0x44);
        *(undefined4 *)(puVar21 + 8) = *(undefined4 *)(lVar19 + 0x48);
        *(bool *)((longlong)puVar21 + 0x44) = *(char *)(lVar19 + 0x5a) != '\0';
        *(bool *)((longlong)puVar21 + 0x45) = *(char *)(lVar19 + 0x5b) != '\0';
        *(bool *)((longlong)puVar21 + 0x46) = *(char *)(lVar19 + 0x5c) != '\0';
        *(bool *)((longlong)puVar21 + 0x47) = *(char *)(lVar19 + 0x5d) != '\0';
        *(undefined4 *)(puVar21 + 9) = *(undefined4 *)(lVar19 + 0x4c);
        *(undefined4 *)((longlong)puVar21 + 0x4c) = *(undefined4 *)(lVar19 + 0x50);
        *(undefined2 *)(puVar21 + 10) = *(undefined2 *)(lVar19 + 0x54);
        *(undefined2 *)((longlong)puVar21 + 0x52) = *(undefined2 *)(lVar19 + 0x56);
        *(undefined2 *)((longlong)puVar21 + 0x54) = *(undefined2 *)(lVar19 + 0x58);
        puVar21[3] = puVar21 + 0xb;
        iVar18 = *(int *)(lVar19 + 0x40) * 4 + 0x58;
        func_0x000141c232f0(puVar21 + 0xb,*(undefined8 *)(lVar19 + 0x10));
        lVar16 = (longlong)iVar18 + (longlong)puVar21;
        puVar21[5] = lVar16;
        iVar23 = *(int *)(lVar19 + 0x44) * 4;
        func_0x000141c232f0(lVar16,*(undefined8 *)(lVar19 + 0x18),iVar23);
        lVar16 = (longlong)(iVar23 + iVar18) + (longlong)puVar21;
        puVar21[7] = lVar16;
        lVar15 = *(longlong *)(lVar19 + 0x20);
        iVar23 = *(int *)(lVar19 + 0x48) << 2;
      }
      goto LAB_142e4cbff;
    }
    if (0x45434c46 < uVar20) {
      if (uVar20 == 0x45434c54) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45434c54) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto LAB_142e4bc79;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4bc79:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        uVar9 = *(undefined8 *)(lVar19 + 0x38);
        puVar21 = (undefined8 *)(uVar13 + 0x20 + param_3);
        *puVar21 = *(undefined8 *)(lVar19 + 0x30);
        puVar21[1] = uVar9;
        *(undefined4 *)(uVar13 + 0x30 + param_3) = *(undefined4 *)(lVar19 + 0x40);
        *(undefined2 *)(uVar13 + 0x34 + param_3) = *(undefined2 *)(lVar19 + 0x44);
        *(undefined2 *)(uVar13 + 0x36 + param_3) = *(undefined2 *)(lVar19 + 0x46);
        *(undefined2 *)(uVar13 + 0x38 + param_3) = *(undefined2 *)(lVar19 + 0x48);
        *(undefined2 *)(uVar13 + 0x3a + param_3) = *(undefined2 *)(lVar19 + 0x4a);
        *(undefined2 *)(uVar13 + 0x3e + param_3) = *(undefined2 *)(lVar19 + 0x4e);
        *(undefined2 *)(uVar13 + 0x3c + param_3) = *(undefined2 *)(lVar19 + 0x4c);
        *(undefined2 *)(uVar13 + 0x40 + param_3) = *(undefined2 *)(lVar19 + 0x50);
        *(undefined2 *)(uVar13 + 0x42 + param_3) = *(undefined2 *)(lVar19 + 0x52);
        *(undefined2 *)(uVar13 + 0x44 + param_3) = *(undefined2 *)(lVar19 + 0x54);
        cVar10 = *(char *)(lVar19 + 0x5c);
        *(char *)(uVar13 + 0x4c + param_3) = cVar10;
        *(undefined1 *)(uVar13 + 0x4d + param_3) = *(undefined1 *)(lVar19 + 0x5d);
        *(undefined2 *)(uVar13 + 0x46 + param_3) = *(undefined2 *)(lVar19 + 0x56);
        *(undefined2 *)(uVar13 + 0x48 + param_3) = *(undefined2 *)(lVar19 + 0x58);
        *(undefined2 *)(uVar13 + 0x4a + param_3) = *(undefined2 *)(lVar19 + 0x5a);
        *(undefined1 *)(uVar13 + 0x4e + param_3) = *(undefined1 *)(lVar19 + 0x5e);
        if (cVar10 == '\0') {
          *(undefined2 *)(uVar13 + param_3) = *(undefined2 *)(lVar19 + 0x10);
          *(undefined1 *)(uVar13 + 6 + param_3) = *(undefined1 *)(lVar19 + 0x16);
          *(undefined2 *)(uVar13 + 2 + param_3) = *(undefined2 *)(lVar19 + 0x12);
          *(undefined2 *)(uVar13 + 4 + param_3) = *(undefined2 *)(lVar19 + 0x14);
          return 1;
        }
        if (cVar10 == '\x01') {
          *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
          *(undefined8 *)(uVar13 + 8 + param_3) = *(undefined8 *)(lVar19 + 0x18);
          *(undefined2 *)(uVar13 + 0x10 + param_3) = *(undefined2 *)(lVar19 + 0x20);
          *(undefined2 *)(uVar13 + 0x12 + param_3) = *(undefined2 *)(lVar19 + 0x22);
          *(undefined2 *)(uVar13 + 0x14 + param_3) = *(undefined2 *)(lVar19 + 0x24);
          *(undefined2 *)(uVar13 + 0x16 + param_3) = *(undefined2 *)(lVar19 + 0x26);
          *(undefined1 *)(uVar13 + 0x1a + param_3) = *(undefined1 *)(lVar19 + 0x2a);
          return 1;
        }
        if (cVar10 != '\x02') {
          return 1;
        }
        *(undefined2 *)(uVar13 + param_3) = *(undefined2 *)(lVar19 + 0x10);
        *(undefined2 *)(uVar13 + 2 + param_3) = *(undefined2 *)(lVar19 + 0x12);
        return 1;
      }
      if (uVar20 == 0x45434d44) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45434d44) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto LAB_142e4bc09;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4bc09:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        *(undefined8 *)(uVar13 + 8 + param_3) = *(undefined8 *)(lVar19 + 0x18);
        *(undefined8 *)(uVar13 + 0x10 + param_3) = *(undefined8 *)(lVar19 + 0x20);
        *(bool *)(uVar13 + 0x18 + param_3) = *(char *)(lVar19 + 0x28) != '\0';
        *(bool *)(uVar13 + 0x19 + param_3) = *(char *)(lVar19 + 0x29) != '\0';
        return 1;
      }
      if (uVar20 == 0x45434d45) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45434d45) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto LAB_142e4bb81;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4bb81:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        lVar16 = param_3 + 0x20 + (ulonglong)uVar17;
        *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x18);
        *(undefined8 *)(uVar13 + 8 + param_3) = *(undefined8 *)(lVar19 + 0x20);
        *(undefined1 *)(uVar13 + 0x1e + param_3) = *(undefined1 *)(lVar19 + 0x2e);
        *(undefined2 *)(uVar13 + 0x1c + param_3) = *(undefined2 *)(lVar19 + 0x2c);
        *(undefined4 *)(uVar13 + 0x18 + param_3) = *(undefined4 *)(lVar19 + 0x28);
        *(longlong *)(uVar13 + 0x10 + param_3) = lVar16;
        lVar15 = *(longlong *)(lVar19 + 0x10);
        iVar23 = *(int *)(lVar19 + 0x28) << 2;
      }
      else {
        if (uVar20 == 0x45435052) {
          uVar20 = 0;
          piVar12 = (int *)&DAT_143610490;
          do {
            if (*piVar12 == 0x45435052) {
              uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
              goto LAB_142e4b994;
            }
            uVar20 = uVar20 + 1;
            piVar12 = piVar12 + 2;
          } while (uVar20 < 0x35);
          uVar11 = 0x35;
LAB_142e4b994:
          *(undefined1 *)(param_3 + 0xb8) = uVar11;
          lVar19 = *(longlong *)(param_1 + 0x10);
          lVar16 = *(longlong *)(param_1 + 0x28);
          *(undefined2 *)(uVar13 + 0xce + param_3) = 0xffff;
          *(undefined4 *)(uVar13 + 0x98 + param_3) = *(undefined4 *)(lVar19 + 0x20);
          *(undefined4 *)(uVar13 + 0x9c + param_3) = *(undefined4 *)(lVar19 + 0x24);
          *(undefined4 *)(uVar13 + 0xa0 + param_3) = *(undefined4 *)(lVar19 + 0x28);
          *(undefined4 *)(uVar13 + 0xa4 + param_3) = *(undefined4 *)(lVar19 + 0x2c);
          *(undefined4 *)(uVar13 + 0xa8 + param_3) = *(undefined4 *)(lVar19 + 0x20);
          *(undefined4 *)(uVar13 + 0xac + param_3) = *(undefined4 *)(lVar19 + 0x24);
          *(undefined4 *)(uVar13 + 0xb0 + param_3) = *(undefined4 *)(lVar19 + 0x28);
          *(undefined4 *)(uVar13 + 0xb4 + param_3) = *(undefined4 *)(lVar19 + 0x2c);
          *(undefined8 *)(uVar13 + 0x10 + param_3) = *(undefined8 *)(lVar19 + 0x30);
          *(undefined8 *)(uVar13 + 0x18 + param_3) = *(undefined8 *)(lVar19 + 0x38);
          *(undefined4 *)(uVar13 + param_3) = *(undefined4 *)(lVar19 + 0x40);
          *(undefined2 *)(uVar13 + 0xc + param_3) = *(undefined2 *)(lVar19 + 0x44);
          *(undefined2 *)(uVar13 + 0xb8 + param_3) = *(undefined2 *)(lVar19 + 0x46);
          *(undefined2 *)(uVar13 + 0xba + param_3) = *(undefined2 *)(lVar19 + 0x48);
          *(undefined2 *)(uVar13 + 0xbc + param_3) = *(undefined2 *)(lVar19 + 0x4a);
          *(undefined2 *)(uVar13 + 0xbe + param_3) = *(undefined2 *)(lVar19 + 0x4c);
          *(undefined2 *)(uVar13 + 4 + param_3) = *(undefined2 *)(lVar19 + 0x4e);
          *(undefined2 *)(uVar13 + 6 + param_3) = *(undefined2 *)(lVar19 + 0x50);
          *(undefined2 *)(uVar13 + 0xc0 + param_3) = *(undefined2 *)(lVar19 + 0x58);
          *(undefined2 *)(uVar13 + 0xc2 + param_3) = *(undefined2 *)(lVar19 + 0x5a);
          *(undefined2 *)(uVar13 + 0xc4 + param_3) = *(undefined2 *)(lVar19 + 0x5c);
          *(undefined2 *)(uVar13 + 0xc6 + param_3) = *(undefined2 *)(lVar19 + 0x5e);
          *(undefined2 *)(uVar13 + 200 + param_3) = *(undefined2 *)(lVar19 + 0x60);
          *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x62);
          *(undefined2 *)(uVar13 + 10 + param_3) = *(undefined2 *)(lVar19 + 100);
          *(undefined2 *)(uVar13 + 0xca + param_3) = *(undefined2 *)(lVar19 + 0x66);
          *(undefined1 *)(uVar13 + 0xcc + param_3) = *(undefined1 *)(lVar19 + 0x70);
          *(undefined2 *)(uVar13 + 0xe + param_3) = *(undefined2 *)(lVar19 + 0x6e);
          *(undefined1 *)(uVar13 + 0xcd + param_3) = *(undefined1 *)(lVar19 + 0x71);
          lVar19 = *(longlong *)(lVar16 + 0x20);
          if (lVar19 == 0) {
            *(undefined4 *)(uVar13 + param_3 + 0x70) = 0xffffffff;
            return 1;
          }
          local_res8[0] = 0xb0;
          cVar10 = FUN_142e50110(param_2,lVar19 + 0x10,uVar13 + param_3 + 0x20,local_res8);
          if (cVar10 != '\0') {
            lVar19 = *(longlong *)(lVar16 + 0x28);
            if (lVar19 == 0) {
              return 1;
            }
            *(undefined8 *)((ulonglong)uVar17 + 0x28 + param_3) = *(undefined8 *)(lVar19 + 0x10);
            return 1;
          }
          return 0;
        }
        if (uVar20 != 0x45435242) {
          return 0;
        }
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45435242) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto LAB_142e4b926;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4b926:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        lVar16 = param_3 + 0x10 + (ulonglong)uVar17;
        *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x18);
        *(undefined1 *)(uVar13 + 10 + param_3) = *(undefined1 *)(lVar19 + 0x1a);
        *(longlong *)(uVar13 + param_3) = lVar16;
        lVar15 = *(longlong *)(lVar19 + 0x10);
        iVar23 = (uint)*(ushort *)(lVar19 + 0x18) << 2;
      }
      goto LAB_142e4cbff;
    }
    if (uVar20 == 0x45434c46) {
      uVar20 = 0;
      piVar12 = (int *)&DAT_143610490;
      do {
        if (*piVar12 == 0x45434c46) {
          uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
          goto LAB_142e4b897;
        }
        uVar20 = uVar20 + 1;
        piVar12 = piVar12 + 2;
      } while (uVar20 < 0x35);
      uVar11 = 0x35;
LAB_142e4b897:
      *(undefined1 *)(param_3 + 0xb8) = uVar11;
      lVar19 = *(longlong *)(param_1 + 0x10);
      *(undefined8 *)(uVar13 + 8 + param_3) = *(undefined8 *)(lVar19 + 0x10);
      *(undefined8 *)(uVar13 + 0x18 + param_3) = *(undefined8 *)(lVar19 + 0x18);
      *(undefined2 *)(uVar13 + 0x28 + param_3) = *(undefined2 *)(lVar19 + 0x20);
      return 1;
    }
    if (0x4543495f < uVar20) {
      if (uVar20 == 0x45434b42) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45434b42) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto LAB_142e4b827;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
LAB_142e4b827:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        *(undefined8 *)(uVar13 + 8 + param_3) = *(undefined8 *)(lVar19 + 0x18);
        *(undefined8 *)(uVar13 + 0x10 + param_3) = *(undefined8 *)(lVar19 + 0x20);
        *(undefined4 *)(uVar13 + 0x1c + param_3) = *(undefined4 *)(lVar19 + 0x2c);
        *(undefined4 *)(uVar13 + 0x18 + param_3) = *(undefined4 *)(lVar19 + 0x28);
        *(undefined4 *)(uVar13 + 0x20 + param_3) = *(undefined4 *)(lVar19 + 0x30);
        return 1;
      }
      if (uVar20 != 0x45434c45) {
        return 0;
      }
      uVar20 = 0;
      piVar12 = (int *)&DAT_143610490;
      do {
        if (*piVar12 == 0x45434c45) {
          uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
          goto LAB_142e4b794;
        }
        uVar20 = uVar20 + 1;
        piVar12 = piVar12 + 2;
      } while (uVar20 < 0x35);
      uVar11 = 0x35;
LAB_142e4b794:
      *(undefined1 *)(param_3 + 0xb8) = uVar11;
      lVar19 = *(longlong *)(param_1 + 0x10);
      *(undefined4 *)(uVar13 + param_3) = *(undefined4 *)(lVar19 + 0x10);
      *(undefined2 *)(uVar13 + 4 + param_3) = *(undefined2 *)(lVar19 + 0x14);
      *(undefined2 *)(uVar13 + 6 + param_3) = *(undefined2 *)(lVar19 + 0x16);
      *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x18);
      *(undefined2 *)(uVar13 + 10 + param_3) = *(undefined2 *)(lVar19 + 0x1a);
      *(undefined2 *)(uVar13 + 0xc + param_3) = *(undefined2 *)(lVar19 + 0x1c);
      *(undefined2 *)(uVar13 + 0xe + param_3) = *(undefined2 *)(lVar19 + 0x1e);
      *(undefined1 *)(uVar13 + 0x10 + param_3) = *(undefined1 *)(lVar19 + 0x20);
      *(undefined1 *)(uVar13 + 0x11 + param_3) = *(undefined1 *)(lVar19 + 0x21);
      return 1;
    }
    if (uVar20 == 0x4543495f) {
      uVar20 = 0;
      piVar12 = (int *)&DAT_143610490;
      do {
        if (*piVar12 == 0x4543495f) {
          uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
          goto LAB_142e4b705;
        }
        uVar20 = uVar20 + 1;
        piVar12 = piVar12 + 2;
      } while (uVar20 < 0x35);
      uVar11 = 0x35;
LAB_142e4b705:
      *(undefined1 *)(param_3 + 0xb8) = uVar11;
      lVar19 = *(longlong *)(param_1 + 0x10);
      *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
      *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x18);
      *(undefined2 *)(uVar13 + 10 + param_3) = *(undefined2 *)(lVar19 + 0x1a);
      *(undefined2 *)(uVar13 + 0xc + param_3) = *(undefined2 *)(lVar19 + 0x1c);
      *(undefined2 *)(uVar13 + 0xe + param_3) = *(undefined2 *)(lVar19 + 0x1e);
      *(undefined1 *)(uVar13 + 0x10 + param_3) = *(undefined1 *)(lVar19 + 0x20);
      return 1;
    }
    if (uVar20 == 0x45434653) {
      uVar20 = 0;
      piVar12 = (int *)&DAT_143610490;
      do {
        if (*piVar12 == 0x45434653) {
          uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
          goto LAB_142e4b6a1;
        }
        uVar20 = uVar20 + 1;
        piVar12 = piVar12 + 2;
      } while (uVar20 < 0x35);
      uVar11 = 0x35;
LAB_142e4b6a1:
      *(undefined1 *)(param_3 + 0xb8) = uVar11;
      lVar19 = *(longlong *)(param_1 + 0x10);
      *(undefined4 *)(uVar13 + param_3) = *(undefined4 *)(lVar19 + 0x10);
      *(byte *)(uVar13 + 6 + param_3) =
           (byte)(*(uint *)(*(longlong *)(param_2 + 8) + 0x18) >> 3) & 1;
      *(undefined2 *)(uVar13 + 4 + param_3) = *(undefined2 *)(lVar19 + 0x14);
      return 1;
    }
    if (uVar20 != 0x45434750) {
      if (uVar20 != 0x45434753) {
        return 0;
      }
      uVar20 = 0;
      piVar12 = (int *)&DAT_143610490;
      do {
        if (*piVar12 == 0x45434753) {
          uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
          goto LAB_142e4b591;
        }
        uVar20 = uVar20 + 1;
        piVar12 = piVar12 + 2;
      } while (uVar20 < 0x35);
      uVar11 = 0x35;
LAB_142e4b591:
      *(undefined1 *)(param_3 + 0xb8) = uVar11;
      lVar19 = *(longlong *)(param_1 + 0x10);
      lVar16 = param_3 + 0x18 + (ulonglong)uVar17;
      *(undefined4 *)(uVar13 + 0x10 + param_3) = *(undefined4 *)(lVar19 + 0x20);
      *(undefined1 *)(uVar13 + 0x14 + param_3) = *(undefined1 *)(lVar19 + 0x24);
      *(undefined8 *)(uVar13 + 8 + param_3) = *(undefined8 *)(lVar19 + 0x18);
      *(longlong *)(uVar13 + param_3) = lVar16;
      lVar15 = *(longlong *)(lVar19 + 0x10);
      iVar23 = *(int *)(lVar19 + 0x20) << 2;
      goto LAB_142e4cbff;
    }
    uVar20 = 0;
    piVar12 = (int *)&DAT_143610490;
    do {
      if (*piVar12 == 0x45434750) {
        uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
        goto LAB_142e4b605;
      }
      uVar20 = uVar20 + 1;
      piVar12 = piVar12 + 2;
    } while (uVar20 < 0x35);
    uVar11 = 0x35;
LAB_142e4b605:
    *(undefined1 *)(param_3 + 0xb8) = uVar11;
    lVar19 = *(longlong *)(param_1 + 0x10);
    *(undefined2 *)(uVar13 + 10 + param_3) = *(undefined2 *)(lVar19 + 0x1a);
    *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x18);
    *(undefined1 *)(uVar13 + 0xc + param_3) = *(undefined1 *)(lVar19 + 0x1c);
    *(undefined1 *)(uVar13 + 0xd + param_3) = *(undefined1 *)(lVar19 + 0x1d);
    puVar1 = (uint *)(*(longlong *)(*(longlong *)(param_2 + 0x10) + 0x20) + 0x54);
    *puVar1 = *puVar1 | -(uint)(*(char *)(lVar19 + 0x1d) != '\0') & 4;
    lVar16 = param_3 + 0x10 + (ulonglong)uVar17;
    *(longlong *)(uVar13 + param_3) = lVar16;
    uVar20 = (uint)*(ushort *)(lVar19 + 0x1a);
    lVar15 = *(longlong *)(lVar19 + 0x10);
  }
  else {
    if (uVar20 < 0x45634354) {
      if (uVar20 == 0x45634353) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45634353) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto code_r0x000142e4c691;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
code_r0x000142e4c691:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        *(undefined8 *)(uVar13 + 8 + param_3) = *(undefined8 *)(lVar19 + 0x18);
        *(undefined4 *)(uVar13 + 0x10 + param_3) = *(undefined4 *)(lVar19 + 0x20);
        *(undefined1 *)(uVar13 + 0x14 + param_3) = *(undefined1 *)(lVar19 + 0x24);
        return 1;
      }
      if (0x45435351 < uVar20) {
        if (uVar20 == 0x4543544c) {
          uVar20 = 0;
          piVar12 = (int *)&DAT_143610490;
          do {
            if (*piVar12 == 0x4543544c) {
              uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
              goto code_r0x000142e4c5c1;
            }
            uVar20 = uVar20 + 1;
            piVar12 = piVar12 + 2;
          } while (uVar20 < 0x35);
          uVar11 = 0x35;
code_r0x000142e4c5c1:
          *(undefined1 *)(param_3 + 0xb8) = uVar11;
          lVar19 = *(longlong *)(param_1 + 0x10);
          cVar10 = *(char *)(lVar19 + 0x23);
          *(char *)(uVar13 + 0x13 + param_3) = cVar10;
          *(undefined1 *)(uVar13 + 0x14 + param_3) = *(undefined1 *)(lVar19 + 0x24);
          *(undefined1 *)(uVar13 + 0x10 + param_3) = *(undefined1 *)(lVar19 + 0x20);
          *(undefined1 *)(uVar13 + 0x11 + param_3) = *(undefined1 *)(lVar19 + 0x21);
          *(undefined1 *)(uVar13 + 0x12 + param_3) = *(undefined1 *)(lVar19 + 0x22);
          if (cVar10 == '\x01') {
            *(undefined2 *)(uVar13 + param_3) = *(undefined2 *)(lVar19 + 0x10);
            *(undefined2 *)(uVar13 + 2 + param_3) = *(undefined2 *)(lVar19 + 0x12);
            *(undefined2 *)(uVar13 + 4 + param_3) = *(undefined2 *)(lVar19 + 0x14);
            *(undefined2 *)(uVar13 + 6 + param_3) = *(undefined2 *)(lVar19 + 0x16);
            *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x18);
            *(undefined2 *)(uVar13 + 10 + param_3) = *(undefined2 *)(lVar19 + 0x1a);
            *(undefined1 *)(uVar13 + 0xe + param_3) = *(undefined1 *)(lVar19 + 0x1c);
            return 1;
          }
          if (cVar10 == '\x02') {
            *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
            return 1;
          }
          return 0;
        }
        if (uVar20 == 0x45435453) {
          uVar20 = 0;
          piVar12 = (int *)&DAT_143610490;
          do {
            if (*piVar12 == 0x45435453) {
              uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
              goto code_r0x000142e4c571;
            }
            uVar20 = uVar20 + 1;
            piVar12 = piVar12 + 2;
          } while (uVar20 < 0x35);
          uVar11 = 0x35;
code_r0x000142e4c571:
          *(undefined1 *)(param_3 + 0xb8) = uVar11;
          lVar19 = *(longlong *)(param_1 + 0x10);
          *(undefined2 *)(uVar13 + param_3) = *(undefined2 *)(lVar19 + 0x10);
          *(undefined1 *)(uVar13 + 2 + param_3) = *(undefined1 *)(lVar19 + 0x12);
          return 1;
        }
        if (uVar20 == 0x45435653) {
          uVar20 = 0;
          piVar12 = (int *)&DAT_143610490;
          do {
            if (*piVar12 == 0x45435653) {
              uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
              goto code_r0x000142e4c4f6;
            }
            uVar20 = uVar20 + 1;
            piVar12 = piVar12 + 2;
          } while (uVar20 < 0x35);
          uVar11 = 0x35;
code_r0x000142e4c4f6:
          *(undefined1 *)(param_3 + 0xb8) = uVar11;
          lVar19 = *(longlong *)(param_1 + 0x10);
          *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
          *(undefined4 *)(uVar13 + 0xc + param_3) = *(undefined4 *)(lVar19 + 0x1c);
          *(undefined4 *)(uVar13 + 8 + param_3) = *(undefined4 *)(lVar19 + 0x18);
          *(undefined4 *)(uVar13 + 0x10 + param_3) = *(undefined4 *)(lVar19 + 0x20);
          *(undefined1 *)(uVar13 + 0x14 + param_3) = *(undefined1 *)(lVar19 + 0x24);
          *(undefined8 *)(uVar13 + 0x18 + param_3) = *(undefined8 *)(lVar19 + 0x28);
          *(undefined8 *)(uVar13 + 0x20 + param_3) = *(undefined8 *)(lVar19 + 0x30);
          return 1;
        }
        if (uVar20 == 0x45454c42) {
          uVar20 = 0;
          piVar12 = (int *)&DAT_143610490;
          do {
            if (*piVar12 == 0x45454c42) {
              uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
              goto code_r0x000142e4c491;
            }
            uVar20 = uVar20 + 1;
            piVar12 = piVar12 + 2;
          } while (uVar20 < 0x35);
          uVar11 = 0x35;
code_r0x000142e4c491:
          *(undefined1 *)(param_3 + 0xb8) = uVar11;
          cVar10 = FUN_142e4fcd0(param_2,lVar19 + 0x10,*(undefined8 *)(param_1 + 0x28),
                                 *(longlong *)(param_1 + 0x10) + 0x10,(ulonglong)uVar17 + param_3);
          if (cVar10 != '\0') {
            return 1;
          }
          return 0;
        }
        if (uVar20 == 0x45634342) {
          uVar20 = 0;
          piVar12 = (int *)&DAT_143610490;
          do {
            if (*piVar12 == 0x45634342) {
              uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
              goto code_r0x000142e4c421;
            }
            uVar20 = uVar20 + 1;
            piVar12 = piVar12 + 2;
          } while (uVar20 < 0x35);
          uVar11 = 0x35;
code_r0x000142e4c421:
          *(undefined1 *)(param_3 + 0xb8) = uVar11;
          lVar19 = *(longlong *)(param_1 + 0x10);
          *(undefined4 *)(uVar13 + param_3) = *(undefined4 *)(lVar19 + 0x10);
          *(undefined2 *)(uVar13 + 6 + param_3) = *(undefined2 *)(lVar19 + 0x14);
          *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x16);
          *(undefined2 *)(uVar13 + 10 + param_3) = *(undefined2 *)(lVar19 + 0x18);
          *(bool *)(uVar13 + 4 + param_3) = *(char *)(lVar19 + 0x1a) != '\0';
          return 1;
        }
switchD_142e4af67_caseD_45434542:
        return 0;
      }
      if (uVar20 == 0x45435351) {
        uVar14 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45435351) {
            uVar11 = (&UNK_143610494)[uVar14 * 8];
            goto code_r0x000142e4c394;
          }
          uVar20 = (int)uVar14 + 1;
          uVar14 = (ulonglong)uVar20;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
code_r0x000142e4c394:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined8 *)(uVar13 + param_3) = 0;
        *(undefined8 *)(uVar13 + 8 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        *(undefined1 *)(uVar13 + 0x18 + param_3) = *(undefined1 *)(lVar19 + 0x18);
        return 1;
      }
      if (0x45435343 < uVar20) {
        if (uVar20 == 0x45435348) {
          uVar20 = 0;
          piVar12 = (int *)&DAT_143610490;
          do {
            if (*piVar12 == 0x45435348) {
              uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
              goto code_r0x000142e4c2d6;
            }
            uVar20 = uVar20 + 1;
            piVar12 = piVar12 + 2;
          } while (uVar20 < 0x35);
          uVar11 = 0x35;
code_r0x000142e4c2d6:
          *(undefined1 *)(param_3 + 0xb8) = uVar11;
          lVar19 = *(longlong *)(param_1 + 0x10);
          *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
          *(undefined8 *)(uVar13 + 0x10 + param_3) = *(undefined8 *)(lVar19 + 0x18);
          *(undefined8 *)(uVar13 + 0x20 + param_3) = *(undefined8 *)(lVar19 + 0x20);
          *(undefined2 *)(uVar13 + 100 + param_3) = *(undefined2 *)(lVar19 + 0x44);
          *(undefined4 *)(uVar13 + 0x60 + param_3) = *(undefined4 *)(lVar19 + 0x40);
          *(undefined2 *)(uVar13 + 0x66 + param_3) = *(undefined2 *)(lVar19 + 0x46);
          *(undefined2 *)(uVar13 + 0x68 + param_3) = *(undefined2 *)(lVar19 + 0x48);
          *(undefined2 *)(uVar13 + 0x6a + param_3) = *(undefined2 *)(lVar19 + 0x4a);
          *(undefined2 *)(uVar13 + 0x6c + param_3) = *(undefined2 *)(lVar19 + 0x4c);
          *(undefined8 *)(uVar13 + 0x30 + param_3) = *(undefined8 *)(lVar19 + 0x28);
          *(undefined8 *)(uVar13 + 0x40 + param_3) = *(undefined8 *)(lVar19 + 0x30);
          *(undefined8 *)(uVar13 + 0x50 + param_3) = *(undefined8 *)(lVar19 + 0x38);
          *(undefined2 *)(uVar13 + 0x6e + param_3) = *(undefined2 *)(lVar19 + 0x4e);
          *(undefined1 *)(uVar13 + 0x70 + param_3) = *(undefined1 *)(lVar19 + 0x50);
          return 1;
        }
        if (uVar20 != 0x4543534f) {
          return 0;
        }
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x4543534f) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto code_r0x000142e4c261;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
code_r0x000142e4c261:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        *(undefined8 *)(uVar13 + 8 + param_3) = *(undefined8 *)(lVar19 + 0x18);
        *(undefined2 *)(uVar13 + 0x10 + param_3) = *(undefined2 *)(lVar19 + 0x20);
        *(undefined1 *)(uVar13 + 0x13 + param_3) = *(undefined1 *)(lVar19 + 0x22);
        *(byte *)(uVar13 + 0x12 + param_3) =
             (byte)(*(uint *)(*(longlong *)(param_2 + 8) + 0x18) >> 3) & 1;
        return 1;
      }
      if (uVar20 == 0x45435343) {
        uVar14 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45435343) {
            uVar11 = (&UNK_143610494)[uVar14 * 8];
            goto code_r0x000142e4c1e1;
          }
          uVar20 = (int)uVar14 + 1;
          uVar14 = (ulonglong)uVar20;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
code_r0x000142e4c1e1:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined8 *)(uVar13 + param_3) = 0;
        iVar23 = 0x100;
        *(undefined8 *)(uVar13 + 8 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        lVar15 = lVar19 + 0x19;
        lVar16 = (ulonglong)uVar17 + 0x11 + param_3;
        *(undefined1 *)(uVar13 + 0x10 + param_3) = *(undefined1 *)(lVar19 + 0x18);
      }
      else if (uVar20 == 0x4543524d) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x4543524d) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto code_r0x000142e4c141;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
code_r0x000142e4c141:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        *(undefined4 *)(uVar13 + 0x10 + param_3) = *(undefined4 *)(lVar19 + 0x20);
        *(undefined2 *)(uVar13 + 0x1c + param_3) = *(undefined2 *)(lVar19 + 0x2c);
        *(undefined4 *)(uVar13 + 0x14 + param_3) = *(undefined4 *)(lVar19 + 0x24);
        *(undefined4 *)(uVar13 + 0x18 + param_3) = *(undefined4 *)(lVar19 + 0x28);
        *(bool *)(uVar13 + 0x1e + param_3) = *(char *)(lVar19 + 0x2e) != '\0';
        cVar10 = *(char *)(lVar19 + 0x2f);
        lVar16 = param_3 + 0x20 + (ulonglong)uVar17;
        *(longlong *)(uVar13 + 8 + param_3) = lVar16;
        *(bool *)(uVar13 + 0x1f + param_3) = cVar10 != '\0';
        lVar15 = *(longlong *)(lVar19 + 0x18);
        iVar23 = (uint)*(ushort *)(lVar19 + 0x2c) << 2;
      }
      else {
        if (uVar20 != 0x45435250) {
          if (uVar20 != 0x45435252) {
            return 0;
          }
          uVar20 = 0;
          piVar12 = (int *)&DAT_143610490;
          do {
            if (*piVar12 == 0x45435252) {
              uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
              goto code_r0x000142e4bed4;
            }
            uVar20 = uVar20 + 1;
            piVar12 = piVar12 + 2;
          } while (uVar20 < 0x35);
          uVar11 = 0x35;
code_r0x000142e4bed4:
          *(undefined1 *)(param_3 + 0xb8) = uVar11;
          lVar19 = *(longlong *)(param_1 + 0x10);
          lVar16 = *(longlong *)(param_1 + 0x28);
          *(undefined1 *)(uVar13 + 0xb1 + param_3) = 0xff;
          *(undefined8 *)(uVar13 + 0x10 + param_3) = *(undefined8 *)(lVar19 + 0x10);
          *(undefined4 *)(uVar13 + param_3) = *(undefined4 *)(lVar19 + 0x18);
          *(undefined2 *)(uVar13 + 0xc + param_3) = *(undefined2 *)(lVar19 + 0x1e);
          *(undefined2 *)(uVar13 + 4 + param_3) = *(undefined2 *)(lVar19 + 0x20);
          *(undefined2 *)(uVar13 + 6 + param_3) = *(undefined2 *)(lVar19 + 0x22);
          *(undefined2 *)(uVar13 + 0x90 + param_3) = *(undefined2 *)(lVar19 + 0x24);
          *(undefined2 *)(uVar13 + 0x92 + param_3) = *(undefined2 *)(lVar19 + 0x26);
          *(undefined2 *)(uVar13 + 0x94 + param_3) = *(undefined2 *)(lVar19 + 0x28);
          sVar4 = *(short *)(lVar19 + 0x2a);
          *(short *)(uVar13 + 0x96 + param_3) = sVar4;
          *(undefined2 *)(uVar13 + 0x98 + param_3) = *(undefined2 *)(lVar19 + 0x2c);
          *(undefined2 *)(uVar13 + 0x9a + param_3) = *(undefined2 *)(lVar19 + 0x2e);
          *(undefined2 *)(uVar13 + 0x9c + param_3) = *(undefined2 *)(lVar19 + 0x30);
          *(undefined2 *)(uVar13 + 0x9e + param_3) = *(undefined2 *)(lVar19 + 0x32);
          uVar5 = *(ushort *)(lVar19 + 0x34);
          *(ushort *)(uVar13 + 0xa0 + param_3) = uVar5;
          *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x36);
          *(undefined2 *)(uVar13 + 10 + param_3) = *(undefined2 *)(lVar19 + 0x38);
          *(undefined2 *)(uVar13 + 0xa4 + param_3) = *(undefined2 *)(lVar19 + 0x3a);
          *(undefined2 *)(uVar13 + 0xa6 + param_3) = *(undefined2 *)(lVar19 + 0x3c);
          *(undefined2 *)(uVar13 + 0xa8 + param_3) = *(undefined2 *)(lVar19 + 0x3e);
          *(undefined2 *)(uVar13 + 0xaa + param_3) = *(undefined2 *)(lVar19 + 0x40);
          *(undefined2 *)(uVar13 + 0xac + param_3) = *(undefined2 *)(lVar19 + 0x42);
          *(undefined2 *)(uVar13 + 0xae + param_3) = *(undefined2 *)(lVar19 + 0x44);
          *(undefined2 *)(uVar13 + 0xe + param_3) = *(undefined2 *)(lVar19 + 0x46);
          *(undefined1 *)(uVar13 + 0xb0 + param_3) = *(undefined1 *)(lVar19 + 0x48);
          *(undefined2 *)(uVar13 + 0xa2 + param_3) = *(undefined2 *)(lVar19 + 0x1c);
          if (sVar4 != -1) {
            *(ushort *)(uVar13 + 0xa0 + param_3) = uVar5 | 2;
          }
          lVar19 = *(longlong *)(lVar16 + 0x20);
          if (lVar19 == 0) {
            *(undefined4 *)(uVar13 + param_3 + 0x68) = 0xffffffff;
            return 1;
          }
          local_res8[0] = 0xa8;
          cVar10 = FUN_142e50110(param_2,lVar19 + 0x10,uVar13 + param_3 + 0x18,local_res8);
          if (cVar10 == '\0') {
            return 0;
          }
          lVar19 = *(longlong *)(lVar16 + 0x28);
          if (lVar19 == 0) {
            return 1;
          }
          *(undefined8 *)((ulonglong)uVar17 + 0x20 + param_3) = *(undefined8 *)(lVar19 + 0x10);
          return 1;
        }
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x45435250) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto code_r0x000142e4c0b7;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
code_r0x000142e4c0b7:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        lVar16 = param_3 + 0x10 + (ulonglong)uVar17;
        *(undefined2 *)(uVar13 + 0xc + param_3) = *(undefined2 *)(lVar19 + 0x1c);
        *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x18);
        *(undefined2 *)(uVar13 + 10 + param_3) = *(undefined2 *)(lVar19 + 0x1a);
        *(undefined1 *)(uVar13 + 0xe + param_3) = *(undefined1 *)(lVar19 + 0x1e);
        *(longlong *)(uVar13 + param_3) = lVar16;
        lVar15 = *(longlong *)(lVar19 + 0x10);
        iVar23 = (uint)*(ushort *)(lVar19 + 0x1c) << 2;
      }
      goto LAB_142e4cbff;
    }
    if (uVar20 < 0x54434447) {
      if (uVar20 == 0x54434446) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x54434446) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto code_r0x000142e4c902;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
code_r0x000142e4c902:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined2 *)(uVar13 + param_3) = *(undefined2 *)(lVar19 + 0x10);
        *(undefined2 *)(uVar13 + 2 + param_3) = *(undefined2 *)(lVar19 + 0x12);
        *(undefined2 *)(uVar13 + 4 + param_3) = *(undefined2 *)(lVar19 + 0x14);
        *(undefined2 *)(uVar13 + 6 + param_3) = *(undefined2 *)(lVar19 + 0x16);
        *(undefined2 *)(uVar13 + 8 + param_3) = *(undefined2 *)(lVar19 + 0x18);
        goto code_r0x000142e4b0b6;
      }
      if (0x54434345 < uVar20) {
        if (uVar20 != 0x5443434f) {
          if (uVar20 != 0x54434354) {
            return 0;
          }
          uVar20 = 0;
          piVar12 = (int *)&DAT_143610490;
          do {
            if (*piVar12 == 0x54434354) {
              *(undefined *)(param_3 + 0xb8) = (&UNK_143610494)[(ulonglong)uVar20 * 8];
              return 1;
            }
            uVar20 = uVar20 + 1;
            piVar12 = piVar12 + 2;
          } while (uVar20 < 0x35);
          *(undefined1 *)(param_3 + 0xb8) = 0x35;
          return 1;
        }
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x5443434f) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto code_r0x000142e4c8a1;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
code_r0x000142e4c8a1:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined4 *)(uVar13 + 4 + param_3) = *(undefined4 *)(lVar19 + 0x10);
        *(undefined2 *)(uVar13 + param_3) = *(undefined2 *)(lVar19 + 0x14);
        *(undefined1 *)(uVar13 + 8 + param_3) = *(undefined1 *)(lVar19 + 0x16);
        *(undefined1 *)(uVar13 + 8 + param_3) = *(undefined1 *)(lVar19 + 0x16);
        return 1;
      }
      if (uVar20 == 0x54434345) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x54434345) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto code_r0x000142e4c7f8;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
code_r0x000142e4c7f8:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(lVar19 + 0x10);
        *(undefined1 *)(uVar13 + 8 + param_3) = *(undefined1 *)(lVar19 + 0x18);
        return 1;
      }
      if (uVar20 == 0x50525452) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x50525452) goto code_r0x000142e4c7a9;
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
        goto code_r0x000142e4c7b1;
      }
      if (uVar20 == 0x53484252) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x53484252) goto code_r0x000142e4cb49;
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
        goto code_r0x000142e4cb51;
      }
      if (uVar20 != 0x54434343) {
        return 0;
      }
      uVar20 = 0;
      piVar12 = (int *)&DAT_143610490;
      do {
        if (*piVar12 == 0x54434343) {
          uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
          goto code_r0x000142e4c735;
        }
        uVar20 = uVar20 + 1;
        piVar12 = piVar12 + 2;
      } while (uVar20 < 0x35);
      uVar11 = 0x35;
code_r0x000142e4c735:
      *(undefined1 *)(param_3 + 0xb8) = uVar11;
      iVar23 = 0x100;
      lVar15 = *(longlong *)(param_1 + 0x10) + 0x10;
      lVar16 = (ulonglong)uVar17 + param_3;
      goto LAB_142e4cbff;
    }
    if (uVar20 != 0x54434552) {
      if (uVar20 == 0x5443474d) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x5443474d) goto code_r0x000142e4cb49;
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
        goto code_r0x000142e4cb51;
      }
      if (uVar20 == 0x54434d42) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x54434d42) {
            uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
            goto code_r0x000142e4caf1;
          }
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
code_r0x000142e4caf1:
        *(undefined1 *)(param_3 + 0xb8) = uVar11;
        lVar19 = *(longlong *)(param_1 + 0x10);
        *(undefined4 *)(uVar13 + param_3) = *(undefined4 *)(lVar19 + 0x10);
        *(undefined2 *)(uVar13 + 4 + param_3) = *(undefined2 *)(lVar19 + 0x14);
        *(undefined2 *)(uVar13 + 6 + param_3) = *(undefined2 *)(lVar19 + 0x16);
        return 1;
      }
      if (uVar20 == 0x54434d46) {
        uVar20 = 0;
        piVar12 = (int *)&DAT_143610490;
        do {
          if (*piVar12 == 0x54434d46) goto code_r0x000142e4c7a9;
          uVar20 = uVar20 + 1;
          piVar12 = piVar12 + 2;
        } while (uVar20 < 0x35);
        uVar11 = 0x35;
        goto code_r0x000142e4c7b1;
      }
      if (uVar20 != 0x54435345) {
        return 0;
      }
      uVar20 = 0;
      piVar12 = (int *)&DAT_143610490;
      do {
        if (*piVar12 == 0x54435345) {
          uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
          goto code_r0x000142e4c9b9;
        }
        uVar20 = uVar20 + 1;
        piVar12 = piVar12 + 2;
      } while (uVar20 < 0x35);
      uVar11 = 0x35;
code_r0x000142e4c9b9:
      *(undefined1 *)(param_3 + 0xb8) = uVar11;
      uVar20 = 0x48;
      lVar19 = *(longlong *)(param_1 + 0x10);
      lVar16 = *(longlong *)(param_1 + 0x28);
      plVar22 = (longlong *)((ulonglong)uVar17 + param_3);
      *(undefined4 *)(plVar22 + 3) = *(undefined4 *)(lVar19 + 0x28);
      *(undefined4 *)((longlong)plVar22 + 0x1c) = *(undefined4 *)(lVar19 + 0x2c);
      *(undefined4 *)(plVar22 + 4) = *(undefined4 *)(lVar19 + 0x30);
      plVar22[5] = *(longlong *)(lVar19 + 0x38);
      *(undefined1 *)(plVar22 + 6) = *(undefined1 *)(lVar19 + 0x40);
      lVar16 = *(longlong *)(lVar16 + 0x30);
      if (lVar16 != 0) {
        *(undefined2 *)(plVar22 + 8) = *(undefined2 *)(lVar16 + 0x18);
        plVar22[7] = (longlong)(plVar22 + 9);
        iVar23 = (uint)*(ushort *)(lVar16 + 0x18) + (uint)*(ushort *)(lVar16 + 0x18);
        func_0x000141c232f0(plVar22 + 9,*(undefined8 *)(lVar16 + 0x10),iVar23);
        uVar20 = iVar23 + 0x48;
      }
      if ((int)plVar22[3] != 0) {
        uVar13 = (ulonglong)uVar20;
        *plVar22 = uVar13 + (longlong)plVar22;
        uVar20 = uVar20 + *(int *)(lVar19 + 0x28) * 8;
        func_0x000141c232f0(uVar13 + (longlong)plVar22,*(undefined8 *)(lVar19 + 0x10));
      }
      if (*(int *)((longlong)plVar22 + 0x1c) != 0) {
        lVar16 = (longlong)(int)uVar20;
        plVar22[1] = lVar16 + (longlong)plVar22;
        uVar20 = uVar20 + *(int *)(lVar19 + 0x2c) * 8;
        func_0x000141c232f0(lVar16 + (longlong)plVar22,*(undefined8 *)(lVar19 + 0x18));
      }
      if ((int)plVar22[4] == 0) {
        return 1;
      }
      lVar16 = (longlong)(int)uVar20 + (longlong)plVar22;
      plVar22[2] = lVar16;
      lVar15 = *(longlong *)(lVar19 + 0x20);
      iVar23 = *(int *)(lVar19 + 0x30) << 3;
      goto LAB_142e4cbff;
    }
    uVar20 = 0;
    piVar12 = (int *)&DAT_143610490;
    do {
      if (*piVar12 == 0x54434552) {
        uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
        goto code_r0x000142e4cb97;
      }
      uVar20 = uVar20 + 1;
      piVar12 = piVar12 + 2;
    } while (uVar20 < 0x35);
    uVar11 = 0x35;
code_r0x000142e4cb97:
    *(undefined1 *)(param_3 + 0xb8) = uVar11;
    lVar19 = *(longlong *)(param_1 + 0x10);
    lVar16 = *(longlong *)(param_1 + 0x28);
    uVar6 = *(undefined4 *)(lVar19 + 0x14);
    uVar7 = *(undefined4 *)(lVar19 + 0x18);
    uVar8 = *(undefined4 *)(lVar19 + 0x1c);
    puVar2 = (undefined4 *)(uVar13 + param_3);
    *puVar2 = *(undefined4 *)(lVar19 + 0x10);
    puVar2[1] = uVar6;
    puVar2[2] = uVar7;
    puVar2[3] = uVar8;
    *(undefined1 *)(uVar13 + 0x10 + param_3) = *(undefined1 *)(lVar19 + 0x20);
    *(undefined1 *)(uVar13 + 0x11 + param_3) = *(undefined1 *)(lVar19 + 0x90);
    *(undefined2 *)(uVar13 + 0x12 + param_3) = *(undefined2 *)(lVar19 + 0x92);
    lVar19 = *(longlong *)(lVar16 + 0x30);
    if (lVar19 == 0) {
      return 1;
    }
    lVar16 = param_3 + 0x28 + (ulonglong)uVar17;
    *(undefined2 *)(uVar13 + 0x20 + param_3) = *(undefined2 *)(lVar19 + 0x18);
    *(longlong *)(uVar13 + 0x18 + param_3) = lVar16;
LAB_142e4cbf3:
    uVar20 = (uint)*(ushort *)(lVar19 + 0x18);
    lVar15 = *(longlong *)(lVar19 + 0x10);
  }
LAB_142e4cbfc:
  iVar23 = uVar20 * 2;
LAB_142e4cbff:
  func_0x000141c232f0(lVar16,lVar15,iVar23);
  return 1;
code_r0x000142e4c7a9:
  uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
code_r0x000142e4c7b1:
  *(undefined1 *)(param_3 + 0xb8) = uVar11;
  *(undefined2 *)(uVar13 + param_3) = *(undefined2 *)(*(longlong *)(param_1 + 0x10) + 0x10);
  return 1;
code_r0x000142e4cb49:
  uVar11 = (&UNK_143610494)[(ulonglong)uVar20 * 8];
code_r0x000142e4cb51:
  *(undefined1 *)(param_3 + 0xb8) = uVar11;
  *(undefined8 *)(uVar13 + param_3) = *(undefined8 *)(*(longlong *)(param_1 + 0x10) + 0x10);
  return 1;
}

