// FUN_14209bf10 undefined FUN_14209bf10(void)
// size 41
// callers: [{"name": "FUN_140792360", "address": "140792360"}]
// callees: [{"name": "FUN_141c53080", "address": "141c53080"}]


void FUN_14209bf10(int *param_1)

{
  if (*param_1 != -1) {
    FUN_141c53080(param_1,0);
    *param_1 = -1;
    param_1[1] = 0;
    param_1[0x14] = 0;
  }
  return;
}

