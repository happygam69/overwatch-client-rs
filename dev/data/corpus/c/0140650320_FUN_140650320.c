
void FUN_140650320(longlong param_1,char param_2,undefined4 param_3,undefined4 param_4,
                  undefined8 param_5)

{
  double dVar1;
  double dVar2;
  longlong lVar3;
  undefined8 *puVar4;
  longlong *plVar5;
  longlong *plVar6;
  float fVar7;
  undefined8 in_stack_ffffffffffffffa8;
  uint uVar8;
  undefined8 in_stack_ffffffffffffffb0;
  undefined4 uVar9;
  undefined1 auStack_38 [48];
  
  uVar9 = (undefined4)((ulonglong)in_stack_ffffffffffffffb0 >> 0x20);
  uVar8 = (uint)((ulonglong)in_stack_ffffffffffffffa8 >> 0x20);
  if (*(int *)(param_1 + 0x698) == 0) {
    *(undefined8 *)(param_1 + 0x778) = 0;
    *(undefined4 *)(param_1 + 0x780) = 0;
    return;
  }
  if (param_2 != '\0') {
    lVar3 = func_0x000141bbe1b0();
    dVar1 = *(double *)(lVar3 + 0x40);
    dVar2 = *(double *)(param_1 + 0x778);
    puVar4 = (undefined8 *)FUN_140cacbf0(auStack_38,param_3,param_4);
    if (0x10 < *(uint *)((longlong)puVar4 + 0x14)) {
      puVar4 = (undefined8 *)*puVar4;
    }
    plVar6 = (longlong *)(param_1 + 0x660);
    if (0x10 < *(uint *)(param_1 + 0x674)) {
      plVar6 = (longlong *)*plVar6;
    }
    plVar5 = (longlong *)(param_1 + 0x688);
    if (0x10 < *(uint *)(param_1 + 0x69c)) {
      plVar5 = (longlong *)*plVar5;
    }
    fVar7 = (float)(dVar1 - dVar2) * 1000.0;
    lVar3 = 0;
    if ((9.223372e+18 <= fVar7) && (fVar7 = fVar7 - 9.223372e+18, fVar7 < 9.223372e+18)) {
      lVar3 = -0x8000000000000000;
    }
    FUN_141d188f0(plVar5,0,plVar6,0,(longlong)fVar7 + lVar3,CONCAT44(uVar9,2),puVar4);
    func_0x000141bb8ea0(auStack_38);
    *(undefined8 *)(param_1 + 0x778) = 0;
    *(undefined4 *)(param_1 + 0x780) = 0;
    return;
  }
  puVar4 = (undefined8 *)FUN_140cacbf0(auStack_38,param_3,param_4,param_5);
  if (0x10 < *(uint *)((longlong)puVar4 + 0x14)) {
    puVar4 = (undefined8 *)*puVar4;
  }
  plVar6 = (longlong *)(param_1 + 0x660);
  if (0x10 < *(uint *)(param_1 + 0x674)) {
    plVar6 = (longlong *)*plVar6;
  }
  plVar5 = (longlong *)(param_1 + 0x688);
  if (0x10 < *(uint *)(param_1 + 0x69c)) {
    plVar5 = (longlong *)*plVar5;
  }
  FUN_141d18730(plVar5,0,plVar6,0,(ulonglong)uVar8 << 0x20,puVar4);
  func_0x000141bb8ea0(auStack_38);
  *(undefined8 *)(param_1 + 0x778) = 0;
  *(undefined4 *)(param_1 + 0x780) = 0;
  return;
}

