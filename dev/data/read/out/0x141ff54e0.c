// FinishMapChunkAsset undefined FinishMapChunkAsset(void)
// size 964
// callers: [{"name": "RegisterMapAssetJobs", "address": "141ff33f0"}]
// callees: [{"name": "ChunkSlotForGuid", "address": "141b32e70"}, {"name": "FUN_141fe37a0", "address": "141fe37a0"}, {"name": "FUN_1421c34b0", "address": "1421c34b0"}, {"name": "FUN_1421d2460", "address": "1421d2460"}, {"name": "FUN_1421d2510", "address": "1421d2510"}, {"name": "FUN_142e49270", "address": "142e49270"}, {"name": "FUN_142e492a0", "address": "142e492a0"}, {"name": "FUN_142e493e0", "address": "142e493e0"}, {"name": "MapChunkCellBytesFixup", "address": "141ff51a0"}, {"name": "MapChunkHeaderFixup", "address": "142e49360"}, {"name": "StuLoadSubAssets", "address": "1421d26d0"}]


// Chunk-asset completion: dispatches on the GUID's chunk-table slot, including the stored kinds
// 0x10, 0x11, 0x12 and 0x23

undefined8 FinishMapChunkAsset(longlong param_1)

{
  longlong *plVar1;
  int iVar2;
  longlong lVar3;
  undefined8 uVar4;
  longlong *plVar5;
  longlong *plVar6;
  longlong lVar7;
  longlong *plVar8;
  uint uVar9;
  longlong lVar10;
  longlong lVar11;
  undefined1 local_a8 [144];
  
  iVar2 = ChunkSlotForGuid(*(undefined8 *)(param_1 + 0x70));
  FUN_1421d2460(local_a8);
  plVar8 = (longlong *)0x0;
  if (iVar2 == 8) {
    plVar5 = plVar8;
    if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
      plVar5 = *(longlong **)(param_1 + 0x60);
    }
    if ((int)*plVar5 != 0) {
      plVar1 = (longlong *)((ulonglong)*(uint *)(plVar5 + 1) + (longlong)plVar5);
      while (plVar1 != (longlong *)0x0) {
        lVar3 = func_0x000141b32e50(plVar1);
        plVar6 = plVar8;
        if (0 < *(int *)(lVar3 + 0x38)) {
          do {
            uVar4 = StuLoadSubAssets(local_a8,(ulonglong)
                                              *(uint *)(lVar3 + 4 + ((longlong)plVar6 + 0xd) * 8) +
                                              lVar3 + ((longlong)plVar6 + 0xd) * 8,0);
            FUN_1421c34b0(uVar4,param_1);
            uVar9 = (int)plVar6 + 1;
            plVar6 = (longlong *)(ulonglong)uVar9;
          } while ((int)uVar9 < *(int *)(lVar3 + 0x38));
        }
        plVar6 = (longlong *)((ulonglong)*(uint *)((longlong)plVar1 + 0x14) + (longlong)plVar1);
        plVar1 = plVar8;
        if (plVar6 < (longlong *)
                     ((longlong)plVar5 +
                     (ulonglong)*(uint *)(plVar5 + 1) + (ulonglong)*(uint *)((longlong)plVar5 + 4)))
        {
          plVar1 = plVar6;
        }
      }
    }
    goto LAB_141ff5846;
  }
  if (iVar2 == 7) {
    plVar5 = plVar8;
    if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
      plVar5 = *(longlong **)(param_1 + 0x60);
    }
    if ((int)*plVar5 != 0) {
      plVar1 = (longlong *)((ulonglong)*(uint *)(plVar5 + 1) + (longlong)plVar5);
      while (plVar1 != (longlong *)0x0) {
        lVar3 = func_0x000141b32e50(plVar1);
        lVar10 = (ulonglong)*(uint *)(lVar3 + 0x24) + lVar3;
        plVar6 = plVar8;
        if (*(short *)(lVar3 + 0x12) != 0) {
          do {
            uVar9 = (int)plVar6 + 1;
            plVar6 = (longlong *)(ulonglong)uVar9;
            lVar7 = (ulonglong)*(uint *)(lVar10 + 0x34) + lVar10;
            *(longlong *)(lVar10 + 0x20) = lVar7;
            *(longlong *)(lVar10 + 0x28) = (longlong)*(int *)(lVar10 + 0x30) * 0x10 + lVar7;
            lVar10 = lVar10 + 0x40;
          } while ((int)uVar9 < (int)(uint)*(ushort *)(lVar3 + 0x12));
        }
        lVar10 = (ulonglong)*(uint *)(lVar3 + 0x28) + lVar3;
        plVar6 = plVar8;
        if (*(short *)(lVar3 + 0x14) != 0) {
          do {
            uVar9 = (int)plVar6 + 1;
            plVar6 = (longlong *)(ulonglong)uVar9;
            lVar7 = (ulonglong)*(uint *)(lVar10 + 0x50) + lVar10;
            lVar11 = (longlong)*(int *)(lVar10 + 0x3c) * 0x10 + lVar7;
            *(longlong *)(lVar10 + 0x28) = lVar7;
            *(longlong *)(lVar10 + 0x20) = lVar11;
            *(longlong *)(lVar10 + 0x30) = (longlong)*(int *)(lVar10 + 0x38) * 0x20 + lVar11;
            lVar10 = lVar10 + 0x58;
          } while ((int)uVar9 < (int)(uint)*(ushort *)(lVar3 + 0x14));
        }
        plVar6 = (longlong *)((ulonglong)*(uint *)((longlong)plVar1 + 0x14) + (longlong)plVar1);
        plVar1 = plVar8;
        if (plVar6 < (longlong *)
                     ((longlong)plVar5 +
                     (ulonglong)*(uint *)((longlong)plVar5 + 4) + (ulonglong)*(uint *)(plVar5 + 1)))
        {
          plVar1 = plVar6;
        }
      }
    }
    goto LAB_141ff5846;
  }
  if (iVar2 == 0xf) {
    plVar5 = plVar8;
    if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
      plVar5 = *(longlong **)(param_1 + 0x60);
    }
    if ((int)*plVar5 != 0) {
      plVar1 = (longlong *)((ulonglong)*(uint *)(plVar5 + 1) + (longlong)plVar5);
      while (plVar1 != (longlong *)0x0) {
        lVar3 = func_0x000141b32e50(plVar1);
        lVar10 = (ulonglong)*(uint *)(lVar3 + 0x24) + lVar3;
        plVar6 = plVar8;
        if (*(short *)(lVar3 + 0x28) != 0) {
          do {
            uVar9 = (int)plVar6 + 1;
            plVar6 = (longlong *)(ulonglong)uVar9;
            lVar7 = (ulonglong)*(uint *)(lVar10 + 0x34) + lVar10;
            *(longlong *)(lVar10 + 0x20) = lVar7;
            *(longlong *)(lVar10 + 0x28) = (longlong)*(int *)(lVar10 + 0x30) * 0x10 + lVar7;
            lVar10 = lVar10 + 0x40;
          } while ((int)uVar9 < (int)(uint)*(ushort *)(lVar3 + 0x28));
        }
        plVar6 = (longlong *)((ulonglong)*(uint *)((longlong)plVar1 + 0x14) + (longlong)plVar1);
        plVar1 = plVar8;
        if (plVar6 < (longlong *)
                     ((longlong)plVar5 +
                     (ulonglong)*(uint *)((longlong)plVar5 + 4) + (ulonglong)*(uint *)(plVar5 + 1)))
        {
          plVar1 = plVar6;
        }
      }
    }
    goto LAB_141ff5846;
  }
  if (iVar2 == 0x1d) {
    plVar5 = plVar8;
    if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
      plVar5 = *(longlong **)(param_1 + 0x60);
    }
    FUN_142e492a0(plVar5);
    goto LAB_141ff5846;
  }
  if (iVar2 == 0x21) {
    plVar5 = plVar8;
    if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
      plVar5 = *(longlong **)(param_1 + 0x60);
    }
    FUN_142e492a0(plVar5);
    goto LAB_141ff5846;
  }
  plVar5 = plVar8;
  if (iVar2 == 0x1e) {
    if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
      plVar5 = *(longlong **)(param_1 + 0x60);
    }
    MapChunkHeaderFixup(plVar5);
    if (*plVar5 != 0) {
      lVar3 = StuLoadSubAssets(local_a8,*plVar5,0);
      lVar3 = lVar3 + 0x68;
LAB_141ff57f7:
      MapChunkCellBytesFixup(lVar3);
    }
  }
  else {
    if (iVar2 != 0x22) {
      if (iVar2 == 0x1f) {
        if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
          plVar5 = *(longlong **)(param_1 + 0x60);
        }
        FUN_142e493e0(plVar5);
      }
      else if (iVar2 == 0x23) {
        if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
          plVar5 = *(longlong **)(param_1 + 0x60);
        }
        FUN_142e49270(plVar5);
      }
      goto LAB_141ff5846;
    }
    if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
      plVar5 = *(longlong **)(param_1 + 0x60);
    }
    FUN_142e49270(plVar5);
    if (*plVar5 != 0) {
      lVar3 = StuLoadSubAssets(local_a8,*plVar5,0);
      lVar3 = lVar3 + 8;
      goto LAB_141ff57f7;
    }
  }
  if (plVar5[1] != 0) {
    StuLoadSubAssets(local_a8,plVar5[1],0);
  }
LAB_141ff5846:
  if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
    plVar8 = *(longlong **)(param_1 + 0x60);
  }
  FUN_141fe37a0(param_1,plVar8,*(undefined4 *)(param_1 + 0x1c),1);
  FUN_1421d2510(local_a8);
  return 0x11;
}

