
void FUN_142cf5670(longlong param_1,float *param_2)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  char cVar7;
  undefined4 in_EAX;
  uint uVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  
  if (param_1 != 0) {
    fVar3 = *param_2;
    fVar4 = param_2[1];
    fVar5 = param_2[2];
    fVar6 = param_2[3];
    auVar1._4_4_ = -(uint)((float)((uint)fVar4 & 0x7f800000) == INFINITY);
    auVar1._0_4_ = -(uint)((float)((uint)fVar3 & 0x7f800000) == INFINITY);
    auVar1._8_4_ = -(uint)((float)((uint)fVar5 & 0x7f800000) == INFINITY);
    auVar1._12_4_ = -(uint)((float)((uint)fVar6 & 0x7f800000) == INFINITY);
    uVar8 = movmskps(in_EAX,auVar1);
    if ((uVar8 & 7) == 0) {
      auVar2._4_4_ = -(uint)((float)((uint)param_2[5] & 0x7f800000) == INFINITY);
      auVar2._0_4_ = -(uint)((float)((uint)param_2[4] & 0x7f800000) == INFINITY);
      auVar2._8_4_ = -(uint)((float)((uint)param_2[6] & 0x7f800000) == INFINITY);
      auVar2._12_4_ = -(uint)((float)((uint)param_2[7] & 0x7f800000) == INFINITY);
      uVar8 = movmskps(uVar8,auVar2);
      if (((((uVar8 & 7) == 0) && (((uint)param_2[8] & 0x7f800000) != 0x7f800000)) &&
          (0.01 <= param_2[8])) &&
         (fVar9 = param_2[4] - fVar3, fVar10 = param_2[5] - fVar4, fVar11 = param_2[6] - fVar5,
         1.17549435e-35 < fVar9 * fVar9 + fVar10 * fVar10 + fVar11 * fVar11)) {
        *(float *)(param_1 + 0x560) = fVar3;
        *(float *)(param_1 + 0x564) = fVar4;
        *(float *)(param_1 + 0x568) = fVar5;
        *(float *)(param_1 + 0x56c) = fVar6;
        fVar3 = param_2[5];
        fVar4 = param_2[6];
        fVar5 = param_2[7];
        *(float *)(param_1 + 0x570) = param_2[4];
        *(float *)(param_1 + 0x574) = fVar3;
        *(float *)(param_1 + 0x578) = fVar4;
        *(float *)(param_1 + 0x57c) = fVar5;
        fVar3 = param_2[9];
        fVar4 = param_2[10];
        fVar5 = param_2[0xb];
        *(float *)(param_1 + 0x580) = param_2[8];
        *(float *)(param_1 + 0x584) = fVar3;
        *(float *)(param_1 + 0x588) = fVar4;
        *(float *)(param_1 + 0x58c) = fVar5;
        if ((*(int *)(param_1 + 0x34) != 0) &&
           (cVar7 = func_0x000142cba720(**(undefined8 **)(param_1 + 0x28)), cVar7 == '\x01')) {
          FUN_142cbb3c0(**(undefined8 **)(param_1 + 0x28),param_1 + 0x560);
        }
      }
    }
  }
  return;
}

