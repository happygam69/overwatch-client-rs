
// WARNING: Removing unreachable block (ram,0x000141baff98)

void FUN_142ce1d70(longlong param_1,longlong param_2,short param_3,longlong *param_4,
                  undefined2 *param_5)

{
  short sVar1;
  undefined2 *puVar2;
  ulonglong uVar3;
  undefined8 uVar4;
  longlong lVar5;
  short sVar6;
  short sVar7;
  ushort uVar8;
  int iVar9;
  ulonglong uVar11;
  ulonglong uVar10;
  
  uVar10 = 0;
  iVar9 = 0;
  sVar7 = 0;
  uVar11 = uVar10;
  if (0 < *(short *)(param_1 + 0x100)) {
    do {
      if (0 < param_3) {
        uVar3 = uVar10;
        do {
          sVar1 = *(short *)(param_2 + uVar3 * 2);
          sVar6 = -1;
          if ((-1 < sVar1) && (sVar1 < *(short *)(param_1 + 0xfc))) {
            sVar6 = *(short *)(*(longlong *)(param_1 + 0xd0) + (longlong)sVar1 * 2);
          }
          if (*(short *)(*(longlong *)(param_1 + 0x188) + 0x88 + (longlong)sVar7 * 0x90) == sVar6) {
            iVar9 = (int)uVar11;
            if (iVar9 == 0) {
              uVar4 = func_0x000142cadee0(4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
              FUN_142efe2b0(uVar4,0,0);
            }
            uVar11 = (ulonglong)(iVar9 + 1);
            *(short *)((longlong)iVar9 * 2) = sVar7;
            break;
          }
          uVar3 = uVar3 + 1;
        } while ((longlong)uVar3 < (longlong)param_3);
      }
      iVar9 = (int)uVar11;
      sVar7 = sVar7 + 1;
    } while (sVar7 < *(short *)(param_1 + 0x100));
  }
  lVar5 = func_0x000142cadee0(iVar9 * 2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *param_4 = lVar5;
  *param_5 = (short)iVar9;
  if (0 < iVar9) {
    do {
      sVar7 = (short)uVar10;
      uVar8 = sVar7 + 1;
      uVar10 = (ulonglong)uVar8;
      puVar2 = (undefined2 *)((longlong)sVar7 * 2);
      *(undefined2 *)((longlong)puVar2 + *param_4) = *puVar2;
    } while ((short)uVar8 < iVar9);
  }
  if (pcRam00000001442a0160 != (code *)0x0) {
                    // WARNING: Could not recover jumptable at 0x000142cadf0c. Too many branches
                    // WARNING: Treating indirect jump as call
    (*pcRam00000001442a0160)();
    return;
  }
  return;
}

