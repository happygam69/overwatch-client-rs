
void FUN_140651880(longlong param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  longlong lVar1;
  undefined8 *puVar2;
  longlong *plVar3;
  float fVar4;
  undefined8 in_stack_ffffffffffffff98;
  undefined4 uVar5;
  undefined8 in_stack_ffffffffffffffa0;
  undefined4 uVar6;
  undefined1 auStack_48 [64];
  
  uVar5 = (undefined4)((ulonglong)in_stack_ffffffffffffff98 >> 0x20);
  uVar6 = (undefined4)((ulonglong)in_stack_ffffffffffffffa0 >> 0x20);
  if (*(int *)(param_1 + 0x60) == 0) {
    *(undefined1 *)(param_1 + 0x2ea) = 0;
    *(undefined8 *)(param_1 + 0x2f0) = 0;
    return;
  }
  fVar4 = 0.0;
  if (0.0 < *(double *)(param_1 + 0x2f0)) {
    lVar1 = func_0x000141bbe1b0();
    fVar4 = (float)(*(double *)(lVar1 + 0x40) - *(double *)(param_1 + 0x2f0));
    if (fVar4 != 0.0) {
      puVar2 = (undefined8 *)FUN_140cacbf0(auStack_48,param_3,param_4,&DAT_142f7aa00);
      if (0x10 < *(uint *)((longlong)puVar2 + 0x14)) {
        puVar2 = (undefined8 *)*puVar2;
      }
      plVar3 = (longlong *)(param_1 + 0x50);
      if (0x10 < *(uint *)(param_1 + 100)) {
        plVar3 = (longlong *)*plVar3;
      }
      fVar4 = fVar4 * 1000.0;
      lVar1 = 0;
      if ((9.223372e+18 <= fVar4) && (fVar4 = fVar4 - 9.223372e+18, fVar4 < 9.223372e+18)) {
        lVar1 = -0x8000000000000000;
      }
      FUN_141d188f0(plVar3,2,0,0,(longlong)fVar4 + lVar1,
                    CONCAT44(uVar6,param_2) & 0xffffffff000000ff ^ 1,puVar2);
      goto LAB_1406519f8;
    }
  }
  puVar2 = (undefined8 *)FUN_140cacbf0(auStack_48,param_3,param_4,&DAT_142f7aa00);
  if (0x10 < *(uint *)((longlong)puVar2 + 0x14)) {
    puVar2 = (undefined8 *)*puVar2;
  }
  plVar3 = (longlong *)(param_1 + 0x50);
  if (0x10 < *(uint *)(param_1 + 100)) {
    plVar3 = (longlong *)*plVar3;
  }
  fVar4 = fVar4 * 1000.0;
  if (9.223372e+18 <= fVar4) {
    fVar4 = fVar4 - 9.223372e+18;
  }
  FUN_141d18730(plVar3,2,0,0,CONCAT44(uVar5,(int)(longlong)fVar4),puVar2);
LAB_1406519f8:
  func_0x000141bb8ea0(auStack_48);
  *(undefined1 *)(param_1 + 0x2ea) = 0;
  *(undefined8 *)(param_1 + 0x2f0) = 0;
  return;
}

