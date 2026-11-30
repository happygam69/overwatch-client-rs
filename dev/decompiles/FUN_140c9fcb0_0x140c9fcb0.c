
void FUN_140c9fcb0(uint *param_1,undefined8 param_2)

{
  uint *puVar1;
  uint uVar2;
  int iVar3;
  uint local_28;
  uint uStack_24;
  uint uStack_20;
  uint uStack_1c;
  
  local_28 = param_1[0x1c];
  uStack_24 = param_1[0x1d];
  uStack_20 = param_1[0x1e];
  uStack_1c = param_1[0x1f];
  func_0x000140cae540(&local_28);
  param_1[0x1c] = local_28;
  param_1[0x1d] = uStack_24;
  param_1[0x1e] = uStack_20;
  param_1[0x1f] = uStack_1c;
  func_0x000140cae540(param_1 + 0x20);
  func_0x000140cae050(param_1 + 0xf);
  func_0x000140cae050(param_1 + 7);
  FUN_140ca02d0(param_1,param_2);
  func_0x000140cae540(param_1 + 0x10c);
  puVar1 = param_1 + 0x24;
  if ((*param_1 & 0x10) == 0) {
    puVar1 = (uint *)0x0;
  }
  if (puVar1 != (uint *)0x0) {
    func_0x000140cae540();
  }
  puVar1 = param_1 + 0x48;
  if ((*param_1 & 0x80) == 0) {
    puVar1 = (uint *)0x0;
  }
  if (puVar1 != (uint *)0x0) {
    func_0x000140cae540();
  }
  puVar1 = param_1 + 0x2c;
  if ((*param_1 & 0x1000) == 0) {
    puVar1 = (uint *)0x0;
  }
  if (puVar1 != (uint *)0x0) {
    func_0x000140cae050(puVar1 + 1);
    func_0x000140cae050(puVar1 + 3);
  }
  puVar1 = param_1 + 0x30;
  uVar2 = *param_1 & 0x10000000;
  if (uVar2 == 0) {
    puVar1 = (uint *)0x0;
  }
  if (puVar1 != (uint *)0x0) {
    func_0x000140cae050(puVar1 + 1);
    puVar1 = param_1 + 0x32;
    if (uVar2 == 0) {
      puVar1 = (uint *)&DAT_00000008;
    }
    func_0x000140cae050(puVar1);
    puVar1 = param_1 + 0x34;
    if (uVar2 == 0) {
      puVar1 = (uint *)&DAT_00000010;
    }
    func_0x000140cae050(puVar1);
    puVar1 = param_1 + 0x38;
    if (uVar2 == 0) {
      puVar1 = (uint *)&DAT_00000020;
    }
    func_0x000140cae540(puVar1);
  }
  puVar1 = param_1 + 0x41;
  uVar2 = *param_1 & 0x400000;
  if (uVar2 == 0) {
    puVar1 = (uint *)0x0;
  }
  if (puVar1 != (uint *)0x0) {
    func_0x000140cae050();
    puVar1 = param_1 + 0x42;
    if (uVar2 == 0) {
      puVar1 = (uint *)&DAT_00000004;
    }
    func_0x000140cae050(puVar1);
    puVar1 = param_1 + 0x43;
    if (uVar2 == 0) {
      puVar1 = (uint *)&DAT_00000008;
    }
    func_0x000140cae050(puVar1);
    puVar1 = param_1 + 0x44;
    if (uVar2 == 0) {
      puVar1 = (uint *)0xc;
    }
    func_0x000140cae050(puVar1);
    puVar1 = param_1 + 0x45;
    if (uVar2 == 0) {
      puVar1 = (uint *)&DAT_00000010;
    }
    func_0x000140cae050(puVar1);
  }
  puVar1 = param_1 + 0x54;
  if ((*param_1 & 0x20) == 0) {
    puVar1 = (uint *)0x0;
  }
  if (puVar1 != (uint *)0x0) {
    func_0x000140cae540(puVar1 + 0x10);
    func_0x000140cae540(puVar1);
    func_0x000140cae0a0(puVar1 + 10);
    iVar3 = 0;
    if (0 < (int)puVar1[8]) {
      do {
        func_0x000140cae540((longlong)iVar3 * 0x10 + *(longlong *)(puVar1 + 6));
        iVar3 = iVar3 + 1;
      } while (iVar3 < (int)puVar1[8]);
    }
  }
  puVar1 = param_1 + 0x6c;
  if ((*param_1 & 0x40000) == 0) {
    puVar1 = (uint *)0x0;
  }
  if ((puVar1 != (uint *)0x0) && (iVar3 = 0, 0 < (int)puVar1[2])) {
    do {
      func_0x000140cae2f0((longlong)iVar3 * 0x20 + *(longlong *)puVar1);
      iVar3 = iVar3 + 1;
    } while (iVar3 < (int)puVar1[2]);
  }
  puVar1 = param_1 + 0x40;
  if ((*param_1 & 0x40) == 0) {
    puVar1 = (uint *)0x0;
  }
  if (puVar1 != (uint *)0x0) {
    func_0x000140cae050();
  }
  puVar1 = param_1 + 0xe0;
  uVar2 = *param_1 & 0x200;
  if (uVar2 == 0) {
    puVar1 = (uint *)0x0;
  }
  if (puVar1 != (uint *)0x0) {
    FUN_140cae170();
    puVar1 = param_1 + 0xe4;
    if (uVar2 == 0) {
      puVar1 = (uint *)&DAT_00000010;
    }
    func_0x000140cae540(puVar1);
    puVar1 = param_1 + 0xe8;
    if (uVar2 == 0) {
      puVar1 = (uint *)&DAT_00000020;
    }
    func_0x000140cae540(puVar1);
    puVar1 = param_1 + 0xec;
    if (uVar2 == 0) {
      puVar1 = (uint *)0x30;
    }
    func_0x000140cae540(puVar1);
  }
  puVar1 = param_1 + 0xf4;
  if ((*param_1 & 0x4000000) == 0) {
    puVar1 = (uint *)0x0;
  }
  if (puVar1 != (uint *)0x0) {
    func_0x000140cae050(puVar1 + 2);
    func_0x000140cae050(puVar1 + 1);
  }
  puVar1 = param_1 + 0xfa;
  if ((*param_1 & 0x20000000) == 0) {
    puVar1 = (uint *)0x0;
  }
  if (puVar1 != (uint *)0x0) {
    func_0x000140cae050(puVar1);
    func_0x000140cae050(puVar1 + 1);
  }
  return;
}

