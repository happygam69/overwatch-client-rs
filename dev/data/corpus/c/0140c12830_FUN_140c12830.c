
void FUN_140c12830(longlong param_1,longlong *param_2)

{
  uint uVar1;
  longlong *plVar2;
  longlong lVar3;
  ulonglong uVar4;
  
  plVar2 = (longlong *)
           func_0x000140c28eb0(*(longlong *)(param_1 + 8) + 0x3c3b9d672a4416a4U ^ 0xf9798462dc0addd7
                              );
  if (plVar2 != (longlong *)0x0) {
    (**(code **)(*plVar2 + 0x18))(plVar2,0x3e);
  }
  FUN_1405a21c0(*(undefined8 *)(param_1 + 0x18),(longlong)*(int *)(param_1 + 0x20));
  lVar3 = 0;
  *(undefined4 *)(param_1 + 0x20) = 0;
  uVar1 = *(uint *)(param_2 + 1);
  uVar4 = (ulonglong)uVar1;
  FUN_140c128f0(param_1 + 0x18,uVar4);
  if (0 < (int)uVar1) {
    do {
      FUN_142c85770(*(longlong *)(param_1 + 0x18) + lVar3,*param_2 + lVar3);
      lVar3 = lVar3 + 0x178;
      uVar4 = uVar4 - 1;
    } while (uVar4 != 0);
  }
  return;
}

