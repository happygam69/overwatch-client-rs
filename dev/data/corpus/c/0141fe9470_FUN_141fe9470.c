
// WARNING: Type propagation algorithm not settling
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

longlong * FUN_141fe9470(longlong *param_1)

{
  undefined8 *puVar1;
  undefined4 *puVar2;
  ushort uVar3;
  int iVar4;
  undefined4 uVar5;
  longlong lVar6;
  bool bVar7;
  longlong lVar8;
  char cVar9;
  char cVar10;
  uint uVar11;
  ulonglong uVar12;
  ulonglong uVar13;
  uint uVar14;
  ulonglong *puVar15;
  ulonglong uVar16;
  ulonglong uVar17;
  byte bVar18;
  int *piVar19;
  byte local_res8;
  char local_res10 [8];
  byte local_res18 [8];
  char local_res20 [8];
  byte local_78;
  uint local_74;
  undefined8 local_70;
  longlong *local_68;
  undefined8 local_60;
  undefined8 uStack_58;
  byte local_50;
  byte bStack_4f;
  uint uStack_4e;
  undefined2 uStack_4a;
  
  uVar14 = *(uint *)(param_1 + 0x4c);
  if ((int)uVar14 < 1) {
    local_68 = (longlong *)((longlong)ThreadLocalStoragePointer + (ulonglong)__tls_index * 8);
    do {
      uVar16 = 0;
      iVar4 = (int)param_1[0x4b];
      if ((int)param_1[9] <= iVar4) {
                    // WARNING: Subroutine does not return
        FUN_141c23430(param_1 + 5,0x18);
      }
      bVar18 = *(byte *)(param_1[8] + 0x11 + (longlong)iVar4 * 0x18);
      puVar1 = (undefined8 *)(param_1[8] + (longlong)iVar4 * 0x18);
      local_74 = bVar18 >> 3 & 0x1fffff01;
      local_78 = (byte)((ulonglong)bVar18 & 0xffffffffffffff01);
      uVar14 = *(uint *)*puVar1;
      *(int *)((longlong)puVar1 + 0xc) = *(int *)((longlong)puVar1 + 0xc) + 1;
      *puVar1 = (uint *)*puVar1 + 1;
      local_70._0_4_ = uVar14;
      if ((uVar14 >> 0x1e & 1) != 0) {
        *(int *)(param_1 + 0x4b) = (int)param_1[0x4b] + 1;
      }
      if ((*(byte *)((longlong)puVar1 + 0x11) & 4) != 0) {
        uVar14 = ((uint)*(byte *)(puVar1 + 2) | uVar14 >> 0x1a & 0x10) << 0x1a | uVar14 & 0x3ffffff;
        local_70._0_4_ = uVar14;
      }
      local_70._0_4_ = uVar14;
      if (((bVar18 >> 1 & 1) == 0) && ((uVar14 >> 0x1d & 1) == 0)) {
        local_res8 = 0;
LAB_141fe956a:
        if (local_78 != 0) {
          uVar17 = (ulonglong)bVar18 & 0xffffffffffffff01;
          if ((uVar14 & 0x10000000) == 0) {
            uVar17 = uVar16;
          }
          local_78 = (byte)uVar17;
        }
        lVar6 = *param_1;
        puVar15 = &local_70;
        do {
          uVar11 = (uint)*puVar15 & 0x3ffffff;
          if (uVar11 < *(uint *)(lVar6 + 0x50)) {
            puVar15 = (ulonglong *)
                      ((ulonglong)((uint)*puVar15 & 0x3ffffff) + *(longlong *)(lVar6 + 0x58));
          }
          else {
            local_70._4_4_ = uVar11 - *(uint *)(lVar6 + 0x50);
            puVar15 = (ulonglong *)
                      func_0x000141fe7960(lVar6 + 0x10,(uint *)((longlong)&local_70 + 4));
          }
        } while ((puVar15[1] & 0x10) != 0);
        if (((bVar18 >> 4 & 1) == 0) ||
           (uVar17 = *puVar15, uVar13 = (uVar17 & 0xfff000000000000) << 3,
           uVar13 = ((uVar17 & 0xffff000000000000) * 0x20 ^ uVar13) & 0xaaaaaaaaaaaaaaaa ^ uVar13,
           uVar12 = uVar13 >> 2, uVar12 = (uVar13 * 4 ^ uVar12) & 0xcccccccccccccccc ^ uVar12,
           uVar12 = (uVar12 & 0xf0f0f0f0f0f0f0f) << 4 ^ uVar12 >> 4,
           (((uint)(byte)(uVar12 >> 0x38) | ((uint)(uVar12 >> 0x20) & 0xff0000) >> 8) + 1 & 0xfff)
           == 0x9c)) {
LAB_141fe96b9:
          *(uint *)((longlong)param_1 + 0x3a) = uVar14;
          param_1[6] = *puVar15;
          uVar16 = puVar15[1];
          *(ushort *)(param_1 + 7) = (ushort)uVar16;
          if (*(int *)(*local_68 + 0x50) < _DAT_1441b9768) {
                    // WARNING: Subroutine does not return
            FUN_1426c3bcc(&DAT_1441b9768);
          }
          uVar3 = *(ushort *)(param_1 + 7);
          if (((int)uVar14 < 0) && (-1 < (char)uVar3)) {
            bVar7 = true;
          }
          else {
            bVar7 = false;
          }
          if (((uVar3 & 8) == 0) || (bVar7)) {
            bVar18 = 0;
          }
          else {
            bVar18 = 1;
          }
          if (((ushort)uVar16 & 4) == 0) {
            if ((param_1[6] & 0xffff800000000000U) != _DAT_1441b9760) goto LAB_141fe9784;
            cVar10 = func_0x000141fcbf40(*(undefined8 *)((longlong)puVar15 + 10));
            if (cVar10 == '\0') {
              uStack_58 = *puVar15;
              local_50 = (byte)(short)puVar15[1];
              bStack_4f = (byte)((ushort)(short)puVar15[1] >> 8);
              local_60 = *(int **)((longlong)puVar15 + 10);
              uStack_4e = uVar14;
              FUN_1406a69c0(param_1 + 10,&local_60);
            }
            else {
              local_60 = (int *)((longlong)puVar15 + 0x12);
              bStack_4f = ((char)local_74 << 2 | local_res8) * '\x02' | bStack_4f & 0xe0 | local_78;
              uStack_58 = (ulonglong)uVar14;
              local_50 = 0;
              cVar10 = FUN_140847e10(param_1 + 8,(int)param_1[9] + 1);
              if (cVar10 != '\0') {
                lVar8 = param_1[9];
                lVar6 = param_1[8];
                puVar2 = (undefined4 *)(lVar6 + (longlong)(int)lVar8 * 0x18);
                *puVar2 = (undefined4)local_60;
                puVar2[1] = local_60._4_4_;
                puVar2[2] = (undefined4)uStack_58;
                puVar2[3] = uStack_58._4_4_;
                *(ulonglong *)(lVar6 + 0x10 + (longlong)(int)lVar8 * 0x18) =
                     CONCAT26(uStack_4a,CONCAT42(uStack_4e,CONCAT11(bStack_4f,local_50)));
                *(int *)(param_1 + 9) = (int)param_1[9] + 1;
              }
            }
          }
          else {
            FUN_141fea690(param_1,puVar15,local_res8,
                          (*(uint *)((longlong)param_1 + 0x3a) & 0xc000000) == 0,local_res18,
                          local_res20);
            if ((local_res18[0] != 0) || (local_res20[0] != '\0')) {
              bVar18 = bVar18 & local_res18[0];
LAB_141fe9784:
              cVar10 = (char)local_74;
              if ((0 < (int)param_1[3]) && ((*(byte *)(param_1 + 7) & 2) != 0)) {
                local_res10[0] = '\0';
                cVar9 = FUN_141feac90(param_1,&local_74,&local_70,puVar15,local_res8,cVar10,local_78
                                      ,local_res10);
                if (cVar9 != '\0') goto LAB_141fe99e3;
                if (local_res10[0] != '\0') goto LAB_141fe99b4;
              }
              if (((uVar3 & 8) != 0) && (bVar18 != 0)) {
                if ((puVar15[1] & 8) == 0) {
                  piVar19 = (int *)0x0;
                }
                else {
                  piVar19 = (int *)((longlong)puVar15 + 10);
                  if (*(int *)(*local_68 + 0x50) < _DAT_1441b9768) {
                    // WARNING: Subroutine does not return
                    FUN_1426c3bcc(&DAT_1441b9768);
                  }
                  if ((*puVar15 & 0xffff800000000000) == _DAT_1441b9760) {
                    piVar19 = (int *)((longlong)puVar15 + 0x12);
                  }
                  else if ((puVar15[1] & 0x100) != 0) {
                    piVar19 = piVar19 + (longlong)*piVar19 * 2 + 1;
                  }
                }
                uStack_58 = (ulonglong)uVar14;
                bVar18 = ((*(byte *)(param_1 + 7) >> 7 | cVar10 * '\x02') * '\x02' | local_res8) *
                         '\x02';
                bStack_4f = bVar18 | bStack_4f & 0xe0 | local_78;
                local_50 = (byte)(uVar14 >> 0x1a) & 0xf;
                local_60 = piVar19;
                cVar10 = FUN_140847e10(param_1 + 8,(int)param_1[9] + 1);
                if (cVar10 != '\0') {
                  lVar8 = param_1[9];
                  lVar6 = param_1[8];
                  puVar2 = (undefined4 *)(lVar6 + (longlong)(int)lVar8 * 0x18);
                  *puVar2 = (undefined4)local_60;
                  puVar2[1] = local_60._4_4_;
                  puVar2[2] = (undefined4)uStack_58;
                  puVar2[3] = uStack_58._4_4_;
                  *(ulonglong *)(lVar6 + 0x10 + (longlong)(int)lVar8 * 0x18) =
                       CONCAT26(uStack_4a,CONCAT42(uStack_4e,CONCAT11(bStack_4f,local_50)));
                  *(int *)(param_1 + 9) = (int)param_1[9] + 1;
                }
                if ((bVar18 & 4) != 0) goto LAB_141fe99b4;
              }
              if ((local_78 == 0) || ((uVar14 >> 0x1c & 1) == 0)) {
                if ((*(ushort *)(param_1 + 7) & 0x100) == 0) goto LAB_141fe99e3;
                uVar5 = *(undefined4 *)((longlong)puVar15 + 10);
                param_1[0x4d] = (longlong)puVar15 + 0xe;
                *(undefined4 *)(param_1 + 0x4c) = uVar5;
              }
            }
          }
        }
        else {
          bVar7 = false;
          uVar12 = uVar16;
          if (0 < (longlong)(int)param_1[3]) {
            do {
              if (bVar7) goto LAB_141fe96b9;
              lVar6 = param_1[2];
              if (((*(ulonglong *)(lVar6 + 8 + uVar16) == uVar17) &&
                  (uVar11 = *(uint *)(lVar6 + 0x18 + uVar16),
                  ((uVar11 ^ *(uint *)(lVar6 + 0x1c + uVar16)) & 0x3ffffff) == 0)) &&
                 ((uVar11 >> 0x1a & 1) != 0)) {
                bVar7 = true;
              }
              else {
                bVar7 = false;
              }
              uVar12 = uVar12 + 1;
              uVar16 = uVar16 + 0x20;
            } while ((longlong)uVar12 < (longlong)(int)param_1[3]);
            if (bVar7) goto LAB_141fe96b9;
          }
        }
      }
      else {
        local_res8 = 1;
        if ((uVar14 & 0x10000000) != 0) goto LAB_141fe956a;
      }
LAB_141fe99b4:
      uVar14 = *(uint *)(param_1 + 0x4c);
    } while ((int)uVar14 < 1);
  }
  *(uint *)(param_1 + 0x4c) = uVar14 - 1;
  param_1[6] = *(longlong *)(param_1[0x4d] + -8 + (ulonglong)uVar14 * 8);
LAB_141fe99e3:
  return param_1 + 5;
}

