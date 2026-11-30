
void FUN_140cb5510(float *param_1)

{
  float fVar1;
  float fVar2;
  float fVar3;
  char cVar4;
  float local_48;
  float fStack_44;
  float fStack_40;
  float fStack_3c;
  float local_38;
  float fStack_34;
  float fStack_30;
  float fStack_2c;
  float local_28;
  float fStack_24;
  float fStack_20;
  float fStack_1c;
  float local_18;
  float fStack_14;
  float fStack_10;
  float fStack_c;
  
  cVar4 = FUN_140cb83b0(&local_48);
  if (cVar4 != '\0') {
    fVar1 = *param_1;
    fVar2 = param_1[1];
    fVar3 = param_1[2];
    *param_1 = fVar2 * local_38 + fVar1 * local_48 + fVar3 * local_28 + local_18;
    param_1[1] = fVar2 * fStack_34 + fVar1 * fStack_44 + fVar3 * fStack_24 + fStack_14;
    param_1[2] = fVar2 * fStack_30 + fVar1 * fStack_40 + fVar3 * fStack_20 + fStack_10;
    param_1[3] = fVar2 * fStack_2c + fVar1 * fStack_3c + fVar3 * fStack_1c + fStack_c;
  }
  return;
}

