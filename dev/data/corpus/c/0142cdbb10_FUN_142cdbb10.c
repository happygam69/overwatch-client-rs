
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cdbb10(undefined8 *param_1,undefined8 *param_2,longlong param_3,code *param_4)

{
  undefined8 *puVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined8 uVar5;
  char cVar6;
  ulonglong uVar7;
  undefined8 *puVar8;
  undefined8 *puVar9;
  undefined8 *puVar10;
  undefined8 *puVar11;
  undefined8 *puVar12;
  undefined8 *puVar13;
  undefined1 auStack_f8 [32];
  code *local_d8;
  ulonglong local_c8;
  undefined8 *local_c0;
  undefined8 *local_b8;
  undefined8 *local_b0;
  undefined8 *local_a8;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined8 local_88;
  undefined8 uStack_80;
  undefined8 local_78;
  undefined8 uStack_70;
  undefined8 local_68;
  undefined8 uStack_60;
  ulonglong local_58;
  
  local_58 = _DAT_143ac5f40 ^ (ulonglong)auStack_f8;
  uVar7 = (longlong)param_2 - (longlong)param_1;
  local_c0 = param_2;
  do {
    if ((longlong)(uVar7 & 0xffffffffffffffc0) < 0x801) {
      puVar9 = param_1;
      puVar10 = param_1;
      if (param_1 != param_2) {
        while (puVar10 = puVar10 + 8, puVar10 != param_2) {
          local_98 = *puVar10;
          uStack_90 = puVar10[1];
          local_88 = puVar10[2];
          uStack_80 = puVar10[3];
          local_78 = puVar10[4];
          uStack_70 = puVar10[5];
          local_68 = puVar10[6];
          uStack_60 = puVar10[7];
          cVar6 = (*param_4)(&local_98,param_1);
          if (cVar6 != '\0') {
                    // WARNING: Subroutine does not return
            FUN_142efe2b0(param_1 + 8,param_1);
          }
          cVar6 = (*param_4)(&local_98,puVar9);
          puVar11 = puVar9;
          puVar12 = puVar10;
          while (puVar1 = puVar11, cVar6 != '\0') {
            uVar5 = puVar1[1];
            *puVar12 = *puVar1;
            puVar12[1] = uVar5;
            uVar5 = puVar1[3];
            puVar12[2] = puVar1[2];
            puVar12[3] = uVar5;
            uVar2 = *(undefined4 *)((longlong)puVar1 + 0x24);
            uVar3 = *(undefined4 *)(puVar1 + 5);
            uVar4 = *(undefined4 *)((longlong)puVar1 + 0x2c);
            *(undefined4 *)(puVar12 + 4) = *(undefined4 *)(puVar1 + 4);
            *(undefined4 *)((longlong)puVar12 + 0x24) = uVar2;
            *(undefined4 *)(puVar12 + 5) = uVar3;
            *(undefined4 *)((longlong)puVar12 + 0x2c) = uVar4;
            uVar2 = *(undefined4 *)((longlong)puVar1 + 0x34);
            uVar3 = *(undefined4 *)(puVar1 + 7);
            uVar4 = *(undefined4 *)((longlong)puVar1 + 0x3c);
            *(undefined4 *)(puVar12 + 6) = *(undefined4 *)(puVar1 + 6);
            *(undefined4 *)((longlong)puVar12 + 0x34) = uVar2;
            *(undefined4 *)(puVar12 + 7) = uVar3;
            *(undefined4 *)((longlong)puVar12 + 0x3c) = uVar4;
            cVar6 = (*param_4)(&local_98,puVar1 + -8);
            puVar11 = puVar1 + -8;
            puVar12 = puVar1;
          }
          *puVar12 = local_98;
          puVar12[1] = uStack_90;
          local_78._4_4_ = (undefined4)((ulonglong)local_78 >> 0x20);
          uStack_70._4_4_ = (undefined4)((ulonglong)uStack_70 >> 0x20);
          puVar12[2] = local_88;
          puVar12[3] = uStack_80;
          *(undefined4 *)(puVar12 + 4) = (undefined4)local_78;
          *(undefined4 *)((longlong)puVar12 + 0x24) = local_78._4_4_;
          *(undefined4 *)(puVar12 + 5) = (undefined4)uStack_70;
          *(undefined4 *)((longlong)puVar12 + 0x2c) = uStack_70._4_4_;
          puVar12[6] = local_68;
          puVar12[7] = uStack_60;
          puVar9 = puVar9 + 8;
        }
      }
LAB_142cdbf33:
                    // WARNING: Subroutine does not return
      FUN_1426c3d40(local_58 ^ (ulonglong)auStack_f8);
    }
    if (param_3 < 1) {
      local_c8 = (longlong)param_2 - (longlong)param_1 >> 6;
      puVar10 = (undefined8 *)((longlong)param_2 - (longlong)param_1 >> 7);
      if (0 < (longlong)puVar10) {
        puVar9 = (undefined8 *)(local_c8 - 1);
        puVar12 = (undefined8 *)((longlong)puVar9 >> 1);
        puVar11 = param_1 + (longlong)puVar10 * 8;
        local_b8 = puVar12;
        local_a8 = puVar9;
        do {
          local_98 = puVar11[-8];
          uStack_90 = puVar11[-7];
          local_88 = puVar11[-6];
          uStack_80 = puVar11[-5];
          puVar10 = (undefined8 *)((longlong)puVar10 + -1);
          local_78 = puVar11[-4];
          uStack_70 = puVar11[-3];
          local_68 = puVar11[-2];
          uStack_60 = puVar11[-1];
          puVar1 = puVar10;
          while ((longlong)puVar1 < (longlong)puVar12) {
            cVar6 = (*param_4)(param_1 + ((longlong)puVar1 * 2 + 2) * 8,
                               param_1 + ((longlong)puVar1 * 2 + 2) * 8 + -8);
            puVar8 = (undefined8 *)((2 - (ulonglong)(cVar6 != '\0')) + (longlong)puVar1 * 2);
            uVar5 = (param_1 + (longlong)puVar8 * 8)[1];
            param_1[(longlong)puVar1 * 8] = param_1[(longlong)puVar8 * 8];
            (param_1 + (longlong)puVar1 * 8)[1] = uVar5;
            uVar5 = (param_1 + (longlong)puVar8 * 8 + 2)[1];
            param_1[(longlong)puVar1 * 8 + 2] = param_1[(longlong)puVar8 * 8 + 2];
            (param_1 + (longlong)puVar1 * 8 + 2)[1] = uVar5;
            puVar9 = param_1 + (longlong)puVar8 * 8 + 4;
            uVar2 = *(undefined4 *)((longlong)puVar9 + 4);
            uVar3 = *(undefined4 *)(puVar9 + 1);
            uVar4 = *(undefined4 *)((longlong)puVar9 + 0xc);
            puVar13 = param_1 + (longlong)puVar1 * 8 + 4;
            *(undefined4 *)puVar13 = *(undefined4 *)puVar9;
            *(undefined4 *)((longlong)puVar13 + 4) = uVar2;
            *(undefined4 *)(puVar13 + 1) = uVar3;
            *(undefined4 *)((longlong)puVar13 + 0xc) = uVar4;
            puVar9 = param_1 + (longlong)puVar8 * 8 + 6;
            uVar2 = *(undefined4 *)((longlong)puVar9 + 4);
            uVar3 = *(undefined4 *)(puVar9 + 1);
            uVar4 = *(undefined4 *)((longlong)puVar9 + 0xc);
            puVar1 = param_1 + (longlong)puVar1 * 8 + 6;
            *(undefined4 *)puVar1 = *(undefined4 *)puVar9;
            *(undefined4 *)((longlong)puVar1 + 4) = uVar2;
            *(undefined4 *)(puVar1 + 1) = uVar3;
            *(undefined4 *)((longlong)puVar1 + 0xc) = uVar4;
            puVar1 = puVar8;
            puVar9 = local_a8;
          }
          if ((puVar1 == puVar12) && ((local_c8 & 1) == 0)) {
            uVar5 = (param_1 + local_c8 * 8 + -8)[1];
            param_1[(longlong)puVar1 * 8] = param_1[local_c8 * 8 + -8];
            (param_1 + (longlong)puVar1 * 8)[1] = uVar5;
            uVar5 = (param_1 + local_c8 * 8 + -6)[1];
            param_1[(longlong)puVar1 * 8 + 2] = param_1[local_c8 * 8 + -6];
            (param_1 + (longlong)puVar1 * 8 + 2)[1] = uVar5;
            puVar13 = param_1 + local_c8 * 8 + -4;
            uVar2 = *(undefined4 *)((longlong)puVar13 + 4);
            uVar3 = *(undefined4 *)(puVar13 + 1);
            uVar4 = *(undefined4 *)((longlong)puVar13 + 0xc);
            puVar8 = param_1 + (longlong)puVar1 * 8 + 4;
            *(undefined4 *)puVar8 = *(undefined4 *)puVar13;
            *(undefined4 *)((longlong)puVar8 + 4) = uVar2;
            *(undefined4 *)(puVar8 + 1) = uVar3;
            *(undefined4 *)((longlong)puVar8 + 0xc) = uVar4;
            puVar13 = param_1 + local_c8 * 8 + -2;
            uVar2 = *(undefined4 *)((longlong)puVar13 + 4);
            uVar3 = *(undefined4 *)(puVar13 + 1);
            uVar4 = *(undefined4 *)((longlong)puVar13 + 0xc);
            puVar1 = param_1 + (longlong)puVar1 * 8 + 6;
            *(undefined4 *)puVar1 = *(undefined4 *)puVar13;
            *(undefined4 *)((longlong)puVar1 + 4) = uVar2;
            *(undefined4 *)(puVar1 + 1) = uVar3;
            *(undefined4 *)((longlong)puVar1 + 0xc) = uVar4;
            puVar1 = puVar9;
          }
          while ((longlong)puVar10 < (longlong)puVar1) {
            puVar9 = (undefined8 *)((longlong)puVar1 + -1 >> 1);
            puVar13 = param_1 + (longlong)puVar9 * 8;
            cVar6 = (*param_4)(puVar13,&local_98);
            puVar12 = local_b8;
            if (cVar6 == '\0') break;
            uVar5 = puVar13[1];
            param_1[(longlong)puVar1 * 8] = *puVar13;
            (param_1 + (longlong)puVar1 * 8)[1] = uVar5;
            uVar5 = puVar13[3];
            param_1[(longlong)puVar1 * 8 + 2] = puVar13[2];
            (param_1 + (longlong)puVar1 * 8 + 2)[1] = uVar5;
            uVar2 = *(undefined4 *)((longlong)puVar13 + 0x24);
            uVar3 = *(undefined4 *)(puVar13 + 5);
            uVar4 = *(undefined4 *)((longlong)puVar13 + 0x2c);
            puVar8 = param_1 + (longlong)puVar1 * 8 + 4;
            *(undefined4 *)puVar8 = *(undefined4 *)(puVar13 + 4);
            *(undefined4 *)((longlong)puVar8 + 4) = uVar2;
            *(undefined4 *)(puVar8 + 1) = uVar3;
            *(undefined4 *)((longlong)puVar8 + 0xc) = uVar4;
            uVar2 = *(undefined4 *)((longlong)puVar13 + 0x34);
            uVar3 = *(undefined4 *)(puVar13 + 7);
            uVar4 = *(undefined4 *)((longlong)puVar13 + 0x3c);
            puVar1 = param_1 + (longlong)puVar1 * 8 + 6;
            *(undefined4 *)puVar1 = *(undefined4 *)(puVar13 + 6);
            *(undefined4 *)((longlong)puVar1 + 4) = uVar2;
            *(undefined4 *)(puVar1 + 1) = uVar3;
            *(undefined4 *)((longlong)puVar1 + 0xc) = uVar4;
            puVar1 = puVar9;
          }
          puVar9 = (undefined8 *)(local_c8 - 1);
          param_1[(longlong)puVar1 * 8] = local_98;
          (param_1 + (longlong)puVar1 * 8)[1] = uStack_90;
          param_1[(longlong)puVar1 * 8 + 2] = local_88;
          (param_1 + (longlong)puVar1 * 8 + 2)[1] = uStack_80;
          puVar13 = param_1 + (longlong)puVar1 * 8 + 4;
          *(undefined4 *)puVar13 = (undefined4)local_78;
          *(undefined4 *)((longlong)puVar13 + 4) = local_78._4_4_;
          *(undefined4 *)(puVar13 + 1) = (undefined4)uStack_70;
          *(undefined4 *)((longlong)puVar13 + 0xc) = uStack_70._4_4_;
          param_1[(longlong)puVar1 * 8 + 6] = local_68;
          (param_1 + (longlong)puVar1 * 8 + 6)[1] = uStack_60;
          param_2 = local_c0;
          puVar11 = puVar11 + -8;
        } while (0 < (longlong)puVar10);
      }
      if (1 < (longlong)local_c8) {
        do {
          puVar10 = param_2 + -8;
          local_98 = *puVar10;
          uStack_90 = param_2[-7];
          local_88 = param_2[-6];
          uStack_80 = param_2[-5];
          local_78 = param_2[-4];
          uStack_70 = param_2[-3];
          local_68 = param_2[-2];
          uStack_60 = param_2[-1];
          uVar5 = param_1[1];
          *puVar10 = *param_1;
          param_2[-7] = uVar5;
          uVar5 = param_1[3];
          param_2[-6] = param_1[2];
          param_2[-5] = uVar5;
          uVar2 = *(undefined4 *)((longlong)param_1 + 0x24);
          uVar3 = *(undefined4 *)(param_1 + 5);
          uVar4 = *(undefined4 *)((longlong)param_1 + 0x2c);
          *(undefined4 *)(param_2 + -4) = *(undefined4 *)(param_1 + 4);
          *(undefined4 *)((longlong)param_2 + -0x1c) = uVar2;
          *(undefined4 *)(param_2 + -3) = uVar3;
          *(undefined4 *)((longlong)param_2 + -0x14) = uVar4;
          uVar2 = *(undefined4 *)((longlong)param_1 + 0x34);
          uVar3 = *(undefined4 *)(param_1 + 7);
          uVar4 = *(undefined4 *)((longlong)param_1 + 0x3c);
          *(undefined4 *)(param_2 + -2) = *(undefined4 *)(param_1 + 6);
          *(undefined4 *)((longlong)param_2 + -0xc) = uVar2;
          *(undefined4 *)(param_2 + -1) = uVar3;
          *(undefined4 *)((longlong)param_2 + -4) = uVar4;
          local_d8 = param_4;
          FUN_142cdb980(param_1,0,(longlong)puVar10 - (longlong)param_1 >> 6,&local_98);
          param_2 = puVar10;
        } while (0x7f < (longlong)((longlong)puVar10 - (longlong)param_1 & 0xffffffffffffffc0U));
      }
      goto LAB_142cdbf33;
    }
    FUN_142cdb5c0(&local_b8,param_1,param_2,param_4);
    puVar9 = local_b0;
    puVar10 = local_b8;
    param_3 = (param_3 >> 1) + (param_3 >> 2);
    if ((longlong)((longlong)local_b8 - (longlong)param_1 & 0xffffffffffffffc0U) <
        (longlong)((longlong)param_2 - (longlong)local_b0 & 0xffffffffffffffc0U)) {
      FUN_142cdbb10(param_1,local_b8,param_3,param_4);
      param_1 = puVar9;
      puVar10 = param_2;
    }
    else {
      FUN_142cdbb10(local_b0,param_2,param_3,param_4);
      local_c0 = puVar10;
    }
    uVar7 = (longlong)puVar10 - (longlong)param_1;
    param_2 = puVar10;
  } while( true );
}

