
ulonglong FUN_142cd8b60(longlong param_1,longlong param_2,char *param_3)

{
  longlong *plVar1;
  char cVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  ulonglong uVar6;
  undefined8 uVar7;
  longlong lVar8;
  int iVar9;
  uint uVar10;
  longlong lVar11;
  longlong lVar12;
  int iVar13;
  
  cVar2 = *param_3;
  *(char *)(param_1 + 0xa4) = cVar2;
  iVar13 = *(int *)(param_3 + 0xc);
  iVar3 = *(int *)(param_3 + 4);
  *(int *)(param_1 + 0xb0) = iVar3;
  *(int *)(param_1 + 0xbc) = iVar13;
  *(undefined8 *)(param_1 + 0x10) = 0;
  *(undefined8 *)(param_1 + 0x18) = 0;
  *(undefined8 *)(param_1 + 0x20) = 0;
  *(undefined8 *)(param_1 + 0x28) = 0;
  *(undefined8 *)(param_1 + 0x30) = 0;
  *(undefined8 *)(param_1 + 0x38) = 0;
  *(undefined8 *)(param_1 + 0x40) = 0;
  *(undefined8 *)(param_1 + 0x48) = 0;
  *(undefined8 *)(param_1 + 0x50) = 0;
  *(undefined8 *)(param_1 + 0x58) = 0;
  *(undefined8 *)(param_1 + 0x60) = 0;
  *(undefined8 *)(param_1 + 0x68) = 0;
  *(undefined4 *)(param_1 + 0x70) = 0;
  *(undefined4 *)(param_1 + 0x74) = 0;
  *(undefined4 *)(param_1 + 0x78) = 0;
  *(undefined4 *)(param_1 + 0x7c) = 0;
  *(undefined4 *)(param_1 + 0x80) = 0;
  *(undefined4 *)(param_1 + 0x84) = 0;
  *(undefined4 *)(param_1 + 0x88) = 0;
  *(undefined4 *)(param_1 + 0x8c) = 0;
  *(undefined8 *)(param_1 + 0x90) = 0;
  *(char *)(param_1 + 0xd2) = param_3[0x15];
  *(char *)(param_1 + 0xd3) = param_3[0x16];
  uVar4 = (int)cVar2 - 1;
  uVar6 = (ulonglong)uVar4;
  *(undefined8 *)(param_1 + 200) = 0xffffffffffffffff;
  *(undefined4 *)(param_1 + 0xa0) = 0;
  switch(uVar4) {
  case 0:
    uVar6 = FUN_142cd8680(param_2 + 0x3a8);
    iVar5 = (int)uVar6;
    *(int *)(param_1 + 0xa8) = iVar5;
    if (iVar5 != -1) {
      func_0x000142d026d0((longlong)iVar5 * 0x60 + *(longlong *)(param_2 + 0x3a8),param_2,param_3);
LAB_142cd9418:
      lVar12 = *(longlong *)(param_2 + 0x288);
      lVar11 = (longlong)iVar13 * 0x1c0 + lVar12;
      *(undefined4 *)(param_1 + 0xb8) = 0xffffffff;
      iVar13 = *(int *)(param_1 + 0xac) * 2;
      *(undefined4 *)(param_1 + 0xb4) = *(undefined4 *)((longlong)iVar3 * 0x1c0 + 0x160 + lVar12);
      *(int *)((longlong)iVar3 * 0x1c0 + 0x160 + lVar12) = iVar13;
      uVar4 = *(uint *)(param_1 + 0xb4);
      if (uVar4 != 0xffffffff) {
        *(int *)(((longlong)(int)uVar4 >> 1) * 0xe0 + (ulonglong)(uVar4 & 1) * 0xc + 0xb8 +
                *(longlong *)(param_2 + 0x390)) = iVar13;
      }
      *(undefined4 *)(param_1 + 0xc4) = 0xffffffff;
      iVar13 = *(int *)(param_1 + 0xac) * 2 + 1;
      *(undefined4 *)(param_1 + 0xc0) = *(undefined4 *)(lVar11 + 0x160);
      *(int *)(lVar11 + 0x160) = iVar13;
      uVar4 = *(uint *)(param_1 + 0xc0);
      lVar12 = (longlong)(int)uVar4;
      if (uVar4 != 0xffffffff) {
        lVar8 = lVar12 >> 1;
        lVar12 = *(longlong *)(param_2 + 0x390);
        *(int *)(lVar8 * 0xe0 + (ulonglong)(uVar4 & 1) * 0xc + 0xb8 + lVar12) = iVar13;
      }
      if (*(char *)(param_1 + 0xd2) == '\0') {
        for (iVar13 = *(int *)(lVar11 + 0x158); iVar13 != -1;
            iVar13 = *(int *)((longlong)iVar13 * 0xc0 + 0x54 + lVar12)) {
          uVar4 = *(uint *)((longlong)iVar13 * 0xc0 + 0x48 + *(longlong *)(param_2 + 0x2b8));
          while (uVar10 = uVar4, uVar10 != 0xffffffff) {
            lVar12 = ((longlong)(int)uVar10 >> 1) * 0x58 + *(longlong *)(param_2 + 0x348);
            uVar4 = *(uint *)(lVar12 + 0x1c + (ulonglong)(uVar10 & 1) * 0xc);
            lVar12 = (longlong)*(int *)(lVar12 + 0x14 + (ulonglong)(~uVar10 & 1) * 0xc) * 0xc0;
            if ((*(int *)(lVar12 + 0x50 + *(longlong *)(param_2 + 0x2b8)) == iVar3) &&
               (*(char *)(lVar12 + 0xb0 + *(longlong *)(param_2 + 0x2b8)) == '\x01')) {
              FUN_142cc09b0(param_2,(int)uVar10 >> 1);
            }
          }
          lVar12 = *(longlong *)(param_2 + 0x2b8);
        }
      }
      *(short *)(param_1 + 0xd0) = *(short *)(param_1 + 0xd0) + 1;
      return CONCAT71((int7)((ulonglong)lVar12 >> 8),1);
    }
    break;
  case 1:
    plVar1 = (longlong *)(param_2 + 0x3c0);
    if (*(int *)(param_2 + 0x3d4) == -1) {
      iVar13 = *(int *)(param_2 + 0x3cc) / 2 + *(int *)(param_2 + 0x3cc);
      if (iVar13 < 2) {
        iVar13 = 2;
      }
      uVar7 = func_0x000142cadee0(iVar13 * 0x110,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      FUN_142efe950(uVar7,0,(longlong)iVar13 * 0x110);
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(uVar7,*plVar1,(longlong)*(int *)(param_2 + 0x3cc) * 0x110);
    }
    iVar5 = *(int *)(param_2 + 0x3d4);
    lVar12 = (longlong)iVar5 * 0x110;
    uVar4 = *(uint *)(lVar12 + *plVar1);
    uVar6 = (ulonglong)uVar4;
    *(uint *)(param_2 + 0x3d4) = uVar4;
    *(int *)(lVar12 + *plVar1) = iVar5;
    *(int *)(param_2 + 0x3c8) = *(int *)(param_2 + 0x3c8) + 1;
    iVar9 = iVar5 + 1;
    if (iVar5 + 1 < *(int *)(param_2 + 0x3d0)) {
      iVar9 = *(int *)(param_2 + 0x3d0);
    }
    *(int *)(param_2 + 0x3d0) = iVar9;
    *(int *)(param_1 + 0xa8) = iVar5;
    if (iVar5 != -1) {
      func_0x000142d02aa0(*plVar1 + lVar12,param_3);
      goto LAB_142cd9418;
    }
    break;
  case 2:
    if (*(int *)(param_2 + 0x3ec) == -1) {
      iVar13 = *(int *)(param_2 + 0x3e4) / 2 + *(int *)(param_2 + 0x3e4);
      if (iVar13 < 2) {
        iVar13 = 2;
      }
      uVar7 = func_0x000142cadee0(iVar13 * 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      FUN_142efe950(uVar7,0,(longlong)iVar13 << 2);
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(uVar7,*(undefined8 *)(param_2 + 0x3d8),(longlong)*(int *)(param_2 + 0x3e4) << 2)
      ;
    }
    iVar5 = *(int *)(param_2 + 0x3ec);
    *(undefined4 *)(param_2 + 0x3ec) =
         *(undefined4 *)(*(longlong *)(param_2 + 0x3d8) + (longlong)iVar5 * 4);
    *(int *)(*(longlong *)(param_2 + 0x3d8) + (longlong)iVar5 * 4) = iVar5;
    *(int *)(param_2 + 0x3e0) = *(int *)(param_2 + 0x3e0) + 1;
    uVar4 = *(uint *)(param_2 + 1000);
    uVar6 = (ulonglong)uVar4;
    uVar10 = iVar5 + 1U;
    if ((int)(iVar5 + 1U) < (int)uVar4) {
      uVar10 = uVar4;
    }
    *(uint *)(param_2 + 1000) = uVar10;
    *(int *)(param_1 + 0xa8) = iVar5;
    if (iVar5 != -1) goto LAB_142cd9418;
    break;
  case 3:
    uVar6 = FUN_142cd87c0(param_2 + 0x3f0);
    iVar5 = (int)uVar6;
    *(int *)(param_1 + 0xa8) = iVar5;
    if (iVar5 != -1) {
      func_0x000142d03a60((longlong)iVar5 * 0x120 + *(longlong *)(param_2 + 0x3f0),param_3);
      goto LAB_142cd9418;
    }
    break;
  case 4:
    plVar1 = (longlong *)(param_2 + 0x408);
    if (*(int *)(param_2 + 0x41c) == -1) {
      iVar13 = *(int *)(param_2 + 0x414) / 2 + *(int *)(param_2 + 0x414);
      if (iVar13 < 2) {
        iVar13 = 2;
      }
      uVar7 = func_0x000142cadee0(iVar13 * 0x1d0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      FUN_142efe950(uVar7,0,(longlong)iVar13 * 0x1d0);
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(uVar7,*plVar1,(longlong)*(int *)(param_2 + 0x414) * 0x1d0);
    }
    iVar5 = *(int *)(param_2 + 0x41c);
    lVar12 = (longlong)iVar5 * 0x1d0;
    uVar4 = *(uint *)(*plVar1 + lVar12);
    uVar6 = (ulonglong)uVar4;
    *(uint *)(param_2 + 0x41c) = uVar4;
    *(int *)(*plVar1 + lVar12) = iVar5;
    *(int *)(param_2 + 0x410) = *(int *)(param_2 + 0x410) + 1;
    iVar9 = iVar5 + 1;
    if (iVar5 + 1 < *(int *)(param_2 + 0x418)) {
      iVar9 = *(int *)(param_2 + 0x418);
    }
    *(int *)(param_2 + 0x418) = iVar9;
    *(int *)(param_1 + 0xa8) = iVar5;
    if (iVar5 != -1) {
      func_0x000142d04170(*plVar1 + lVar12,param_3);
      goto LAB_142cd9418;
    }
    break;
  case 5:
    plVar1 = (longlong *)(param_2 + 0x420);
    if (*(int *)(param_2 + 0x434) == -1) {
      iVar13 = *(int *)(param_2 + 0x42c) / 2 + *(int *)(param_2 + 0x42c);
      if (iVar13 < 2) {
        iVar13 = 2;
      }
      uVar7 = func_0x000142cadee0(iVar13 * 0x2e0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      FUN_142efe950(uVar7,0,(longlong)iVar13 * 0x2e0);
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(uVar7,*plVar1,(longlong)*(int *)(param_2 + 0x42c) * 0x2e0);
    }
    iVar5 = *(int *)(param_2 + 0x434);
    lVar12 = (longlong)iVar5 * 0x2e0;
    uVar4 = *(uint *)(lVar12 + *plVar1);
    uVar6 = (ulonglong)uVar4;
    *(uint *)(param_2 + 0x434) = uVar4;
    *(int *)(lVar12 + *plVar1) = iVar5;
    *(int *)(param_2 + 0x428) = *(int *)(param_2 + 0x428) + 1;
    iVar9 = iVar5 + 1;
    if (iVar5 + 1 < *(int *)(param_2 + 0x430)) {
      iVar9 = *(int *)(param_2 + 0x430);
    }
    *(int *)(param_2 + 0x430) = iVar9;
    *(int *)(param_1 + 0xa8) = iVar5;
    if (iVar5 != -1) {
      func_0x000142d06ff0(*plVar1 + lVar12,param_3);
      goto LAB_142cd9418;
    }
    break;
  case 6:
    plVar1 = (longlong *)(param_2 + 0x438);
    if (*(int *)(param_2 + 0x44c) == -1) {
      iVar13 = *(int *)(param_2 + 0x444) / 2 + *(int *)(param_2 + 0x444);
      if (iVar13 < 2) {
        iVar13 = 2;
      }
      uVar7 = func_0x000142cadee0(iVar13 * 0x310,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      FUN_142efe950(uVar7,0,(longlong)iVar13 * 0x310);
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(uVar7,*plVar1,(longlong)*(int *)(param_2 + 0x444) * 0x310);
    }
    iVar5 = *(int *)(param_2 + 0x44c);
    lVar12 = (longlong)iVar5 * 0x310;
    uVar4 = *(uint *)(lVar12 + *plVar1);
    uVar6 = (ulonglong)uVar4;
    *(uint *)(param_2 + 0x44c) = uVar4;
    *(int *)(lVar12 + *plVar1) = iVar5;
    *(int *)(param_2 + 0x440) = *(int *)(param_2 + 0x440) + 1;
    iVar9 = iVar5 + 1;
    if (iVar5 + 1 < *(int *)(param_2 + 0x448)) {
      iVar9 = *(int *)(param_2 + 0x448);
    }
    *(int *)(param_2 + 0x448) = iVar9;
    *(int *)(param_1 + 0xa8) = iVar5;
    if (iVar5 != -1) {
      func_0x000142d0a230(*plVar1 + lVar12,param_3);
      goto LAB_142cd9418;
    }
    break;
  case 7:
    uVar6 = FUN_142cd8900(param_2 + 0x450);
    iVar5 = (int)uVar6;
    *(int *)(param_1 + 0xa8) = iVar5;
    if (iVar5 != -1) {
      func_0x000142d0d620((longlong)iVar5 * 0x180 + *(longlong *)(param_2 + 0x450),param_3);
      goto LAB_142cd9418;
    }
    break;
  case 8:
    plVar1 = (longlong *)(param_2 + 0x468);
    if (*(int *)(param_2 + 0x47c) == -1) {
      iVar13 = *(int *)(param_2 + 0x474) / 2 + *(int *)(param_2 + 0x474);
      if (iVar13 < 2) {
        iVar13 = 2;
      }
      uVar7 = func_0x000142cadee0(iVar13 << 9,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      FUN_142efe950(uVar7,0,(longlong)iVar13 << 9);
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(uVar7,*plVar1,(longlong)*(int *)(param_2 + 0x474) << 9);
    }
    iVar5 = *(int *)(param_2 + 0x47c);
    lVar12 = (longlong)iVar5 * 0x200;
    uVar4 = *(uint *)(*plVar1 + lVar12);
    uVar6 = (ulonglong)uVar4;
    *(uint *)(param_2 + 0x47c) = uVar4;
    *(int *)(*plVar1 + lVar12) = iVar5;
    *(int *)(param_2 + 0x470) = *(int *)(param_2 + 0x470) + 1;
    iVar9 = iVar5 + 1;
    if (iVar5 + 1 < *(int *)(param_2 + 0x478)) {
      iVar9 = *(int *)(param_2 + 0x478);
    }
    *(int *)(param_2 + 0x478) = iVar9;
    *(int *)(param_1 + 0xa8) = iVar5;
    if (iVar5 != -1) {
      func_0x000142d0eed0(*plVar1 + lVar12,param_3);
      goto LAB_142cd9418;
    }
  }
  return uVar6 & 0xffffffffffffff00;
}

