
void FUN_140cc11e0(longlong param_1,longlong param_2)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float *pfVar5;
  float fVar6;
  undefined1 local_18 [16];
  
  if (*(char *)(param_2 + 0x43) != '\0') {
    pfVar5 = (float *)FUN_140c9f110(param_1 + 0x10d0,local_18);
    fVar6 = (float)*(longlong *)(param_1 + 0xe8) * 1e-06;
    fVar1 = *pfVar5;
    fVar2 = pfVar5[1];
    fVar3 = pfVar5[2];
    fVar4 = pfVar5[3];
    *(undefined1 *)(param_2 + 0x43) = 0;
    *(float *)(param_2 + 0x20) = fVar6 * fVar1;
    *(float *)(param_2 + 0x24) = fVar6 * fVar2;
    *(float *)(param_2 + 0x28) = fVar6 * fVar3;
    *(float *)(param_2 + 0x2c) = fVar6 * fVar4;
  }
  return;
}

