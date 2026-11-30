
void FUN_140653490(longlong param_1,longlong param_2)

{
  longlong lVar1;
  char cVar2;
  byte *pbVar3;
  undefined8 uVar4;
  ulonglong uVar5;
  longlong *plVar6;
  longlong *plVar7;
  undefined1 auStackX_10 [8];
  
  if (param_2 != 0) {
    plVar7 = (longlong *)(*(longlong *)(param_1 + -0x10) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481)
    ;
    cVar2 = (**(code **)(*plVar7 + 8))(plVar7,&DAT_143b7ab70);
    plVar6 = (longlong *)0x0;
    if (cVar2 != '\0') {
      plVar6 = plVar7;
    }
    pbVar3 = (byte *)func_0x0001407d66b0(auStackX_10);
    uVar5 = (plVar6[0x2c] + 0x3fa981c8e7192fa6U >> 0x1f | plVar6[0x2c] + 0x3fa981c8e7192fa6U << 0x21
            ) ^ 0x8784b4333a580288;
    lVar1 = *(longlong *)
             (*(longlong *)
               ((uVar5 >> 0x29 | uVar5 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar3 * 8) +
             0x18);
    plVar6 = (longlong *)(lVar1 + 0x150);
    if (lVar1 == 0) {
      plVar6 = (longlong *)0x0;
    }
    if (plVar6 != (longlong *)0x0) {
      uVar4 = FUN_14054a780(param_2);
      FUN_1407d6640(plVar6 + 3,uVar4);
    }
  }
  return;
}

