
void FUN_140cab5b0(longlong *param_1,ulonglong param_2)

{
  ulonglong *puVar1;
  byte bVar2;
  longlong lVar3;
  byte bVar4;
  uint uVar5;
  ulonglong uVar6;
  ulonglong uVar7;
  uint uVar8;
  
  FUN_1406264c0(param_1,(uint)(param_2 >> 0x1d) & 3,2);
  uVar5 = (uint)param_2 & 0x1fffffff;
  bVar4 = *(byte *)(param_1 + 2);
  if (uVar5 < 0x100) {
    param_1[1] = param_1[1];
    *(byte *)(param_1 + 2) = bVar4 + 1;
    if (0x3f < (byte)(bVar4 + 1)) {
      FUN_140655090(param_1);
    }
    uVar6 = 8;
  }
  else {
    bVar2 = bVar4 + 1;
    *(byte *)(param_1 + 2) = bVar2;
    param_1[1] = param_1[1] | 1L << ((ulonglong)bVar4 & 0x3f);
    if (uVar5 < 0x10000) {
      if (0x3f < bVar2) {
        FUN_140655090(param_1);
      }
      *(char *)(param_1 + 2) = (char)param_1[2] + '\x01';
      if (0x3f < *(byte *)(param_1 + 2)) {
        FUN_140655090(param_1);
      }
      uVar6 = 0x10;
    }
    else {
      if (0x3f < bVar2) {
        FUN_140655090(param_1);
      }
      bVar4 = *(byte *)(param_1 + 2) + 1;
      param_1[1] = param_1[1] | 1L << ((ulonglong)*(byte *)(param_1 + 2) & 0x3f);
      *(byte *)(param_1 + 2) = bVar4;
      if (0x3f < bVar4) {
        FUN_140655090(param_1);
      }
      uVar6 = 0x20;
    }
  }
  if ((int)uVar6 != 0) {
    bVar4 = *(byte *)(param_1 + 2);
    puVar1 = (ulonglong *)(param_1 + 1);
    uVar7 = 0x40 - (ulonglong)bVar4;
    if (uVar6 < 0x40 - (ulonglong)bVar4) {
      uVar7 = uVar6;
    }
    bVar2 = (byte)uVar7;
    *puVar1 = *puVar1 | (0xffffffffffffffffU >> (0x40 - bVar2 & 0x3f) & (ulonglong)uVar5) <<
                        (bVar4 & 0x3f);
    *(byte *)(param_1 + 2) = bVar4 + bVar2;
    if (0x3f < (byte)(bVar4 + bVar2)) {
      if (*(uint *)((longlong)param_1 + 0x14) < (*(uint *)(param_1 + 3) >> 3) + 8) {
        uVar8 = (*(uint *)(param_1 + 3) >> 3) + 0x107 & 0xffffff00;
        if (*(uint *)((longlong)param_1 + 0x14) == 0) {
          lVar3 = func_0x000141b1ab00(uVar8);
        }
        else {
          lVar3 = func_0x000141bb6760(*param_1,uVar8);
        }
        *param_1 = lVar3;
        *(uint *)((longlong)param_1 + 0x14) = uVar8;
      }
      *(ulonglong *)((ulonglong)(*(uint *)(param_1 + 3) >> 3) + *param_1) = *puVar1;
      *(int *)(param_1 + 3) = (int)param_1[3] + 0x40;
      *(byte *)(param_1 + 2) = 0;
      *puVar1 = 0;
    }
    if (uVar6 - uVar7 != 0) {
      bVar4 = (byte)(uVar6 - uVar7);
      *(byte *)(param_1 + 2) = bVar4;
      param_1[1] = (ulonglong)(uVar5 >> (bVar2 & 0x3f)) & (1L << (bVar4 & 0x3f)) - 1U;
    }
  }
  return;
}

