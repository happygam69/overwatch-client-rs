
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140b3e8e0(longlong param_1)

{
  longlong lVar1;
  longlong lVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined1 uVar6;
  longlong *plVar7;
  longlong lVar8;
  byte *pbVar9;
  ulonglong uVar10;
  undefined1 auStackX_18 [8];
  undefined1 auStackX_20 [8];
  longlong lStack_48;
  longlong lStack_40;
  undefined8 uStack_38;
  undefined8 uStack_30;
  
  plVar7 = (longlong *)func_0x00014214dc70();
  lVar8 = (**(code **)(*plVar7 + 0x270))(plVar7);
  if (lVar8 != 0) {
    pbVar9 = (byte *)func_0x000140c4e290(auStackX_18);
    lVar2 = _DAT_143b7f410;
    uVar10 = *(longlong *)(lVar8 + 0x160) + 0x3fa981c8e7192fa6;
    uVar10 = (uVar10 >> 0x1f | uVar10 << 0x21) ^ 0x8784b4333a580288;
    lVar8 = *(longlong *)
             ((uVar10 >> 0x29 | uVar10 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar9 * 8);
    if ((lVar8 != 0) && (lVar1 = *(longlong *)(_DAT_143b796a8 + 0x40), lVar1 != 0)) {
      pbVar9 = (byte *)func_0x0001407ebef0(auStackX_20);
      uVar10 = *(longlong *)(lVar2 + 0x160) + 0x3fa981c8e7192fa6;
      uVar10 = (uVar10 >> 0x1f | uVar10 << 0x21) ^ 0x8784b4333a580288;
      lVar2 = *(longlong *)
               ((uVar10 >> 0x29 | uVar10 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar9 * 8);
      if (lVar2 != 0) {
        uStack_30 = 0;
        lStack_48 = 0;
        lStack_40 = 0;
        uStack_38 = 0;
        FUN_140b46ab0(param_1 + 0x1d8,&lStack_48);
        *(undefined4 *)(param_1 + 0x1f0) = (undefined4)uStack_30;
        *(undefined8 *)(param_1 + 0x1e8) = uStack_38;
        if ((lStack_48 != 0) && (-1 < lStack_40)) {
          func_0x000140578190(&PTR_PTR_143a01d18);
        }
        uVar3 = *(undefined4 *)(lVar8 + 0x24);
        uVar4 = *(undefined4 *)(lVar8 + 0x28);
        uVar5 = *(undefined4 *)(lVar8 + 0x2c);
        *(undefined4 *)(param_1 + 0x1c0) = *(undefined4 *)(lVar8 + 0x20);
        *(undefined4 *)(param_1 + 0x1c4) = uVar3;
        *(undefined4 *)(param_1 + 0x1c8) = uVar4;
        *(undefined4 *)(param_1 + 0x1cc) = uVar5;
        uVar6 = func_0x0001406ab390(lVar1);
        FUN_1407eb740(lVar2,param_1 + 0x1c0,uVar6);
        uVar10 = FUN_141c4efa0();
        *(double *)(param_1 + 0x1d0) = (double)uVar10 * _DAT_14415f7f8 - _DAT_14415f7c0;
      }
    }
  }
  return;
}

