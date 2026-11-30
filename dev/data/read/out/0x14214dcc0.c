// GetPlayerComponentByIndex undefined GetPlayerComponentByIndex(void)
// size 64
// callers: [{"name": "FUN_1405dcc40", "address": "1405dcc40"}, {"name": "FUN_140727780", "address": "140727780"}, {"name": "FUN_14074ba90", "address": "14074ba90"}, {"name": "FUN_1407a1f37", "address": "1407a1f37"}, {"name": "FUN_14083ccc0", "address": "14083ccc0"}, {"name": "FUN_14083cfa0", "address": "14083cfa0"}, {"name": "FUN_1408400d0", "address": "1408400d0"}, {"name": "FUN_140840330", "address": "140840330"}, {"name": "FUN_1408404c0", "address": "1408404c0"}, {"name": "FUN_1408405a0", "address": "1408405a0"}, {"name": "FUN_140840670", "address": "140840670"}, {"name": "FUN_140840db0", "address": "140840db0"}, {"name": "FUN_140841870", "address": "140841870"}, {"name": "FUN_140841d00", "address": "140841d00"}, {"name": "FUN_140841d70", "address": "140841d70"}, {"name": "FUN_1408422d0", "address": "1408422d0"}, {"name": "FUN_1408423c0", "address": "1408423c0"}, {"name": "FUN_140842cc0", "address": "140842cc0"}, {"name": "FUN_1409833f0", "address": "1409833f0"}, {"name": "FUN_1409834b0", "address": "1409834b0"}, {"name": "FUN_14098dfd0", "address": "14098dfd0"}, {"name": "FUN_14098e3c0", "address": "14098e3c0"}, {"name": "FUN_14098eff0", "address": "14098eff0"}, {"name": "FUN_14098f520", "address": "14098f520"}, {"name": "FUN_14098f7c0", "address": "14098f7c0"}, {"name": "FUN_1409a6a20", "address": "1409a6a20"}, {"name": "FUN_1409a6da0", "address": "1409a6da0"}, {"name": "FUN_1409aaea0", "address": "1409aaea0"}, {"name": "FUN_1409ada20", "address": "1409ada20"}, {"name": "FUN_1409ada60", "address": "1409ada60"}, {"name": "FUN_1409ae560", "address": "1409ae560"}, {"name": "FUN_1409bdc30", "address": "1409bdc30"}, {"name": "FUN_1409be010", "address": "1409be010"}, {"name": "FUN_1409be9a0", "address": "1409be9a0"}, {"name": "FUN_1409bedc0", "address": "1409bedc0"}, {"name": "FUN_1409bee10", "address": "1409bee10"}, {"name": "FUN_1409c0610", "address": "1409c0610"}, {"name": "FUN_1409c08f0", "address": "1409c08f0"}, {"name": "FUN_1409c0b50", "address": "1409c0b50"}, {"name": "FUN_1409c0e80", "address": "1409c0e80"}, {"name": "FUN_1409c1000", "address": "1409c1000"}, {"name": "FUN_1409c10f0", "address": "1409c10f0"}, {"name": "FUN_1409c1380", "address": "1409c1380"}, {"name": "FUN_1409c1410", "address": "1409c1410"}, {"name": "FUN_1409c4040", "address": "1409c4040"}, {"name": "FUN_1409c4080", "address": "1409c4080"}, {"name": "FUN_1409c4340", "address": "1409c4340"}, {"name": "FUN_1409c4380", "address": "1409c4380"}, {"name": "FUN_1409c43f0", "address": "1409c43f0"}, {"name": "FUN_1409c4920", "address": "1409c4920"}]
// callees: []


// Returns a player component from the indexed component array

undefined8 GetPlayerComponentByIndex(longlong param_1)

{
  longlong lVar1;
  longlong *plVar2;
  
  lVar1 = *(longlong *)(*(longlong *)(param_1 + 0x1a0) + 0x290);
  plVar2 = *(longlong **)(lVar1 + 0x60);
  if (*(longlong *)(lVar1 + 0x68) != 1) {
    plVar2 = plVar2 + 1;
  }
  return *(undefined8 *)(*plVar2 + (longlong)*(int *)(param_1 + 0x1a8) * 8);
}

