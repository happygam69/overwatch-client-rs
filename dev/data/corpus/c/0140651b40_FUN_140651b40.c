
void FUN_140651b40(longlong param_1,char param_2,undefined4 param_3,undefined4 param_4)

{
  double dVar1;
  double dVar2;
  longlong lVar3;
  undefined8 *puVar4;
  longlong *plVar5;
  float fVar6;
  undefined8 in_stack_ffffffffffffffa8;
  uint uVar7;
  undefined8 in_stack_ffffffffffffffb0;
  undefined4 uVar8;
  undefined1 auStack_38 [48];
  
  uVar8 = (undefined4)((ulonglong)in_stack_ffffffffffffffb0 >> 0x20);
  uVar7 = (uint)((ulonglong)in_stack_ffffffffffffffa8 >> 0x20);
  if (*(int *)(param_1 + 0x60) == 0) {
    *(undefined1 *)(param_1 + 0x2ea) = 0;
    *(undefined8 *)(param_1 + 0x2f0) = 0;
    return;
  }
  if (param_2 != '\0') {
    lVar3 = func_0x000141bbe1b0();
    dVar1 = *(double *)(lVar3 + 0x40);
    dVar2 = *(double *)(param_1 + 0x2f0);
    puVar4 = (undefined8 *)FUN_140cacbf0(auStack_38,param_3,param_4,&DAT_142f7aa00);
    if (0x10 < *(uint *)((longlong)puVar4 + 0x14)) {
      puVar4 = (undefined8 *)*puVar4;
    }
    plVar5 = (longlong *)(param_1 + 0x50);
    if (0x10 < *(uint *)(param_1 + 100)) {
      plVar5 = (longlong *)*plVar5;
    }
    fVar6 = (float)(dVar1 - dVar2) * 1000.0;
    lVar3 = 0;
    if ((9.223372e+18 <= fVar6) && (fVar6 = fVar6 - 9.223372e+18, fVar6 < 9.223372e+18)) {
      lVar3 = -0x8000000000000000;
    }
    FUN_141d188f0(plVar5,2,0,0,(longlong)fVar6 + lVar3,CONCAT44(uVar8,2),puVar4);
    func_0x000141bb8ea0(auStack_38);
    *(undefined8 *)(param_1 + 0x2f0) = 0;
    *(undefined1 *)(param_1 + 0x2ea) = 0;
    return;
  }
  puVar4 = (undefined8 *)FUN_140cacbf0(auStack_38,param_3,param_4,&DAT_142f7aa00);
  if (0x10 < *(uint *)((longlong)puVar4 + 0x14)) {
    puVar4 = (undefined8 *)*puVar4;
  }
  plVar5 = (longlong *)(param_1 + 0x50);
  if (0x10 < *(uint *)(param_1 + 100)) {
    plVar5 = (longlong *)*plVar5;
  }
  FUN_141d18730(plVar5,2,0,0,(ulonglong)uVar7 << 0x20,puVar4);
  func_0x000141bb8ea0(auStack_38);
  *(undefined1 *)(param_1 + 0x2ea) = 0;
  *(undefined8 *)(param_1 + 0x2f0) = 0;
  return;
}

