
void FUN_140b3ed80(longlong param_1)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  longlong *plVar4;
  longlong lVar5;
  byte *pbVar6;
  ulonglong uVar7;
  undefined1 local_res18 [16];
  
  plVar4 = (longlong *)func_0x00014214dc70();
  lVar5 = (**(code **)(*plVar4 + 0x270))(plVar4);
  if (lVar5 != 0) {
    pbVar6 = (byte *)func_0x000140c4e290(local_res18);
    uVar7 = *(longlong *)(lVar5 + 0x160) + 0x3fa981c8e7192fa6;
    uVar7 = (uVar7 >> 0x1f | uVar7 << 0x21) ^ 0x8784b4333a580288;
    lVar5 = *(longlong *)
             ((uVar7 >> 0x29 | uVar7 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar6 * 8);
    if (lVar5 != 0) {
      uVar1 = *(undefined4 *)(lVar5 + 0x24);
      uVar2 = *(undefined4 *)(lVar5 + 0x28);
      uVar3 = *(undefined4 *)(lVar5 + 0x2c);
      *(undefined4 *)(param_1 + 0x1c0) = *(undefined4 *)(lVar5 + 0x20);
      *(undefined4 *)(param_1 + 0x1c4) = uVar1;
      *(undefined4 *)(param_1 + 0x1c8) = uVar2;
      *(undefined4 *)(param_1 + 0x1cc) = uVar3;
      FUN_140b497e0(param_1);
    }
  }
  return;
}

