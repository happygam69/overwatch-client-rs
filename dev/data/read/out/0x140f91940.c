// FUN_140f91940 undefined FUN_140f91940(void)
// size 78
// callers: [{"name": "RegisterCollisionChunkComponent", "address": "1400fdcb0"}]
// callees: [{"name": "Alloc", "address": "141baff30"}]


undefined8 * FUN_140f91940(void)

{
  undefined8 *puVar1;
  
  puVar1 = Alloc(0x78,0);
  if (puVar1 != (undefined8 *)0x0) {
    *puVar1 = &PTR_tls_callback_0_14314acc8;
    puVar1[1] = &PTR_tls_callback_0_14314a2d8;
    puVar1[3] = 0;
    puVar1[8] = 0;
    puVar1[0xc] = 0;
    puVar1[0xe] = 0;
    puVar1[6] = &PTR_tls_callback_0_14314a2d8;
    return puVar1;
  }
  return (undefined8 *)0x0;
}

