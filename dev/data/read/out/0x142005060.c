// FUN_142005060 undefined FUN_142005060(void)
// size 184
// callers: []
// callees: [{"name": "FUN_1420339e0", "address": "1420339e0"}, {"name": "FUN_142033bb0", "address": "142033bb0"}, {"name": "FUN_142033d90", "address": "142033d90"}]


undefined8 FUN_142005060(longlong param_1)

{
  uint uVar1;
  longlong lVar2;
  ulonglong uVar3;
  
  lVar2 = *(longlong *)(param_1 + 0x250);
  if (lVar2 == 0) {
    return 1;
  }
  if ((*(byte *)(param_1 + 0x248) & 0x80) == 0) {
    uVar3 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
    uVar3 = (uVar3 >> 0x22 | uVar3 * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar3 = uVar3 >> 0x2b | uVar3 << 0x15;
    uVar1 = *(uint *)(uVar3 + 0x13c);
    if ((uVar1 & 0x20) != 0) {
      FUN_142033d90(lVar2,uVar3,1,0);
      return 0;
    }
    if ((uVar1 & 0x10) != 0) {
      FUN_1420339e0(lVar2,uVar3,0,*(undefined4 *)(uVar3 + 0x144));
      return 0;
    }
    if ((uVar1 & 8) != 0) {
      FUN_142033bb0(lVar2,uVar3,0,*(undefined4 *)(uVar3 + 0x144));
      return 0;
    }
    FUN_142033d90(lVar2,uVar3,1);
  }
  return 0;
}

