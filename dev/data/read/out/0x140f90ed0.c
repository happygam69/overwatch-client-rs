// FUN_140f90ed0 undefined FUN_140f90ed0(void)
// size 20
// callers: [{"name": "CollisionChunkComponentDtor", "address": "140f8f310"}, {"name": "FUN_140f8f250", "address": "140f8f250"}, {"name": "FUN_140f8f370", "address": "140f8f370"}, {"name": "FUN_141908240", "address": "141908240"}, {"name": "`scalar_deleting_destructor'", "address": "141908330"}]
// callees: []


void FUN_140f90ed0(undefined8 *param_1)

{
  longlong *plVar1;
  longlong lVar2;
  longlong lVar3;
  
  if (param_1[1] == 1) {
    plVar1 = (longlong *)*param_1;
    if (plVar1 != (longlong *)0x0) {
      lVar2 = *plVar1;
      if (lVar2 != 0) {
        lVar3 = (longlong)(int)plVar1[1] * 0x10 + lVar2;
        for (; lVar2 != lVar3; lVar2 = lVar2 + 0x10) {
          FUN_140815690(lVar2);
        }
        if (-1 < *(int *)((longlong)plVar1 + 0xc)) {
          func_0x000140578190(&PTR_PTR_143a01d18,*plVar1);
          *(uint *)((longlong)plVar1 + 0xc) = *(uint *)((longlong)plVar1 + 0xc) & 0x80000000;
          *plVar1 = 0;
        }
      }
      *(undefined4 *)(plVar1 + 1) = 0;
      func_0x000141baff90(plVar1,0x10);
    }
    param_1[1] = 0;
  }
  return;
}

