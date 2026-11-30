// MoverWishUpdate @ 0x140ca5940 (v2b 0x7ff7c59c5940), extent 0xca5940-0xca5a87
// signature: undefined MoverWishUpdate(void)
// Fetched from the Ghidra bridge; do not hand-edit the body.


void MoverWishUpdate(longlong param_1)

{
  longlong lVar1;
  undefined8 uVar2;
  float *pfVar3;
  float *pfVar4;
  ulonglong uVar5;
  undefined4 local_58;
  undefined4 uStack_54;
  undefined4 uStack_50;
  undefined4 uStack_4c;
  float local_48;
  float fStack_44;
  float fStack_40;
  float fStack_3c;
  undefined1 local_38 [16];
  undefined1 local_28 [16];
  
  lVar1 = param_1 + 0x10d0;
  local_58 = *(undefined4 *)(param_1 + 0x1140);
  uStack_54 = *(undefined4 *)(param_1 + 0x1144);
  uStack_50 = *(undefined4 *)(&DAT_00001148 + param_1);
  uStack_4c = *(undefined4 *)(param_1 + 0x114c);
  if (*(char *)(param_1 + 0x1a77) == '\0') {
    uVar2 = FUN_140c9f000(lVar1);
  }
  else {
    uVar2 = *(undefined8 *)(param_1 + 0x19b0);
  }
  uVar5 = ((ulonglong)(&DAT_1e2421a4798a328 + *(longlong *)(param_1 + 8)) >> 0x22 |
          (longlong)(&DAT_1e2421a4798a328 + *(longlong *)(param_1 + 8)) * 0x40000000) ^
          0xe1379e3cb308170d;
  FUN_140cb5350(&local_58,&DAT_00001520 + param_1,*(undefined4 *)(param_1 + 0x1524),
                (*(longlong *)((uVar5 >> 0x2b | uVar5 << 0x15) + 0x28) + 0x8de7b99822d387dfU ^
                0x8ef3269b22f53799) + 0xb9e8ebfc25914309,uVar2);
  *(undefined4 *)(param_1 + 0x1140) = local_58;
  *(undefined4 *)(param_1 + 0x1144) = uStack_54;
  *(undefined4 *)(&DAT_00001148 + param_1) = uStack_50;
  *(undefined4 *)(param_1 + 0x114c) = uStack_4c;
  uVar5 = ((ulonglong)(&DAT_1e2421a4798a328 + *(longlong *)(param_1 + 8)) >> 0x22 |
          (longlong)(&DAT_1e2421a4798a328 + *(longlong *)(param_1 + 8)) * 0x40000000) ^
          0xe1379e3cb308170d;
  uVar5 = uVar5 >> 0x2b | uVar5 << 0x15;
  FUN_140c9a640(lVar1,uVar5,
                (*(longlong *)(uVar5 + 0x28) + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) +
                0xb9e8ebfc25914309,*(undefined4 *)(param_1 + 0xe4));
  pfVar3 = (float *)FUN_140c9f300(lVar1,local_38);
  pfVar4 = (float *)FUN_140c9f110(lVar1,local_28);
  local_48 = *pfVar3 - *pfVar4;
  fStack_44 = pfVar3[1] - pfVar4[1];
  fStack_40 = pfVar3[2] - pfVar4[2];
  fStack_3c = pfVar3[3] - pfVar4[3];
  FUN_140ca2740(lVar1,&local_48);
  return;
}

