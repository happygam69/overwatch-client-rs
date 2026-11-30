
// WARNING: Removing unreachable block (ram,0x000141c5710c)
// WARNING: Removing unreachable block (ram,0x000141c57119)
// WARNING: Removing unreachable block (ram,0x000141c57127)
// WARNING: Removing unreachable block (ram,0x000141c5713b)
// Registers a subsystem into the engine object: appends it to the array at +0x188, sets the
// back-pointer subsystem[1] = engine, then walks the subsystem interface chain ([interface+0x90])
// and files each interface in the hash map at +0x198

void RegisterWorldInterface(ulonglong param_1,undefined8 *param_2)

{
  undefined4 uVar1;
  code *pcVar2;
  char cVar3;
  undefined *puVar4;
  ulonglong uVar5;
  longlong *plVar6;
  uint uVar7;
  uint *puVar8;
  uint uVar9;
  uint *puVar10;
  
  if ((*(int *)(param_1 + 400) + 1 <= *(int *)(param_1 + 0x194) * 2 >> 1) ||
     (cVar3 = FUN_140767da0((longlong *)(param_1 + 0x188)), cVar3 != '\0')) {
    *(ulonglong *)(*(longlong *)(param_1 + 0x188) + (longlong)*(int *)(param_1 + 400) * 8) =
         (((ulonglong)param_2 ^ 0x238e31e8cd062f58) >> 0x31 |
         ((ulonglong)param_2 ^ 0x238e31e8cd062f58) << 0xf) + 0x34b5f414245bf6ef;
    *(int *)(param_1 + 400) = *(int *)(param_1 + 400) + 1;
  }
  param_2[1] = (param_1 ^ 0xd6c0ac78d0e44481) + 0x9dd46acd84d192e2;
  puVar4 = (undefined *)(**(code **)*param_2)(param_2);
  do {
    if ((puVar4 == (undefined *)0x0) || (puVar4 == &DAT_14417fbe0)) {
      return;
    }
    plVar6 = (longlong *)(param_1 + 0x198);
    if (*plVar6 == 0) {
      FUN_141c553a0(plVar6,3);
    }
    uVar7 = (uint)((ulonglong)puVar4 >> 4) & 0x7fffffff;
    uVar5 = (ulonglong)(*(int *)(param_1 + 0x1b0) - 1U & uVar7);
    puVar10 = (uint *)(*plVar6 + uVar5 * 4);
    uVar9 = *(uint *)(*plVar6 + uVar5 * 4);
    if (-1 < (int)uVar9) {
      do {
        uVar5 = (ulonglong)uVar9;
        if (*(undefined **)(*(longlong *)(param_1 + 0x1a0) + 8 + uVar5 * 0x10) == puVar4) {
          plVar6 = (longlong *)(*(longlong *)(param_1 + 0x1a8) + uVar5 * 8);
          cVar3 = FUN_141c24170("0xE430A66C","0x0C9DD343","0x811C9DC5","0x787483CD",0x684);
          if (cVar3 != '\0') {
            pcVar2 = (code *)swi(3);
            (*pcVar2)();
            return;
          }
          goto LAB_141c571ab;
        }
        uVar9 = *(uint *)(*(longlong *)(param_1 + 0x1a0) + 4 + uVar5 * 0x10);
      } while (-1 < (int)uVar9);
    }
    if (*(int *)(param_1 + 0x1bc) < 1) {
      if (*(int *)(param_1 + 0x1b4) == *(int *)(param_1 + 0x1b0)) {
        FUN_141c553a0(plVar6,*(int *)(param_1 + 0x1b0) + 1);
        puVar10 = (uint *)(*plVar6 + (ulonglong)(*(int *)(param_1 + 0x1b0) - 1U & uVar7) * 4);
      }
      uVar9 = *(uint *)(param_1 + 0x1b4);
      *(uint *)(param_1 + 0x1b4) = uVar9 + 1;
    }
    else {
      uVar9 = *(uint *)(param_1 + 0x1b8);
      uVar1 = *(undefined4 *)(*(longlong *)(param_1 + 0x1a0) + 4 + (longlong)(int)uVar9 * 0x10);
      *(int *)(param_1 + 0x1bc) = *(int *)(param_1 + 0x1bc) + -1;
      *(undefined4 *)(param_1 + 0x1b8) = uVar1;
    }
    puVar8 = (uint *)((longlong)(int)uVar9 * 0x10 + *(longlong *)(param_1 + 0x1a0));
    plVar6 = (longlong *)(*(longlong *)(param_1 + 0x1a8) + (longlong)(int)uVar9 * 8);
    *plVar6 = 0x4daa5a973c0808b6;
    *(undefined **)(puVar8 + 2) = puVar4;
    *puVar8 = uVar7;
    puVar8[1] = *puVar10;
    *puVar10 = uVar9;
LAB_141c571ab:
    *plVar6 = (((ulonglong)param_2 ^ 0x238e31e8cd062f58) >> 0x31 |
              ((ulonglong)param_2 ^ 0x238e31e8cd062f58) << 0xf) + 0x34b5f414245bf6ef;
    puVar4 = *(undefined **)(puVar4 + 0x90);
  } while( true );
}

