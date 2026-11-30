
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_141b5c5c0(longlong param_1,undefined8 param_2)

{
  longlong lVar1;
  longlong lVar2;
  char cVar3;
  undefined8 *puVar4;
  longlong lVar5;
  int *piVar6;
  longlong *plVar7;
  uint uVar8;
  undefined8 *puVar9;
  undefined8 *puVar10;
  undefined8 *puVar11;
  longlong lStackX_8;
  
  puVar4 = Alloc(0x78,0);
  puVar9 = (undefined8 *)0x0;
  puVar10 = puVar9;
  if (puVar4 != (undefined8 *)0x0) {
    *(undefined4 *)(puVar4 + 1) = 0;
    *puVar4 = &PTR_FUN_143284670;
    *(undefined2 *)((longlong)puVar4 + 0xc) = 0;
    puVar4[2] = 0;
    puVar4[3] = 0;
    puVar4[4] = 0;
    puVar4[5] = 0;
    puVar4[6] = 0;
    puVar4[7] = 0;
    puVar4[8] = 0;
    puVar4[9] = 0;
    puVar4[10] = 0;
    puVar4[0xb] = 0;
    *(undefined4 *)(puVar4 + 0xc) = 0;
    puVar4[0xd] = 0;
    puVar4[0xe] = 0;
    puVar10 = puVar4;
  }
  puVar4 = puVar9;
  puVar11 = puVar9;
  if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
    puVar4 = *(undefined8 **)(param_1 + 0x60);
    puVar11 = (undefined8 *)(ulonglong)*(uint *)(param_1 + 0x1c);
  }
  lVar5 = FUN_141b5df70(puVar10,puVar4,puVar11,param_1,param_2);
  if (lVar5 == 0) {
    if (puVar10 != (undefined8 *)0x0) {
      (**(code **)*puVar10)(puVar10,5);
    }
    return 0x10;
  }
  if (*(longlong *)(lVar5 + 0x28) != 0) {
    FUN_1421c34b0(*(longlong *)(lVar5 + 0x28),param_1);
  }
  if (((_DAT_14414e45c != 2) && (piVar6 = *(int **)(lVar5 + 0x18), piVar6 != (int *)0x0)) &&
     (puVar4 = puVar9, 0 < *piVar6)) {
    do {
      lVar1 = *(longlong *)(piVar6 + 2);
      if (*(longlong *)((longlong)puVar4 + lVar1 + 0x128) != 0) {
        func_0x000141fd3950((longlong)puVar4 + lVar1 + 0x130,
                            *(undefined8 *)((longlong)puVar4 + lVar1 + 0x128),
                            *(uint *)(param_1 + 0x18) >> 3 & 0xffffff01);
        lVar2 = *(longlong *)((longlong)puVar4 + lVar1 + 0x130);
        if (lVar2 != -1) {
          lStackX_8 = lVar2;
          FUN_140565eb0(param_1 + 0x38,&lStackX_8);
        }
      }
      if (*(longlong *)((longlong)puVar4 + lVar1 + 0x140) != 0) {
        func_0x000141fd3950((longlong)puVar4 + lVar1 + 0x148,
                            *(undefined8 *)((longlong)puVar4 + lVar1 + 0x140),
                            *(uint *)(param_1 + 0x18) >> 3 & 0xffffff01);
        lVar1 = *(longlong *)((longlong)puVar4 + lVar1 + 0x148);
        if (lVar1 != -1) {
          lStackX_8 = lVar1;
          FUN_140565eb0(param_1 + 0x38,&lStackX_8);
        }
      }
      piVar6 = *(int **)(lVar5 + 0x18);
      uVar8 = (int)puVar9 + 1;
      puVar9 = (undefined8 *)(ulonglong)uVar8;
      puVar4 = puVar4 + 0x2d;
    } while ((int)uVar8 < *piVar6);
  }
  if (((puVar10[4] != 0) &&
      (plVar7 = (longlong *)
                ((_DAT_1439aef88 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0),
      plVar7 != (longlong *)0x0)) && (cVar3 = (**(code **)(*plVar7 + 0x68))(), cVar3 == '\0')) {
    plVar7 = (longlong *)
             ((_DAT_1439aef88 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0);
    (**(code **)(*plVar7 + 0x3f8))(plVar7,puVar10);
    return 0xf;
  }
  (**(code **)*puVar10)(puVar10,5);
  FUN_141fe37a0(param_1,lVar5,*(undefined4 *)(lVar5 + 0x80),1);
  return 0x11;
}

