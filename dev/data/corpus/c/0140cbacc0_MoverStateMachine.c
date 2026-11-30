
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// The per-frame character state machine: flags, timer, state id, the +0x1a79 state byte, the local
// vector and the ground probe

void MoverStateMachine(longlong param_1,longlong param_2)

{
  uint *puVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  bool bVar5;
  undefined1 uVar6;
  longlong lVar7;
  float local_28;
  float fStack_24;
  float fStack_20;
  float fStack_1c;
  
  puVar1 = (uint *)(param_1 + 0x10d0);
  if ((*(int *)(param_1 + 0x1520) == *(int *)(param_2 + 0x450)) &&
     (*(int *)(param_1 + 0x1524) == *(int *)(param_2 + 0x454))) {
    bVar5 = false;
  }
  else {
    bVar5 = true;
  }
  FUN_140652e70(ABS(*(float *)(param_2 + 0x1c) - *(float *)(param_1 + 0x10ec)));
  FUN_140652e70(param_1 + 0x1540,puVar1);
  if (*(longlong *)(param_1 + 0x1ad8) != 0) {
    if (((*puVar1 & 0x2000) != 0) || (uVar6 = 0x46, *(char *)(param_1 + 0x652) == '\0')) {
      uVar6 = 0x44;
    }
    *(undefined1 *)(param_1 + 0x1a79) = uVar6;
    if ((*(char *)(param_1 + 0x1a77) != '\0') || (bVar5)) {
      func_0x000140ca9250(param_1);
      func_0x000140ca9210(param_1);
    }
    if ((*(uint *)(param_1 + 0x1520) != _DAT_1441880e8) &&
       ((*(uint *)(param_1 + 0x1520) & 0x1fffffff) != 0x1fffffff)) {
      lVar7 = FUN_140c9f000(puVar1);
      if (lVar7 == 0) {
        fVar2 = *(float *)(param_1 + 0x1140);
        fVar3 = *(float *)(param_1 + 0x1144);
        fVar4 = *(float *)(param_1 + 0x1148);
        local_28 = fVar3 * *(float *)(param_1 + 0x1aa0) + fVar2 * *(float *)(param_1 + 0x1a90) +
                   fVar4 * *(float *)(param_1 + 0x1ab0) + *(float *)(param_1 + 0x1ac0);
        fStack_24 = fVar3 * *(float *)(param_1 + 0x1aa4) + fVar2 * *(float *)(param_1 + 0x1a94) +
                    fVar4 * *(float *)(param_1 + 0x1ab4) + *(float *)(param_1 + 0x1ac4);
        fStack_20 = fVar3 * *(float *)(param_1 + 0x1aa8) + fVar2 * *(float *)(param_1 + 0x1a98) +
                    fVar4 * *(float *)(param_1 + 0x1ab8) + *(float *)(param_1 + 0x1ac8);
        fStack_1c = fVar3 * *(float *)(param_1 + 0x1aac) + fVar2 * *(float *)(param_1 + 0x1a9c) +
                    fVar4 * *(float *)(param_1 + 0x1abc) + *(float *)(param_1 + 0x1acc);
        func_0x000140c9a620(puVar1);
        FUN_140ca2520(puVar1,&local_28);
      }
    }
    ApplyStateModifiers(param_1);
                    // WARNING: Subroutine does not return
    SubmitMoverPhysicsCommand(param_1);
  }
  return;
}

