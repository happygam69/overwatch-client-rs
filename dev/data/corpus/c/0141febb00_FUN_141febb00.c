
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_141febb00(undefined8 param_1,int param_2,int param_3,longlong param_4)

{
  uint uVar1;
  undefined4 uVar2;
  longlong lVar3;
  undefined8 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined8 *puVar8;
  char cVar9;
  uint uVar10;
  ulonglong uVar11;
  bool bVar12;
  
  LOCK();
  _DAT_1441b97dc = _DAT_1441b97dc + -1;
  UNLOCK();
  LOCK();
  _DAT_1441b97e0 = _DAT_1441b97e0 - (ulonglong)*(uint *)(*(longlong *)(param_4 + 0x10) + 0x6c);
  UNLOCK();
  if ((param_2 == 0) && (param_3 == *(int *)(*(longlong *)(param_4 + 0x10) + 0x6c))) {
    LOCK();
    _DAT_1441b97e8 = _DAT_1441b97e8 + 1;
    UNLOCK();
    LOCK();
    _DAT_1441b97f0 = _DAT_1441b97f0 + (ulonglong)*(uint *)(*(longlong *)(param_4 + 0x10) + 0x6c);
    UNLOCK();
  }
  else {
    func_0x000141fdf040(*(undefined8 *)(param_4 + 0x18),*(undefined8 *)(param_4 + 0x10));
    *(undefined8 *)(param_4 + 0x18) = 0;
    *(undefined4 *)(param_4 + 0x20) = 0;
  }
  lVar3 = *(longlong *)(param_4 + 0x10);
  if (param_2 == 0) {
    uVar1 = *(uint *)(param_4 + 0x20);
    uVar4 = *(undefined8 *)(param_4 + 0x18);
    if (uVar1 == *(uint *)(lVar3 + 0x6c)) {
      if (((*(int *)(lVar3 + 0x10) == 6) && (DAT_14414d26b == '\0')) &&
         (cVar9 = FUN_141fe1a10(lVar3 + 0x78), cVar9 == '\0')) {
        uVar2 = *(undefined4 *)(lVar3 + 0x78);
        uVar5 = *(undefined4 *)(lVar3 + 0x7c);
        uVar6 = *(undefined4 *)(lVar3 + 0x80);
        uVar7 = *(undefined4 *)(lVar3 + 0x84);
        LOCK();
        bVar12 = _DAT_1441b979c == 0;
        if (bVar12) {
          _DAT_1441b979c = 0x400;
        }
        UNLOCK();
        if (!bVar12) {
          FUN_141c5c3d0(&DAT_1441b979c,0x400);
        }
        puVar8 = _DAT_1441b97a0;
        if (_DAT_1441b97a0 == (undefined8 *)0x0) {
          LOCK();
          UNLOCK();
        }
        else {
          _DAT_1441b97a0 = (undefined8 *)_DAT_1441b97a0[1];
          if (_DAT_1441b97a0 == (undefined8 *)0x0) {
            _DAT_1441b97a8 = 0;
          }
          else {
            *_DAT_1441b97a0 = 0;
          }
          _DAT_1441b97b0 = _DAT_1441b97b0 + -1;
          LOCK();
          _DAT_1441b979c = 0;
          UNLOCK();
          if (puVar8 != (undefined8 *)0x0) {
            puVar8[6] = FUN_141fec320;
            *(undefined4 *)(puVar8 + 2) = uVar2;
            *(undefined4 *)((longlong)puVar8 + 0x14) = uVar5;
            *(undefined4 *)(puVar8 + 3) = uVar6;
            *(undefined4 *)((longlong)puVar8 + 0x1c) = uVar7;
            *(uint *)(puVar8 + 4) = uVar1;
            puVar8[5] = uVar4;
            puVar8[7] = lVar3;
            LOCK();
            _DAT_1441b9850 = _DAT_1441b9850 + (ulonglong)uVar1;
            UNLOCK();
            LOCK();
            _DAT_1441b984c = _DAT_1441b984c + 1;
            UNLOCK();
            LOCK();
            bVar12 = _DAT_1441b9848 == 0;
            if (bVar12) {
              _DAT_1441b9848 = 0x400;
            }
            UNLOCK();
            if (!bVar12) {
              FUN_141c5c3d0(&DAT_1441b9848,0x400);
            }
            if (_DAT_1441b9838 == (undefined8 *)0x0) {
              _DAT_1441b9830 = puVar8;
            }
            else {
              _DAT_1441b9838[1] = puVar8;
            }
            *puVar8 = _DAT_1441b9838;
            puVar8[1] = 0;
            _DAT_1441b9840 = _DAT_1441b9840 + 1;
            _DAT_1441b9838 = puVar8;
            LOCK();
            _DAT_1441b9848 = 0;
            UNLOCK();
            FUN_141c5c4a0(&DAT_1441b97b8);
            goto LAB_141fec2f1;
          }
        }
        _DAT_1441b979c = 0;
                    // WARNING: Subroutine does not return
        FUN_141baff30(0x40,0);
      }
      func_0x000141fe3850(lVar3,uVar4,uVar1,1);
      FUN_141fe38c0(lVar3,0xe,1);
      goto LAB_141fec2f1;
    }
    func_0x000141fdf040(uVar4,lVar3);
    uVar2 = *(undefined4 *)(lVar3 + 0x6c);
    if (DAT_143a7f253 != '\0') {
      uVar11 = 0;
      if ((_DAT_143a7f250 & 0xffffff) != 0) {
        do {
          uVar10 = (uint)uVar11 + 1;
          (&DAT_143a7f254)[uVar11] = (&DAT_143a7f254)[uVar11] ^ (&DAT_143a7f248)[(uint)uVar11 & 7];
          uVar11 = (ulonglong)uVar10;
        } while (uVar10 < (_DAT_143a7f250 & 0xffffff));
      }
      _DAT_143a7f250 = _DAT_143a7f250 & 0xffffff;
    }
    FUN_141daa330(lVar3,&DAT_143a7f254,uVar2,uVar1);
    param_2 = 4;
  }
  FUN_141febe90(lVar3,param_2);
LAB_141fec2f1:
  FUN_141febe00(param_4);
  return;
}

