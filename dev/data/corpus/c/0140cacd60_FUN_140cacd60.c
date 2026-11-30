
uint FUN_140cacd60(float *param_1,uint param_2)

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
  uVar4 = (param_2 >> 8 ^
          *(uint *)(&DAT_143110360 + (ulonglong)(byte)((byte)uVar2 ^ (byte)param_2) * 4)) >> 8 ^
          *(uint *)(&DAT_143110360 +
                   ((((ulonglong)uVar2 ^ (ulonglong)param_2) >> 8 ^
                    (ulonglong)
                    *(uint *)(&DAT_143110360 + (ulonglong)(byte)((byte)uVar2 ^ (byte)param_2) * 4))
                   & 0xff) * 4);
  uVar1 = (ushort)iVar3;
  uVar2 = uVar1 - 1;
  if ((float)iVar3 <= fVar5) {
    uVar2 = uVar1;
  }
  fVar5 = param_1[2] * 16384.0 + 16384.5;
  iVar3 = (int)fVar5;
  uVar4 = (uVar4 >> 8 ^ *(uint *)(&DAT_143110360 + (ulonglong)(byte)((byte)uVar2 ^ (byte)uVar4) * 4)
          ) >> 8 ^ *(uint *)(&DAT_143110360 +
                            ((((ulonglong)uVar2 ^ (ulonglong)uVar4) >> 8 ^
                             (ulonglong)
                             *(uint *)(&DAT_143110360 +
                                      (ulonglong)(byte)((byte)uVar2 ^ (byte)uVar4) * 4)) & 0xff) * 4
                            );
  uVar1 = (ushort)iVar3;
  uVar2 = uVar1 - 1;
  if ((float)iVar3 <= fVar5) {
    uVar2 = uVar1;
  }
  return (uVar4 >> 8 ^ *(uint *)(&DAT_143110360 + (ulonglong)(byte)((byte)uVar2 ^ (byte)uVar4) * 4))
         >> 8 ^ *(uint *)(&DAT_143110360 +
                         ((((ulonglong)uVar2 ^ (ulonglong)uVar4) >> 8 ^
                          (ulonglong)
                          *(uint *)(&DAT_143110360 +
                                   (ulonglong)(byte)((byte)uVar2 ^ (byte)uVar4) * 4)) & 0xff) * 4);
}

