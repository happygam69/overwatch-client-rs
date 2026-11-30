
undefined8 * FUN_1417afc20(void)

{
  undefined8 *puVar1;
  
  puVar1 = Alloc(0xf0,0);
  if (puVar1 != (undefined8 *)0x0) {
    puVar1[3] = 0;
    puVar1[5] = 0;
    puVar1[7] = 0;
    puVar1[0xe] = 0;
    puVar1[0x10] = 0;
    *puVar1 = &PTR_tls_callback_0_143247b80;
    puVar1[0xb] = 0xffffffffffffffff;
    return puVar1;
  }
  return (undefined8 *)0x0;
}

