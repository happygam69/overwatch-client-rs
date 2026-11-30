
void FUN_140c13670(uint *param_1,uint param_2)

{
  int iVar1;
  uint *puVar2;
  uint uVar3;
  int iVar4;
  
  if (param_2 != 0) {
    uVar3 = param_1[0xf2];
    if ((uVar3 == 0) || (*param_1 < param_2)) {
      *(undefined4 *)((longlong)param_1 + 10) = 0;
      param_1[4] = 0;
      *(undefined2 *)(param_1 + 2) = 0;
      *(undefined2 *)((longlong)param_1 + 0xe) = 0;
      *param_1 = 0;
      *(undefined2 *)(param_1 + 6) = 0;
      param_1[0xed] = 0;
      param_1[0xf1] = 0;
      param_1[0xf2] = 0;
      param_1[0xf0] = 0;
      *(undefined2 *)(param_1 + 5) = 0x100;
      param_1[0xec] = 0xffffffff;
    }
    else {
      iVar4 = uVar3 - 1;
      if (-1 < iVar4) {
        do {
          puVar2 = (uint *)0x0;
          if (param_1[0xed] != 0) {
            iVar1 = param_1[0xec] - iVar4;
            if (iVar1 < 0) {
              if ((int)param_1[0xed] < (int)param_1[0xe8]) goto LAB_140c136de;
              iVar1 = iVar1 + param_1[0xe8];
            }
            puVar2 = param_1 + (longlong)iVar1 * 7 + 8;
          }
LAB_140c136de:
          if (param_2 <= *puVar2) {
            return;
          }
          uVar3 = uVar3 - 1;
          iVar4 = iVar4 + -1;
          param_1[0xf2] = uVar3;
          if (iVar4 < 0) {
            return;
          }
        } while( true );
      }
    }
  }
  return;
}

