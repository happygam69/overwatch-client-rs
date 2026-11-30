
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140651cd0(longlong param_1,undefined4 *param_2)

{
  char cVar1;
  longlong *plVar2;
  uint uVar3;
  ulonglong uVar4;
  ulonglong uVar5;
  undefined8 ***pppuVar6;
  undefined8 **appuStack_68 [2];
  uint uStack_54;
  undefined1 auStack_48 [32];
  undefined1 auStack_28 [32];
  
  if (*(int *)(param_1 + 0x70) != 3) {
    return;
  }
  plVar2 = (longlong *)
           ((_DAT_1439aef78 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0);
  if ((plVar2 != (longlong *)0x0) && (cVar1 = (**(code **)(*plVar2 + 0x68))(), cVar1 == '\0')) {
    FUN_141bb9610(auStack_48,&DAT_142f80fd0,*param_2);
    FUN_141b1c280(appuStack_68,0xde0000000004451,auStack_48,1);
    pppuVar6 = appuStack_68;
    if (0x10 < uStack_54) {
      pppuVar6 = (undefined8 ***)appuStack_68[0];
    }
    FUN_140584710(_DAT_143b7f410,0x2400000000005c0,0xa40000000000335,pppuVar6);
    FUN_14064efa0(_DAT_143b7f410);
                    // WARNING: Subroutine does not return
    FUN_141bb8bd0(auStack_28,appuStack_68);
  }
  uVar5 = 0;
  if (DAT_143852a3b != '\0') {
    uVar4 = uVar5;
    if ((_DAT_143852a38 & 0xffffff) != 0) {
      do {
        uVar3 = (uint)uVar4 + 1;
        (&DAT_143852a3c)[uVar4] =
             (&DAT_143852a3c)[uVar4] ^ *(byte *)((ulonglong)((uint)uVar4 & 7) + 0x143852a30);
        uVar4 = (ulonglong)uVar3;
      } while (uVar3 < (_DAT_143852a38 & 0xffffff));
    }
    _DAT_143852a38 = _DAT_143852a38 & 0xffffff;
  }
  FUN_140584710(_DAT_143b7f410,0x2400000000005c0,0xa40000000000335,&DAT_143852a3c);
  FUN_14064efa0(_DAT_143b7f410);
  if (DAT_143852a4b != '\0') {
    if ((_DAT_143852a48 & 0xffffff) != 0) {
      do {
        (&DAT_143852a4c)[uVar5] =
             (&DAT_143852a4c)[uVar5] ^ *(byte *)((ulonglong)((uint)uVar5 & 7) + 0x143852a40);
        uVar3 = (uint)uVar5 + 1;
        uVar5 = (ulonglong)uVar3;
      } while (uVar3 < (_DAT_143852a48 & 0xffffff));
    }
    _DAT_143852a48 = _DAT_143852a48 & 0xffffff;
  }
                    // WARNING: Subroutine does not return
  FUN_141bb8d40(auStack_28,&DAT_143852a4c);
}

