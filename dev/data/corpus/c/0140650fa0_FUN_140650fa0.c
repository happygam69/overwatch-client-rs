
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140650fa0(undefined8 param_1,uint param_2)

{
  char cVar1;
  int iVar2;
  undefined8 uVar3;
  int iVar4;
  longlong *plVar5;
  uint uVar6;
  ulonglong uVar7;
  ulonglong uVar8;
  float fVar9;
  float fVar10;
  undefined1 auStack_78 [32];
  undefined1 auStack_58 [32];
  undefined1 auStack_38 [48];
  
  func_0x000141bb8e80(auStack_58);
  uVar7 = 0;
  uVar8 = uVar7;
  if (param_2 != 0) {
    fVar9 = (float)FUN_1426ce600((float)param_2);
    iVar4 = (int)(fVar9 * 0.43429446);
    iVar2 = iVar4 + 1;
    if (fVar9 * 0.43429446 <= (float)iVar4) {
      iVar2 = iVar4;
    }
    fVar9 = (float)((int)(float)iVar2 - 1);
    if (fVar9 <= 0.0) {
      fVar9 = 0.0;
    }
    fVar9 = (float)FUN_1426cea00(0x41200000,fVar9);
    fVar10 = (float)param_2 / fVar9;
    iVar4 = (int)fVar10;
    iVar2 = iVar4 + 1;
    if (fVar10 <= (float)iVar4) {
      iVar2 = iVar4;
    }
    uVar8 = (longlong)((float)iVar2 * fVar9);
  }
  if (DAT_1438528db != '\0') {
    if ((_DAT_1438528d8 & 0xffffff) != 0) {
      do {
        uVar6 = (uint)uVar7 + 1;
        (&DAT_1438528dc)[uVar7] = (&DAT_1438528dc)[uVar7] ^ (&DAT_1438528d0)[(uint)uVar7 & 7];
        uVar7 = (ulonglong)uVar6;
      } while (uVar6 < (_DAT_1438528d8 & 0xffffff));
    }
    _DAT_1438528d8 = _DAT_1438528d8 & 0xffffff;
  }
  FUN_141bb96d0(auStack_58,&DAT_1438528dc,uVar8);
  func_0x000141bb8e80(auStack_78);
  plVar5 = (longlong *)
           ((_DAT_1439aef78 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0);
  if ((plVar5 != (longlong *)0x0) && (cVar1 = (**(code **)(*plVar5 + 0x68))(), cVar1 == '\0')) {
    uVar3 = FUN_141b1c280(auStack_38,0xde00000000047cf,auStack_58,1);
    FUN_141bba790(auStack_78,uVar3);
    func_0x000141bb8ea0(auStack_38);
  }
  FUN_14064fd50(auStack_78);
  func_0x000141bb8ea0(auStack_78);
  func_0x000141bb8ea0(auStack_58);
  return;
}

