// FUN_1421d2ab0 undefined FUN_1421d2ab0(void)
// size 1108
// callers: [{"name": "FUN_1421c30b0", "address": "1421c30b0"}]
// callees: [{"name": "FUN_140847e10", "address": "140847e10"}, {"name": "FUN_140d51d20", "address": "140d51d20"}, {"name": "FUN_141c23430", "address": "141c23430"}, {"name": "FUN_141c62ca0", "address": "141c62ca0"}, {"name": "FUN_141c6b6e0", "address": "141c6b6e0"}, {"name": "FUN_1421d3090", "address": "1421d3090"}, {"name": "FUN_1421d45c0", "address": "1421d45c0"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_1421d2ab0(longlong *param_1,undefined8 param_2,longlong *param_3,longlong param_4)

{
  longlong *plVar1;
  int *piVar2;
  longlong lVar3;
  char cVar4;
  int iVar5;
  ulonglong uVar6;
  uint uVar7;
  uint uVar8;
  ulonglong uVar9;
  uint *puVar10;
  uint uVar11;
  ulonglong uVar12;
  longlong local_res18 [2];
  
  uVar6 = 0;
  plVar1 = param_1 + 1;
  if ((char)param_1[0x11] == '\0') {
    FUN_140847e10(param_1 + 0xd,0x80);
    FUN_140d51d20(param_1,0x400);
    *(undefined1 *)(param_1 + 0x11) = 1;
  }
  else {
    param_1[3] = 0;
    param_1[4] = 0;
    *(undefined4 *)(param_1 + 7) = 0;
    *(undefined4 *)(param_1 + 2) = 0;
    *(int *)plVar1 = 0;
    func_0x0001421c2f40(param_1 + 0xc);
  }
  param_1[4] = param_4;
  FUN_1421d3090(param_2,param_1 + 5,param_1,param_1 + 0xc);
  uVar7 = (int)*plVar1 * 8 + 0x1bU & 0xfffffff0;
  uVar9 = uVar6;
  uVar12 = uVar6;
  uVar8 = uVar7;
  if (0 < (int)*plVar1) {
    do {
      lVar3 = *param_1;
      uVar11 = (int)uVar12 + 1;
      piVar2 = (int *)(uVar9 + 0xc + lVar3);
      *piVar2 = *piVar2 + uVar7;
      uVar8 = (uVar8 + 0xf & 0xfffffff0) + *(int *)(uVar9 + 8 + lVar3);
      uVar9 = uVar9 + 0x10;
      uVar12 = (ulonglong)uVar11;
    } while ((int)uVar11 < (int)*plVar1);
  }
  puVar10 = (uint *)(param_1 + 2);
  *puVar10 = uVar8;
  cVar4 = (**(code **)(*param_3 + 8))(param_3);
  if (cVar4 == '\0') {
    iVar5 = FUN_141c62ca0(param_3,0x21,*puVar10);
    if (iVar5 < 0) {
      uVar8 = *puVar10;
      if (DAT_143aa83eb != '\0') {
        if ((_DAT_143aa83e8 & 0xffffff) != 0) {
          do {
            uVar7 = (uint)uVar6 + 1;
            (&DAT_143aa83ec)[uVar6] =
                 (&DAT_143aa83ec)[uVar6] ^ *(byte *)((ulonglong)((uint)uVar6 & 7) + 0x143aa83e0);
            uVar6 = (ulonglong)uVar7;
          } while (uVar7 < (_DAT_143aa83e8 & 0xffffff));
        }
        _DAT_143aa83e8 = _DAT_143aa83e8 & 0xffffff;
      }
      uVar6 = FUN_141c6b6e0(param_4,&DAT_143aa83ec,uVar8);
LAB_1421d2ef3:
      return uVar6 & 0xffffffffffffff00;
    }
  }
  else {
    local_res18[0] = 0;
    (**(code **)(*param_3 + 0x38))(param_3,local_res18);
    if ((local_res18[0] != 0) || (*(uint *)(param_3 + 3) < *puVar10)) {
      (**(code **)(*param_3 + 0x10))(param_3);
      iVar5 = FUN_141c62ca0(param_3,0x21,*puVar10);
      if (iVar5 < 0) {
        uVar8 = *puVar10;
        if (DAT_143aa836b != '\0') {
          if ((_DAT_143aa8368 & 0xffffff) != 0) {
            do {
              uVar7 = (uint)uVar6 + 1;
              (&DAT_143aa836c)[uVar6] =
                   (&DAT_143aa836c)[uVar6] ^ *(byte *)((ulonglong)((uint)uVar6 & 7) + 0x143aa8360);
              uVar6 = (ulonglong)uVar7;
            } while (uVar7 < (_DAT_143aa8368 & 0xffffff));
          }
          _DAT_143aa8368 = _DAT_143aa8368 & 0xffffff;
        }
        uVar6 = FUN_141c6b6e0(param_4,&DAT_143aa836c,uVar8);
        goto LAB_1421d2ef3;
      }
    }
  }
                    // WARNING: Subroutine does not return
  FUN_141c23430(param_3[5],*puVar10);
}

