
void FUN_140caaf90(longlong *param_1)

{
  byte bVar1;
  byte *pbVar2;
  
  if ((char)param_1[4] != '\0') {
    (**(code **)(*param_1 + 0x20))
              (param_1,*(int *)((longlong)param_1 + 0x14) + 1,param_1 + 1,param_1 + 2);
    pbVar2 = (byte *)((ulonglong)*(uint *)((longlong)param_1 + 0x14) + param_1[1]);
    bVar1 = ('\x01' << (*(byte *)(param_1 + 4) & 0x1f)) - 1;
    *pbVar2 = ~bVar1 & *pbVar2 | *(byte *)((longlong)param_1 + 0x21) & bVar1;
    *(int *)((longlong)param_1 + 0x14) = *(int *)((longlong)param_1 + 0x14) + 1;
    *(undefined2 *)(param_1 + 4) = 0;
  }
  return;
}

