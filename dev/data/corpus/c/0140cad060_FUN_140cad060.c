
// WARNING: Possible PIC construction at 0x000140cad071: Changing call to branch
// WARNING: Removing unreachable block (ram,0x000140cad076)

uint FUN_140cad060(float *param_1,char param_2,uint param_3)

{
  byte bVar1;
  int iVar2;
  int iVar3;
  byte *pbVar4;
  int iVar5;
  float fVar6;
  int aiStack_20 [6];
  
  if (param_2 == '\0') {
    fVar6 = 256.0;
  }
  else {
    fVar6 = 1024.0;
  }
  pbVar4 = (byte *)aiStack_20;
  iVar5 = 4;
  param_3 = ~param_3;
  fVar6 = fVar6 * *param_1 + 0.5;
  iVar3 = (int)fVar6;
  iVar2 = iVar3 + -1;
  if ((float)iVar3 <= fVar6) {
    iVar2 = iVar3;
  }
  aiStack_20[0] = (int)(float)iVar2;
  do {
    bVar1 = *pbVar4;
    pbVar4 = pbVar4 + 1;
    param_3 = param_3 >> 8 ^ *(uint *)(&DAT_143110360 + (ulonglong)((bVar1 ^ param_3) & 0xff) * 4);
    iVar5 = iVar5 + -1;
  } while (iVar5 != 0);
  return ~param_3;
}

