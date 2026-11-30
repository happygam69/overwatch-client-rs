// FUN_141ff5bd0 undefined FUN_141ff5bd0(void)
// size 161
// callers: [{"name": "RegisterMapAssetJobs", "address": "141ff33f0"}]
// callees: [{"name": "FUN_141daa330", "address": "141daa330"}, {"name": "FUN_142e48c50", "address": "142e48c50"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_141ff5bd0(undefined8 param_1,longlong param_2)

{
  char cVar1;
  ulonglong uVar2;
  uint uVar3;
  ulonglong uVar4;
  
  uVar4 = 0;
  uVar2 = uVar4;
  if ((*(ushort *)(param_2 + 0x20) & 0x800) != 0) {
    uVar2 = *(ulonglong *)(param_2 + 0x60);
  }
  if ((*(char *)(uVar2 + 0x410) == '\0') && (cVar1 = FUN_142e48c50(), cVar1 == '\0')) {
    if (DAT_143a9ff0b != '\0') {
      if ((_DAT_143a9ff08 & 0xffffff) != 0) {
        do {
          uVar3 = (uint)uVar4 + 1;
          (&DAT_143a9ff0c)[uVar4] = (&DAT_143a9ff0c)[uVar4] ^ (&DAT_143a9ff00)[(uint)uVar4 & 7];
          uVar4 = (ulonglong)uVar3;
        } while (uVar3 < (_DAT_143a9ff08 & 0xffffff));
      }
      _DAT_143a9ff08 = _DAT_143a9ff08 & 0xffffff;
    }
    FUN_141daa330(param_2,&DAT_143a9ff0c);
    return 0;
  }
  return 1;
}

