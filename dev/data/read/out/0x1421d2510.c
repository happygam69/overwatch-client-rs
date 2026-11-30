// FUN_1421d2510 undefined FUN_1421d2510(void)
// size 441
// callers: [{"name": "FUN_140c6ad90", "address": "140c6ad90"}, {"name": "FUN_1421c30b0", "address": "1421c30b0"}, {"name": "FinishMapChunkAsset", "address": "141ff54e0"}]
// callees: []


void FUN_1421d2510(longlong *param_1)

{
  ulonglong uVar1;
  ulonglong uVar2;
  ulonglong uVar3;
  longlong lVar4;
  
  lVar4 = (longlong)(int)param_1[0xe];
  uVar2 = 0;
  uVar1 = uVar2;
  uVar3 = uVar2;
  if (0 < lVar4) {
    do {
      *(undefined4 *)(uVar1 + 8 + param_1[0xd]) = 0x80000000;
      *(int *)(uVar1 + param_1[0xd]) = (int)param_1[0xf];
      *(int *)(param_1 + 0xf) = (int)uVar3;
      lVar4 = lVar4 + -1;
      uVar1 = uVar1 + 0x18;
      uVar3 = (ulonglong)((int)uVar3 + 1);
    } while (lVar4 != 0);
  }
  *(undefined4 *)(param_1 + 0xe) = 0;
  *(undefined4 *)(param_1 + 0xf) = 0xffffffff;
  *(undefined4 *)((longlong)param_1 + 0x84) = 0;
  *(undefined4 *)(param_1 + 0x10) = 0xffffffff;
  if ((param_1[0xd] != 0) && (-1 < *(int *)((longlong)param_1 + 0x74))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0x74) = *(uint *)((longlong)param_1 + 0x74) & 0x80000000;
    param_1[0xd] = 0;
  }
  *(undefined4 *)(param_1 + 0xe) = 0;
  if ((*param_1 != 0) && (-1 < *(int *)((longlong)param_1 + 0xc))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0xc) = *(uint *)((longlong)param_1 + 0xc) & 0x80000000;
    *param_1 = 0;
  }
  *(undefined4 *)(param_1 + 1) = 0;
  lVar4 = (longlong)(int)param_1[0xe];
  *(undefined1 *)(param_1 + 0x11) = 0;
  param_1[0xc] = (longlong)&PTR_FUN_1433a10e0;
  uVar1 = uVar2;
  if (0 < lVar4) {
    do {
      *(undefined4 *)(uVar2 + 8 + param_1[0xd]) = 0x80000000;
      *(int *)(uVar2 + param_1[0xd]) = (int)param_1[0xf];
      *(int *)(param_1 + 0xf) = (int)uVar1;
      lVar4 = lVar4 + -1;
      uVar2 = uVar2 + 0x18;
      uVar1 = (ulonglong)((int)uVar1 + 1);
    } while (lVar4 != 0);
  }
  *(undefined4 *)(param_1 + 0xe) = 0;
  param_1[0xc] = (longlong)&PTR_FUN_1433a10d8;
  *(undefined4 *)(param_1 + 0xf) = 0xffffffff;
  *(undefined4 *)((longlong)param_1 + 0x84) = 0;
  *(undefined4 *)(param_1 + 0x10) = 0xffffffff;
  if ((param_1[0xd] != 0) && (-1 < *(int *)((longlong)param_1 + 0x74))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0x74) = *(uint *)((longlong)param_1 + 0x74) & 0x80000000;
    param_1[0xd] = 0;
  }
  *(undefined4 *)(param_1 + 0xe) = 0;
  if ((param_1[6] != 0) && (-1 < *(int *)((longlong)param_1 + 0x3c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0x3c) = *(uint *)((longlong)param_1 + 0x3c) & 0x80000000;
    param_1[6] = 0;
  }
  *(undefined4 *)(param_1 + 7) = 0;
  param_1[5] = (longlong)&PTR_tls_callback_0_14312d808;
  if ((*param_1 != 0) && (-1 < *(int *)((longlong)param_1 + 0xc))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0xc) = *(uint *)((longlong)param_1 + 0xc) & 0x80000000;
    *param_1 = 0;
  }
  *(undefined4 *)(param_1 + 1) = 0;
  return;
}

