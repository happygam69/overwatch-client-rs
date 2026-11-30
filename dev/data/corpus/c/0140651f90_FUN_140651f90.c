
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140651f90(undefined8 param_1,longlong param_2)

{
  char cVar1;
  longlong *plVar2;
  uint uVar3;
  ulonglong uVar4;
  ulonglong uVar5;
  undefined1 auStackX_18 [8];
  undefined1 local_48 [32];
  undefined1 local_28 [32];
  
  plVar2 = (longlong *)
           ((_DAT_1439aef78 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0);
  if (plVar2 != (longlong *)0x0) {
    cVar1 = (**(code **)(*plVar2 + 0x68))();
    if ((cVar1 == '\0') && (param_2 != 0)) {
                    // WARNING: Subroutine does not return
      FUN_141b1c820(local_48,param_2,1);
    }
  }
  uVar5 = 0;
  if (DAT_143852a5b != '\0') {
    uVar4 = uVar5;
    if ((_DAT_143852a58 & 0xffffff) != 0) {
      do {
        uVar3 = (uint)uVar4 + 1;
        (&DAT_143852a5c)[uVar4] =
             (&DAT_143852a5c)[uVar4] ^ *(byte *)((ulonglong)((uint)uVar4 & 7) + 0x143852a50);
        uVar4 = (ulonglong)uVar3;
      } while (uVar3 < (_DAT_143852a58 & 0xffffff));
    }
    _DAT_143852a58 = _DAT_143852a58 & 0xffffff;
  }
  FUN_140584710(_DAT_143b7f410,0x2400000000005c0,0xa40000000000335,&DAT_143852a5c);
  func_0x0001407b11b0(auStackX_18);
  if (DAT_143852a6b != '\0') {
    if ((_DAT_143852a68 & 0xffffff) != 0) {
      do {
        (&DAT_143852a6c)[uVar5] =
             (&DAT_143852a6c)[uVar5] ^ *(byte *)((ulonglong)((uint)uVar5 & 7) + 0x143852a60);
        uVar3 = (uint)uVar5 + 1;
        uVar5 = (ulonglong)uVar3;
      } while (uVar3 < (_DAT_143852a68 & 0xffffff));
    }
    _DAT_143852a68 = _DAT_143852a68 & 0xffffff;
  }
                    // WARNING: Subroutine does not return
  FUN_141bb8d40(local_28,&DAT_143852a6c);
}

