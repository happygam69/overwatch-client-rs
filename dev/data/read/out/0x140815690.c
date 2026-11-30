// FUN_140815690 undefined FUN_140815690(void)
// size 16
// callers: [{"name": "ClipRuntimeConstruct", "address": "141e2d5c0"}, {"name": "CollisionChunkComponentDtor", "address": "140f8f310"}, {"name": "FUN_140815550", "address": "140815550"}, {"name": "FUN_140815700", "address": "140815700"}, {"name": "FUN_140c86aa0", "address": "140c86aa0"}, {"name": "FUN_140d50380", "address": "140d50380"}, {"name": "FUN_140f80d60", "address": "140f80d60"}, {"name": "FUN_140f80da0", "address": "140f80da0"}, {"name": "FUN_140f80df0", "address": "140f80df0"}, {"name": "FUN_140f8f250", "address": "140f8f250"}, {"name": "FUN_140f8f400", "address": "140f8f400"}, {"name": "FUN_140f92f80", "address": "140f92f80"}, {"name": "FUN_140f930a0", "address": "140f930a0"}, {"name": "FUN_140f931e0", "address": "140f931e0"}, {"name": "FUN_140f99cc0", "address": "140f99cc0"}, {"name": "FUN_140f99d30", "address": "140f99d30"}, {"name": "FUN_140f9a440", "address": "140f9a440"}, {"name": "FUN_140f9a4f0", "address": "140f9a4f0"}, {"name": "FUN_140f9a560", "address": "140f9a560"}, {"name": "FUN_140fa48e0", "address": "140fa48e0"}, {"name": "FUN_140faeef0", "address": "140faeef0"}, {"name": "FUN_140faefa0", "address": "140faefa0"}, {"name": "FUN_140fb1550", "address": "140fb1550"}, {"name": "FUN_140fb2070", "address": "140fb2070"}, {"name": "FUN_140fb2280", "address": "140fb2280"}, {"name": "FUN_140fb3390", "address": "140fb3390"}, {"name": "FUN_140fc0490", "address": "140fc0490"}, {"name": "FUN_140fc04e0", "address": "140fc04e0"}, {"name": "FUN_140fc0760", "address": "140fc0760"}, {"name": "FUN_140fc5440", "address": "140fc5440"}, {"name": "FUN_140fc5560", "address": "140fc5560"}, {"name": "FUN_140fc5b10", "address": "140fc5b10"}, {"name": "FUN_140fc95f0", "address": "140fc95f0"}, {"name": "FUN_140fc9780", "address": "140fc9780"}, {"name": "FUN_140fd8060", "address": "140fd8060"}, {"name": "FUN_140fd8190", "address": "140fd8190"}, {"name": "FUN_140fd81e0", "address": "140fd81e0"}, {"name": "FUN_140fd82e0", "address": "140fd82e0"}, {"name": "FUN_140fd8330", "address": "140fd8330"}, {"name": "FUN_140fd8390", "address": "140fd8390"}, {"name": "FUN_140fd8420", "address": "140fd8420"}, {"name": "FUN_140fddd80", "address": "140fddd80"}, {"name": "FUN_140fddfd0", "address": "140fddfd0"}, {"name": "FUN_140fdeb10", "address": "140fdeb10"}, {"name": "FUN_140fdec30", "address": "140fdec30"}, {"name": "FUN_140fe1cd0", "address": "140fe1cd0"}, {"name": "FUN_140fe1d10", "address": "140fe1d10"}, {"name": "FUN_140fe1d60", "address": "140fe1d60"}, {"name": "FUN_140feab20", "address": "140feab20"}, {"name": "FUN_140feab90", "address": "140feab90"}]
// callees: []


void FUN_140815690(undefined8 *param_1)

{
  longlong *plVar1;
  
  if (param_1[1] == 1) {
    plVar1 = (longlong *)*param_1;
    if (plVar1 != (longlong *)0x0) {
      if ((*plVar1 != 0) && (-1 < *(int *)((longlong)plVar1 + 0xc))) {
        func_0x000140578190(&PTR_PTR_143a01d18);
        *(uint *)((longlong)plVar1 + 0xc) = *(uint *)((longlong)plVar1 + 0xc) & 0x80000000;
        *plVar1 = 0;
      }
      *(undefined4 *)(plVar1 + 1) = 0;
      func_0x000141baff90(plVar1,0x10);
    }
    param_1[1] = 0;
  }
  return;
}

