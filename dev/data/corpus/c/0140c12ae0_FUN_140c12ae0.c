
void FUN_140c12ae0(longlong *param_1,longlong *param_2)

{
  longlong *plVar1;
  longlong *plVar2;
  
  if (param_1 != param_2) {
    plVar2 = param_1 + 6;
    do {
      if (-1 < plVar2[5]) {
        func_0x000141b328e0(plVar2[3]);
      }
      if (-1 < *plVar2) {
        func_0x000141b328e0(plVar2[-2]);
      }
      plVar1 = plVar2 + 8;
      plVar2 = plVar2 + 0xe;
    } while (plVar1 != param_2);
  }
  return;
}

