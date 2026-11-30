
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1406505e0(undefined8 param_1,longlong param_2)

{
  char cVar1;
  longlong *plVar2;
  undefined1 local_48 [32];
  undefined1 local_28 [32];
  
  func_0x000141bb8e80(local_48);
  plVar2 = (longlong *)
           ((_DAT_1439aef78 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0);
  if (plVar2 != (longlong *)0x0) {
    cVar1 = (**(code **)(*plVar2 + 0x68))();
    if ((cVar1 == '\0') && (param_2 != 0)) {
                    // WARNING: Subroutine does not return
      FUN_141b1c820(local_28,param_2,1);
    }
  }
  FUN_14064fd50(local_48);
  func_0x000141bb8ea0(local_48);
  return;
}

