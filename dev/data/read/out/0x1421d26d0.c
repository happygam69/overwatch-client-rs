// StuLoadSubAssets undefined StuLoadSubAssets(void)
// size 708
// callers: [{"name": "FUN_140c6ad90", "address": "140c6ad90"}, {"name": "FUN_1421bccc0", "address": "1421bccc0"}, {"name": "FUN_1421bd660", "address": "1421bd660"}, {"name": "FUN_1421c30b0", "address": "1421c30b0"}, {"name": "FinishMapChunkAsset", "address": "141ff54e0"}]
// callees: [{"name": "FUN_140573620", "address": "140573620"}, {"name": "FUN_140847e10", "address": "140847e10"}, {"name": "FUN_140d51d20", "address": "140d51d20"}, {"name": "FUN_141c6b6e0", "address": "141c6b6e0"}, {"name": "StuResolveFields", "address": "1421d3c10"}, {"name": "TypeHashLookup", "address": "1421c14f0"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Loads a STUD container's sub-records: class-hash lookup construction in place and the field pass

undefined8 StuLoadSubAssets(longlong *param_1,int *param_2,longlong param_3)

{
  longlong *plVar1;
  longlong *plVar2;
  int iVar3;
  longlong lVar4;
  char cVar5;
  undefined8 *puVar6;
  longlong lVar7;
  undefined8 uVar8;
  uint uVar9;
  ulonglong uVar10;
  ulonglong uVar11;
  
  uVar10 = 0;
  plVar1 = param_1 + 3;
  plVar2 = param_1 + 4;
  if ((char)param_1[0x11] == '\0') {
    FUN_140847e10(param_1 + 0xd,0x80);
    FUN_140d51d20(param_1,0x400);
    *(undefined1 *)(param_1 + 0x11) = 1;
  }
  else {
    *(undefined4 *)(param_1 + 2) = 0;
    *plVar1 = 0;
    *plVar2 = 0;
    *(undefined4 *)(param_1 + 1) = 0;
    *(undefined4 *)(param_1 + 7) = 0;
    func_0x0001421c2f40();
  }
  iVar3 = *param_2;
  if (iVar3 == 0x53545544) {
    if (param_2[1] != 0) {
      *plVar2 = param_3;
      *plVar1 = (longlong)param_2;
      uVar11 = uVar10;
      if (param_2[1] != 0) {
        do {
          lVar4 = *plVar1;
          uVar9 = param_2[uVar11 * 2 + 2];
          puVar6 = (undefined8 *)FUN_140573620(param_1);
          *(int *)((longlong)puVar6 + 0xc) = param_2[uVar11 * 2 + 2];
          *puVar6 = 0;
          *(undefined4 *)(puVar6 + 1) = 0;
          lVar7 = TypeHashLookup(*(undefined4 *)(lVar4 + (ulonglong)uVar9),0);
          if (lVar7 == 0) {
            lVar4 = *plVar2;
            if (lVar4 == 0) {
              return 0;
            }
            if (DAT_143aa84db != '\0') {
              if ((_DAT_143aa84d8 & 0xffffff) != 0) {
                do {
                  uVar9 = (uint)uVar10 + 1;
                  (&DAT_143aa84dc)[uVar10] =
                       (&DAT_143aa84dc)[uVar10] ^
                       *(byte *)((ulonglong)((uint)uVar10 & 7) + 0x143aa84d0);
                  uVar10 = (ulonglong)uVar9;
                } while (uVar9 < (_DAT_143aa84d8 & 0xffffff));
              }
              _DAT_143aa84d8 = _DAT_143aa84d8 & 0xffffff;
            }
            FUN_141c6b6e0(lVar4,&DAT_143aa84dc);
            return 0;
          }
          uVar8 = (**(code **)(lVar7 + 0x60))((undefined4 *)(lVar4 + (ulonglong)uVar9));
          uVar9 = (int)uVar11 + 1;
          param_2[uVar11 * 2 + 3] = *(int *)(lVar7 + 0xa8);
          *puVar6 = uVar8;
          uVar11 = (ulonglong)uVar9;
        } while (uVar9 < (uint)param_2[1]);
      }
      uVar11 = uVar10;
      if (0 < (int)param_1[1]) {
        do {
          lVar4 = *param_1;
          uVar8 = (**(code **)(**(longlong **)(lVar4 + uVar11) + 0x28))();
          cVar5 = StuResolveFields(param_1,uVar8,*(undefined8 *)(lVar4 + uVar11));
          if (cVar5 == '\0') {
            return 0;
          }
          uVar9 = (int)uVar10 + 1;
          uVar10 = (ulonglong)uVar9;
          uVar11 = uVar11 + 0x10;
        } while ((int)uVar9 < (int)param_1[1]);
      }
      return *(undefined8 *)*param_1;
    }
    if (param_3 != 0) {
      if (DAT_143aa84b3 != '\0') {
        if ((_DAT_143aa84b0 & 0xffffff) != 0) {
          do {
            uVar9 = (uint)uVar10 + 1;
            (&DAT_143aa84b4)[uVar10] =
                 (&DAT_143aa84b4)[uVar10] ^ *(byte *)((ulonglong)((uint)uVar10 & 7) + 0x143aa84a8);
            uVar10 = (ulonglong)uVar9;
          } while (uVar9 < (_DAT_143aa84b0 & 0xffffff));
        }
        _DAT_143aa84b0 = _DAT_143aa84b0 & 0xffffff;
      }
      FUN_141c6b6e0(param_3,&DAT_143aa84b4);
    }
  }
  else if (param_3 != 0) {
    if (DAT_143aa846b != '\0') {
      if ((_DAT_143aa8468 & 0xffffff) != 0) {
        do {
          uVar9 = (uint)uVar10 + 1;
          (&DAT_143aa846c)[uVar10] =
               (&DAT_143aa846c)[uVar10] ^ *(byte *)((ulonglong)((uint)uVar10 & 7) + 0x143aa8460);
          uVar10 = (ulonglong)uVar9;
        } while (uVar9 < (_DAT_143aa8468 & 0xffffff));
      }
      _DAT_143aa8468 = _DAT_143aa8468 & 0xffffff;
    }
    FUN_141c6b6e0(param_3,&DAT_143aa846c,iVar3,0x53545544);
    return 0;
  }
  return 0;
}

