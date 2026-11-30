// ===== sub_142e49360 =====

/* Converts the three self-relative offsets of a map chunk's header record */

void MapChunkHeaderFixup(longlong *param_1)

{
  longlong lVar1;
  longlong lVar2;
  
  lVar2 = 0;
  lVar1 = *param_1 + (longlong)param_1;
  if (*param_1 == 0) {
    lVar1 = lVar2;
  }
  *param_1 = lVar1;
  lVar1 = param_1[1] + (longlong)param_1;
  if (param_1[1] == 0) {
    lVar1 = lVar2;
  }
  param_1[1] = lVar1;
  lVar1 = (longlong)param_1 + param_1[3];
  if (param_1[3] == 0) {
    lVar1 = lVar2;
  }
  param_1[3] = lVar1;
  return;
}


