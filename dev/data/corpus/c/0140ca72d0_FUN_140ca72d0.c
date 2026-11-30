
float * FUN_140ca72d0(longlong param_1,float *param_2)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  
  fVar1 = *(float *)(param_1 + 0x610);
  fVar4 = (float)func_0x00014202fb00(*(undefined8 *)(param_1 + 0x240),&DAT_14328cd40);
  fVar4 = fVar4 * fVar1;
  fVar1 = *(float *)(param_1 + 0xc4);
  fVar2 = *(float *)(param_1 + 200);
  fVar3 = *(float *)(param_1 + 0xcc);
  *param_2 = fVar4 * *(float *)(param_1 + 0xc0);
  param_2[1] = fVar4 * fVar1;
  param_2[2] = fVar4 * fVar2;
  param_2[3] = fVar4 * fVar3;
  return param_2;
}

