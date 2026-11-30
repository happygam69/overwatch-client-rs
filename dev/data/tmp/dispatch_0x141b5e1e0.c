
// The model asset's sizing pass: per-tag version gate (MDLC 0x165, MRNM 0x1f, mskl 0x20, LCOM 0x14,
// MESD 2, HTLC 0x18, MSTU 2), returns 7/6 on a mismatch and the chunk's runtime size

undefined8 ModelChunkSize(longlong param_1,uint *param_2)

{
  uint *puVar1;
  uint uVar2;
  int iVar3;
  longlong lVar4;
  
  uVar2 = *param_2;
  puVar1 = param_2 + 4;
  if (uVar2 < 0x4d4f434d) {
    if (uVar2 == 0x4d4f434c) {
      if (*(short *)((longlong)param_2 + 0xe) != 0x14) {
        return 7;
      }
      *(uint **)(param_1 + 0x28) = param_2;
      lVar4 = *(longlong *)(param_2 + 6) + (longlong)puVar1;
      if (*(longlong *)(param_2 + 6) == 0) {
        lVar4 = 0;
      }
      *(longlong *)(param_2 + 6) = lVar4;
      lVar4 = *(longlong *)(param_2 + 8) + (longlong)puVar1;
      if (*(longlong *)(param_2 + 8) == 0) {
        lVar4 = 0;
      }
      *(longlong *)(param_2 + 8) = lVar4;
      iVar3 = func_0x000141b88ef0(puVar1);
      *(int *)(param_1 + 0x54) = iVar3;
    }
    else {
      if (uVar2 == 0x434c5448) {
        if (*(short *)((longlong)param_2 + 0xe) != 0x18) {
          return 7;
        }
        *(uint **)(param_1 + 0x38) = param_2;
        uVar2 = param_2[1];
        *(uint *)(param_1 + 0x5c) = uVar2;
        *(int *)(param_1 + 8) = *(int *)(param_1 + 8) + (uVar2 + 0xf & 0xfffffff0);
        iVar3 = *(int *)(param_1 + 8);
        goto LAB_141b5e3aa;
      }
      if (uVar2 != 0x4d444c43) {
        if (uVar2 != 0x4d455344) {
          return 6;
        }
        if (*(short *)((longlong)param_2 + 0xe) != 2) {
          return 7;
        }
        *(uint **)(param_1 + 0x30) = param_2;
        uVar2 = param_2[1];
        *(uint *)(param_1 + 0x58) = uVar2;
        *(int *)(param_1 + 8) = *(int *)(param_1 + 8) + (uVar2 + 0xf & 0xfffffff0);
        iVar3 = *(int *)(param_1 + 8);
        goto LAB_141b5e3aa;
      }
      if (*(short *)((longlong)param_2 + 0xe) != 0x165) {
        return 7;
      }
      *(uint **)(param_1 + 0x10) = param_2;
      lVar4 = *(longlong *)puVar1 + (longlong)puVar1;
      if (*(longlong *)puVar1 == 0) {
        lVar4 = 0;
      }
      *(longlong *)puVar1 = lVar4;
      lVar4 = *(longlong *)(param_2 + 6) + (longlong)puVar1;
      if (*(longlong *)(param_2 + 6) == 0) {
        lVar4 = 0;
      }
      *(longlong *)(param_2 + 6) = lVar4;
      iVar3 = func_0x000141b88e30(puVar1);
      *(int *)(param_1 + 0x48) = iVar3;
    }
  }
  else if (uVar2 == 0x4d524e4d) {
    if (*(short *)((longlong)param_2 + 0xe) != 0x1f) {
      return 7;
    }
    *(uint **)(param_1 + 0x20) = param_2;
    MrnmFixup(puVar1);
    iVar3 = MrnmRuntimeSize(puVar1);
    *(int *)(param_1 + 0x50) = iVar3;
  }
  else if (uVar2 == 0x4d535455) {
    if (*(short *)((longlong)param_2 + 0xe) != 2) {
      return 7;
    }
    *(uint **)(param_1 + 0x40) = param_2;
    lVar4 = *(longlong *)puVar1 + (longlong)puVar1;
    if (*(longlong *)puVar1 == 0) {
      lVar4 = 0;
    }
    *(longlong *)puVar1 = lVar4;
    iVar3 = FUN_140548d00(puVar1);
    *(int *)(param_1 + 0x60) = iVar3;
  }
  else {
    if (uVar2 != 0x6d736b6c) {
      return 6;
    }
    if (*(short *)((longlong)param_2 + 0xe) != 0x20) {
      return 7;
    }
    *(uint **)(param_1 + 0x18) = param_2;
    func_0x000141b897b0(puVar1);
    iVar3 = func_0x000141b89750(puVar1);
    *(int *)(param_1 + 0x4c) = iVar3;
  }
  *(int *)(param_1 + 8) = *(int *)(param_1 + 8) + (iVar3 + 0xfU & 0xfffffff0);
  iVar3 = *(int *)(param_1 + 8);
LAB_141b5e3aa:
  *(uint *)(param_1 + 8) = iVar3 + 0xfU & 0xfffffff0;
  return 0;
}

