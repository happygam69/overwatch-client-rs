
void FUN_142ced510(float *param_1,longlong *param_2)

{
  longlong lVar1;
  longlong lVar2;
  
  lVar1 = param_2[2];
  lVar2 = param_2[1];
  *param_1 = ((float)(*param_2 % lVar1) * (1.0 / (float)lVar1) + (float)(*param_2 / lVar1)) * 0.0025
  ;
  param_1[1] = ((float)(lVar2 % lVar1) * (1.0 / (float)lVar1) + (float)(lVar2 / lVar1)) * 0.0025;
  param_1[2] = 0.0;
  param_1[3] = 0.0;
  return;
}

