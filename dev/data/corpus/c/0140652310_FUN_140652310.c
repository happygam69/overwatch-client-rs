
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140652310(void)

{
  char cVar1;
  undefined8 ***pppuVar2;
  longlong *plVar3;
  uint uVar4;
  ulonglong uVar5;
  ulonglong uVar6;
  undefined8 ***pppuVar7;
  undefined8 **local_68 [2];
  uint uStack_54;
  undefined8 **local_48 [2];
  uint uStack_34;
  undefined1 local_28 [32];
  
  func_0x000141bb8e80(local_48);
  func_0x000141bb8e80(local_68);
  plVar3 = (longlong *)
           ((_DAT_1439aef78 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0);
  if ((plVar3 != (longlong *)0x0) && (cVar1 = (**(code **)(*plVar3 + 0x68))(), cVar1 == '\0')) {
                    // WARNING: Subroutine does not return
    FUN_141b1c820(local_28,0xde0000000004825,1);
  }
  uVar6 = 0;
  if (DAT_143852a7b != '\0') {
    uVar5 = uVar6;
    if ((_DAT_143852a78 & 0xffffff) != 0) {
      do {
        uVar4 = (uint)uVar5 + 1;
        (&DAT_143852a7c)[uVar5] =
             (&DAT_143852a7c)[uVar5] ^ *(byte *)((ulonglong)((uint)uVar5 & 7) + 0x143852a70);
        uVar5 = (ulonglong)uVar4;
      } while (uVar4 < (_DAT_143852a78 & 0xffffff));
    }
    _DAT_143852a78 = _DAT_143852a78 & 0xffffff;
  }
  FUN_141bba6a0(local_48,&DAT_143852a7c);
  if (DAT_143852a93 != '\0') {
    if ((_DAT_143852a90 & 0xffffff) != 0) {
      do {
        (&DAT_143852a94)[uVar6] =
             (&DAT_143852a94)[uVar6] ^ *(byte *)((ulonglong)((uint)uVar6 & 7) + 0x143852a88);
        uVar4 = (uint)uVar6 + 1;
        uVar6 = (ulonglong)uVar4;
      } while (uVar4 < (_DAT_143852a90 & 0xffffff));
    }
    _DAT_143852a90 = _DAT_143852a90 & 0xffffff;
  }
  FUN_141bba6a0(local_68,&DAT_143852a94);
  pppuVar2 = local_68;
  if (0x10 < uStack_54) {
    pppuVar2 = (undefined8 ***)local_68[0];
  }
  pppuVar7 = local_48;
  if (0x10 < uStack_34) {
    pppuVar7 = (undefined8 ***)local_48[0];
  }
  FUN_1405844e0(_DAT_143b7f410,0x24000000000068d,0xa40000000000361,pppuVar7,0xa40000000000363,
                pppuVar2);
  func_0x000141bb8ea0(local_68);
  func_0x000141bb8ea0(local_48);
  return;
}

