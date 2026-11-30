
ulonglong FUN_140cab2a0(longlong *param_1,int param_2)

{
  uint uVar1;
  ulonglong uVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  uint uVar5;
  undefined4 uVar6;
  uint uVar7;
  undefined4 *puVar8;
  
  puVar8 = (undefined4 *)&DAT_143872b08;
  uVar7 = 0;
  do {
    uVar1 = *(uint *)((longlong)param_1 + 0x1c);
    uVar6 = *puVar8;
    if (uVar1 < *(uint *)(param_1 + 3)) {
      uVar2 = param_1[1];
      *(uint *)((longlong)param_1 + 0x1c) = uVar1 + 1;
      uVar5 = uVar1 + 1 >> 6;
      if ((uVar1 >> 6 != uVar5) && (uVar5 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
        param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar5 * 8);
      }
      if ((uVar2 >> ((byte)uVar1 & 0x3f) & 1) != 0) goto LAB_140cab317;
    }
    uVar7 = uVar7 + 1;
    puVar8 = puVar8 + 1;
  } while (uVar7 < 2);
  uVar6 = 0x20;
LAB_140cab317:
  uVar2 = FUN_1406232f0(param_1,uVar6);
  uVar3 = (ulonglong)(longlong)(param_2 + -1) >> 1;
  uVar3 = ((longlong)(param_2 + -1) * 2 ^ uVar3) & 0xaaaaaaaaaaaaaaaa ^ uVar3;
  uVar4 = uVar3 >> 2;
  uVar4 = (uVar3 * 4 ^ uVar4) & 0xcccccccccccccccc ^ uVar4;
  uVar3 = uVar4 >> 4;
  uVar3 = (uVar4 << 4 ^ uVar3) & 0xf0f0f0f0f0f0f0f0 ^ uVar3;
  return (ulonglong)(((uint)(uVar3 << 0x10) ^ (uint)uVar3 & 0xf000) & 0xfff000) << 0x24 |
         uVar2 & 0xffffffff;
}

