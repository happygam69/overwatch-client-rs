
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cdeb00(longlong param_1,short *param_2,short *param_3)

{
  short sVar1;
  int iVar2;
  longlong lVar3;
  char cVar4;
  short sVar5;
  undefined8 uVar6;
  int iVar7;
  longlong lVar8;
  undefined2 *puVar9;
  int iVar10;
  undefined1 auStack_198 [32];
  undefined *local_178;
  undefined4 local_170;
  longlong local_160;
  short *local_158;
  short *local_150;
  undefined2 local_148 [128];
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_198;
  iVar2 = *(int *)(param_1 + 0x24);
  local_160 = *(longlong *)(param_1 + 0x18);
  local_158 = param_2;
  local_150 = param_3;
  FUN_142cdbb10(local_160,(longlong)iVar2 * 0x40 + local_160,(longlong)iVar2,&LAB_142cdf210);
  iVar10 = 0;
  iVar7 = 0;
  if (0 < iVar2) {
    puVar9 = local_148;
    do {
      lVar3 = *(longlong *)(param_1 + 0x18);
      lVar8 = (longlong)iVar7 * 0x40;
      sVar1 = *(short *)(lVar3 + 0x30 + lVar8);
      *(char *)((longlong)sVar1 + *(longlong *)(param_1 + 0x78)) = (char)iVar7;
      cVar4 = func_0x000142cb4920(*(undefined8 *)(lVar3 + 0x34 + lVar8));
      if (cVar4 == '\0') {
        sVar5 = *(short *)(**(longlong **)(param_1 + 0x10) + (longlong)sVar1 * 2);
        if (sVar5 != -1) {
          do {
            cVar4 = *(char *)((longlong)sVar5 + *(longlong *)(param_1 + 0x78));
            if (cVar4 == -1) {
              if (local_158 != (short *)0x0) {
                *local_158 = sVar1;
              }
              if (local_150 != (short *)0x0) {
                *local_150 = sVar5;
              }
              goto LAB_142cdec4c;
            }
            if (-1 < cVar4) {
              *(short *)(lVar3 + 0x2c + lVar8) = (short)cVar4;
              break;
            }
            sVar5 = *(short *)(**(longlong **)(param_1 + 0x10) + (longlong)sVar5 * 2);
          } while (sVar5 != -1);
        }
        iVar10 = iVar10 + 1;
        *puVar9 = *(undefined2 *)(local_160 + 0x30 + lVar8);
        puVar9 = puVar9 + 1;
      }
      iVar7 = iVar7 + 1;
    } while (iVar7 < iVar2);
  }
  local_170 = 0;
  local_178 = (undefined *)0x0;
  FUN_142d11c70(param_1 + 0x40,*(undefined8 *)(param_1 + 0x10),local_148,iVar10);
  local_178 = &DAT_142f7aa00;
  uVar6 = func_0x000142cadee0(iVar10 * 0x30,0x10,&DAT_142f7aa00,0);
  *(undefined8 *)(param_1 + 0x38) = uVar6;
  *(undefined1 *)(param_1 + 0x88) = 1;
LAB_142cdec4c:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_198);
}

