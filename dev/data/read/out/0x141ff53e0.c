// FUN_141ff53e0 undefined FUN_141ff53e0(void)
// size 54
// callers: [{"name": "RegisterMapAssetJobs", "address": "141ff33f0"}]
// callees: [{"name": "ChunkSlotForGuid", "address": "141b32e70"}]


undefined8 FUN_141ff53e0(longlong param_1)

{
  ulonglong uVar1;
  int iVar2;
  longlong lVar3;
  longlong lVar4;
  ulonglong uVar5;
  longlong lVar6;
  int *piVar7;
  
  if (((*(ushort *)(param_1 + 0x20) & 0x800) != 0) && (*(longlong *)(param_1 + 0x60) != 0)) {
    iVar2 = ChunkSlotForGuid(*(undefined8 *)(param_1 + 0x70));
    if (iVar2 == 8) {
      if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
        piVar7 = (int *)0x0;
      }
      else {
        piVar7 = *(int **)(param_1 + 0x60);
      }
      if (*piVar7 != 0) {
        uVar1 = (ulonglong)(uint)piVar7[2] + (longlong)piVar7;
        while (uVar1 != 0) {
          lVar3 = func_0x000141b32e50(uVar1);
          iVar2 = 0;
          lVar6 = lVar3 + 0x68;
          if (0 < *(int *)(lVar3 + 0x38)) {
            do {
              lVar4 = (ulonglong)*(uint *)(lVar6 + 4) + lVar6;
              FUN_1421c3780((ulonglong)*(uint *)(lVar4 + 8) + lVar4,param_1);
              iVar2 = iVar2 + 1;
              lVar6 = lVar6 + 8;
            } while (iVar2 < *(int *)(lVar3 + 0x38));
          }
          uVar5 = *(uint *)(uVar1 + 0x14) + uVar1;
          uVar1 = 0;
          if (uVar5 < (longlong)piVar7 + (ulonglong)(uint)piVar7[1] + (ulonglong)(uint)piVar7[2]) {
            uVar1 = uVar5;
          }
        }
      }
    }
    FUN_141fe3010(param_1);
  }
  return 0x1b;
}

