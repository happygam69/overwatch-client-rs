
uint * FUN_140cb0640(uint *param_1,undefined8 *param_2,longlong param_3)

{
  uint *puVar1;
  uint uVar2;
  int iVar3;
  longlong lVar4;
  uint *puVar5;
  
  if (param_1 != param_1 + param_3 * 0x84) {
    puVar5 = param_1 + 3;
    do {
      puVar5[-1] = 0;
      *puVar5 = 0x80000020;
      *(uint **)(puVar5 + -3) = puVar5 + 1;
      uVar2 = *(uint *)((longlong)param_2 + 0xc);
      iVar3 = *(int *)(param_2 + 1);
      if ((int)uVar2 < 0) {
        if ((iVar3 < 0x21) ||
           (lVar4 = func_0x000141c23490(&PTR_PTR_143a01d18,iVar3 << 4,1), lVar4 == 0)) {
          lVar4 = *(longlong *)(puVar5 + -3);
        }
                    // WARNING: Subroutine does not return
        FUN_142efe2b0(lVar4,*param_2,(longlong)*(int *)(param_2 + 1) << 4);
      }
      if ((0 < iVar3) || (0x40 < (int)(uVar2 * 2))) {
        *puVar5 = uVar2 & 0x7fffffff | 0x80000000;
        puVar5[-1] = *(uint *)(param_2 + 1);
        *(undefined8 *)(puVar5 + -3) = *param_2;
        *puVar5 = uVar2 & 0x7fffffff;
        *(uint *)((longlong)param_2 + 0xc) = *(uint *)((longlong)param_2 + 0xc) & 0x80000000;
        *param_2 = 0;
        *(undefined4 *)(param_2 + 1) = 0;
      }
      puVar1 = puVar5 + 0x81;
      puVar5 = puVar5 + 0x84;
      param_2 = param_2 + 0x42;
    } while (puVar1 != param_1 + param_3 * 0x84);
  }
  return param_1;
}

