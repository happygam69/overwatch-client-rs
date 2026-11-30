
void FUN_140ca7c30(longlong param_1)

{
  float fVar1;
  float fVar2;
  
  CopyMoverComponentFields();
  *(undefined2 *)(param_1 + 0x130) = 0x101;
  *(undefined4 *)(param_1 + 0x134) = 0x3f800000;
  *(undefined4 *)(param_1 + 0x138) = 0x3f800000;
  fVar1 = *(float *)(param_1 + 0x7c) * 2.1 + *(float *)(param_1 + 0x80);
  *(undefined4 *)(param_1 + 0x13c) = 0x3f800000;
  *(undefined4 *)(param_1 + 0x140) = 0x3f800000;
  *(undefined4 *)(param_1 + 0x148) = 0xc61c4000;
  *(undefined4 *)(param_1 + 0x14c) = 0x461c4000;
  *(undefined4 *)(param_1 + 0x154) = 0xc61c4000;
  fVar2 = *(float *)(param_1 + 0x78);
  if (*(float *)(param_1 + 0x78) <= fVar1) {
    fVar2 = fVar1;
  }
  *(undefined4 *)(param_1 + 0x158) = 0x461c4000;
  *(float *)(param_1 + 0x78) = fVar2;
  fVar1 = *(float *)(param_1 + 0x88) * 2.1 + *(float *)(param_1 + 0x8c);
  fVar2 = *(float *)(param_1 + 0x84);
  if (*(float *)(param_1 + 0x84) <= fVar1) {
    fVar2 = fVar1;
  }
  *(float *)(param_1 + 0x84) = fVar2;
  return;
}

