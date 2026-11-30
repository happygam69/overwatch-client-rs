
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cf33b0(longlong *param_1)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  longlong lVar4;
  uint uVar5;
  longlong *plVar6;
  int iVar7;
  longlong lVar8;
  undefined *puVar9;
  
  lVar8 = 0;
  *(undefined4 *)((longlong)param_1 + 0x1c) = 0;
  if ((int)param_1[3] < 0) {
    *(undefined4 *)(param_1 + 3) = 0;
    func_0x000142cadf00(param_1[2]);
    lVar4 = func_0x000142cadee0((int)param_1[3] << 3,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    param_1[2] = lVar4;
  }
  _DAT_1442a1e64 = _DAT_1442a1e64 + 1;
  iVar7 = *(int *)((longlong)param_1 + 0xc);
  if (*(int *)((longlong)param_1 + 0xc) < _DAT_1442a1e68) {
    iVar7 = _DAT_1442a1e68;
  }
  _DAT_1442a1e6c = _DAT_1442a1e6c + *(int *)((longlong)param_1 + 0xc);
  iVar1 = *(int *)((longlong)param_1 + 0xc);
  iVar3 = iVar1;
  if (iVar1 < *(int *)((longlong)param_1 + 0x24)) {
    iVar3 = *(int *)((longlong)param_1 + 0x24);
  }
  _DAT_1442a1e68 = iVar7;
  *(int *)((longlong)param_1 + 0x24) = iVar3;
  if (0 < iVar1) {
    do {
      uVar2 = *(uint *)(*param_1 + lVar8 * 4);
      *(uint *)(param_1 + 4) = uVar2;
      if (uVar2 != 0xffffffff) {
        uVar5 = uVar2 & 3;
        iVar7 = (int)uVar2 >> 2;
        if ((iVar7 < 0) || ((int)param_1[(ulonglong)uVar5 * 5 + 7] <= iVar7)) {
          puVar9 = &DAT_1442a0a40;
          _DAT_1442a0a40 = 0;
          uRam00000001442a0a44 = 0;
          uRam00000001442a0a48 = 0;
          uRam00000001442a0a4c = 0;
          _DAT_1442a0a50 = 0;
          uRam00000001442a0a54 = 0;
          uRam00000001442a0a58 = 0;
          uRam00000001442a0a5c = 0;
        }
        else {
          puVar9 = (undefined *)((longlong)iVar7 * 0x40 + param_1[(ulonglong)uVar5 * 5 + 6]);
        }
        if (uVar5 == 1) {
          plVar6 = param_1 + 0x10;
        }
        else {
          if ((uVar5 != 2) && (uVar5 != 3)) goto LAB_142cf3508;
          FUN_142cf2b00(param_1 + 0x10,param_1,puVar9);
          FUN_142cf2b00(param_1 + 0xb,param_1,puVar9);
          plVar6 = param_1 + 6;
        }
        FUN_142cf2b00(plVar6,param_1,puVar9);
        FUN_142cf2b00(param_1 + 0x15,param_1,puVar9);
      }
LAB_142cf3508:
      lVar8 = lVar8 + 1;
    } while (lVar8 < iVar1);
  }
  *(undefined4 *)((longlong)param_1 + 0xc) = 0;
  if ((int)param_1[1] < 0) {
    *(undefined4 *)(param_1 + 1) = 0;
    func_0x000142cadf00(*param_1);
    lVar8 = func_0x000142cadee0((int)param_1[1] << 2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    *param_1 = lVar8;
  }
  iVar7 = *(int *)((longlong)param_1 + 0x1c);
  FUN_1424aed90(param_1[2],param_1[2] + (longlong)iVar7 * 8,(longlong)iVar7,&LAB_142cf3590);
  if (iVar7 < (int)param_1[5]) {
    iVar7 = (int)param_1[5];
  }
  *(int *)(param_1 + 5) = iVar7;
  return;
}

