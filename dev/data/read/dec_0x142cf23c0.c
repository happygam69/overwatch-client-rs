
/* Walks a brush CSG tree (ops 0..5 over 0x60-byte hulls) and emits a triangle mesh */

void BrushTreeToMesh(undefined8 *param_1,longlong *param_2)

{
  undefined4 *puVar1;
  longlong lVar2;
  longlong lVar3;
  longlong lVar4;
  undefined8 uVar5;
  longlong lVar6;
  longlong lVar7;
  longlong lVar8;
  ulonglong uVar9;
  uint uVar10;
  ulonglong uVar11;
  undefined8 *puVar12;
  ulonglong uVar13;
  int iVar14;
  longlong lVar15;
  undefined8 *puVar16;
  undefined4 local_98;
  undefined4 uStack_94;
  undefined4 uStack_90;
  undefined4 uStack_8c;
  longlong local_88;
  longlong lStack_80;
  undefined8 local_78;
  longlong lStack_70;
  undefined8 local_68;
  longlong lStack_60;
  int local_58;
  int iStack_54;
  undefined4 local_50;
  int local_4c;
  int local_48;
  undefined4 local_44;
  int local_40;
  int local_3c;
  undefined8 *local_38;
  int local_30;
  uint local_2c;
  
  lVar6 = *param_2;
  lVar2 = param_2[1];
  local_88 = 0;
  lStack_80 = 0;
  local_78 = 0;
  lStack_70 = 0;
  local_68 = 0;
  lStack_60 = 0;
  local_30 = -1;
  uVar13 = 0;
  local_38 = (undefined8 *)0x0;
  local_3c = 0;
  local_58 = *(int *)(lVar6 + 0x14);
  iStack_54 = *(int *)(lVar6 + 0x14);
  local_44 = *(undefined4 *)(lVar6 + 0x14);
  local_50 = 0;
  local_2c = 0;
  uVar9 = uVar13;
  for (iVar14 = *(int *)(*(longlong *)(lVar6 + 8) + 0x10 + (longlong)*(int *)(lVar6 + 0x18) * 0x28);
      iVar14 != -1; iVar14 = *(int *)(*(longlong *)(lVar6 + 8) + 0x10 + (longlong)iVar14 * 0x28)) {
    local_2c = (int)uVar9 + 1;
    uVar9 = (ulonglong)local_2c;
  }
  *(int *)(param_1 + 1) = local_58;
  local_40 = iStack_54 + -2 + local_2c * 2;
  local_48 = local_40 * 3;
  local_4c = 0;
  *(int *)(param_1 + 3) = local_40;
  if (lVar2 == 0) {
    uVar5 = func_0x000142cadee0(local_58 << 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    *param_1 = uVar5;
    uVar5 = func_0x000142cadee0(*(int *)(param_1 + 3) * 0x18,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  }
  else {
    uVar5 = FUN_142cee0e0(lVar2,local_58 << 4);
    *param_1 = uVar5;
    uVar5 = FUN_142cee0e0(lVar2,*(int *)(param_1 + 3) * 0x18);
  }
  param_1[2] = uVar5;
  FUN_142cf0360(&local_88,param_2);
  while (lVar6 = (longlong)local_3c, local_3c < local_58) {
    local_3c = local_3c + 1;
    lVar6 = *(longlong *)(lStack_70 + lVar6 * 8);
    switch(*(undefined4 *)(lVar6 + 0x28)) {
    case 0:
      FUN_142cf07d0(&local_38,*(undefined8 *)(lVar6 + 0x20));
      *(longlong *)(*(longlong *)(lVar6 + 0x20) + 0x40) = *(longlong *)(lVar6 + 0x20);
      break;
    case 1:
      lVar15 = *(longlong *)(*(longlong *)(lVar6 + 0x20) + 0x28);
      lVar8 = *(longlong *)(lVar15 + 0x40);
      if (*(int *)(*(longlong *)(lVar8 + 0x38) + 0x28) == 5) {
        puVar16 = (undefined8 *)((longlong)iStack_54 * 0x60 + lStack_80);
        iVar14 = iStack_54 + 1;
        iStack_54 = iStack_54 + 2;
        puVar12 = (undefined8 *)((longlong)iVar14 * 0x60 + lStack_80);
        uVar5 = *(undefined8 *)(lVar8 + 0x38);
        *puVar16 = 0;
        puVar16[1] = 0;
        puVar16[2] = 0;
        *(undefined4 *)(puVar16 + 3) = 0;
        *puVar12 = 0;
        puVar12[1] = 0;
        puVar12[2] = 0;
        *(undefined4 *)(puVar12 + 3) = 0;
        puVar16[8] = 0;
        puVar12[8] = 0;
        puVar16[7] = lVar6;
        puVar12[7] = uVar5;
        puVar16[9] = 0;
        puVar12[9] = 0;
        puVar16[4] = puVar12;
        puVar12[4] = puVar16;
        lVar6 = *(longlong *)(lVar6 + 0x20);
        lVar3 = *(longlong *)(lVar8 + 0x28);
        lVar4 = *(longlong *)(lVar6 + 0x28);
        puVar16[6] = lVar8;
        *(undefined8 **)(lVar8 + 0x28) = puVar16;
        puVar16[5] = lVar4;
        *(undefined8 **)(lVar4 + 0x30) = puVar16;
        puVar12[6] = lVar6;
        *(undefined8 **)(lVar6 + 0x28) = puVar12;
        puVar12[5] = lVar3;
        *(undefined8 **)(lVar3 + 0x30) = puVar12;
      }
      FUN_142cf0cc0(&local_38,lVar15);
      break;
    case 2:
      lVar15 = *(longlong *)(lVar6 + 0x20);
      lVar8 = *(longlong *)(lVar15 + 0x28);
      lVar3 = *(longlong *)(lVar8 + 0x40);
      if (*(int *)(*(longlong *)(lVar3 + 0x38) + 0x28) == 5) {
        puVar16 = (undefined8 *)((longlong)iStack_54 * 0x60 + lStack_80);
        iVar14 = iStack_54 + 1;
        iStack_54 = iStack_54 + 2;
        puVar12 = (undefined8 *)((longlong)iVar14 * 0x60 + lStack_80);
        uVar5 = *(undefined8 *)(lVar3 + 0x38);
        *puVar16 = 0;
        puVar16[1] = 0;
        puVar16[2] = 0;
        *(undefined4 *)(puVar16 + 3) = 0;
        *puVar12 = 0;
        puVar12[1] = 0;
        puVar12[2] = 0;
        *(undefined4 *)(puVar12 + 3) = 0;
        puVar16[8] = 0;
        puVar12[8] = 0;
        puVar16[7] = lVar6;
        puVar12[7] = uVar5;
        puVar16[9] = 0;
        puVar12[9] = 0;
        puVar16[4] = puVar12;
        puVar12[4] = puVar16;
        lVar6 = *(longlong *)(lVar6 + 0x20);
        lVar4 = *(longlong *)(lVar3 + 0x28);
        lVar7 = *(longlong *)(lVar6 + 0x28);
        puVar16[6] = lVar3;
        *(undefined8 **)(lVar3 + 0x28) = puVar16;
        puVar16[5] = lVar7;
        *(undefined8 **)(lVar7 + 0x30) = puVar16;
        puVar12[6] = lVar6;
        *(undefined8 **)(lVar6 + 0x28) = puVar12;
        puVar12[5] = lVar4;
        *(undefined8 **)(lVar4 + 0x30) = puVar12;
      }
      FUN_142cf0cc0(&local_38,lVar8);
      FUN_142cf07d0(&local_38,lVar15);
      *(longlong *)(lVar15 + 0x40) = lVar15;
      break;
    case 3:
      lVar8 = FUN_142cefd70(&local_88,lVar6);
      lVar15 = *(longlong *)(lVar8 + 0x40);
      if (*(int *)(*(longlong *)(lVar15 + 0x38) + 0x28) == 5) {
        iVar14 = iStack_54 + 1;
        puVar16 = (undefined8 *)((longlong)iStack_54 * 0x60 + lStack_80);
        iStack_54 = iStack_54 + 2;
        puVar12 = (undefined8 *)((longlong)iVar14 * 0x60 + lStack_80);
        uVar5 = *(undefined8 *)(lVar15 + 0x38);
        *puVar16 = 0;
        puVar16[1] = 0;
        puVar16[2] = 0;
        *(undefined4 *)(puVar16 + 3) = 0;
        *puVar12 = 0;
        puVar12[1] = 0;
        puVar12[2] = 0;
        *(undefined4 *)(puVar12 + 3) = 0;
        puVar16[8] = 0;
        puVar12[8] = 0;
        puVar16[7] = lVar6;
        puVar12[7] = uVar5;
        puVar16[9] = 0;
        puVar12[9] = 0;
        puVar16[4] = puVar12;
        puVar12[4] = puVar16;
        lVar6 = *(longlong *)(lVar6 + 0x20);
        lVar3 = *(longlong *)(lVar15 + 0x28);
        lVar4 = *(longlong *)(lVar6 + 0x28);
        puVar16[6] = lVar15;
        *(undefined8 **)(lVar15 + 0x28) = puVar16;
        puVar16[5] = lVar4;
        *(undefined8 **)(lVar4 + 0x30) = puVar16;
        puVar12[6] = lVar6;
        *(undefined8 **)(lVar6 + 0x28) = puVar12;
        puVar12[5] = lVar3;
        *(undefined8 **)(lVar3 + 0x30) = puVar12;
        *(undefined8 **)(lVar8 + 0x40) = puVar16;
      }
      else {
        *(undefined8 *)(lVar8 + 0x40) = *(undefined8 *)(lVar6 + 0x20);
      }
      break;
    case 4:
      lVar15 = *(longlong *)(lVar6 + 0x20);
      lVar7 = FUN_142cefd70(&local_88,lVar6);
      lVar8 = *(longlong *)(lVar7 + 0x40);
      puVar12 = (undefined8 *)((longlong)iStack_54 * 0x60 + lStack_80);
      iVar14 = iStack_54 + 1;
      iStack_54 = iStack_54 + 2;
      puVar16 = (undefined8 *)((longlong)iVar14 * 0x60 + lStack_80);
      uVar5 = *(undefined8 *)(lVar8 + 0x38);
      *puVar12 = 0;
      puVar12[1] = 0;
      puVar12[2] = 0;
      *(undefined4 *)(puVar12 + 3) = 0;
      *puVar16 = 0;
      puVar16[1] = 0;
      puVar16[2] = 0;
      *(undefined4 *)(puVar16 + 3) = 0;
      puVar12[8] = 0;
      puVar16[8] = 0;
      puVar12[7] = lVar6;
      puVar16[7] = uVar5;
      puVar12[9] = 0;
      puVar16[9] = 0;
      puVar12[4] = puVar16;
      puVar16[4] = puVar12;
      lVar6 = *(longlong *)(lVar6 + 0x20);
      lVar3 = *(longlong *)(lVar8 + 0x28);
      lVar4 = *(longlong *)(lVar6 + 0x28);
      puVar12[6] = lVar8;
      *(undefined8 **)(lVar8 + 0x28) = puVar12;
      puVar12[5] = lVar4;
      *(undefined8 **)(lVar4 + 0x30) = puVar12;
      puVar16[6] = lVar6;
      *(undefined8 **)(lVar6 + 0x28) = puVar16;
      puVar16[5] = lVar3;
      *(undefined8 **)(lVar3 + 0x30) = puVar16;
      *(undefined8 **)(lVar7 + 0x40) = puVar12;
      FUN_142cf07d0(&local_38,lVar15);
      *(longlong *)(lVar15 + 0x40) = lVar15;
      break;
    case 5:
      FUN_142cf01b0(&local_88,lVar6);
    }
  }
  uVar9 = uVar13;
  uVar11 = uVar13;
  if (0 < iStack_54) {
    do {
      uVar10 = (int)uVar11 + 1;
      *(undefined8 *)(uVar9 + 0x40 + lStack_80) = 0;
      uVar9 = uVar9 + 0x60;
      uVar11 = (ulonglong)uVar10;
    } while ((int)uVar10 < iStack_54);
  }
  uVar9 = uVar13;
  uVar11 = uVar13;
  if (0 < iStack_54) {
    do {
      if (*(longlong *)(uVar11 + 0x40 + lStack_80) == 0) {
        lVar15 = (longlong)(int)uVar9 * 0x60;
        *(longlong *)(lStack_60 + (longlong)local_4c * 8) = lStack_80 + lVar15;
        local_4c = local_4c + 1;
        lVar6 = lStack_80 + lVar15;
        do {
          *(undefined8 *)(lVar6 + 0x40) = local_78;
          lVar6 = *(longlong *)(lVar6 + 0x30);
        } while (lVar6 != lVar15 + lStack_80);
      }
      uVar10 = (int)uVar9 + 1;
      uVar9 = (ulonglong)uVar10;
      uVar11 = uVar11 + 0x60;
    } while ((int)uVar10 < iStack_54);
  }
  uVar9 = uVar13;
  uVar11 = uVar13;
  if (0 < local_58) {
    do {
      FUN_142ced510(&local_98,(longlong)(int)uVar9 * 0x30 + local_88);
      uVar10 = (int)uVar9 + 1;
      puVar1 = (undefined4 *)(uVar11 + local_88);
      *puVar1 = local_98;
      puVar1[1] = uStack_94;
      puVar1[2] = uStack_90;
      puVar1[3] = uStack_8c;
      uVar9 = (ulonglong)uVar10;
      uVar11 = uVar11 + 0x30;
    } while ((int)uVar10 < local_58);
  }
  if (local_30 == 0) {
    if (0 < local_4c) {
      do {
        FUN_142cef7f0(&local_88,uVar13);
        uVar10 = (int)uVar13 + 1;
        uVar13 = (ulonglong)uVar10;
      } while ((int)uVar10 < local_4c);
    }
  }
  else if (0 < local_4c) {
    do {
      FUN_142ceeee0(&local_88,uVar13);
      uVar10 = (int)uVar13 + 1;
      uVar13 = (ulonglong)uVar10;
    } while ((int)uVar10 < local_4c);
  }
  FUN_142cf0ae0(&local_88,param_1);
  puVar12 = local_38;
  if (local_38 != (undefined8 *)0x0) {
    FUN_142ceee30(&local_38,local_38[1]);
    FUN_142ceee30(&local_38,puVar12[2]);
    *puVar12 = 0;
    puVar12[1] = 0;
    puVar12[2] = 0;
    *(undefined4 *)(puVar12 + 3) = 0;
  }
  local_38 = (undefined8 *)0x0;
  if (lVar2 == 0) {
    func_0x000142cadf00(local_88);
    func_0x000142cadf00(lStack_80);
    func_0x000142cadf00(local_78);
    func_0x000142cadf00(lStack_70);
    func_0x000142cadf00(local_68);
    func_0x000142cadf00(lStack_60);
    return;
  }
  FUN_142cee300(lVar2,lStack_60);
  FUN_142cee300(lVar2,local_68);
  FUN_142cee300(lVar2,lStack_70);
  FUN_142cee300(lVar2,local_78);
  FUN_142cee300(lVar2,lStack_80);
  FUN_142cee300(lVar2,local_88);
  return;
}

