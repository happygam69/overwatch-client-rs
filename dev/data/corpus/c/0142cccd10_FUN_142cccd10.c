
void FUN_142cccd10(float *param_1,float *param_2,float param_3,float *param_4)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  undefined8 *puVar8;
  float fVar9;
  float local_58;
  float fStack_54;
  float fStack_50;
  float fStack_4c;
  undefined1 local_48 [64];
  
  fVar9 = param_1[4];
  fVar9 = fVar9 * fVar9 * fVar9 * param_3 * 4.1887903;
  param_2[0x14] = fVar9;
  local_58 = *param_1;
  fStack_54 = param_1[1];
  fStack_50 = param_1[2];
  fStack_4c = param_1[3];
  param_2[0x10] = local_58;
  param_2[0x11] = fStack_54;
  param_2[0x12] = fStack_50;
  param_2[0x13] = fStack_4c;
  fVar9 = fVar9 * 0.4 * param_1[4] * param_1[4];
  *param_2 = fVar9 * 1.0;
  param_2[1] = fVar9 * 0.0;
  param_2[2] = fVar9 * 0.0;
  param_2[3] = fVar9 * 0.0;
  param_2[4] = fVar9 * 0.0;
  param_2[5] = fVar9 * 1.0;
  param_2[6] = fVar9 * 0.0;
  param_2[7] = fVar9 * 0.0;
  param_2[8] = fVar9 * 0.0;
  param_2[9] = fVar9 * 0.0;
  param_2[10] = fVar9 * 1.0;
  param_2[0xb] = fVar9 * 0.0;
  param_2[0xc] = fVar9 * 0.0;
  param_2[0xd] = fVar9 * 0.0;
  param_2[0xe] = fVar9 * 0.0;
  param_2[0xf] = fVar9 * 1.0;
  local_58 = local_58 - *param_4;
  fStack_54 = fStack_54 - param_4[1];
  fStack_50 = fStack_50 - param_4[2];
  fStack_4c = fStack_4c - param_4[3];
  puVar8 = (undefined8 *)FUN_142ccf1a0(local_48,fVar9 * 0.0,&local_58);
  uVar1 = puVar8[1];
  uVar2 = puVar8[2];
  uVar3 = puVar8[3];
  uVar4 = puVar8[4];
  uVar5 = puVar8[5];
  uVar6 = puVar8[6];
  uVar7 = puVar8[7];
  *(undefined8 *)param_2 = *puVar8;
  *(undefined8 *)(param_2 + 2) = uVar1;
  *(undefined8 *)(param_2 + 4) = uVar2;
  *(undefined8 *)(param_2 + 6) = uVar3;
  *(undefined8 *)(param_2 + 8) = uVar4;
  *(undefined8 *)(param_2 + 10) = uVar5;
  *(undefined8 *)(param_2 + 0xc) = uVar6;
  *(undefined8 *)(param_2 + 0xe) = uVar7;
  return;
}

