
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cabef0(longlong param_1,double param_2,longlong param_3,char param_4)

{
  uint *puVar1;
  uint *puVar2;
  double dVar3;
  float fVar4;
  undefined1 auStack_978 [32];
  uint **local_958;
  double local_950;
  uint *local_948;
  double *local_940;
  uint *local_938;
  double *local_930;
  undefined1 auStack_928 [360];
  longlong lStack_7c0;
  undefined4 uStack_7b8;
  uint uStack_7b4;
  undefined1 auStack_778 [704];
  undefined1 auStack_4b8 [360];
  longlong lStack_350;
  int iStack_344;
  undefined1 auStack_308 [704];
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_978;
  local_930 = (double *)0x0;
  local_940 = (double *)0x0;
  local_958 = &local_938;
  local_948 = (uint *)0x0;
  local_938 = (uint *)0x0;
  local_950 = param_2;
  FUN_140cabbb0(param_1,&local_930,&local_940,&local_948);
  puVar1 = local_938;
  if (local_930 == (double *)0x0) {
    puVar2 = local_938;
    if (local_940 == (double *)0x0) goto LAB_140cac14b;
LAB_140cabfbd:
    FUN_140652e70(param_3,puVar2);
  }
  else {
    puVar2 = local_948;
    if (local_930 == local_940) goto LAB_140cabfbd;
    if (local_930 == (double *)0x0) {
      puVar2 = local_938;
      if (local_940 == (double *)0x0) {
LAB_140cabfe1:
        if ((local_948[3] == local_938[3]) && (((*local_938 ^ *local_948) & 0x6000000) == 0)) {
          dVar3 = *local_940 - *local_930;
          if (1.1920928955078125e-07 <= ABS(dVar3) && ABS(dVar3) != 1.1920928955078125e-07) {
            fVar4 = (float)((param_2 - *local_930) / dVar3);
          }
          else {
            fVar4 = 1.0;
          }
          if (param_4 == '\0') {
            FUN_140ca03c0(param_3,local_948,local_938,fVar4);
          }
          else {
            FUN_140688cb0(auStack_4b8);
            FUN_140c9ffc0(auStack_4b8,param_1 + 0x12c60);
            FUN_140688cb0(auStack_928,puVar1);
            FUN_140c9ffc0(auStack_928,param_1 + 0x12c60);
            FUN_140ca03c0(param_3,auStack_4b8,auStack_928,fVar4);
            FUN_140620ee0(auStack_778);
            if ((lStack_7c0 != 0) && (-1 < (int)uStack_7b4)) {
              func_0x000140578190(&PTR_PTR_143a01d18);
              uStack_7b4 = uStack_7b4 & 0x80000000;
              lStack_7c0 = 0;
            }
            uStack_7b8 = 0;
            FUN_140620ee0(auStack_308);
            if ((lStack_350 != 0) && (-1 < iStack_344)) {
              func_0x000140578190(&PTR_PTR_143a01d18);
            }
          }
        }
        else {
          FUN_140652e70(param_3);
          if (param_4 != '\0') {
            FUN_140c9ffc0(param_3,param_1 + 0x12c60);
          }
        }
        goto LAB_140cac14b;
      }
      goto LAB_140cabfbd;
    }
    if (local_940 != (double *)0x0) goto LAB_140cabfe1;
    if ((*(uint *)(param_3 + 0x464) == 0) || (*(uint *)(param_3 + 0x464) != local_948[0x119]))
    goto LAB_140cabfbd;
  }
  if (param_4 != '\0') {
    FUN_140c9ffc0(param_3,param_1 + 0x12c60);
  }
LAB_140cac14b:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_978);
}

