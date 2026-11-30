
void FUN_140650540(longlong param_1)

{
  longlong lVar1;
  undefined1 uVar2;
  byte *pbVar3;
  ulonglong uVar4;
  undefined1 local_res8 [8];
  
  uVar4 = *(longlong *)(param_1 + 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481;
  if (uVar4 != 0) {
    pbVar3 = (byte *)func_0x0001407eebd0(local_res8);
    uVar4 = *(longlong *)(uVar4 + 0x160) + 0x3fa981c8e7192fa6;
    uVar4 = (uVar4 >> 0x1f | uVar4 << 0x21) ^ 0x8784b4333a580288;
    lVar1 = *(longlong *)
             ((uVar4 >> 0x29 | uVar4 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar3 * 8);
    if (lVar1 != 0) {
      uVar2 = func_0x000140bc8de0(param_1);
      FUN_1407eeac0(lVar1,uVar2);
    }
  }
  return;
}

