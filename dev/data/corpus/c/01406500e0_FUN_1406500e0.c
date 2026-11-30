
void FUN_1406500e0(longlong param_1,byte param_2,undefined4 param_3,undefined4 param_4)

{
  longlong lVar1;
  undefined8 *puVar2;
  longlong *plVar3;
  longlong *plVar4;
  float fVar5;
  undefined1 auStack_38 [48];
  
  if (*(int *)(param_1 + 0x698) == 0) {
    *(undefined8 *)(param_1 + 0x778) = 0;
    *(undefined4 *)(param_1 + 0x780) = 0;
  }
  else {
    fVar5 = 0.0;
    if (0.0 < *(double *)(param_1 + 0x778)) {
      lVar1 = func_0x000141bbe1b0();
      fVar5 = (float)(*(double *)(lVar1 + 0x40) - *(double *)(param_1 + 0x778));
    }
    puVar2 = (undefined8 *)FUN_140cacbf0(auStack_38,param_3,param_4);
    if (0x10 < *(uint *)((longlong)puVar2 + 0x14)) {
      puVar2 = (undefined8 *)*puVar2;
    }
    plVar4 = (longlong *)(param_1 + 0x660);
    if (0x10 < *(uint *)(param_1 + 0x674)) {
      plVar4 = (longlong *)*plVar4;
    }
    plVar3 = (longlong *)(param_1 + 0x688);
    if (0x10 < *(uint *)(param_1 + 0x69c)) {
      plVar3 = (longlong *)*plVar3;
    }
    fVar5 = fVar5 * 1000.0;
    lVar1 = 0;
    if ((9.223372e+18 <= fVar5) && (fVar5 = fVar5 - 9.223372e+18, fVar5 < 9.223372e+18)) {
      lVar1 = -0x8000000000000000;
    }
    FUN_141d188f0(plVar3,0,plVar4,0,(longlong)fVar5 + lVar1,param_2 ^ 1,puVar2);
    func_0x000141bb8ea0(auStack_38);
    *(undefined8 *)(param_1 + 0x778) = 0;
    *(undefined4 *)(param_1 + 0x780) = 0;
  }
  return;
}

