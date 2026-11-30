
void FUN_140cab180(undefined2 *param_1,undefined2 *param_2,float param_3,float param_4,float param_5
                  )

{
  int iVar1;
  float fVar2;
  float fVar3;
  
  if ((param_3 == 0.0) && (param_5 == 0.0)) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_1426ce1e4(param_3);
  }
  if (param_4 <= 0.9998455) {
    if (-0.9998455 <= param_4) {
      if (1.0 <= param_4) {
        param_4 = 1.0;
      }
      if (param_4 <= -1.0) {
        param_4 = -1.0;
      }
                    // WARNING: Subroutine does not return
      FUN_1426cdfc8(param_4);
    }
    fVar2 = -1.5707964;
  }
  else {
    fVar2 = 1.5707964;
  }
  fVar3 = fVar3 * 10430.378;
  if (0.0 <= fVar3) {
    fVar3 = fVar3 + 0.5;
  }
  else {
    fVar3 = fVar3 - 0.5;
  }
  iVar1 = (int)fVar3 + 0x8000;
  if (iVar1 < 0) {
    iVar1 = 0;
  }
  else if (0xffff < iVar1) {
    iVar1 = 0xffff;
  }
  fVar2 = fVar2 * 20860.756;
  *param_1 = (short)iVar1;
  if (0.0 <= fVar2) {
    fVar2 = fVar2 + 0.5;
  }
  else {
    fVar2 = fVar2 - 0.5;
  }
  iVar1 = (int)fVar2 + 0x8000;
  if (iVar1 < 0) {
    *param_2 = 0;
  }
  else {
    if (0xffff < iVar1) {
      iVar1 = 0xffff;
    }
    *param_2 = (short)iVar1;
  }
  return;
}

