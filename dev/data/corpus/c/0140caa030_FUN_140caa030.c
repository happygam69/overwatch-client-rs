
float FUN_140caa030(longlong param_1,longlong param_2,char param_3,char param_4)

{
  longlong lVar1;
  longlong lVar2;
  longlong lVar3;
  float fVar4;
  float fVar5;
  
  fVar5 = *(float *)(param_1 + 0x10ec);
  if (1.0 <= fVar5) {
    fVar5 = 1.0;
  }
  fVar4 = *(float *)(param_2 + 0x1c);
  lVar1 = 0x5b4;
  if (param_3 == '\0') {
    lVar1 = 0x5a8;
  }
  lVar2 = 0x5ac;
  if ((param_4 != '\0') && (fVar4 <= 0.35)) {
    fVar4 = 0.35;
  }
  if (param_3 == '\0') {
    lVar2 = 0x5a0;
  }
  lVar3 = 0x5b0;
  if (param_3 == '\0') {
    lVar3 = 0x5a4;
  }
  return (*(float *)(lVar2 + param_1) * fVar4 - fVar5 * *(float *)(lVar1 + param_1)) -
         (fVar4 + fVar4) * *(float *)(lVar3 + param_1);
}

