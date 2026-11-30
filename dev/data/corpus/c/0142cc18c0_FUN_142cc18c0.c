
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc18c0(longlong param_1,undefined8 *param_2)

{
  int iVar1;
  int iVar2;
  int *piVar3;
  int *piVar4;
  int *piVar5;
  longlong lVar6;
  undefined8 uVar7;
  ulonglong uVar8;
  longlong lVar9;
  int iVar10;
  int iVar11;
  ulonglong uVar12;
  undefined4 uVar13;
  ulonglong uVar14;
  int *piVar15;
  ulonglong uVar16;
  longlong lVar17;
  longlong lVar18;
  ulonglong uVar19;
  undefined1 auStack_1f8 [32];
  undefined *local_1d8;
  undefined8 *local_1c8;
  int *local_1c0;
  int *local_1b8;
  int *local_1b0;
  undefined8 local_1a8;
  undefined8 uStack_1a0;
  undefined8 local_198;
  undefined8 uStack_190;
  undefined4 local_188;
  undefined4 uStack_184;
  undefined4 uStack_180;
  undefined4 uStack_17c;
  undefined4 local_178;
  undefined4 uStack_174;
  undefined4 uStack_170;
  undefined4 uStack_16c;
  longlong local_168;
  int *local_160;
  undefined4 local_158;
  int *local_150;
  undefined4 local_148;
  int *local_140;
  undefined4 local_138;
  undefined1 local_128 [224];
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_1f8;
  iVar11 = *(int *)(param_1 + 0x298);
  iVar1 = *(int *)(param_1 + 0x358);
  lVar17 = (longlong)iVar1;
  uVar14 = 0;
  iVar10 = *(int *)(param_1 + 0x3a0);
  lVar18 = (longlong)iVar10;
  uVar13 = 0;
  *(undefined4 *)(param_1 + 0x188) = 0;
  local_1c8 = param_2;
  local_1b8 = (int *)FUN_142cee0e0(param_1 + 0x90,iVar11 * 4);
  local_1c0 = (int *)FUN_142cee0e0(param_1 + 0x90,iVar1 * 4);
  local_1b0 = (int *)FUN_142cee0e0(param_1 + 0x90,iVar10 * 4);
  lVar6 = FUN_142cee0e0(param_1 + 0x90,iVar11 * 4);
  *(undefined4 *)(param_1 + 0x48c) = 0;
  if (*(int *)(param_1 + 0x488) < 0) {
    *(undefined4 *)(param_1 + 0x488) = 0;
    func_0x000142cadf00(*(undefined8 *)(param_1 + 0x480));
    local_1d8 = &DAT_142f7aa00;
    uVar7 = func_0x000142cadee0(*(int *)(param_1 + 0x488) << 2,0x10,&DAT_142f7aa00,0);
    *(undefined8 *)(param_1 + 0x480) = uVar7;
  }
  piVar5 = local_1b0;
  piVar4 = local_1b8;
  piVar3 = local_1c0;
  uVar8 = uVar14;
  uVar12 = uVar14;
  uVar16 = uVar14;
  piVar15 = local_1b8;
  uVar19 = uVar14;
  local_158 = uVar13;
  if (0 < iVar11) {
    do {
      lVar9 = *(longlong *)(param_1 + 0x288);
      iVar10 = (int)uVar12;
      if ((*(int *)(uVar16 + lVar9) == iVar10) && (*(char *)(uVar16 + 0x1af + lVar9) != '\0')) {
        *(undefined4 *)(uVar16 + 0x194 + lVar9) = 0xffffffff;
        *piVar15 = iVar10;
        *(int *)(lVar6 + uVar8 * 4) = (int)uVar19;
        uVar19 = (ulonglong)((int)uVar19 + 1);
        piVar15 = piVar15 + 1;
      }
      local_158 = (undefined4)uVar19;
      uVar8 = uVar8 + 1;
      uVar12 = (ulonglong)(iVar10 + 1);
      uVar16 = uVar16 + 0x1c0;
    } while ((longlong)uVar8 < (longlong)iVar11);
  }
  uVar8 = uVar14;
  piVar15 = local_1b0;
  uVar12 = uVar14;
  uVar16 = uVar14;
  local_138 = uVar13;
  if (0 < lVar18) {
    do {
      lVar9 = *(longlong *)(param_1 + 0x390) + uVar12;
      iVar11 = (int)uVar8;
      if (*(int *)(lVar9 + 0xac) == iVar11) {
        iVar10 = *(int *)(lVar9 + 0xb0);
        if ((*(char *)((longlong)iVar10 * 0x1c0 + 0x1af + *(longlong *)(param_1 + 0x288)) != '\0')
           && (iVar2 = *(int *)(lVar9 + 0xbc),
              *(char *)((longlong)iVar2 * 0x1c0 + 0x1af + *(longlong *)(param_1 + 0x288)) != '\0'))
        {
          *piVar15 = iVar11;
          uVar16 = (ulonglong)((int)uVar16 + 1);
          piVar15 = piVar15 + 1;
          *(undefined4 *)(lVar9 + 200) = *(undefined4 *)(lVar6 + (longlong)iVar10 * 4);
          *(undefined4 *)(lVar9 + 0xcc) = *(undefined4 *)(lVar6 + (longlong)iVar2 * 4);
        }
      }
      local_138 = (undefined4)uVar16;
      lVar18 = lVar18 + -1;
      uVar8 = (ulonglong)(iVar11 + 1);
      uVar12 = uVar12 + 0xe0;
    } while (lVar18 != 0);
  }
  uVar8 = uVar14;
  uVar12 = uVar14;
  piVar15 = local_1c0;
  if (0 < iVar1) {
    do {
      lVar18 = *(longlong *)(param_1 + 0x348);
      iVar11 = (int)uVar8;
      if (((*(int *)(uVar12 + 0xc + lVar18) == iVar11) &&
          (*(char *)(uVar12 + 0x52 + lVar18) != '\0')) &&
         (*(char *)(uVar12 + 0x51 + lVar18) != '\0')) {
        *piVar15 = iVar11;
        uVar14 = (ulonglong)((int)uVar14 + 1);
        piVar15 = piVar15 + 1;
        iVar1 = *(int *)((longlong)*(int *)(uVar12 + 0x20 + lVar18) * 0xc0 + 0x50 +
                        *(longlong *)(param_1 + 0x2b8));
        *(undefined4 *)(uVar12 + lVar18) =
             *(undefined4 *)
              (lVar6 + (longlong)
                       *(int *)((longlong)*(int *)(uVar12 + 0x14 + lVar18) * 0xc0 + 0x50 +
                               *(longlong *)(param_1 + 0x2b8)) * 4);
        *(undefined4 *)(uVar12 + 4 + lVar18) = *(undefined4 *)(lVar6 + (longlong)iVar1 * 4);
      }
      uVar13 = (undefined4)uVar14;
      lVar17 = lVar17 + -1;
      uVar8 = (ulonglong)(iVar11 + 1);
      uVar12 = uVar12 + 0x58;
    } while (lVar17 != 0);
  }
  local_1a8 = *local_1c8;
  uStack_1a0 = local_1c8[1];
  local_198 = local_1c8[2];
  uStack_190 = local_1c8[3];
  local_188 = *(undefined4 *)(local_1c8 + 4);
  uStack_184 = *(undefined4 *)((longlong)local_1c8 + 0x24);
  uStack_180 = *(undefined4 *)(local_1c8 + 5);
  uStack_17c = *(undefined4 *)((longlong)local_1c8 + 0x2c);
  local_178 = *(undefined4 *)(local_1c8 + 6);
  uStack_174 = *(undefined4 *)((longlong)local_1c8 + 0x34);
  uStack_170 = *(undefined4 *)(local_1c8 + 7);
  uStack_16c = *(undefined4 *)((longlong)local_1c8 + 0x3c);
  local_160 = local_1b8;
  local_150 = local_1c0;
  local_140 = local_1b0;
  local_168 = param_1;
  local_148 = uVar13;
  FUN_142cf7a90(local_128,&local_1a8);
  func_0x000142cf91e0(local_128);
  FUN_142cfd1c0(&local_1c8);
  FUN_142cf7c80(local_128);
  FUN_142cf7e50(local_128);
  FUN_142cf7c10(local_128);
  FUN_142cee300(param_1 + 0x90,lVar6);
  FUN_142cee300(param_1 + 0x90,piVar5);
  FUN_142cee300(param_1 + 0x90,piVar3);
  FUN_142cee300(param_1 + 0x90,piVar4);
  FUN_142cfd1c0(&local_1c8);
  FUN_142caf970(param_1 + 0x1b0,param_1);
  FUN_142cee2b0(param_1 + 0x90);
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_1f8);
}

