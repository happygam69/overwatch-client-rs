
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_141febe90(longlong param_1,int param_2)

{
  int iVar1;
  ulonglong uVar2;
  undefined8 uVar3;
  longlong *plVar4;
  uint uVar5;
  ulonglong uVar6;
  undefined *puVar7;
  
  iVar1 = *(int *)(param_1 + 0x10);
  if (iVar1 == 6) {
    uVar3 = func_0x000141fe2760(param_2);
    if (DAT_143a7f1f3 != '\0') {
      uVar6 = 0;
      if ((_DAT_143a7f1f0 & 0xffffff) != 0) {
        do {
          (&DAT_143a7f1f4)[uVar6] =
               (&DAT_143a7f1f4)[uVar6] ^ *(byte *)((ulonglong)((uint)uVar6 & 7) + 0x143a7f1e8);
          uVar5 = (uint)uVar6 + 1;
          uVar6 = (ulonglong)uVar5;
        } while (uVar5 < (_DAT_143a7f1f0 & 0xffffff));
      }
      _DAT_143a7f1f0 = _DAT_143a7f1f0 & 0xffffff;
    }
    puVar7 = &DAT_143a7f1f4;
  }
  else if (iVar1 == 8) {
    uVar3 = func_0x000141fe2760(param_2);
    if (DAT_143a7f1c3 != '\0') {
      uVar6 = 0;
      if ((_DAT_143a7f1c0 & 0xffffff) != 0) {
        do {
          (&DAT_143a7f1c4)[uVar6] =
               (&DAT_143a7f1c4)[uVar6] ^ *(byte *)((ulonglong)((uint)uVar6 & 7) + 0x143a7f1b8);
          uVar5 = (uint)uVar6 + 1;
          uVar6 = (ulonglong)uVar5;
        } while (uVar5 < (_DAT_143a7f1c0 & 0xffffff));
      }
      _DAT_143a7f1c0 = _DAT_143a7f1c0 & 0xffffff;
    }
    puVar7 = &DAT_143a7f1c4;
  }
  else {
    if (iVar1 != 0xb) {
      if (iVar1 == 0xd) {
        uVar3 = func_0x000141fe2760(param_2);
        if (DAT_143a7f223 != '\0') {
          uVar6 = 0;
          if ((_DAT_143a7f220 & 0xffffff) != 0) {
            do {
              (&DAT_143a7f224)[uVar6] =
                   (&DAT_143a7f224)[uVar6] ^ *(byte *)((ulonglong)((uint)uVar6 & 7) + 0x143a7f218);
              uVar5 = (uint)uVar6 + 1;
              uVar6 = (ulonglong)uVar5;
            } while (uVar5 < (_DAT_143a7f220 & 0xffffff));
          }
          _DAT_143a7f220 = _DAT_143a7f220 & 0xffffff;
        }
        FUN_141daa330(param_1,&DAT_143a7f224,uVar3);
      }
      goto FUN_141fe38c0;
    }
    if ((param_2 == 4) && (_DAT_144141378 != (longlong *)0x0)) {
      plVar4 = (longlong *)
               (**(code **)(*_DAT_144141378 + 0x78))
                         (_DAT_144141378,_DAT_144141380,_DAT_144141374,
                          "STEAMAPPS_INTERFACE_VERSION008");
      (**(code **)(*plVar4 + 0x80))(plVar4);
    }
    uVar3 = func_0x000141fe2760(param_2);
    if (DAT_143a7f193 != '\0') {
      uVar6 = 0;
      if ((_DAT_143a7f190 & 0xffffff) != 0) {
        do {
          (&DAT_143a7f194)[uVar6] =
               (&DAT_143a7f194)[uVar6] ^ *(byte *)((ulonglong)((uint)uVar6 & 7) + 0x143a7f188);
          uVar5 = (uint)uVar6 + 1;
          uVar6 = (ulonglong)uVar5;
        } while (uVar5 < (_DAT_143a7f190 & 0xffffff));
      }
      _DAT_143a7f190 = _DAT_143a7f190 & 0xffffff;
    }
    puVar7 = &DAT_143a7f194;
  }
  FUN_141febc20(param_1,4,puVar7,uVar3);
FUN_141fe38c0:
  uVar6 = _DAT_143a7e1b0;
  uVar2 = (ulonglong)*(uint *)(param_1 + 0x10);
  if (*(uint *)(param_1 + 0x10) != 0x16) {
    if ((_DAT_143a7e1b0 >> 0x16 & 1) != 0) {
      if ((*(short *)(param_1 + 0x26) == 8) && ((*(uint *)(param_1 + 0x18) & 2) == 0)) {
        FUN_141fd8870(&DAT_1441b7f90,param_1);
      }
      LOCK();
      *(undefined4 *)(param_1 + 0x10) = 0x16;
      UNLOCK();
      if (_DAT_1441b7f80 != 0) {
        iVar1 = (*(code *)0x3843c96)();
        return (ulonglong)(iVar1 != 0);
      }
      return 0;
    }
    LOCK();
    *(undefined4 *)(param_1 + 0x10) = 0x16;
    UNLOCK();
    uVar2 = uVar6;
  }
  return uVar2;
}

