
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_14068e530(void)

{
  longlong lVar1;
  undefined *puVar2;
  uint uVar3;
  ulonglong uVar4;
  undefined4 unaff_EBX;
  undefined4 unaff_EBP;
  undefined4 unaff_ESI;
  longlong unaff_RDI;
  longlong lVar5;
  longlong in_R9;
  longlong in_R10;
  ulonglong in_R11;
  undefined1 uVar6;
  
  lVar5 = 0;
  uVar4 = 1;
  FUN_14053bd90(0x77c21ce55b1fb04c);
  puVar2 = (undefined *)0x43b89f54;
  func_0x0001426c5bcc();
  uVar6 = _DAT_143b89f54 == -1;
  if ((bool)uVar6) {
    _DAT_143856720 = &LAB_14068c880;
    puVar2 = &DAT_143b89f54;
    _DAT_143856730 = 0x14068d340;
    _DAT_143856740 = 0x14068ce00;
    _DAT_14385673c = (undefined4)unaff_RDI;
    _DAT_143856728 = unaff_EBP;
    _DAT_14385672c = unaff_EBX;
    _DAT_143856738 = unaff_EBP;
    _DAT_143856748 = unaff_EBP;
    _DAT_14385674c = unaff_ESI;
    func_0x0001426c5b60();
  }
  do {
    if ((bool)uVar6) {
      *(longlong *)(puVar2 + lVar5) = unaff_RDI + 0x18;
    }
    lVar1 = *(longlong *)(unaff_RDI + 0x20);
    uVar3 = (int)uVar4 + 1;
    uVar4 = (ulonglong)uVar3;
    lVar5 = lVar5 + 0x10;
    if (*(int *)(*(longlong *)(lVar1 + in_R9) + 0x20) <= (int)uVar3) {
      do {
        uVar3 = (int)in_R11 + 1;
        in_R11 = (ulonglong)uVar3;
        in_R9 = in_R9 + 8;
        if (*(int *)(unaff_RDI + 0x28) <= (int)uVar3) {
          return;
        }
        lVar1 = *(longlong *)(unaff_RDI + 0x20);
        uVar4 = 0;
      } while (*(int *)(*(longlong *)(lVar1 + in_R9) + 0x20) < 1);
      lVar5 = 0;
    }
    puVar2 = *(undefined **)(*(longlong *)(in_R9 + lVar1) + 0x18);
    uVar6 = *(longlong *)(puVar2 + lVar5) == in_R10;
  } while( true );
}

