
undefined1 FUN_140c128f0(longlong *param_1,int param_2)

{
  undefined8 *puVar1;
  int iVar2;
  longlong lVar3;
  char cVar4;
  undefined8 *puVar5;
  undefined8 *puVar6;
  
  iVar2 = (int)param_1[1];
  if (param_2 < iVar2) {
    FUN_1405a21c0((longlong)param_2 * 0x178 + *param_1,(longlong)(iVar2 - param_2));
  }
  else if (iVar2 < param_2) {
    if ((*(int *)((longlong)param_1 + 0xc) * 2 >> 1 < param_2) &&
       (cVar4 = FUN_1405a2650(param_1,param_2), cVar4 == '\0')) {
      return 0;
    }
    lVar3 = param_1[1];
    puVar5 = (undefined8 *)((longlong)(int)lVar3 * 0x178 + *param_1);
    if (puVar5 != puVar5 + (longlong)(param_2 - (int)lVar3) * 0x2f) {
      puVar6 = puVar5 + 2;
      do {
        puVar6[-2] = 0;
        puVar6[-1] = 0;
        *puVar6 = 0;
        *(undefined4 *)(puVar6 + 1) = 0;
        *(undefined1 *)((longlong)puVar6 + 0xc) = 0;
        puVar6[2] = 0;
        puVar6[3] = 0;
        puVar6[4] = 0;
        puVar6[5] = 0;
        puVar6[6] = 0;
        puVar6[7] = 0;
        puVar6[8] = 0;
        puVar6[9] = 0;
        puVar6[10] = 0;
        puVar6[0xe] = 0;
        puVar6[0xf] = 0;
        puVar6[0x10] = 0;
        puVar6[0x11] = 0;
        puVar6[0x12] = 0;
        puVar6[0x13] = 0;
        puVar6[0x14] = 0;
        puVar6[0x15] = 0;
        puVar6[0x16] = 0;
        puVar6[0x17] = 0;
        puVar6[0x18] = 0;
        puVar6[0x1c] = 0;
        puVar6[0x1d] = 0;
        puVar6[0x1e] = 0;
        puVar6[0x20] = 0;
        puVar6[0x21] = 0;
        puVar6[0x22] = 0;
        puVar6[0x23] = 0;
        puVar6[0x24] = 0;
        puVar6[0x25] = 0;
        puVar6[0x26] = 0;
        puVar6[0x27] = 0;
        puVar6[0x28] = 0;
        puVar6[0x29] = 0;
        puVar6[0x2a] = 0;
        puVar6[0x2b] = 0;
        puVar6[0xb] = 0;
        puVar6[0xc] = 0;
        puVar6[0xd] = 0;
        puVar6[0x19] = 0;
        puVar6[0x1a] = 0;
        puVar6[0x1b] = 0;
        puVar6[0x1f] = 0;
        *(undefined2 *)(puVar6 + 0x2c) = 0;
        *(undefined1 *)((longlong)puVar6 + 0x162) = 0;
        puVar1 = puVar6 + 0x2d;
        puVar6 = puVar6 + 0x2f;
      } while (puVar1 != puVar5 + (longlong)(param_2 - (int)lVar3) * 0x2f);
    }
  }
  *(int *)(param_1 + 1) = param_2;
  return 1;
}

