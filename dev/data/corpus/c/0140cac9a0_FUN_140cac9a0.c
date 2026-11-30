
void FUN_140cac9a0(longlong param_1)

{
  longlong lVar1;
  byte *pbVar2;
  ulonglong uVar3;
  undefined1 local_res8 [8];
  
  uVar3 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  *(undefined8 *)(param_1 + 0x58) = 0;
  uVar3 = (uVar3 >> 0x22 | uVar3 * 0x40000000) ^ 0xe1379e3cb308170d;
  lVar1 = *(longlong *)((uVar3 >> 0x2b | uVar3 << 0x15) + 0x28);
  pbVar2 = (byte *)func_0x000140c29b00(local_res8);
  uVar3 = *(longlong *)((lVar1 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914469) +
          0x3fa981c8e7192fa6;
  uVar3 = (uVar3 >> 0x1f | uVar3 << 0x21) ^ 0x8784b4333a580288;
  FUN_140c29110(*(undefined8 *)
                 ((uVar3 >> 0x29 | uVar3 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar2 * 8),
                param_1,0,param_1 + 0x60);
  return;
}

