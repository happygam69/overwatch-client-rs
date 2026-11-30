
float FUN_140ca7330(undefined8 param_1,longlong *param_2,undefined8 param_3)

{
  int iVar1;
  longlong lVar2;
  int iVar3;
  float fVar4;
  float fVar5;
  undefined8 local_res10;
  
  iVar1 = (int)param_2[1];
  iVar3 = 0;
  fVar5 = 1.0;
  if (0 < iVar1) {
    do {
      fVar4 = (float)FUN_140caa100(param_1,*param_2 + (longlong)iVar3 * 8,param_3);
      iVar1 = (int)param_2[1];
      iVar3 = iVar3 + 1;
      fVar5 = fVar5 * fVar4;
    } while (iVar3 < iVar1);
  }
  iVar3 = 0;
  if (0 < iVar1) {
    lVar2 = 0;
    param_2 = (longlong *)*param_2;
    do {
      if (*param_2 == 0) {
        if (iVar3 != -1) {
          return fVar5;
        }
        break;
      }
      iVar3 = iVar3 + 1;
      lVar2 = lVar2 + 1;
      param_2 = param_2 + 1;
    } while (lVar2 < iVar1);
  }
  local_res10 = 0;
  fVar4 = (float)FUN_140caa100(param_1,&local_res10,param_3);
  return fVar5 * fVar4;
}

