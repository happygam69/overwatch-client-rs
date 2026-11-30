
ulonglong FUN_141fe89a0(longlong param_1,undefined8 param_2,int param_3)

{
  longlong lVar1;
  int iVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  ulonglong *puVar5;
  undefined8 local_res8;
  
  local_res8 = param_2;
  lVar1 = func_0x000140608b80(param_1 + 0x160,&local_res8);
  if (lVar1 != 0) {
    puVar5 = (ulonglong *)(lVar1 + 0x28);
    iVar2 = 0;
    if (*(ushort *)(lVar1 + 0x24) != 0) {
      do {
        uVar4 = (*puVar5 & 0xfff000000000000) << 3;
        uVar4 = ((*puVar5 & 0xffff000000000000) * 0x20 ^ uVar4) & 0xaaaaaaaaaaaaaaaa ^ uVar4;
        uVar3 = uVar4 >> 2;
        uVar3 = (uVar4 * 4 ^ uVar3) & 0xcccccccccccccccc ^ uVar3;
        uVar3 = (uVar3 & 0xf0f0f0f0f0f0f0f) << 4 ^ uVar3 >> 4;
        if ((int)((((uint)(byte)(uVar3 >> 0x38) | ((uint)(uVar3 >> 0x20) & 0xff0000) >> 8) + 1) *
                 0x100000) >> 0x14 == param_3) {
          return puVar5[1];
        }
        iVar2 = iVar2 + 1;
        puVar5 = puVar5 + 4;
      } while (iVar2 < (int)(uint)*(ushort *)(lVar1 + 0x24));
    }
  }
  return 0;
}

