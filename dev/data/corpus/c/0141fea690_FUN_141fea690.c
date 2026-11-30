
void FUN_141fea690(longlong param_1,ulonglong *param_2,char param_3,char param_4,byte *param_5,
                  undefined1 *param_6)

{
  longlong lVar1;
  undefined8 *puVar2;
  ulonglong uVar3;
  uint uVar4;
  ulonglong uVar5;
  
  if (*(int *)(param_1 + 0x74) != 0) {
    uVar3 = *param_2;
    uVar5 = uVar3 * 0x200000 + ~uVar3;
    uVar5 = (uVar5 >> 0x18 ^ uVar5) * 0x109;
    uVar5 = (uVar5 >> 0xe ^ uVar5) * 0x15;
    if (*(int *)(param_1 + 0x70) == 0) {
      uVar4 = 0;
    }
    else {
      uVar4 = ((uint)(uVar5 >> 0x1c) ^ (uint)uVar5) * -0x7fffffff & *(int *)(param_1 + 0x70) - 1U;
    }
    for (puVar2 = *(undefined8 **)(*(longlong *)(param_1 + 0x78) + (longlong)(int)uVar4 * 8);
        puVar2 != (undefined8 *)0x0; puVar2 = (undefined8 *)*puVar2) {
      if (puVar2[3] == uVar3) {
        lVar1 = puVar2[1];
        if (lVar1 != 0) {
          *param_6 = 0;
          *param_5 = 0;
          if ((*(char *)(lVar1 + 0x20) != '\0') && (param_3 == '\0')) {
            *param_5 = 1;
            *(undefined1 *)(lVar1 + 0x20) = 0;
          }
          if (*(char *)(lVar1 + 0x21) == '\0') {
            return;
          }
          if (param_4 != '\0') {
            return;
          }
          *param_5 = (byte)param_2[1] >> 7;
          *param_6 = 1;
          *(undefined1 *)(lVar1 + 0x21) = 0;
          return;
        }
        break;
      }
    }
  }
  puVar2 = (undefined8 *)
           (**(code **)(*(longlong *)(param_1 + 0x90) + 0x30))((longlong *)(param_1 + 0x90),0x28,8);
  *(char *)(puVar2 + 4) = param_3;
  *(char *)((longlong)puVar2 + 0x21) = param_4;
  *param_5 = 1;
  *param_6 = 1;
  *(undefined4 *)(param_1 + 0x6c) = 1;
  uVar3 = *param_2;
  puVar2[3] = uVar3;
  *puVar2 = 0;
  puVar2[1] = puVar2;
  uVar3 = uVar3 * 0x200000 + ~uVar3;
  uVar3 = (uVar3 >> 0x18 ^ uVar3) * 0x109;
  uVar3 = (uVar3 >> 0xe ^ uVar3) * 0x15;
  puVar2[2] = (uVar3 >> 0x1c ^ uVar3) * 0x80000001;
  FUN_141aeae50(param_1 + 0x60,puVar2);
  return;
}

