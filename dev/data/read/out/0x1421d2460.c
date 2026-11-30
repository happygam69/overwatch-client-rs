// FUN_1421d2460 undefined FUN_1421d2460(void)
// size 173
// callers: [{"name": "FUN_140509fb0", "address": "140509fb0"}, {"name": "FUN_14050a0c0", "address": "14050a0c0"}, {"name": "FUN_140c6ad90", "address": "140c6ad90"}, {"name": "FUN_1421c30b0", "address": "1421c30b0"}, {"name": "FinishMapChunkAsset", "address": "141ff54e0"}]
// callees: []


undefined8 * FUN_1421d2460(undefined8 *param_1)

{
  *param_1 = 0;
  param_1[1] = 0;
  *(undefined4 *)(param_1 + 2) = 0;
  param_1[3] = 0;
  param_1[4] = 0;
  func_0x0001421d4c10(param_1 + 5,param_1 + 10,0,1,0);
  param_1[5] = &PTR_FUN_1431247c8;
  param_1[10] = &PTR_LAB_143124360;
  param_1[0xb] = &DAT_1441e1990;
  param_1[0xc] = &PTR_FUN_1433a10e0;
  param_1[0xd] = 0;
  param_1[0xe] = 0;
  *(undefined4 *)((longlong)param_1 + 0x84) = 0;
  *(undefined1 *)(param_1 + 0x11) = 0;
  *(undefined4 *)(param_1 + 0xf) = 0xffffffff;
  *(undefined4 *)(param_1 + 0x10) = 0xffffffff;
  return param_1;
}

