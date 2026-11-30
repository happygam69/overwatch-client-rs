
uint FUN_140cace90(float *param_1,char param_2,uint param_3)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  uint uVar4;
  float fVar5;
  
  fVar5 = *param_1 * 16384.0 + 16384.5;
  iVar3 = (int)fVar5;
  uVar1 = (ushort)iVar3;
  uVar2 = uVar1 - 1;
  if ((float)iVar3 <= fVar5) {
    uVar2 = uVar1;
  }
  fVar5 = param_1[1] * 16384.0 + 16384.5;
  iVar3 = (int)fVar5;
  uVar4 = (param_3 >> 8 ^
          *(uint *)(&DAT_143110360 + (ulonglong)(byte)((byte)uVar2 ^ (byte)param_3) * 4)) >> 8 ^
          *(uint *)(&DAT_143110360 +
                   ((((ulonglong)uVar2 ^ (ulonglong)param_3) >> 8 ^
                    (ulonglong)
                    *(uint *)(&DAT_143110360 + (ulonglong)(byte)((byte)uVar2 ^ (byte)param_3) * 4))
                   & 0xff) * 4);
  uVar1 = (ushort)iVar3;
  uVar2 = uVar1 - 1;
  if ((float)iVar3 <= fVar5) {
    uVar2 = uVar1;
  }
  uVar4 = (uVar4 >> 8 ^ *(uint *)(&DAT_143110360 + (ulonglong)(byte)((byte)uVar2 ^ (byte)uVar4) * 4)
          ) >> 8 ^ *(uint *)(&DAT_143110360 +
                            ((((ulonglong)uVar2 ^ (ulonglong)uVar4) >> 8 ^
                             (ulonglong)
                             *(uint *)(&DAT_143110360 +
                                      (ulonglong)(byte)((byte)uVar2 ^ (byte)uVar4) * 4)) & 0xff) * 4
                            );
  if (param_2 != '\0') {
    fVar5 = param_1[2] * 16384.0 + 16384.5;
    iVar3 = (int)fVar5;
    uVar1 = (ushort)iVar3;
    uVar2 = uVar1 - 1;
    if ((float)iVar3 <= fVar5) {
      uVar2 = uVar1;
    }
    uVar4 = (uVar4 >> 8 ^
            *(uint *)(&DAT_143110360 + (ulonglong)(byte)((byte)uVar2 ^ (byte)uVar4) * 4)) >> 8 ^
            *(uint *)(&DAT_143110360 +
                     ((((ulonglong)uVar2 ^ (ulonglong)uVar4) >> 8 ^
                      (ulonglong)
                      *(uint *)(&DAT_143110360 + (ulonglong)(byte)((byte)uVar2 ^ (byte)uVar4) * 4))
                     & 0xff) * 4);
  }
  return uVar4;
}

