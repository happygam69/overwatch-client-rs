
undefined4 * FUN_140ca7ac0(longlong param_1,undefined4 *param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined8 uVar4;
  ulonglong uVar5;
  
  uVar1 = param_3[1];
  uVar2 = param_3[2];
  uVar3 = param_3[3];
  *param_2 = *param_3;
  param_2[1] = uVar1;
  param_2[2] = uVar2;
  param_2[3] = uVar3;
  if (*(char *)(param_1 + 0x1a77) == '\0') {
    uVar4 = FUN_140c9f000(param_1 + 0x10d0);
  }
  else {
    uVar4 = *(undefined8 *)(param_1 + 0x19b0);
  }
  uVar5 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar5 = (uVar5 >> 0x22 | uVar5 * 0x40000000) ^ 0xe1379e3cb308170d;
  FUN_140cb5700(param_2,param_1 + 0x1520,*(undefined4 *)(param_1 + 0x1524),
                (*(longlong *)((uVar5 >> 0x2b | uVar5 << 0x15) + 0x28) + 0x8de7b99822d387dfU ^
                0x8ef3269b22f53799) + 0xb9e8ebfc25914309,uVar4);
  return param_2;
}

