
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cc1060(longlong param_1,longlong param_2,undefined1 param_3,undefined1 param_4)

{
  uint uVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float *pfVar6;
  float fVar7;
  undefined1 auStack_28 [32];
  
  FUN_140cc0700();
  FUN_140cb63c0(param_1,param_2);
  if (param_2 != 0) {
    uVar1 = *(uint *)(param_2 + 0x30);
    if ((uVar1 == _DAT_1441880e8) || ((uVar1 & 0x1fffffff) == 0x1fffffff)) {
      *(undefined8 *)(param_2 + 0x20) = 0;
      *(undefined8 *)(param_2 + 0x28) = 0;
      *(undefined1 *)(param_2 + 0x43) = 0;
    }
    else {
      if ((uVar1 == *(uint *)(param_1 + 0x1520)) &&
         (*(int *)(param_2 + 0x34) == *(int *)(param_1 + 0x1524))) {
                    // WARNING: Subroutine does not return
        FUN_140c9e670(param_1 + 0x10d0,auStack_28);
      }
      *(undefined8 *)(param_2 + 0x20) = 0;
      *(undefined8 *)(param_2 + 0x28) = 0;
      *(undefined1 *)(param_2 + 0x43) = 1;
    }
  }
  FUN_140cbaee0(param_1,param_2 + 0x30,param_2 + 0x34);
  if (*(char *)(param_2 + 0x43) != '\0') {
    pfVar6 = (float *)FUN_140c9f110(param_1 + 0x10d0,auStack_28);
    fVar7 = (float)*(longlong *)(param_1 + 0xe8) * 1e-06;
    fVar2 = *pfVar6;
    fVar3 = pfVar6[1];
    fVar4 = pfVar6[2];
    fVar5 = pfVar6[3];
    *(undefined1 *)(param_2 + 0x43) = 0;
    *(float *)(param_2 + 0x20) = fVar7 * fVar2;
    *(float *)(param_2 + 0x24) = fVar7 * fVar3;
    *(float *)(param_2 + 0x28) = fVar7 * fVar4;
    *(float *)(param_2 + 0x2c) = fVar7 * fVar5;
  }
  FUN_140cc1440(param_1,param_2 + 0x10,*(undefined1 *)(param_2 + 0x40),param_3,param_4,
                *(undefined1 *)(param_2 + 0x41));
  return;
}

