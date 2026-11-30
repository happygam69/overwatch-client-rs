// RegisterMapAssetJobs undefined RegisterMapAssetJobs(void)
// size 502
// callers: []
// callees: [{"name": "FUN_141fd89f0", "address": "141fd89f0"}, {"name": "MapAssetDependencies", "address": "142e48da0"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Registers the type-0x002 map-asset job template and the type-0x0BC chunk-asset job template

void RegisterMapAssetJobs(void)

{
  int iVar1;
  uint uVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  
  _DAT_1441b9ff0 = MapAssetDependencies();
  uVar4 = 0;
  _DAT_1441b9ff8 = 2;
  if (DAT_143a9fe2b != '\0') {
    uVar3 = uVar4;
    if ((_DAT_143a9fe28 & 0xffffff) != 0) {
      do {
        uVar2 = (uint)uVar3 + 1;
        (&DAT_143a9fe2c)[uVar3] =
             (&DAT_143a9fe2c)[uVar3] ^ *(byte *)((ulonglong)((uint)uVar3 & 7) + 0x143a9fe20);
        uVar3 = (ulonglong)uVar2;
      } while (uVar2 < (_DAT_143a9fe28 & 0xffffff));
    }
    _DAT_143a9fe28 = _DAT_143a9fe28 & 0xffffff;
  }
  _DAT_1441b9eb8 = 1;
  _DAT_1441b9ea0 = &DAT_143a9fe2c;
  _DAT_1441b9ea8 = 0xf;
  _DAT_1441b9eb0 = &DAT_1441b9ff0;
  _DAT_1441b9ec8 = &SUB_141b1ab00;
  _DAT_1441b9ee8 = LoadMapAssetChunks;
  _DAT_1441b9f00 = FUN_141ff5bd0;
  _DAT_1441b9f18 = ReleaseMapAssetChunks;
  _DAT_1441b9ed8 = &SUB_141b1ab00;
  _DAT_1441b9ebc = _DAT_1441b9ebc & 0xfffffc0a | 8;
  iVar1 = FUN_141fd89f0(&DAT_1441b9ea0);
  if (iVar1 == 0) {
    _DAT_1441ba000 = MapAssetDependencies();
    _DAT_1441ba008 = 0xbc;
    if (DAT_143a9fe43 != '\0') {
      if ((_DAT_143a9fe40 & 0xffffff) != 0) {
        do {
          (&DAT_143a9fe44)[uVar4] =
               (&DAT_143a9fe44)[uVar4] ^ *(byte *)((ulonglong)((uint)uVar4 & 7) + 0x143a9fe38);
          uVar2 = (uint)uVar4 + 1;
          uVar4 = (ulonglong)uVar2;
        } while (uVar2 < (_DAT_143a9fe40 & 0xffffff));
      }
      _DAT_143a9fe40 = _DAT_143a9fe40 & 0xffffff;
    }
    _DAT_1441b9f58 = 1;
    _DAT_1441b9f40 = &DAT_143a9fe44;
    _DAT_1441b9f48 = 0x1f;
    _DAT_1441b9f50 = &DAT_1441ba000;
    _DAT_1441b9f88 = FinishMapChunkAsset;
    _DAT_1441b9fb8 = FUN_141ff53e0;
    _DAT_1441b9f68 = &SUB_141b1ab00;
    _DAT_1441b9f5c = _DAT_1441b9f5c & 0xfffffc0a | 8;
    _DAT_1441b9f78 = &SUB_141b1ab00;
    FUN_141fd89f0(&DAT_1441b9f40);
  }
  return;
}

