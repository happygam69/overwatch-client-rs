// FUN_141461580 undefined FUN_141461580(void)
// size 41
// callers: [{"name": "FUN_14031dce0", "address": "14031dce0"}]
// callees: [{"name": "Alloc", "address": "141baff30"}]


void FUN_141461580(void)

{
  undefined8 *puVar1;
  
  puVar1 = Alloc(0x10,0);
  if (puVar1 != (undefined8 *)0x0) {
    *puVar1 = &PTR_tls_callback_0_1431f7590;
    return;
  }
  return;
}

