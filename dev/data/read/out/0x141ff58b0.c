// ReleaseMapAssetChunks undefined ReleaseMapAssetChunks(void)
// size 24
// callers: [{"name": "RegisterMapAssetJobs", "address": "141ff33f0"}]
// callees: []


// Releases the map asset's stored and synthesised chunk handles

undefined8 ReleaseMapAssetChunks(longlong param_1)

{
  longlong lVar1;
  ulonglong uVar2;
  ulonglong uVar3;
  uint uVar4;
  ulonglong uVar5;
  ulonglong *puVar6;
  longlong lVar7;
  
  if ((*(ushort *)(param_1 + 0x20) & 0x800) != 0) {
    lVar1 = *(longlong *)(param_1 + 0x60);
    if (lVar1 != 0) {
      FUN_140550660(*(undefined8 *)(lVar1 + 0x1d0),&DAT_142e49650,lVar1,0);
      uVar5 = *(ulonglong *)(lVar1 + 0x1d0);
      if (((uVar5 != 0xffffffffffffffff) && (uVar2 = uVar5 & 0xffffffffffffffc0, uVar2 != 0)) &&
         ((((uint)uVar5 ^ *(uint *)(uVar2 + 8)) & 0x3f) == 0)) {
        FUN_141fd7050(&DAT_1441b8130,uVar2,lVar1 + 0x1d0);
      }
      uVar5 = 0;
      *(undefined8 *)(lVar1 + 0x1d0) = 0xffffffffffffffff;
      if (*(int *)(lVar1 + 0x1b0) != 0) {
        do {
          puVar6 = (ulonglong *)(*(longlong *)(lVar1 + 0x2e8) + uVar5 * 8);
          FUN_140550660(*(undefined8 *)(*(longlong *)(lVar1 + 0x2e8) + uVar5 * 8),&DAT_142e49650,
                        lVar1,0);
          uVar2 = *puVar6;
          if (uVar2 != 0xffffffffffffffff) {
            uVar3 = uVar2 & 0xffffffffffffffc0;
            if ((uVar3 != 0) && ((((uint)uVar2 ^ *(uint *)(uVar3 + 8)) & 0x3f) == 0)) {
              FUN_141fd7050(&DAT_1441b8130,uVar3,puVar6);
            }
            *puVar6 = 0xffffffffffffffff;
          }
          uVar4 = (int)uVar5 + 1;
          uVar5 = (ulonglong)uVar4;
        } while (uVar4 < *(uint *)(lVar1 + 0x1b0));
      }
      FUN_140550660(*(undefined8 *)(lVar1 + 0x1d8),&DAT_142e49650,lVar1,0);
      uVar5 = *(ulonglong *)(lVar1 + 0x1d8);
      if (((uVar5 != 0xffffffffffffffff) && (uVar2 = uVar5 & 0xffffffffffffffc0, uVar2 != 0)) &&
         ((((uint)uVar5 ^ *(uint *)(uVar2 + 8)) & 0x3f) == 0)) {
        FUN_141fd7050(&DAT_1441b8130,uVar2,lVar1 + 0x1d8);
      }
      *(undefined8 *)(lVar1 + 0x1d8) = 0xffffffffffffffff;
      FUN_140550660(*(undefined8 *)(lVar1 + 0x1e0),&DAT_142e49650,lVar1,0);
      uVar5 = *(ulonglong *)(lVar1 + 0x1e0);
      if (((uVar5 != 0xffffffffffffffff) && (uVar2 = uVar5 & 0xffffffffffffffc0, uVar2 != 0)) &&
         ((((uint)uVar5 ^ *(uint *)(uVar2 + 8)) & 0x3f) == 0)) {
        FUN_141fd7050(&DAT_1441b8130,uVar2,lVar1 + 0x1e0);
      }
      *(undefined8 *)(lVar1 + 0x1e0) = 0xffffffffffffffff;
      FUN_140550660(*(undefined8 *)(lVar1 + 0x1f0),&DAT_142e49650,lVar1,0);
      uVar5 = *(ulonglong *)(lVar1 + 0x1f0);
      if (((uVar5 != 0xffffffffffffffff) && (uVar2 = uVar5 & 0xffffffffffffffc0, uVar2 != 0)) &&
         ((((uint)uVar5 ^ *(uint *)(uVar2 + 8)) & 0x3f) == 0)) {
        FUN_141fd7050(&DAT_1441b8130,uVar2,lVar1 + 0x1f0);
      }
      *(undefined8 *)(lVar1 + 0x1f0) = 0xffffffffffffffff;
      FUN_140550660(*(undefined8 *)(lVar1 + 0x1e8),&DAT_142e49650,lVar1,0);
      uVar5 = *(ulonglong *)(lVar1 + 0x1e8);
      if (((uVar5 != 0xffffffffffffffff) && (uVar2 = uVar5 & 0xffffffffffffffc0, uVar2 != 0)) &&
         ((((uint)uVar5 ^ *(uint *)(uVar2 + 8)) & 0x3f) == 0)) {
        FUN_141fd7050(&DAT_1441b8130,uVar2,lVar1 + 0x1e8);
      }
      *(undefined8 *)(lVar1 + 0x1e8) = 0xffffffffffffffff;
      FUN_140550660(*(undefined8 *)(lVar1 + 0x1f8),&DAT_142e49650,lVar1,0);
      uVar5 = *(ulonglong *)(lVar1 + 0x1f8);
      if (((uVar5 != 0xffffffffffffffff) && (uVar2 = uVar5 & 0xffffffffffffffc0, uVar2 != 0)) &&
         ((((uint)uVar5 ^ *(uint *)(uVar2 + 8)) & 0x3f) == 0)) {
        FUN_141fd7050(&DAT_1441b8130,uVar2,lVar1 + 0x1f8);
      }
      *(undefined8 *)(lVar1 + 0x1f8) = 0xffffffffffffffff;
      puVar6 = (ulonglong *)(lVar1 + 0x208);
      lVar7 = 0x1c;
      do {
        FUN_140550660(*puVar6,&DAT_142e49650,lVar1,0);
        uVar5 = *puVar6;
        if (((uVar5 != 0xffffffffffffffff) && (uVar2 = uVar5 & 0xffffffffffffffc0, uVar2 != 0)) &&
           ((((uint)uVar5 ^ *(uint *)(uVar2 + 8)) & 0x3f) == 0)) {
          FUN_141fd7050(&DAT_1441b8130,uVar2,puVar6);
        }
        *puVar6 = 0xffffffffffffffff;
        puVar6 = puVar6 + 1;
        lVar7 = lVar7 + -1;
      } while (lVar7 != 0);
      FUN_141fe3010(param_1);
    }
    return 0x1b;
  }
  return 0x1b;
}

