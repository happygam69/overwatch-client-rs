
undefined8 FUN_142cdf080(longlong param_1,longlong param_2)

{
  undefined8 *puVar1;
  int iVar2;
  char cVar3;
  undefined8 uVar4;
  longlong lVar5;
  longlong lVar6;
  
  if (*(char *)(param_1 + 0x88) != '\0') {
    lVar5 = (longlong)*(int *)(param_1 + 0x24);
    if (0 < lVar5) {
      lVar6 = 0;
      do {
        iVar2 = *(int *)(param_2 + 0x108);
        if (*(int *)(param_2 + 0x10c) == iVar2) {
          *(int *)(param_2 + 0x108) = iVar2 * 2;
          uVar4 = func_0x000142cadee0(iVar2 << 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
          FUN_142efe2b0(uVar4,*(undefined8 *)(param_2 + 0x100),
                        (longlong)*(int *)(param_2 + 0x10c) << 3);
        }
        puVar1 = (undefined8 *)(*(longlong *)(param_1 + 0x18) + 0x34 + lVar6);
        lVar6 = lVar6 + 0x40;
        *(undefined8 *)(*(longlong *)(param_2 + 0x100) + (longlong)*(int *)(param_2 + 0x10c) * 8) =
             *puVar1;
        *(int *)(param_2 + 0x10c) = *(int *)(param_2 + 0x10c) + 1;
        lVar5 = lVar5 + -1;
      } while (lVar5 != 0);
    }
    lVar5 = *(longlong *)(param_1 + 0x140);
    while( true ) {
      if (lVar5 == 0) {
        return 1;
      }
      cVar3 = FUN_142cdf080(lVar5,param_2);
      if (cVar3 == '\0') break;
      lVar5 = *(longlong *)(lVar5 + 0x150);
    }
  }
  return 0;
}

