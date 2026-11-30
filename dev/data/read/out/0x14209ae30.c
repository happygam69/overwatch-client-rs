// GeometryRegister undefined GeometryRegister(void)
// size 147
// callers: [{"name": "FUN_14202c660", "address": "14202c660"}]
// callees: [{"name": "FUN_140d51d20", "address": "140d51d20"}, {"name": "FUN_140fef850", "address": "140fef850"}, {"name": "FUN_141f39000", "address": "141f39000"}, {"name": "FUN_14209d750", "address": "14209d750"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Registers a geometry object with its world handle and sets its +0x50

void GeometryRegister(longlong param_1,short param_2,undefined8 param_3)

{
  bool bVar1;
  
  FUN_141f39000(param_1 + 0x10,0x100);
  FUN_140d51d20(param_1 + 0x20,0x100);
  FUN_140fef850(param_1 + 0x30,0x100);
  FUN_14209d750(param_1 + 0x40,0x100);
  if (param_2 != -1) {
    func_0x000142cc4a90(param_2,param_1);
  }
  *(undefined8 *)(param_1 + 0x50) = param_3;
  bVar1 = _DAT_14414e45c == 2;
  *(undefined2 *)(param_1 + 0xd) = 0x101;
  *(bool *)(param_1 + 0xc) = bVar1;
  *(undefined4 *)(param_1 + 8) = 0xbf000000;
  return;
}

