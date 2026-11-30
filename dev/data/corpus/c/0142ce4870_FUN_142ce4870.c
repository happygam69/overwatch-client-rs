
void FUN_142ce4870(longlong param_1,undefined8 *param_2)

{
  undefined8 uVar1;
  int iVar2;
  longlong lVar3;
  float fVar4;
  float fVar5;
  
  uVar1 = param_2[1];
  fVar5 = 0.0;
  *(undefined8 *)(param_1 + 0x260) = *param_2;
  *(undefined8 *)(param_1 + 0x268) = uVar1;
  uVar1 = param_2[3];
  *(undefined8 *)(param_1 + 0x270) = param_2[2];
  *(undefined8 *)(param_1 + 0x278) = uVar1;
  uVar1 = param_2[5];
  *(undefined8 *)(param_1 + 0x280) = param_2[4];
  *(undefined8 *)(param_1 + 0x288) = uVar1;
  uVar1 = param_2[7];
  *(undefined8 *)(param_1 + 0x290) = param_2[6];
  *(undefined8 *)(param_1 + 0x298) = uVar1;
  uVar1 = param_2[9];
  *(undefined8 *)(param_1 + 0x2a0) = param_2[8];
  *(undefined8 *)(param_1 + 0x2a8) = uVar1;
  uVar1 = param_2[0xb];
  *(undefined8 *)(param_1 + 0x2b0) = param_2[10];
  *(undefined8 *)(param_1 + 0x2b8) = uVar1;
  uVar1 = param_2[0xd];
  *(undefined8 *)(param_1 + 0x2c0) = param_2[0xc];
  *(undefined8 *)(param_1 + 0x2c8) = uVar1;
  uVar1 = param_2[0xf];
  *(undefined8 *)(param_1 + 0x2d0) = param_2[0xe];
  *(undefined8 *)(param_1 + 0x2d8) = uVar1;
  uVar1 = param_2[0x11];
  *(undefined8 *)(param_1 + 0x2e0) = param_2[0x10];
  *(undefined8 *)(param_1 + 0x2e8) = uVar1;
  uVar1 = param_2[0x13];
  *(undefined8 *)(param_1 + 0x2f0) = param_2[0x12];
  *(undefined8 *)(param_1 + 0x2f8) = uVar1;
  fVar4 = (float)(int)*(short *)(param_1 + 0xf8);
  if (0.0 < fVar4) {
    fVar5 = 1.0 / fVar4;
  }
  iVar2 = 0;
  if (0 < *(short *)(param_1 + 0xf8) + 1) {
    lVar3 = 0;
    do {
      fVar4 = (float)FUN_1426cea00((float)iVar2 * fVar5,*(undefined4 *)(param_1 + 0x2d0));
      iVar2 = iVar2 + 1;
      *(float *)(lVar3 + *(longlong *)(param_1 + 400)) = fVar4 * *(float *)(param_1 + 0x2cc);
      lVar3 = lVar3 + 4;
    } while (iVar2 < *(short *)(param_1 + 0xf8) + 1);
  }
  return;
}

