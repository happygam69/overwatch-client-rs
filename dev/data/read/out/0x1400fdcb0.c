// RegisterCollisionChunkComponent undefined RegisterCollisionChunkComponent(void)
// size 257
// callers: []
// callees: [{"name": "RegisterComponentTypeDescriptor", "address": "1421cd360"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Registers the collision-chunk STU component type 0x9199BF6B (size 0x78) with the class registry

void RegisterCollisionChunkComponent(void)

{
  uint uVar1;
  ulonglong uVar2;
  
  uVar2 = 0;
  if (DAT_1438846cb != '\0') {
    if ((_DAT_1438846c8 & 0xffffff) != 0) {
      do {
        uVar1 = (uint)uVar2 + 1;
        (&DAT_1438846cc)[uVar2] = (&DAT_1438846cc)[uVar2] ^ (&DAT_1438846c0)[(uint)uVar2 & 7];
        uVar2 = (ulonglong)uVar1;
      } while (uVar1 < (_DAT_1438846c8 & 0xffffff));
    }
    _DAT_1438846c8 = _DAT_1438846c8 & 0xffffff;
  }
  RegisterComponentTypeDescriptor
            (&DAT_143c3f060,&DAT_1438846cc,0x9199bf6b,0,0x78,8,0x50,0,0,FUN_140f91940,&LAB_140f7b210
             ,FUN_140548f80,FUN_14053a070,FUN_140548d00,0,0,CollisionChunkComponentCtor,
             &DAT_143c3efc0);
  return;
}

