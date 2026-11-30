
void FUN_140cab520(float *param_1,undefined4 *param_2,float *param_3,ushort param_4,ushort param_5)

{
  undefined8 uVar1;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dd;
  float fVar2;
  
  uVar1 = func_0x0001426c4133((float)(int)(param_5 - 0x8000) * 4.79369e-05,param_2,
                              (float)(int)(param_4 - 0x8000) * 9.58738e-05);
  fVar2 = (float)((ulonglong)uVar1 >> 0x20);
  *param_1 = extraout_XMM0_Dc * fVar2;
  *param_2 = (int)uVar1;
  *param_3 = extraout_XMM0_Dd * fVar2;
  return;
}

