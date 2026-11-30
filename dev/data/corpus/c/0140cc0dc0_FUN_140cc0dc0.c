
void FUN_140cc0dc0(longlong param_1,longlong param_2,float param_3)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  int iVar5;
  int iVar6;
  float fVar7;
  undefined8 uVar8;
  float extraout_XMM0_Dc;
  float fVar9;
  float fVar10;
  undefined1 auVar11 [12];
  undefined8 local_68;
  undefined8 uStack_60;
  undefined8 local_58;
  undefined8 uStack_50;
  float local_48;
  float fStack_44;
  float fStack_40;
  undefined4 uStack_3c;
  
  if ((*(char *)(param_2 + 0x98) != '\0') && ((*(uint *)(param_1 + 0x10d0) & 0x80000c) == 0)) {
    uVar8 = *(undefined8 *)(param_2 + 0x68);
    *(undefined8 *)(param_1 + 0x1140) = *(undefined8 *)(param_2 + 0x60);
    *(undefined8 *)(param_1 + 0x1148) = uVar8;
  }
  fVar7 = *(float *)(param_1 + 0x1140);
  fVar10 = *(float *)(param_1 + 0x1144);
  fVar9 = *(float *)(param_1 + 0x1148);
  uStack_3c = *(undefined4 *)(param_1 + 0x114c);
  local_48 = fVar7;
  fStack_44 = fVar10;
  fStack_40 = fVar9;
  if ((*(int *)(param_1 + 0x1520) == *(int *)(param_1 + 0x78)) &&
     (*(int *)(param_1 + 0x1524) == *(int *)(param_1 + 0x7c))) {
    local_58 = *(undefined8 *)(param_1 + 0xc0);
    uStack_50 = *(undefined8 *)(param_1 + 200);
    local_68 = *(undefined8 *)(param_1 + 0x90);
    uStack_60 = *(undefined8 *)(param_1 + 0x98);
    fVar2 = *(float *)(param_1 + 0x80);
    fVar3 = *(float *)(param_1 + 0x84);
    fVar4 = *(float *)(param_1 + 0x88);
    FUN_140ca5d00(param_1,&local_58);
    FUN_140ca5d00(param_1,&local_68);
    auVar11._0_4_ = ((fVar2 + (float)local_68) - fVar7) * (float)local_58;
    auVar11._4_4_ = ((fVar3 + local_68._4_4_) - fVar10) * local_58._4_4_;
    auVar11._8_4_ = ((fVar4 + (float)uStack_60) - fVar9) * (float)uStack_50;
  }
  else {
    FUN_140ca7700(param_1,&local_58,&local_48);
    uVar8 = func_0x000142cbcec0(*(undefined8 *)(param_1 + 0x1ad8));
    auVar11._0_4_ = ((float)uVar8 - (float)local_58) * *(float *)(param_1 + 0xc0);
    auVar11._4_4_ =
         ((float)((ulonglong)uVar8 >> 0x20) - local_58._4_4_) * *(float *)(param_1 + 0xc4);
    auVar11._8_4_ = (extraout_XMM0_Dc - (float)uStack_50) * *(float *)(param_1 + 200);
  }
  fVar7 = (float)func_0x000140ca75f0(param_1);
  fVar7 = (auVar11._4_4_ + auVar11._0_4_ + auVar11._8_4_) - fVar7;
  pfVar1 = (float *)(param_1 + 0x110c);
  if (ABS(fVar7) <= 0.001953125) {
    *(undefined8 *)(param_1 + 0x10fc) = 0;
    fVar10 = 0.0;
    *pfVar1 = 0.0;
  }
  else {
    fVar10 = *(float *)(param_1 + 0x5c0);
    fVar9 = fVar10 * 6.2831855 * param_3;
    fVar10 = (*pfVar1 - fVar7 * param_3 * 39.47842 * fVar10 * fVar10) /
             ((*(float *)(param_1 + 0x5c4) + *(float *)(param_1 + 0x5c4) + fVar9) * fVar9 + 1.0);
    *pfVar1 = fVar10;
    fVar10 = fVar10 * param_3 + fVar7;
    fVar9 = *(float *)(param_1 + 0x10fc);
    *(float *)(param_1 + 0x10fc) = fVar10;
    fVar9 = ABS(fVar10 - fVar9);
    if (ABS(fVar10) <= 0.001953125) {
      *(undefined4 *)(param_1 + 0x10fc) = 0;
      fVar10 = 0.0;
      if (param_3 <= 1.1920929e-07) {
        *pfVar1 = 0.0;
      }
      else {
        *pfVar1 = (-1.0 / param_3) * fVar7;
      }
    }
    fVar7 = *(float *)(param_1 + 0x1100);
    if (fVar7 == 0.0) goto LAB_140cc0fe7;
    if (fVar9 <= ABS(fVar7)) {
      if (fVar7 <= 0.0) {
        fVar9 = -fVar9;
      }
      fVar7 = fVar7 - fVar9;
      *(float *)(param_1 + 0x1100) = fVar7;
      goto LAB_140cc0fe7;
    }
    *(undefined4 *)(param_1 + 0x1100) = 0;
  }
  fVar7 = 0.0;
LAB_140cc0fe7:
  fVar9 = *(float *)(param_1 + 0x688);
  if (*(float *)(param_1 + 0x68c) <= fVar10) {
    fVar10 = *(float *)(param_1 + 0x68c);
  }
  if (fVar10 <= fVar9) {
    fVar10 = fVar9;
  }
  *(float *)(param_1 + 0x10fc) = fVar10;
  if (*(float *)(param_1 + 0x68c) <= fVar7) {
    fVar7 = *(float *)(param_1 + 0x68c);
  }
  if (fVar7 <= fVar9) {
    fVar7 = fVar9;
  }
  *(float *)(param_1 + 0x1100) = fVar7;
  FUN_140ca02d0(param_1 + 0x10d0);
  fVar7 = *pfVar1 * 1024.0 + 0.5;
  iVar6 = (int)fVar7;
  iVar5 = iVar6 + -1;
  if ((float)iVar6 <= fVar7) {
    iVar5 = iVar6;
  }
  *pfVar1 = (float)(int)(float)iVar5 * 0.0009765625;
  return;
}

