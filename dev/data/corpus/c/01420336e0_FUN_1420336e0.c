
ulonglong FUN_1420336e0(longlong param_1,ulonglong param_2)

{
  undefined8 *puVar1;
  int *piVar2;
  ushort uVar3;
  longlong lVar4;
  undefined8 uVar5;
  longlong lVar6;
  ulonglong uVar7;
  undefined8 *puVar8;
  undefined8 *puVar9;
  int iVar10;
  undefined8 *puVar11;
  undefined8 *puVar12;
  uint uVar13;
  undefined8 *puVar14;
  
  if (*(longlong *)(param_1 + 0x760) != 0) {
    FUN_141c5c4d0(param_1 + 0x768);
  }
  if (*(longlong *)(param_1 + 0x790) != 0) {
    func_0x000141c69040();
  }
  if (*(longlong *)(param_1 + 0x770) != 0) {
    func_0x000141c69040();
  }
  *(undefined8 *)(param_1 + 0x728) = 0xffffffffffffffff;
  *(undefined8 *)(param_1 + 0x720) = 0xffffffffffffffff;
  FUN_14203ab40(param_1);
  iVar10 = 0;
  if (0 < *(int *)(param_1 + 0x4f8)) {
    lVar6 = 0;
    do {
      lVar4 = *(longlong *)(lVar6 + *(longlong *)(param_1 + 0x4f0));
      if ((*(ulonglong *)(lVar4 + 0x280) & param_2) != 0) {
        *(longlong *)(*(longlong *)(param_1 + 0x580) + (longlong)*(int *)(param_1 + 0x590) * 8) =
             lVar4;
        *(int *)(param_1 + 0x590) = *(int *)(param_1 + 0x590) + 1;
      }
      iVar10 = iVar10 + 1;
      lVar6 = lVar6 + 8;
    } while (iVar10 < *(int *)(param_1 + 0x4f8));
  }
  iVar10 = 0;
  if (0 < *(int *)(param_1 + 0x590)) {
    lVar6 = 0;
    do {
      uVar7 = *(longlong *)(*(longlong *)(*(longlong *)(param_1 + 0x580) + lVar6) + 8) +
              0x1e2421a4798a328;
      uVar7 = (uVar7 >> 0x22 | uVar7 * 0x40000000) ^ 0xe1379e3cb308170d;
      FUN_142033d90(param_1,uVar7 >> 0x2b | uVar7 << 0x15,0,0);
      iVar10 = iVar10 + 1;
      lVar6 = lVar6 + 8;
    } while (iVar10 < *(int *)(param_1 + 0x590));
  }
  *(undefined4 *)(param_1 + 0x590) = 0;
  uVar7 = FUN_14203ab40();
  if (*(int *)(param_1 + 0x4e8) != 0) {
    FUN_141b24330(*(longlong *)(param_1 + 0x758) + 0x24);
    puVar12 = (undefined8 *)0x0;
    uVar5 = *(undefined8 *)(param_1 + 0x4e0);
    *(undefined8 *)(param_1 + 0x4e0) = *(undefined8 *)(param_1 + 0x580);
    iVar10 = *(int *)(param_1 + 0x4e8);
    *(undefined8 *)(param_1 + 0x580) = uVar5;
    *(int *)(param_1 + 0x590) = iVar10;
    *(undefined4 *)(param_1 + 0x4e8) = 0;
    puVar11 = puVar12;
    puVar14 = puVar12;
    if (0 < iVar10) {
      do {
        lVar6 = *(longlong *)((longlong)puVar11 + *(longlong *)(param_1 + 0x580));
        puVar1 = (undefined8 *)
                 ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
                 0x6c3aa16338573e6a);
        if (puVar1 != (undefined8 *)0x0) {
          FUN_14212df90(*puVar1,lVar6);
        }
        if (*(int *)(lVar6 + 500) == *(int *)(param_1 + 0x50c)) {
          iVar10 = *(int *)(lVar6 + 0x1f0);
          if (iVar10 != -1) {
            if (iVar10 != *(int *)(param_1 + 0x508) + -1) {
              lVar4 = (longlong)*(int *)(param_1 + 0x508) * 8 + -8;
              *(undefined8 *)(*(longlong *)(param_1 + 0x500) + (longlong)iVar10 * 8) =
                   *(undefined8 *)(lVar4 + *(longlong *)(param_1 + 0x500));
              *(int *)(*(longlong *)(lVar4 + *(longlong *)(param_1 + 0x500)) + 0x1f0) = iVar10;
            }
            *(undefined4 *)(lVar6 + 500) = 0xffffffff;
            *(int *)(param_1 + 0x508) = *(int *)(param_1 + 0x508) + -1;
          }
        }
        if (*(int *)(lVar6 + 0x1fc) == *(int *)(param_1 + 0x51c)) {
          iVar10 = *(int *)(lVar6 + 0x1f8);
          if (iVar10 != -1) {
            if (iVar10 != *(int *)(param_1 + 0x518) + -1) {
              lVar4 = (longlong)*(int *)(param_1 + 0x518) * 8 + -8;
              *(undefined8 *)(*(longlong *)(param_1 + 0x510) + (longlong)iVar10 * 8) =
                   *(undefined8 *)(lVar4 + *(longlong *)(param_1 + 0x510));
              *(int *)(*(longlong *)(lVar4 + *(longlong *)(param_1 + 0x510)) + 0x1f8) = iVar10;
            }
            *(undefined4 *)(lVar6 + 0x1fc) = 0xffffffff;
            *(int *)(param_1 + 0x518) = *(int *)(param_1 + 0x518) + -1;
          }
        }
        if (*(int *)(lVar6 + 0x204) == *(int *)(param_1 + 0x52c)) {
          iVar10 = *(int *)(lVar6 + 0x200);
          if (iVar10 != -1) {
            if (iVar10 != *(int *)(param_1 + 0x528) + -1) {
              lVar4 = (longlong)*(int *)(param_1 + 0x528) * 8 + -8;
              *(undefined8 *)(*(longlong *)(param_1 + 0x520) + (longlong)iVar10 * 8) =
                   *(undefined8 *)(lVar4 + *(longlong *)(param_1 + 0x520));
              *(int *)(*(longlong *)(lVar4 + *(longlong *)(param_1 + 0x520)) + 0x200) = iVar10;
            }
            *(undefined4 *)(lVar6 + 0x204) = 0xffffffff;
            *(int *)(param_1 + 0x528) = *(int *)(param_1 + 0x528) + -1;
          }
        }
        uVar3 = *(ushort *)(lVar6 + 0x240);
        if (uVar3 != 0xffff) {
          if (uVar3 != (ushort)((short)*(int *)(param_1 + 0x4f8) - 1U)) {
            lVar4 = (longlong)*(int *)(param_1 + 0x4f8) * 8 + -8;
            *(undefined8 *)(*(longlong *)(param_1 + 0x4f0) + (ulonglong)uVar3 * 8) =
                 *(undefined8 *)(lVar4 + *(longlong *)(param_1 + 0x4f0));
            *(ushort *)(*(longlong *)(lVar4 + *(longlong *)(param_1 + 0x4f0)) + 0x240) = uVar3;
          }
          *(undefined2 *)(lVar6 + 0x240) = 0xffff;
          *(int *)(param_1 + 0x4f8) = *(int *)(param_1 + 0x4f8) + -1;
        }
        if (*(char *)(param_1 + 0x578) != '\0') {
          if (*(int *)(lVar6 + 0x214) == *(int *)(param_1 + 0x56c)) {
            iVar10 = *(int *)(lVar6 + 0x210);
            if (iVar10 != -1) {
              if (iVar10 != *(int *)(param_1 + 0x560) + -1) {
                lVar4 = (longlong)*(int *)(param_1 + 0x560) * 8 + -8;
                *(undefined8 *)(*(longlong *)(param_1 + 0x548) + (longlong)iVar10 * 8) =
                     *(undefined8 *)(lVar4 + *(longlong *)(param_1 + 0x548));
                *(int *)(*(longlong *)(lVar4 + *(longlong *)(param_1 + 0x548)) + 0x210) = iVar10;
              }
              *(undefined4 *)(lVar6 + 0x214) = 0xffffffff;
              *(int *)(param_1 + 0x560) = *(int *)(param_1 + 0x560) + -1;
            }
          }
          if (*(int *)(lVar6 + 0x21c) == *(int *)(param_1 + 0x570)) {
            iVar10 = *(int *)(lVar6 + 0x218);
            if (iVar10 != -1) {
              if (iVar10 != *(int *)(param_1 + 0x564) + -1) {
                lVar4 = (longlong)*(int *)(param_1 + 0x564) * 8 + -8;
                *(undefined8 *)(*(longlong *)(param_1 + 0x550) + (longlong)iVar10 * 8) =
                     *(undefined8 *)(*(longlong *)(param_1 + 0x550) + lVar4);
                *(int *)(*(longlong *)(lVar4 + *(longlong *)(param_1 + 0x550)) + 0x218) = iVar10;
              }
              *(undefined4 *)(lVar6 + 0x21c) = 0xffffffff;
              *(int *)(param_1 + 0x564) = *(int *)(param_1 + 0x564) + -1;
            }
          }
          if (*(int *)(lVar6 + 0x224) == *(int *)(param_1 + 0x574)) {
            iVar10 = *(int *)(lVar6 + 0x220);
            if (iVar10 != -1) {
              if (iVar10 != *(int *)(param_1 + 0x568) + -1) {
                lVar4 = (longlong)*(int *)(param_1 + 0x568) * 8 + -8;
                *(undefined8 *)(*(longlong *)(param_1 + 0x558) + (longlong)iVar10 * 8) =
                     *(undefined8 *)(*(longlong *)(param_1 + 0x558) + lVar4);
                *(int *)(*(longlong *)(*(longlong *)(param_1 + 0x558) + lVar4) + 0x220) = iVar10;
              }
              *(undefined4 *)(lVar6 + 0x224) = 0xffffffff;
              *(int *)(param_1 + 0x568) = *(int *)(param_1 + 0x568) + -1;
            }
          }
        }
        LOCK();
        piVar2 = (int *)(param_1 + 0x4c0 + (ulonglong)*(byte *)(lVar6 + 0x2ef) * 4);
        *piVar2 = *piVar2 + -1;
        UNLOCK();
        if (*(ushort *)(lVar6 + 0x2ec) != 0xffff) {
          puVar1 = *(undefined8 **)
                    (*(longlong *)(param_1 + 0x490) + (ulonglong)*(ushort *)(lVar6 + 0x2ec) * 8);
          puVar8 = puVar12;
          if (puVar1 != (undefined8 *)0x0) {
            do {
              puVar9 = puVar1;
              if (puVar8 != (undefined8 *)0x0) {
                func_0x000141baff90(puVar8,0x20);
              }
              (*(code *)*puVar9)(lVar6,puVar9[1]);
              puVar8 = puVar9;
              puVar1 = (undefined8 *)puVar9[3];
            } while ((undefined8 *)puVar9[3] != (undefined8 *)0x0);
            if (puVar9 != (undefined8 *)0x0) {
              func_0x000141baff90(puVar9,0x20);
            }
          }
          if ((uint)*(ushort *)(lVar6 + 0x2ec) != *(int *)(param_1 + 0x498) - 1U) {
            *(undefined8 *)
             (*(longlong *)(param_1 + 0x490) + (ulonglong)*(ushort *)(lVar6 + 0x2ec) * 8) =
                 *(undefined8 *)
                  (*(longlong *)(param_1 + 0x490) + -8 + (longlong)*(int *)(param_1 + 0x498) * 8);
            *(ushort *)
             (*(longlong *)
               (*(longlong *)
                 (*(longlong *)(param_1 + 0x490) + (ulonglong)*(ushort *)(lVar6 + 0x2ec) * 8) + 0x10
               ) + 0x2ec) = *(ushort *)(lVar6 + 0x2ec);
          }
          if (*(int *)(param_1 + 0x498) != 0) {
            *(int *)(param_1 + 0x498) = *(int *)(param_1 + 0x498) + -1;
          }
          *(undefined2 *)(lVar6 + 0x2ec) = 0xffff;
        }
        FUN_142003cd0(lVar6);
        uVar13 = (int)puVar14 + 1;
        puVar11 = puVar11 + 1;
        puVar14 = (undefined8 *)(ulonglong)uVar13;
      } while ((int)uVar13 < *(int *)(param_1 + 0x590));
    }
    *(undefined4 *)(param_1 + 0x590) = 0;
    LOCK();
    *(undefined4 *)(*(longlong *)(param_1 + 0x758) + 0x24) = 0;
    UNLOCK();
    LOCK();
    uVar13 = *(uint *)(param_1 + 0x810);
    *(uint *)(param_1 + 0x810) = 1;
    uVar7 = (ulonglong)uVar13;
    UNLOCK();
  }
  return uVar7;
}

