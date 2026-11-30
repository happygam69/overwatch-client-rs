
// The dmWorld constructor

void DmWorldConstruct(longlong param_1,longlong param_2)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined8 uVar4;
  ulonglong uVar5;
  longlong lVar6;
  int iVar7;
  ulonglong uVar8;
  ulonglong uVar9;
  int iVar10;
  uint uVar11;
  
  iVar10 = *(int *)(param_2 + 0x6c);
  if (*(int *)(param_2 + 0x6c) < 1) {
    iVar10 = *(int *)(param_2 + 0x44);
    iVar7 = *(int *)(param_2 + 0x20) * 0x91 + 0xa00 +
            ((*(int *)(param_2 + 0x40) + iVar10 * 2 + iVar10) * 0x9c + *(int *)(param_2 + 0x68) +
             *(int *)(param_2 + 100) + *(int *)(param_2 + 0x60) + *(int *)(param_2 + 0x5c) +
             *(int *)(param_2 + 0x58) + *(int *)(param_2 + 0x54) + *(int *)(param_2 + 0x4c) + iVar10
            + *(int *)(param_2 + 0x40)) * 8;
    iVar7 = (iVar7 >> 1) + iVar7;
    iVar10 = 0x400;
    if (0x400 < iVar7) {
      iVar10 = iVar7;
    }
  }
  FUN_142cf3080(param_1 + 0x1b0);
  FUN_142cee200(param_1 + 0x90,iVar10);
  FUN_142cedfe0(param_1 + 8);
  iVar10 = *(int *)(param_2 + 0x40) + *(int *)(param_2 + 0x44);
  if (iVar10 < 8) {
    iVar10 = 8;
  }
  func_0x000142cfd110(param_1 + 0xb8,0x100,iVar10);
  iVar10 = *(int *)(param_2 + 0x44);
  if (*(int *)(param_2 + 0x44) < 8) {
    iVar10 = 8;
  }
  func_0x000142cfd110(param_1 + 0xd8,0x200,iVar10);
  iVar10 = *(int *)(param_2 + 0x44);
  if (*(int *)(param_2 + 0x44) < 8) {
    iVar10 = 8;
  }
  func_0x000142cfd110(param_1 + 0xf8,0x300,iVar10);
  uVar9 = 0;
  *(undefined ***)(param_1 + 0x170) = &PTR_PTR_143b2e258;
  *(undefined8 *)(param_1 + 0x160) = 0;
  *(undefined8 *)(param_1 + 0x168) = 0;
  *(undefined8 *)(param_1 + 0x178) = 0;
  uVar4 = func_0x000142cadee0(*(int *)(param_2 + 0x20) << 2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *(undefined8 *)(param_1 + 0x180) = uVar4;
  *(undefined4 *)(param_1 + 0x188) = 0;
  iVar10 = *(int *)(param_2 + 0x20);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x288) = 0;
    *(undefined8 *)(param_1 + 0x290) = 0;
    *(undefined4 *)(param_1 + 0x298) = 0;
    *(undefined4 *)(param_1 + 0x29c) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x1c0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x1c0);
    *(undefined8 *)(param_1 + 0x288) = uVar4;
    *(int *)(param_1 + 0x294) = iVar10;
    *(undefined4 *)(param_1 + 0x290) = 0;
    *(undefined8 *)(param_1 + 0x298) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x288)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x294);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x1c0;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0x1c0 + -0x1c0 + *(longlong *)(param_1 + 0x288)) = 0xffffffff
    ;
  }
  iVar10 = *(int *)(param_2 + 0x24);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x2a0) = 0;
    *(undefined8 *)(param_1 + 0x2a8) = 0;
    *(undefined4 *)(param_1 + 0x2b0) = 0;
    *(undefined4 *)(param_1 + 0x2b4) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x50,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x50);
    *(undefined8 *)(param_1 + 0x2a0) = uVar4;
    *(int *)(param_1 + 0x2ac) = iVar10;
    *(undefined4 *)(param_1 + 0x2a8) = 0;
    *(undefined8 *)(param_1 + 0x2b0) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(*(longlong *)(param_1 + 0x2a0) + -0x30 + uVar8 + 0x50) = uVar11;
        iVar10 = *(int *)(param_1 + 0x2ac);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x50;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)(*(longlong *)(param_1 + 0x2a0) + -0x30 + (longlong)iVar10 * 0x50) = 0xffffffff;
  }
  iVar10 = *(int *)(param_2 + 0x28);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x2b8) = 0;
    *(undefined8 *)(param_1 + 0x2c0) = 0;
    *(undefined4 *)(param_1 + 0x2c8) = 0;
    *(undefined4 *)(param_1 + 0x2cc) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0xc0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0xc0);
    *(undefined8 *)(param_1 + 0x2b8) = uVar4;
    *(int *)(param_1 + 0x2c4) = iVar10;
    *(undefined4 *)(param_1 + 0x2c0) = 0;
    *(undefined8 *)(param_1 + 0x2c8) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + 0xa0 + *(longlong *)(param_1 + 0x2b8)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x2c4);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0xc0;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0xc0 + -0x20 + *(longlong *)(param_1 + 0x2b8)) = 0xffffffff;
  }
  iVar10 = *(int *)(param_2 + 0x2c);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x2d0) = 0;
    *(undefined8 *)(param_1 + 0x2d8) = 0;
    *(undefined4 *)(param_1 + 0x2e0) = 0;
    *(undefined4 *)(param_1 + 0x2e4) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 << 5,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 << 5);
    *(undefined8 *)(param_1 + 0x2d0) = uVar4;
    *(int *)(param_1 + 0x2dc) = iVar10;
    *(undefined4 *)(param_1 + 0x2d8) = 0;
    *(undefined8 *)(param_1 + 0x2e0) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(*(longlong *)(param_1 + 0x2d0) + -0xc + uVar8 + 0x20) = uVar11;
        iVar10 = *(int *)(param_1 + 0x2dc);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x20;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0x20 + -0xc + *(longlong *)(param_1 + 0x2d0)) = 0xffffffff;
  }
  iVar10 = *(int *)(param_2 + 0x30);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x2e8) = 0;
    *(undefined8 *)(param_1 + 0x2f0) = 0;
    *(undefined4 *)(param_1 + 0x2f8) = 0;
    *(undefined4 *)(param_1 + 0x2fc) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x30,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x30);
    *(undefined8 *)(param_1 + 0x2e8) = uVar4;
    *(int *)(param_1 + 0x2f4) = iVar10;
    *(undefined4 *)(param_1 + 0x2f0) = 0;
    *(undefined8 *)(param_1 + 0x2f8) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + 0x24 + *(longlong *)(param_1 + 0x2e8)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x2f4);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x30;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)(*(longlong *)(param_1 + 0x2e8) + -0xc + (longlong)iVar10 * 0x30) = 0xffffffff;
  }
  iVar10 = *(int *)(param_2 + 0x34);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x300) = 0;
    *(undefined8 *)(param_1 + 0x308) = 0;
    *(undefined4 *)(param_1 + 0x310) = 0;
    *(undefined4 *)(param_1 + 0x314) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x50,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x50);
    *(undefined8 *)(param_1 + 0x300) = uVar4;
    *(int *)(param_1 + 0x30c) = iVar10;
    *(undefined4 *)(param_1 + 0x308) = 0;
    *(undefined8 *)(param_1 + 0x310) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(*(longlong *)(param_1 + 0x300) + -4 + uVar8 + 0x50) = uVar11;
        iVar10 = *(int *)(param_1 + 0x30c);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x50;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)(*(longlong *)(param_1 + 0x300) + -4 + (longlong)iVar10 * 0x50) = 0xffffffff;
  }
  iVar10 = *(int *)(param_2 + 0x38);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x318) = 0;
    *(undefined8 *)(param_1 + 800) = 0;
    *(undefined4 *)(param_1 + 0x328) = 0;
    *(undefined4 *)(param_1 + 0x32c) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x50,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x50);
    *(undefined8 *)(param_1 + 0x318) = uVar4;
    *(int *)(param_1 + 0x324) = iVar10;
    *(undefined4 *)(param_1 + 800) = 0;
    *(undefined8 *)(param_1 + 0x328) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + 0x4c + *(longlong *)(param_1 + 0x318)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x324);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x50;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)(*(longlong *)(param_1 + 0x318) + -4 + (longlong)iVar10 * 0x50) = 0xffffffff;
  }
  iVar10 = *(int *)(param_2 + 0x3c);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x330) = 0;
    *(undefined8 *)(param_1 + 0x338) = 0;
    *(undefined4 *)(param_1 + 0x340) = 0;
    *(undefined4 *)(param_1 + 0x344) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x50,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x50);
    *(undefined8 *)(param_1 + 0x330) = uVar4;
    *(int *)(param_1 + 0x33c) = iVar10;
    *(undefined4 *)(param_1 + 0x338) = 0;
    *(undefined8 *)(param_1 + 0x340) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(*(longlong *)(param_1 + 0x330) + -8 + uVar8 + 0x50) = uVar11;
        iVar10 = *(int *)(param_1 + 0x33c);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x50;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)(*(longlong *)(param_1 + 0x330) + -8 + (longlong)iVar10 * 0x50) = 0xffffffff;
  }
  iVar10 = *(int *)(param_2 + 0x44) + *(int *)(param_2 + 0x40);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x348) = 0;
    *(undefined8 *)(param_1 + 0x350) = 0;
    *(undefined4 *)(param_1 + 0x358) = 0;
    *(undefined4 *)(param_1 + 0x35c) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x58,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x58);
    *(undefined8 *)(param_1 + 0x348) = uVar4;
    *(int *)(param_1 + 0x354) = iVar10;
    *(undefined4 *)(param_1 + 0x350) = 0;
    *(undefined8 *)(param_1 + 0x358) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    iVar7 = iVar10;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + 0xc + *(longlong *)(param_1 + 0x348)) = uVar11;
        iVar7 = *(int *)(param_1 + 0x354);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x58;
      } while ((int)uVar11 < iVar7 + -1);
    }
    *(undefined4 *)((longlong)iVar7 * 0x58 + -0x4c + *(longlong *)(param_1 + 0x348)) = 0xffffffff;
  }
  iVar7 = *(int *)(param_2 + 0x40);
  if (iVar7 == 0) {
    *(undefined8 *)(param_1 + 0x360) = 0;
    *(undefined8 *)(param_1 + 0x368) = 0;
    *(undefined4 *)(param_1 + 0x370) = 0;
    *(undefined4 *)(param_1 + 0x374) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar7 * 0x18,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar7 * 0x18);
    *(undefined8 *)(param_1 + 0x360) = uVar4;
    *(int *)(param_1 + 0x36c) = iVar7;
    *(undefined4 *)(param_1 + 0x368) = 0;
    *(undefined8 *)(param_1 + 0x370) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar7 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x360)) = uVar11;
        iVar7 = *(int *)(param_1 + 0x36c);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x18;
      } while ((int)uVar11 < iVar7 + -1);
    }
    *(undefined4 *)(*(longlong *)(param_1 + 0x360) + -0x18 + (longlong)iVar7 * 0x18) = 0xffffffff;
  }
  iVar7 = *(int *)(param_2 + 0x44);
  if (iVar7 == 0) {
    *(undefined8 *)(param_1 + 0x378) = 0;
    *(undefined8 *)(param_1 + 0x380) = 0;
    *(undefined4 *)(param_1 + 0x388) = 0;
    *(undefined4 *)(param_1 + 0x38c) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar7 << 6,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar7 << 6);
    *(undefined8 *)(param_1 + 0x378) = uVar4;
    *(int *)(param_1 + 900) = iVar7;
    *(undefined4 *)(param_1 + 0x380) = 0;
    *(undefined8 *)(param_1 + 0x388) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar7 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x378)) = uVar11;
        iVar7 = *(int *)(param_1 + 900);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x40;
      } while ((int)uVar11 < iVar7 + -1);
    }
    *(undefined4 *)((longlong)iVar7 * 0x40 + -0x40 + *(longlong *)(param_1 + 0x378)) = 0xffffffff;
  }
  *(undefined8 *)(param_1 + 0x480) = 0;
  *(undefined8 *)(param_1 + 0x488) = 0;
  if (0 < *(int *)(param_2 + 0x20)) {
    *(int *)(param_1 + 0x488) = *(int *)(param_2 + 0x20);
    func_0x000142cadf00(*(undefined8 *)(param_1 + 0x480));
    uVar4 = func_0x000142cadee0(*(int *)(param_1 + 0x488) << 2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00)
    ;
    *(undefined8 *)(param_1 + 0x480) = uVar4;
  }
  *(undefined8 *)(param_1 + 0x490) = 0;
  *(undefined8 *)(param_1 + 0x498) = 0;
  if (0 < iVar10) {
    *(int *)(param_1 + 0x498) = iVar10;
    func_0x000142cadf00(*(undefined8 *)(param_1 + 0x490));
    uVar4 = func_0x000142cadee0(*(int *)(param_1 + 0x498) << 2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00)
    ;
    *(undefined8 *)(param_1 + 0x490) = uVar4;
  }
  FUN_142694c30(param_1 + 0x118);
  iVar10 = *(int *)(param_2 + 0x68) + *(int *)(param_2 + 100) + *(int *)(param_2 + 0x60) +
           *(int *)(param_2 + 0x5c) + *(int *)(param_2 + 0x54) + *(int *)(param_2 + 0x4c);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x390) = 0;
    *(undefined8 *)(param_1 + 0x398) = 0;
    *(undefined4 *)(param_1 + 0x3a0) = 0;
    *(undefined4 *)(param_1 + 0x3a4) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0xe0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0xe0);
    *(undefined8 *)(param_1 + 0x390) = uVar4;
    *(int *)(param_1 + 0x39c) = iVar10;
    *(undefined4 *)(param_1 + 0x398) = 0;
    *(undefined8 *)(param_1 + 0x3a0) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + 0xac + *(longlong *)(param_1 + 0x390)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x39c);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0xe0;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0xe0 + -0x34 + *(longlong *)(param_1 + 0x390)) = 0xffffffff;
  }
  iVar10 = *(int *)(param_2 + 0x48);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x3a8) = 0;
    *(undefined8 *)(param_1 + 0x3b0) = 0;
    *(undefined4 *)(param_1 + 0x3b8) = 0;
    *(undefined4 *)(param_1 + 0x3bc) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x60,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x60);
    *(undefined8 *)(param_1 + 0x3a8) = uVar4;
    *(int *)(param_1 + 0x3b4) = iVar10;
    *(undefined4 *)(param_1 + 0x3b0) = 0;
    *(undefined8 *)(param_1 + 0x3b8) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x3a8)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x3b4);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x60;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0x60 + -0x60 + *(longlong *)(param_1 + 0x3a8)) = 0xffffffff;
  }
  iVar10 = *(int *)(param_2 + 0x4c);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x3c0) = 0;
    *(undefined8 *)(param_1 + 0x3c8) = 0;
    *(undefined4 *)(param_1 + 0x3d0) = 0;
    *(undefined4 *)(param_1 + 0x3d4) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x110,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x110);
    *(undefined8 *)(param_1 + 0x3c0) = uVar4;
    *(int *)(param_1 + 0x3cc) = iVar10;
    *(undefined4 *)(param_1 + 0x3c8) = 0;
    *(undefined8 *)(param_1 + 0x3d0) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x3c0)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x3cc);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x110;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0x110 + -0x110 + *(longlong *)(param_1 + 0x3c0)) = 0xffffffff
    ;
  }
  iVar10 = *(int *)(param_2 + 0x50);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x3d8) = 0;
    *(undefined8 *)(param_1 + 0x3e0) = 0;
    *(undefined4 *)(param_1 + 1000) = 0;
    *(undefined4 *)(param_1 + 0x3ec) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 << 2);
    *(undefined8 *)(param_1 + 0x3d8) = uVar4;
    *(int *)(param_1 + 0x3e4) = iVar10;
    *(undefined4 *)(param_1 + 0x3e0) = 0;
    *(undefined8 *)(param_1 + 1000) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x3d8)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x3e4);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 4;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)(*(longlong *)(param_1 + 0x3d8) + -4 + (longlong)iVar10 * 4) = 0xffffffff;
  }
  iVar10 = *(int *)(param_2 + 0x54);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x3f0) = 0;
    *(undefined8 *)(param_1 + 0x3f8) = 0;
    *(undefined4 *)(param_1 + 0x400) = 0;
    *(undefined4 *)(param_1 + 0x404) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x120,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x120);
    *(undefined8 *)(param_1 + 0x3f0) = uVar4;
    *(int *)(param_1 + 0x3fc) = iVar10;
    *(undefined4 *)(param_1 + 0x3f8) = 0;
    *(undefined8 *)(param_1 + 0x400) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x3f0)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x3fc);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x120;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0x120 + -0x120 + *(longlong *)(param_1 + 0x3f0)) = 0xffffffff
    ;
  }
  iVar10 = *(int *)(param_2 + 0x58);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x408) = 0;
    *(undefined8 *)(param_1 + 0x410) = 0;
    *(undefined4 *)(param_1 + 0x418) = 0;
    *(undefined4 *)(param_1 + 0x41c) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x1d0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x1d0);
    *(undefined8 *)(param_1 + 0x408) = uVar4;
    *(int *)(param_1 + 0x414) = iVar10;
    *(undefined4 *)(param_1 + 0x410) = 0;
    *(undefined8 *)(param_1 + 0x418) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x408)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x414);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x1d0;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0x1d0 + -0x1d0 + *(longlong *)(param_1 + 0x408)) = 0xffffffff
    ;
  }
  iVar10 = *(int *)(param_2 + 0x5c);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x420) = 0;
    *(undefined8 *)(param_1 + 0x428) = 0;
    *(undefined4 *)(param_1 + 0x430) = 0;
    *(undefined4 *)(param_1 + 0x434) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x2e0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x2e0);
    *(undefined8 *)(param_1 + 0x420) = uVar4;
    *(int *)(param_1 + 0x42c) = iVar10;
    *(undefined4 *)(param_1 + 0x428) = 0;
    *(undefined8 *)(param_1 + 0x430) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x420)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x42c);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x2e0;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0x2e0 + -0x2e0 + *(longlong *)(param_1 + 0x420)) = 0xffffffff
    ;
  }
  iVar10 = *(int *)(param_2 + 0x60);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x438) = 0;
    *(undefined8 *)(param_1 + 0x440) = 0;
    *(undefined4 *)(param_1 + 0x448) = 0;
    *(undefined4 *)(param_1 + 0x44c) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x310,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x310);
    *(undefined8 *)(param_1 + 0x438) = uVar4;
    *(int *)(param_1 + 0x444) = iVar10;
    *(undefined4 *)(param_1 + 0x440) = 0;
    *(undefined8 *)(param_1 + 0x448) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x438)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x444);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x310;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0x310 + -0x310 + *(longlong *)(param_1 + 0x438)) = 0xffffffff
    ;
  }
  iVar10 = *(int *)(param_2 + 100);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x450) = 0;
    *(undefined8 *)(param_1 + 0x458) = 0;
    *(undefined4 *)(param_1 + 0x460) = 0;
    *(undefined4 *)(param_1 + 0x464) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 * 0x180,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 * 0x180);
    *(undefined8 *)(param_1 + 0x450) = uVar4;
    *(int *)(param_1 + 0x45c) = iVar10;
    *(undefined4 *)(param_1 + 0x458) = 0;
    *(undefined8 *)(param_1 + 0x460) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x450)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x45c);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x180;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0x180 + -0x180 + *(longlong *)(param_1 + 0x450)) = 0xffffffff
    ;
  }
  iVar10 = *(int *)(param_2 + 0x68);
  if (iVar10 == 0) {
    *(undefined8 *)(param_1 + 0x468) = 0;
    *(undefined8 *)(param_1 + 0x470) = 0;
    *(undefined4 *)(param_1 + 0x478) = 0;
    *(undefined4 *)(param_1 + 0x47c) = 0xffffffff;
  }
  else {
    uVar4 = func_0x000142cadee0(iVar10 << 9,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar4,0,(longlong)iVar10 << 9);
    *(undefined8 *)(param_1 + 0x468) = uVar4;
    *(int *)(param_1 + 0x474) = iVar10;
    *(undefined4 *)(param_1 + 0x470) = 0;
    *(undefined8 *)(param_1 + 0x478) = 0;
    uVar5 = uVar9;
    uVar8 = uVar9;
    if (0 < iVar10 + -1) {
      do {
        uVar11 = (int)uVar5 + 1;
        *(uint *)(uVar8 + *(longlong *)(param_1 + 0x468)) = uVar11;
        iVar10 = *(int *)(param_1 + 0x474);
        uVar5 = (ulonglong)uVar11;
        uVar8 = uVar8 + 0x200;
      } while ((int)uVar11 < iVar10 + -1);
    }
    *(undefined4 *)((longlong)iVar10 * 0x200 + -0x200 + *(longlong *)(param_1 + 0x468)) = 0xffffffff
    ;
  }
  uVar1 = *(undefined4 *)(param_2 + 0x14);
  uVar2 = *(undefined4 *)(param_2 + 0x18);
  uVar3 = *(undefined4 *)(param_2 + 0x1c);
  *(undefined4 *)(param_1 + 0x1a0) = *(undefined4 *)(param_2 + 0x10);
  *(undefined4 *)(param_1 + 0x1a4) = uVar1;
  *(undefined4 *)(param_1 + 0x1a8) = uVar2;
  *(undefined4 *)(param_1 + 0x1ac) = uVar3;
  *(undefined8 *)(param_1 + 0x4b8) = 0;
  *(undefined4 *)(param_1 + 0x4c0) = 0;
  LOCK();
  *(undefined4 *)(param_1 + 0x15c) = 0;
  UNLOCK();
  *(undefined1 *)(param_1 + 400) = 0;
  *(undefined1 *)(param_1 + 0x4c4) = *(undefined1 *)(param_2 + 0x75);
  *(undefined1 *)(param_1 + 0x4c5) = 1;
  *(undefined1 *)(param_1 + 0x4c6) = *(undefined1 *)(param_2 + 0x74);
  *(undefined2 *)(param_1 + 0x191) = 0x100;
  *(undefined4 *)(param_1 + 0x18c) = 0;
  *(undefined4 *)(param_1 + 0x198) = 0;
  iVar10 = *(int *)(param_2 + 0x70);
  *(int *)(param_1 + 0x4a8) = iVar10;
  uVar4 = func_0x000142cadee0(iVar10 * 0xaa0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *(undefined8 *)(param_1 + 0x4a0) = uVar4;
  *(undefined8 *)(param_1 + 0x4ac) = 0;
  *(undefined4 *)(param_1 + 0x4b4) = 0;
  uVar5 = uVar9;
  if (0 < *(int *)(param_1 + 0x4a8)) {
    do {
      uVar11 = (int)uVar5 + 1;
      lVar6 = *(longlong *)(param_1 + 0x4a0) + 0x80 + uVar9;
      uVar9 = uVar9 + 0xaa0;
      *(longlong *)(lVar6 + 0xa00) = lVar6;
      *(undefined8 *)(lVar6 + 0xa08) = 0x20;
      uVar5 = (ulonglong)uVar11;
    } while ((int)uVar11 < *(int *)(param_1 + 0x4a8));
  }
  *(undefined8 *)(param_1 + 0x120) = 0;
  *(undefined4 *)(param_1 + 0x128) = 0;
  *(undefined8 *)(param_1 + 0x130) = 0;
  *(undefined4 *)(param_1 + 0x138) = 0;
  *(undefined8 *)(param_1 + 0x140) = 0;
  *(undefined4 *)(param_1 + 0x148) = 0;
  *(undefined8 *)(param_1 + 0x150) = 0;
  *(undefined4 *)(param_1 + 0x158) = 0;
  *(undefined2 *)(param_1 + 0x194) = 0xffff;
  return;
}

