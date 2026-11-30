// FUN_14209d900 undefined FUN_14209d900(void)
// size 168
// callers: []
// callees: []


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_14209d900(longlong param_1,undefined8 param_2,undefined8 param_3)

{
  int *piVar1;
  undefined8 *puVar2;
  int iVar3;
  longlong lVar4;
  longlong lVar5;
  undefined8 uVar6;
  int iVar7;
  uint uVar8;
  longlong *plVar9;
  ulonglong uVar10;
  longlong *plVar11;
  uint uVar12;
  ulonglong uVar13;
  uint uVar14;
  
  if (DAT_143aa0e1b != '\0') {
    uVar10 = 0;
    if ((_DAT_143aa0e18 & 0xffffff) != 0) {
      do {
        uVar12 = (uint)uVar10 + 1;
        (&DAT_143aa0e1c)[uVar10] = (&DAT_143aa0e1c)[uVar10] ^ (&DAT_143aa0e10)[(uint)uVar10 & 7];
        uVar10 = (ulonglong)uVar12;
      } while (uVar12 < (_DAT_143aa0e18 & 0xffffff));
    }
    _DAT_143aa0e18 = _DAT_143aa0e18 & 0xffffff;
  }
  lVar4 = func_0x000141c24990(&LAB_14209bf40,0x10,&DAT_143aa0e1c);
  puVar2 = *(undefined8 **)(lVar4 + 8);
  *puVar2 = param_2;
  puVar2[1] = param_3;
  if (*(int *)(param_1 + 0x80) <= *(int *)(param_1 + 0x18)) {
    FUN_141c689f0(*(undefined8 *)(param_1 + 8));
    return;
  }
  uVar12 = *(int *)(param_1 + 0x18) + 1;
  iVar3 = *(int *)(param_1 + 0x1c) * 2;
  iVar7 = iVar3 >> 1;
  if (iVar7 < (int)uVar12) {
    uVar8 = uVar12;
    if ((iVar7 != 0) && (uVar8 = iVar7 + (iVar3 >> 2), (int)uVar8 < (int)uVar12)) {
      uVar8 = uVar12;
    }
    lVar5 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar8 * 8,1);
    iVar3 = 0;
    if (lVar5 == 0) {
      lVar5 = *(longlong *)(param_1 + 0x10);
      uVar12 = *(uint *)(param_1 + 0x1c) >> 0x1f;
      uVar8 = (int)(*(uint *)(param_1 + 0x1c) * 2) >> 1;
      if (lVar5 == 0) goto LAB_14209e4f9;
    }
    else {
      uVar12 = 0;
    }
    uVar14 = *(uint *)(param_1 + 0x18);
    if ((int)uVar8 < (int)*(uint *)(param_1 + 0x18)) {
      uVar14 = uVar8;
    }
    uVar6 = FUN_142efe2b0(lVar5,*(undefined8 *)(param_1 + 0x10),(longlong)(int)uVar14 << 3);
    if (-1 < *(int *)(param_1 + 0x1c)) {
      func_0x000140578190(&PTR_PTR_143a01d18,*(undefined8 *)(param_1 + 0x10));
    }
    *(undefined8 *)(param_1 + 0x10) = uVar6;
    *(uint *)(param_1 + 0x18) = uVar14;
    *(uint *)(param_1 + 0x1c) = uVar12 << 0x1f | uVar8 & 0x7fffffff;
  }
  *(longlong *)(*(longlong *)(param_1 + 0x10) + (longlong)*(int *)(param_1 + 0x18) * 8) = lVar4;
  iVar3 = *(int *)(param_1 + 0x18) + 1;
  *(int *)(param_1 + 0x18) = iVar3;
LAB_14209e4f9:
  if (iVar3 != *(int *)(param_1 + 0x80)) {
    return;
  }
  uVar12 = *(uint *)(param_1 + 0x18);
  uVar10 = (ulonglong)uVar12;
  plVar9 = *(longlong **)(param_1 + 0x10);
  lVar4 = *(longlong *)(param_1 + 8);
  uVar8 = 0;
  if (*(char *)(lVar4 + 0x12e) != '\0') {
    do {
      LOCK();
      piVar1 = (int *)(*(longlong *)(lVar4 + 0xa8 + (ulonglong)uVar8 * 8) + 0x140);
      *piVar1 = *piVar1 + uVar12;
      UNLOCK();
      uVar8 = uVar8 + 1;
    } while (uVar8 < *(byte *)(lVar4 + 0x12e));
  }
  plVar11 = plVar9;
  uVar13 = uVar10;
  if (uVar12 != 0) {
    do {
      lVar5 = *plVar11;
      uVar6 = *(undefined8 *)(*(longlong *)(lVar4 + 0x18) + 0x18);
      LOCK();
      _DAT_1441880d0 = _DAT_1441880d0 + 1;
      UNLOCK();
      LOCK();
      *(int *)(lVar5 + 0x2c) = *(int *)(lVar5 + 0x2c) + 1;
      UNLOCK();
      *(longlong *)(lVar5 + 0x10) = lVar4;
      *(undefined8 *)(lVar5 + 0x18) = uVar6;
      LOCK();
      *(undefined4 *)(lVar5 + 0x28) = 2;
      UNLOCK();
      uVar13 = uVar13 - 1;
      plVar11 = plVar11 + 1;
    } while (uVar13 != 0);
  }
  LOCK();
  *(int *)(lVar4 + 0x144) = *(int *)(lVar4 + 0x144) + uVar12;
  UNLOCK();
  piVar1 = (int *)(lVar4 + 0x128);
  LOCK();
  iVar3 = *piVar1;
  if (iVar3 == 0) {
    *piVar1 = 0x400;
  }
  UNLOCK();
  if (iVar3 != 0) {
    FUN_141c5c3d0(piVar1);
  }
  if (*(char *)(lVar4 + 0x132) == '\0') {
    FUN_141c69110(lVar4);
  }
  if (_DAT_144187fe8 == 0) {
    LOCK();
    *piVar1 = 0;
    UNLOCK();
    if (uVar12 != 0) {
      do {
        FUN_141c86590(&DAT_144187fb0,*plVar9);
        plVar9 = plVar9 + 1;
        uVar10 = uVar10 - 1;
      } while (uVar10 != 0);
    }
  }
  else {
    if (uVar12 != 0) {
      plVar9 = plVar9 + uVar10;
      uVar13 = uVar10;
      do {
        plVar9 = plVar9 + -1;
        *(undefined8 *)(*plVar9 + 0x50) = *(undefined8 *)(lVar4 + 0x148);
        *(longlong *)(lVar4 + 0x148) = *plVar9;
        uVar8 = (int)uVar13 - 1;
        uVar13 = (ulonglong)uVar8;
      } while (uVar8 != 0);
    }
    *(short *)(lVar4 + 0x13c) = *(short *)(lVar4 + 0x13c) + (short)uVar12;
    LOCK();
    *piVar1 = 0;
    UNLOCK();
    FUN_141c875f0(&DAT_144187fb0,lVar4);
    FUN_141c87a10(&DAT_144187fb0,uVar10);
  }
  return;
}

