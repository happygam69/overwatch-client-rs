// LoadMapAssetChunks undefined LoadMapAssetChunks(void)
// size 48
// callers: [{"name": "RegisterMapAssetJobs", "address": "141ff33f0"}]
// callees: []


// Map-asset job: requests +0x1B8, the +0x1B0/+0x1B4 GUID list, +0x1C0, +0x1C8, then chunk-table
// slots 0x1F, 0x20, 0x23 and 1..=0x1C

undefined8 LoadMapAssetChunks(longlong param_1)

{
  undefined4 uVar1;
  uint uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  ulonglong uVar5;
  ulonglong uVar6;
  uint uVar7;
  longlong *plVar8;
  longlong lStackX_8;
  
  uVar6 = 0;
  uVar5 = uVar6;
  if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
    uVar5 = *(ulonglong *)(param_1 + 0x60);
  }
  if (*(char *)(uVar5 + 0x410) == '\0') {
    func_0x000142e493a0(uVar5);
    uVar3 = *(undefined8 *)(param_1 + 0x70);
    func_0x000141fd3950(uVar5 + 0x1d0,*(undefined8 *)(uVar5 + 0x1b8),
                        *(uint *)(param_1 + 0x18) >> 3 & 0xffffff01);
    if (*(longlong *)(uVar5 + 0x1d0) != -1) {
      lStackX_8 = *(longlong *)(uVar5 + 0x1d0);
      FUN_140565eb0(param_1 + 0x38,&lStackX_8);
    }
    FUN_140550660(*(undefined8 *)(uVar5 + 0x1d0),&DAT_142e49650,uVar5,0);
    uVar2 = *(uint *)(uVar5 + 0x1b4);
    if (*(int *)(uVar5 + 0x1b0) != 0) {
      do {
        plVar8 = (longlong *)(*(longlong *)(uVar5 + 0x2e8) + uVar6 * 8);
        func_0x000141fd3950(plVar8,*(undefined8 *)(uVar6 * 8 + uVar2 + uVar5),
                            *(uint *)(param_1 + 0x18) >> 3 & 0xffffff01);
        if (*plVar8 != -1) {
          lStackX_8 = *plVar8;
          FUN_140565eb0(param_1 + 0x38,&lStackX_8);
        }
        FUN_140550660(*plVar8,&DAT_142e49650,uVar5,0);
        uVar7 = (int)uVar6 + 1;
        uVar6 = (ulonglong)uVar7;
      } while (uVar7 < *(uint *)(uVar5 + 0x1b0));
    }
    func_0x000141fd3950(uVar5 + 0x1d8,*(undefined8 *)(uVar5 + 0x1c0),
                        *(uint *)(param_1 + 0x18) >> 3 & 0xffffff01);
    if (*(longlong *)(uVar5 + 0x1d8) != -1) {
      lStackX_8 = *(longlong *)(uVar5 + 0x1d8);
      FUN_140565eb0(param_1 + 0x38,&lStackX_8);
      FUN_140550660(*(undefined8 *)(uVar5 + 0x1d8),&DAT_142e49650,uVar5,0);
    }
    func_0x000141fd3950(uVar5 + 0x1e0,*(undefined8 *)(uVar5 + 0x1c8),
                        *(uint *)(param_1 + 0x18) >> 3 & 0xffffff01);
    if (*(longlong *)(uVar5 + 0x1e0) != -1) {
      lStackX_8 = *(longlong *)(uVar5 + 0x1e0);
      FUN_140565eb0(param_1 + 0x38,&lStackX_8);
      FUN_140550660(*(undefined8 *)(uVar5 + 0x1e0),&DAT_142e49650,uVar5,0);
    }
    uVar4 = MapChunkGuid(uVar3,0x1f);
    func_0x000141fd3950(uVar5 + 0x1f0,uVar4,*(uint *)(param_1 + 0x18) >> 3 & 0xffffff01);
    if (*(longlong *)(uVar5 + 0x1f0) != -1) {
      lStackX_8 = *(longlong *)(uVar5 + 0x1f0);
      FUN_140565eb0(param_1 + 0x38,&lStackX_8);
    }
    FUN_140550660(*(undefined8 *)(uVar5 + 0x1f0),&DAT_142e49650,uVar5,0);
    uVar4 = MapChunkGuid(uVar3,0x20);
    func_0x000141fd3950(uVar5 + 0x1e8,uVar4,*(uint *)(param_1 + 0x18) >> 3 & 0xffffff01);
    if (*(longlong *)(uVar5 + 0x1e8) != -1) {
      lStackX_8 = *(longlong *)(uVar5 + 0x1e8);
      FUN_140565eb0(param_1 + 0x38,&lStackX_8);
    }
    FUN_140550660(*(undefined8 *)(uVar5 + 0x1e8),&DAT_142e49650,uVar5,0);
    uVar4 = MapChunkGuid(uVar3,0x23);
    func_0x000141fd3950(uVar5 + 0x1f8,uVar4,*(uint *)(param_1 + 0x18) >> 3 & 0xffffff01);
    if (*(longlong *)(uVar5 + 0x1f8) != -1) {
      lStackX_8 = *(longlong *)(uVar5 + 0x1f8);
      FUN_140565eb0(param_1 + 0x38,&lStackX_8);
    }
    FUN_140550660(*(undefined8 *)(uVar5 + 0x1f8),&DAT_142e49650,uVar5,0);
    uVar6 = 1;
    plVar8 = (longlong *)(uVar5 + 0x208);
    do {
      uVar4 = MapChunkGuid(uVar3,uVar6 & 0xffffffff);
      func_0x000141fd3950(plVar8,uVar4,*(uint *)(param_1 + 0x18) >> 3 & 0xffffff01);
      if (*plVar8 != -1) {
        lStackX_8 = *plVar8;
        FUN_140565eb0(param_1 + 0x38,&lStackX_8);
      }
      FUN_140550660(*plVar8,&DAT_142e49650,uVar5,0);
      uVar6 = uVar6 + 1;
      plVar8 = plVar8 + 1;
    } while (uVar6 < 0x1d);
    uVar1 = *(undefined4 *)(param_1 + 0x1c);
  }
  else {
    uVar1 = *(undefined4 *)(param_1 + 0x1c);
  }
  FUN_141fe37a0(param_1,uVar5,uVar1,1);
  return 0x11;
}

