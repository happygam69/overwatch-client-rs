
void FUN_140cb1b30(longlong param_1,uint param_2,uint param_3,float *param_4,char param_5)

{
  float *pfVar1;
  float *pfVar2;
  longlong lVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  undefined8 uVar10;
  char cVar11;
  undefined8 *puVar12;
  longlong lVar13;
  undefined8 *puVar14;
  
  if (*(int *)(param_1 + 0x1a58) == 0) {
    if (0 < (int)param_3) {
      if ((*(int *)(param_1 + 0x1a5c) * 2 >> 1 < (int)param_3) &&
         (cVar11 = FUN_140cc1e30(param_1 + 0x1a50), cVar11 == '\0')) goto LAB_140cb1bd4;
      puVar12 = (undefined8 *)
                (*(longlong *)(param_1 + 0x1a50) + (longlong)*(int *)(param_1 + 0x1a58) * 0x20);
      puVar14 = puVar12 + (longlong)(int)(param_3 - *(int *)(param_1 + 0x1a58)) * 4;
      for (; puVar12 != puVar14; puVar12 = puVar12 + 4) {
        *puVar12 = 0;
        puVar12[1] = 0;
        *(undefined4 *)(puVar12 + 2) = 0xffffffff;
        *(undefined1 *)((longlong)puVar12 + 0x14) = 0;
      }
    }
    *(uint *)(param_1 + 0x1a58) = param_3;
  }
LAB_140cb1bd4:
  lVar3 = *(longlong *)(param_1 + 0x1a50);
  lVar13 = (longlong)(int)(param_2 % param_3) * 0x20;
  if (*(uint *)(lVar13 + 0x10 + lVar3) != param_2) {
    *(undefined8 *)(lVar13 + lVar3) = 0;
    ((undefined8 *)(lVar13 + lVar3))[1] = 0;
    *(uint *)(lVar13 + 0x10 + lVar3) = param_2;
  }
  if (param_5 != '\0') {
    pfVar1 = (float *)(lVar13 + lVar3);
    fVar4 = pfVar1[1];
    fVar5 = pfVar1[2];
    fVar6 = pfVar1[3];
    fVar7 = param_4[1];
    fVar8 = param_4[2];
    fVar9 = param_4[3];
    pfVar2 = (float *)(lVar13 + lVar3);
    *pfVar2 = *pfVar1 + *param_4;
    pfVar2[1] = fVar4 + fVar7;
    pfVar2[2] = fVar5 + fVar8;
    pfVar2[3] = fVar6 + fVar9;
    *(char *)(lVar13 + 0x14 + lVar3) = param_5;
    return;
  }
  uVar10 = *(undefined8 *)(param_4 + 2);
  *(undefined8 *)(lVar13 + lVar3) = *(undefined8 *)param_4;
  ((undefined8 *)(lVar13 + lVar3))[1] = uVar10;
  *(undefined1 *)(lVar13 + 0x14 + lVar3) = 0;
  return;
}

