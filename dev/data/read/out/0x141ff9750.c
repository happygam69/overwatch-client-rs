// FUN_141ff9750 undefined FUN_141ff9750(void)
// size 44
// callers: [{"name": "FUN_1404f6cb0", "address": "1404f6cb0"}]
// callees: [{"name": "Alloc", "address": "141baff30"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 * FUN_141ff9750(longlong param_1)

{
  undefined4 uVar1;
  undefined8 *puVar2;
  uint uVar3;
  ulonglong uVar4;
  
  puVar2 = Alloc(0x30,0);
  if (puVar2 != (undefined8 *)0x0) {
    if (DAT_143aa0153 != '\0') {
      uVar4 = 0;
      if ((_DAT_143aa0150 & 0xffffff) != 0) {
        do {
          *(byte *)(uVar4 + 0x143aa0154) =
               *(byte *)(uVar4 + 0x143aa0154) ^
               *(byte *)((ulonglong)((uint)uVar4 & 7) + 0x143aa0148);
          uVar3 = (uint)uVar4 + 1;
          uVar4 = (ulonglong)uVar3;
        } while (uVar3 < (_DAT_143aa0150 & 0xffffff));
      }
      _DAT_143aa0150 = _DAT_143aa0150 & 0xffffff;
    }
    uVar1 = *(undefined4 *)(param_1 + 0x10);
    *puVar2 = &PTR_FUN_143363238;
    *(undefined1 *)(puVar2 + 1) = 1;
    func_0x000141c4aea0(puVar2 + 2);
    if (DAT_143aa013b != '\0') {
      uVar4 = 0;
      if ((_DAT_143aa0138 & 0xffffff) != 0) {
        do {
          (&DAT_143aa013c)[uVar4] =
               (&DAT_143aa013c)[uVar4] ^ *(byte *)((ulonglong)((uint)uVar4 & 7) + 0x143aa0130);
          uVar3 = (uint)uVar4 + 1;
          uVar4 = (ulonglong)uVar3;
        } while (uVar3 < (_DAT_143aa0138 & 0xffffff));
      }
      _DAT_143aa0138 = _DAT_143aa0138 & 0xffffff;
    }
    RegisterTypeWithSize(puVar2 + 2,&DAT_143aa013c,0x14,0x300,0,uVar1);
    return puVar2;
  }
  return (undefined8 *)0x0;
}

