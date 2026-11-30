
void FUN_140c13740(longlong param_1,undefined4 param_2)

{
  undefined1 uVar1;
  int iVar2;
  undefined8 uVar3;
  float fVar4;
  float fVar5;
  undefined1 auVar6 [16];
  
  fVar4 = ((float)(int)*(char *)(param_1 + 9) * (float)(int)*(char *)(param_1 + 9) +
          (float)(int)*(char *)(param_1 + 8) * (float)(int)*(char *)(param_1 + 8)) * 6.200012e-05;
  if (1.17549435e-36 < fVar4) {
    auVar6 = rsqrtss(ZEXT416((uint)fVar4),ZEXT416((uint)fVar4));
    fVar5 = auVar6._0_4_;
    fVar4 = fVar4 * (3.0 - fVar4 * fVar5 * fVar5) * fVar5 * 0.5;
  }
  else {
    fVar4 = 0.0;
  }
  fVar5 = 1.0;
  if (fVar4 <= 1.0) {
    fVar5 = fVar4;
  }
  uVar3 = func_0x0001426c40f0(param_2);
  fVar4 = (float)uVar3 * fVar5 * 127.0;
  if (0.0 <= fVar4) {
    fVar4 = fVar4 + 0.5;
  }
  else {
    fVar4 = fVar4 - 0.5;
  }
  iVar2 = (int)fVar4;
  if (iVar2 < -0x7f) {
    uVar1 = 0x81;
  }
  else {
    uVar1 = (undefined1)iVar2;
    if (0x7f < iVar2) {
      uVar1 = 0x7f;
    }
  }
  fVar4 = (float)((ulonglong)uVar3 >> 0x20) * fVar5 * 127.0;
  *(undefined1 *)(param_1 + 8) = uVar1;
  if (0.0 <= fVar4) {
    fVar4 = fVar4 + 0.5;
  }
  else {
    fVar4 = fVar4 - 0.5;
  }
  iVar2 = (int)fVar4;
  if (iVar2 < -0x7f) {
    *(undefined1 *)(param_1 + 9) = 0x81;
    return;
  }
  uVar1 = (undefined1)iVar2;
  if (0x7f < iVar2) {
    uVar1 = 0x7f;
  }
  *(undefined1 *)(param_1 + 9) = uVar1;
  return;
}

