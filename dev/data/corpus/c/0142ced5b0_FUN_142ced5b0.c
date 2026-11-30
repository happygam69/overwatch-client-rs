
void FUN_142ced5b0(int *param_1,float *param_2)

{
  float fVar1;
  float fVar2;
  
  fVar2 = param_2[1];
  fVar1 = (float)roundf(*param_2 * 400.0);
  *param_1 = (int)fVar1;
  fVar2 = (float)roundf(fVar2 * 400.0);
  param_1[1] = (int)fVar2;
  return;
}

