
undefined8 FUN_140cb3990(longlong param_1,float *param_2,int param_3)

{
  uint uVar1;
  longlong lVar2;
  undefined8 uVar3;
  int iVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  
  uVar3 = 0;
  uVar1 = *(uint *)(param_1 + 0xe4);
  iVar4 = 0;
  if (0 < *(int *)(param_1 + 0x878)) {
    do {
      lVar2 = (longlong)iVar4 * 0x38 + *(longlong *)(param_1 + 0x870);
      if ((*(uint *)(lVar2 + 0x1c) <= uVar1) && (uVar1 < *(uint *)(lVar2 + 0x20))) {
        if (lVar2 == 0) {
          return 0;
        }
        do {
          if (*(int *)(lVar2 + 0x28) == param_3) {
            fVar5 = *(float *)(lVar2 + 0x30);
            switch(*(undefined4 *)(lVar2 + 0x2c)) {
            case 0:
              fVar5 = fVar5 + *param_2;
            case 2:
              *param_2 = fVar5;
              break;
            case 1:
              *param_2 = fVar5 * *param_2;
              break;
            case 3:
              fVar7 = *param_2;
              if (fVar5 <= *param_2) {
                fVar7 = fVar5;
              }
              *param_2 = fVar7;
              break;
            case 4:
              fVar7 = *param_2;
              if (*param_2 <= fVar5) {
                fVar7 = fVar5;
              }
              *param_2 = fVar7;
              break;
            case 5:
              fVar7 = fVar5;
              if (fVar5 <= *(float *)(lVar2 + 0x34)) {
                fVar7 = *(float *)(lVar2 + 0x34);
              }
              fVar6 = *param_2;
              if (fVar7 <= *param_2) {
                fVar6 = fVar7;
              }
              if (fVar6 <= fVar5) {
                fVar6 = fVar5;
              }
              *param_2 = fVar6;
            }
            uVar3 = 1;
          }
          iVar4 = iVar4 + 1;
          if (*(int *)(param_1 + 0x878) <= iVar4) {
            return uVar3;
          }
          while ((lVar2 = (longlong)iVar4 * 0x38 + *(longlong *)(param_1 + 0x870),
                 uVar1 < *(uint *)(lVar2 + 0x1c) || (*(uint *)(lVar2 + 0x20) <= uVar1))) {
            iVar4 = iVar4 + 1;
            if (*(int *)(param_1 + 0x878) <= iVar4) {
              return uVar3;
            }
          }
        } while (lVar2 != 0);
        return uVar3;
      }
      iVar4 = iVar4 + 1;
    } while (iVar4 < *(int *)(param_1 + 0x878));
  }
  return 0;
}

