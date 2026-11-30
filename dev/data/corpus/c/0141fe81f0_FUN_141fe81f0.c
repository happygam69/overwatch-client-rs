
// WARNING: Removing unreachable block (ram,0x000141c23473)

undefined8 FUN_141fe81f0(longlong param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  undefined8 *puVar3;
  uint uVar4;
  int iVar5;
  undefined8 unaff_RDI;
  longlong lVar6;
  
  uVar4 = *(uint *)(param_1 + 0x10);
  iVar5 = 0;
  if (0 < (int)uVar4) {
    lVar6 = 0;
    do {
      puVar3 = *(undefined8 **)(lVar6 + *(longlong *)(param_1 + 0x18));
      while (puVar3 != (undefined8 *)0x0) {
        puVar1 = (undefined8 *)*puVar3;
        if (*(int *)(param_1 + 0xc) == 2) {
          (**(code **)(*(longlong *)(param_1 + 0x20) + 0x40))(param_1 + 0x20,puVar3[1]);
        }
        (**(code **)(*(longlong *)(param_1 + 0x88) + 0x58))(param_1 + 0x88,puVar3);
        puVar3 = puVar1;
      }
      uVar4 = *(uint *)(param_1 + 0x10);
      iVar5 = iVar5 + 1;
      lVar6 = lVar6 + 8;
    } while (iVar5 < (int)uVar4);
  }
  uVar2 = *(undefined8 *)(param_1 + 0x18);
  *(undefined4 *)(param_1 + 0x14) = 0;
  if ((uVar4 & 0x1fffffff) != 0) {
    FUN_142efe950(uVar2,0,uVar4 << 3,param_4,unaff_RDI);
  }
  return uVar2;
}

