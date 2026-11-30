
// The MDLC chunk deserializer: the material list (copies the header, memcpy's the material values)

undefined8 * MdlcMaterialRead(undefined8 *param_1,undefined8 *param_2)

{
  longlong lVar1;
  byte bVar2;
  ushort uVar3;
  int iVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined8 uVar8;
  undefined1 uVar9;
  ulonglong uVar10;
  
  uVar8 = param_1[3];
  param_2[8] = param_1[2];
  param_2[9] = uVar8;
  uVar5 = *(undefined4 *)((longlong)param_1 + 0x24);
  uVar6 = *(undefined4 *)(param_1 + 5);
  uVar7 = *(undefined4 *)((longlong)param_1 + 0x2c);
  *(undefined4 *)(param_2 + 10) = *(undefined4 *)(param_1 + 4);
  *(undefined4 *)((longlong)param_2 + 0x54) = uVar5;
  *(undefined4 *)(param_2 + 0xb) = uVar6;
  *(undefined4 *)((longlong)param_2 + 0x5c) = uVar7;
  uVar5 = *(undefined4 *)((longlong)param_1 + 0x34);
  uVar6 = *(undefined4 *)(param_1 + 7);
  uVar7 = *(undefined4 *)((longlong)param_1 + 0x3c);
  *(undefined4 *)(param_2 + 0xc) = *(undefined4 *)(param_1 + 6);
  *(undefined4 *)((longlong)param_2 + 100) = uVar5;
  *(undefined4 *)(param_2 + 0xd) = uVar6;
  *(undefined4 *)((longlong)param_2 + 0x6c) = uVar7;
  *(undefined4 *)(param_2 + 0xe) = *(undefined4 *)(param_1 + 8);
  *(undefined4 *)((longlong)param_2 + 0x84) = *(undefined4 *)(param_1 + 10);
  *(undefined4 *)(param_2 + 0x11) = *(undefined4 *)((longlong)param_1 + 0x54);
  *(undefined4 *)((longlong)param_2 + 0x8c) = *(undefined4 *)(param_1 + 0xb);
  *(undefined4 *)(param_2 + 0x12) = *(undefined4 *)((longlong)param_1 + 0x5c);
  *(undefined4 *)((longlong)param_2 + 0x94) = *(undefined4 *)(param_1 + 0xc);
  *(undefined4 *)(param_2 + 0x13) = *(undefined4 *)((longlong)param_1 + 100);
  *(undefined1 *)(param_2 + 0x15) = *(undefined1 *)((longlong)param_1 + 0x6c);
  *(undefined1 *)((longlong)param_2 + 0xaa) = *(undefined1 *)(param_1 + 0xf);
  *(undefined1 *)((longlong)param_2 + 0xab) = *(undefined1 *)((longlong)param_1 + 0x79);
  bVar2 = *(byte *)((longlong)param_1 + 0x6b);
  if (bVar2 == 0) {
    uVar9 = 0;
  }
  else {
    iVar4 = 0;
    if (bVar2 != 0) {
      for (; (bVar2 >> iVar4 & 1) == 0; iVar4 = iVar4 + 1) {
      }
    }
    uVar9 = 0xff;
    if (bVar2 != 0) {
      uVar9 = (char)iVar4;
    }
  }
  *(undefined1 *)((longlong)param_2 + 0xa9) = uVar9;
  uVar10 = (longlong)param_2 + 0xb7U & 0xfffffffffffffff8;
  *(undefined2 *)((longlong)param_2 + 0x9c) = *(undefined2 *)(param_1 + 0xd);
  *(undefined1 *)((longlong)param_2 + 0xac) = *(undefined1 *)((longlong)param_1 + 0x6a);
  param_2[0x14] = param_1[0xe];
  *(undefined4 *)(param_2 + 0x10) = 0;
  param_2[7] = uVar10;
  uVar3 = *(ushort *)(param_1 + 0xd);
  func_0x000141c232f0(uVar10,param_1[1],(ulonglong)uVar3 * 8);
  lVar1 = (ulonglong)uVar3 * 8 + uVar10;
  param_2[6] = lVar1;
  func_0x000141c232f0(lVar1,*param_1,(ulonglong)*(byte *)((longlong)param_1 + 0x6a) << 2);
  *param_2 = 0;
  param_2[1] = 0;
  param_2[2] = 0;
  param_2[3] = 0;
  param_2[4] = 0;
  param_2[5] = 0;
  return param_2;
}

