
void FUN_140cab470(undefined8 param_1,float *param_2)

{
  ushort uVar1;
  undefined8 uVar2;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dd;
  float fVar3;
  
  FUN_1406232f0(param_1,0x10);
  uVar1 = FUN_1406232f0(param_1,0x10);
  uVar2 = func_0x0001426c4133((float)(int)(uVar1 - 0x8000) * 4.79369e-05);
  fVar3 = (float)((ulonglong)uVar2 >> 0x20);
  param_2[2] = extraout_XMM0_Dd * fVar3;
  param_2[1] = (float)uVar2;
  *param_2 = extraout_XMM0_Dc * fVar3;
  return;
}

