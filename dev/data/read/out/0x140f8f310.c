// CollisionChunkComponentDtor undefined CollisionChunkComponentDtor(void)
// size 83
// callers: []
// callees: [{"name": "FUN_140815690", "address": "140815690"}, {"name": "FUN_140f90ed0", "address": "140f90ed0"}, {"name": "FUN_140f91260", "address": "140f91260"}]


// Destroys the 0x78-byte collision-chunk component's four sub-objects and frees it

longlong CollisionChunkComponentDtor(longlong param_1,ulonglong param_2)

{
  FUN_140f90ed0(param_1 + 0x68);
  FUN_140f91260(param_1 + 0x58);
  FUN_140815690(param_1 + 0x38);
  FUN_140815690(param_1 + 0x10);
  if ((param_2 & 1) != 0) {
    func_0x000141baff90(param_1,0x78);
  }
  return param_1;
}

