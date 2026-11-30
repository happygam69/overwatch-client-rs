
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cd4350(float *param_1,longlong param_2,undefined8 param_3)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  longlong lVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  undefined1 auStack_98 [32];
  float local_78;
  float fStack_74;
  float fStack_70;
  undefined4 uStack_6c;
  float local_68;
  float fStack_64;
  float fStack_60;
  undefined4 uStack_5c;
  float local_58;
  float fStack_54;
  float fStack_50;
  undefined4 uStack_4c;
  float local_48;
  float fStack_44;
  float fStack_40;
  float fStack_3c;
  ulonglong local_38;
  
  local_38 = _DAT_143ac5f40 ^ (ulonglong)auStack_98;
  fVar4 = (float)FUN_142cb00c0(param_2 + 0x2b8);
  if (fVar4 != -NAN) {
    lVar5 = *(longlong *)(param_2 + 0x2b8) + (longlong)(int)fVar4 * 0xc0;
    *(float *)(lVar5 + 0xa0) = fVar4;
    FUN_142cb7f10(lVar5,param_2,param_3);
    *(undefined1 *)(lVar5 + 0xb0) = 2;
    *(float *)(lVar5 + 0x50) = param_1[8];
    *(float *)(lVar5 + 0x54) = param_1[9];
    param_1[9] = fVar4;
    if (*(char *)((longlong)param_1 + 0x36) != '\0') {
      fVar4 = *param_1;
      fVar1 = param_1[1];
      fVar2 = param_1[2];
      fVar3 = param_1[3];
      fVar7 = fVar1 + fVar1;
      fVar8 = fVar2 + fVar2;
      fVar6 = (fVar4 + fVar4) * fVar4;
      local_78 = (1.0 - fVar7 * fVar1) - fVar8 * fVar2;
      fStack_64 = (1.0 - fVar6) - fVar8 * fVar2;
      fStack_50 = (1.0 - fVar6) - fVar7 * fVar1;
      uStack_6c = 0;
      fStack_54 = (fVar4 + fVar4) * fVar3;
      local_58 = fVar7 * fVar3 + fVar8 * fVar4;
      fStack_74 = fVar8 * fVar3 + fVar7 * fVar4;
      fStack_60 = fStack_54 + fVar8 * fVar1;
      fStack_70 = fVar8 * fVar4 - fVar7 * fVar3;
      local_68 = fVar7 * fVar4 - fVar8 * fVar3;
      fStack_54 = fVar8 * fVar1 - fStack_54;
      local_48 = param_1[4];
      fStack_44 = param_1[5];
      fStack_40 = param_1[6];
      fStack_3c = param_1[7];
      uStack_5c = uStack_6c;
      uStack_4c = uStack_6c;
      FUN_142cb8380(lVar5,param_2,&local_78,3);
      *(undefined1 *)(param_2 + 400) = 1;
    }
    FUN_142caf970(param_2 + 0x1b0,param_2);
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_38 ^ (ulonglong)auStack_98);
}

