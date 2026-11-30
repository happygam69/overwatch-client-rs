// FUN_141fe37a0 undefined FUN_141fe37a0(void)
// size 164
// callers: [{"name": "FUN_141b1a6f0", "address": "141b1a6f0"}, {"name": "FUN_141b1a7b0", "address": "141b1a7b0"}, {"name": "FUN_141b1a8e0", "address": "141b1a8e0"}, {"name": "FUN_141b1a9f0", "address": "141b1a9f0"}, {"name": "FUN_141b24b80", "address": "141b24b80"}, {"name": "FUN_141b5c940", "address": "141b5c940"}, {"name": "FUN_141cf97c0", "address": "141cf97c0"}, {"name": "FUN_141d5b680", "address": "141d5b680"}, {"name": "FUN_141dace00", "address": "141dace00"}, {"name": "FUN_141e74930", "address": "141e74930"}, {"name": "FUN_141f147d0", "address": "141f147d0"}, {"name": "FUN_1421bccc0", "address": "1421bccc0"}, {"name": "FUN_142e4d920", "address": "142e4d920"}, {"name": "FinishMapChunkAsset", "address": "141ff54e0"}, {"name": "PsoDebugPanelDraw", "address": "141d2ea50"}]
// callees: []


longlong FUN_141fe37a0(longlong param_1,undefined8 param_2,uint param_3,byte param_4)

{
  longlong *plVar1;
  longlong lVar2;
  longlong lVar3;
  longlong lVar4;
  longlong lVar5;
  bool bVar6;
  
  lVar2 = *(longlong *)(&DAT_1441b3cb0 + (ulonglong)(*(ushort *)(param_1 + 0x20) & 0x3f) * 8);
  if ((*(ushort *)(param_1 + 0x20) & 0x800) == 0) {
    func_0x000141fe39d0(lVar2,-(ulonglong)*(uint *)(param_1 + 0x1c));
  }
  *(undefined8 *)(param_1 + 0x60) = param_2;
  *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xbfff;
  *(uint *)(param_1 + 0x1c) = param_3;
  *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) | (ushort)param_4 << 0xe | 0x800;
  LOCK();
  plVar1 = (longlong *)(lVar2 + 0x88);
  lVar5 = *plVar1;
  *plVar1 = *plVar1 + (ulonglong)param_3;
  UNLOCK();
  lVar3 = *(longlong *)(lVar2 + 0x90);
  lVar5 = lVar5 + (ulonglong)param_3 + *(longlong *)(lVar2 + 0x80);
  while( true ) {
    if (lVar5 <= lVar3) {
      return lVar3;
    }
    LOCK();
    lVar4 = *(longlong *)(lVar2 + 0x90);
    bVar6 = lVar3 == lVar4;
    if (bVar6) {
      *(longlong *)(lVar2 + 0x90) = lVar5;
      lVar4 = lVar3;
    }
    UNLOCK();
    if (bVar6) break;
    lVar3 = *(longlong *)(lVar2 + 0x90);
  }
  return lVar4;
}

