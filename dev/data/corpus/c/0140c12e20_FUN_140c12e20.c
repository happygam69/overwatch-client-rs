
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined4 FUN_140c12e20(void)

{
  int iVar1;
  longlong *plVar2;
  undefined8 uVar3;
  ulonglong uVar4;
  undefined **ppuVar5;
  
  plVar2 = (longlong *)func_0x0001422ec0e0(&PTR_FUN_14384d9a0);
  if ((longlong *)*plVar2 == (longlong *)0x0) {
    switch(_DAT_14414e26c) {
    default:
      return 1;
    case 2:
      return 2;
    case 3:
      return 4;
    case 4:
      return 3;
    case 5:
      return 6;
    case 6:
      return 5;
    }
  }
  uVar3 = (**(code **)(*(longlong *)*plVar2 + 0x20))();
  uVar4 = 0;
  ppuVar5 = &PTR_DAT_1430a4100;
  do {
    iVar1 = func_0x000141bb7bb0(*ppuVar5,uVar3);
    if (iVar1 == 0) {
      return *(undefined4 *)(&UNK_1430a4108 + uVar4 * 0x10);
    }
    uVar4 = uVar4 + 1;
    ppuVar5 = ppuVar5 + 2;
  } while (uVar4 < 0x46);
  return 0;
}

