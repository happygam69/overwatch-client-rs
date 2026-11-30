
undefined1 FUN_142cdf1c0(longlong param_1)

{
  longlong lVar1;
  char cVar2;
  
  if (*(char *)(param_1 + 0x88) != '\0') {
    lVar1 = *(longlong *)(param_1 + 0x140);
    while( true ) {
      if (lVar1 == 0) {
        return 1;
      }
      cVar2 = FUN_142cdf1c0(lVar1);
      if (cVar2 == '\0') break;
      lVar1 = *(longlong *)(lVar1 + 0x150);
    }
  }
  return 0;
}

