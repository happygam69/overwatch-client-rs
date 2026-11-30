// RunMapLoadEntry undefined RunMapLoadEntry(void)
// size 342
// callers: [{"name": "FUN_14054fbe0", "address": "14054fbe0"}]
// callees: [{"name": "ConstructEngineSubsystems", "address": "140554220"}, {"name": "CreateWorldObject", "address": "140585220"}, {"name": "FUN_1405494a0", "address": "1405494a0"}, {"name": "FUN_141bb8d40", "address": "141bb8d40"}, {"name": "FUN_141bb8ea0", "address": "141bb8ea0"}, {"name": "FUN_141c2ba80", "address": "141c2ba80"}, {"name": "NodeTypeRegistryLookup", "address": "141c57970"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Map-load entry: registers the debug.showMapLoadAfterMS CVar (description "Show map load status
// after some number of milliseconds", default 0xea60), initialises the node class table
// (0x141c57c40 then 0x141c57970), calls the engine subsystem constructor 0x140554220, then builds
// the camera-view world when a global object's vtable+0x20 returns true; stored in the project
// image truncated by the false noreturn 0x141bb8d40

void RunMapLoadEntry(void)

{
  uint uVar1;
  ulonglong uVar2;
  undefined1 local_28 [32];
  
  if (DAT_14384986b != '\0') {
    uVar2 = 0;
    if ((_DAT_143849868 & 0xffffff) != 0) {
      do {
        (&DAT_14384986c)[uVar2] =
             (&DAT_14384986c)[uVar2] ^ *(byte *)((ulonglong)((uint)uVar2 & 7) + 0x143849860);
        uVar1 = (uint)uVar2 + 1;
        uVar2 = (ulonglong)uVar1;
      } while (uVar1 < (_DAT_143849868 & 0xffffff));
    }
    _DAT_143849868 = _DAT_143849868 & 0xffffff;
  }
                    // WARNING: Subroutine does not return
  FUN_141bb8d40(local_28,&DAT_14384986c);
}

