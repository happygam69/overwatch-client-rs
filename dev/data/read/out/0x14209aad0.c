// FUN_14209aad0 undefined FUN_14209aad0(void)
// size 132
// callers: []
// callees: []


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

longlong FUN_14209aad0(longlong *param_1)

{
  undefined8 *puVar1;
  int iVar2;
  longlong lVar3;
  int iVar4;
  uint uVar5;
  longlong lVar6;
  uint uVar7;
  uint uVar8;
  
  uVar7 = (int)param_1[1] + 1;
  iVar2 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar4 = iVar2 >> 1;
  uVar8 = 0;
  if (iVar4 < (int)uVar7) {
    uVar5 = uVar7;
    if ((iVar4 != 0) && (uVar5 = iVar4 + (iVar2 >> 2), (int)uVar5 < (int)uVar7)) {
      uVar5 = uVar7;
    }
    lVar3 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar5 * 0x60,1);
    if (lVar3 == 0) {
      lVar3 = *param_1;
      uVar8 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
      uVar5 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
      if (lVar3 == 0) {
        return 0;
      }
    }
    uVar7 = *(uint *)(param_1 + 1);
    if ((int)uVar5 < (int)*(uint *)(param_1 + 1)) {
      uVar7 = uVar5;
    }
    lVar3 = func_0x00014209a4f0(lVar3,*param_1,(longlong)(int)uVar7);
    if (-1 < *(int *)((longlong)param_1 + 0xc)) {
      func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
    }
    *param_1 = lVar3;
    *(uint *)(param_1 + 1) = uVar7;
    *(uint *)((longlong)param_1 + 0xc) = uVar8 << 0x1f | uVar5 & 0x7fffffff;
  }
  lVar3 = *param_1;
  lVar6 = (longlong)(int)param_1[1] * 0x60;
  *(undefined4 *)(lVar6 + 0x10 + lVar3) = _DAT_1441880e8;
  *(undefined4 *)(lVar6 + 0x14 + lVar3) = _DAT_1441880e8;
  *(undefined4 *)(lVar6 + lVar3) = 0xffffffff;
  *(undefined4 *)(lVar6 + 4 + lVar3) = 0;
  *(undefined8 *)(lVar6 + 8 + lVar3) = 0;
  *(undefined4 *)(lVar6 + 0x10 + lVar3) = _DAT_1441880e8;
  *(undefined4 *)(lVar6 + 0x14 + lVar3) = _DAT_1441880e8;
  puVar1 = (undefined8 *)(lVar6 + 0x20 + lVar3);
  *puVar1 = 0;
  puVar1[1] = 0;
  puVar1 = (undefined8 *)(lVar6 + 0x30 + lVar3);
  *puVar1 = 0;
  puVar1[1] = 0;
  *(undefined8 *)(lVar6 + 0x40 + lVar3) = 0;
  *(undefined8 *)(lVar6 + 0x48 + lVar3) = 0;
  *(undefined4 *)(lVar6 + 0x50 + lVar3) = 0;
  *(undefined2 *)(lVar6 + 0x54 + lVar3) = 1;
  iVar2 = (int)param_1[1];
  *(int *)(param_1 + 1) = iVar2 + 1;
  return (longlong)iVar2 * 0x60 + *param_1;
}

