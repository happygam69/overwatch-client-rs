
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cd75d0(longlong *param_1,undefined8 param_2,undefined8 param_3,float param_4,
                  undefined4 param_5)

{
  float fVar1;
  float fVar2;
  float fVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  char cVar6;
  longlong lVar7;
  longlong lVar8;
  undefined8 *puVar9;
  undefined1 *puVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  ulonglong uVar13;
  float *pfVar14;
  uint uVar15;
  char cVar16;
  uint uVar17;
  int iVar18;
  int iVar19;
  undefined1 auStack_2a8 [32];
  undefined *puStack_288;
  undefined8 uStack_278;
  float fStack_270;
  undefined4 uStack_26c;
  float local_268 [64];
  float afStack_168 [64];
  int local_68;
  ulonglong local_58;
  
  local_58 = _DAT_143ac5f40 ^ (ulonglong)auStack_2a8;
  uVar13 = 0;
  param_1[4] = 0;
  param_1[5] = 0;
  *param_1 = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  param_1[6] = 0;
  param_1[7] = 0;
  if (0.005 <= param_4) {
    local_68 = 0;
    cVar6 = FUN_142d01fa0(local_268,param_2,param_3,param_5);
    if (cVar6 != '\0') {
      uStack_278 = 0;
      *(int *)(param_1 + 6) = local_68 + 2;
      *(int *)((longlong)param_1 + 0x2c) = local_68 * 2;
      uStack_26c = 0;
      *(int *)((longlong)param_1 + 0x34) = local_68 * 6;
      puStack_288 = &DAT_142f7aa00;
      fStack_270 = param_4;
      lVar7 = func_0x000142cadee0(local_68 * 0x18,0x10,&DAT_142f7aa00,0);
      *param_1 = lVar7;
      if (0 < local_68) {
        pfVar14 = local_268;
        uVar11 = uVar13;
        uVar12 = uVar13;
        do {
          lVar7 = *param_1;
          fVar1 = pfVar14[1];
          fVar2 = pfVar14[2];
          *(float *)(uVar11 + lVar7) = (float)uStack_278 + *pfVar14;
          *(float *)(uVar11 + 4 + lVar7) = uStack_278._4_4_ + fVar1;
          *(float *)(uVar11 + 8 + lVar7) = fStack_270 + fVar2;
          uVar11 = uVar11 + 0xc;
          fVar1 = *pfVar14;
          fVar2 = pfVar14[1];
          fVar3 = pfVar14[2];
          lVar8 = (longlong)(local_68 + (int)uVar12);
          uVar15 = (int)uVar12 + 1;
          uVar12 = (ulonglong)uVar15;
          pfVar14 = pfVar14 + 4;
          lVar7 = *param_1;
          *(float *)(lVar7 + lVar8 * 0xc) = fVar1 - (float)uStack_278;
          *(float *)(lVar7 + 4 + lVar8 * 0xc) = fVar2 - uStack_278._4_4_;
          *(float *)(lVar7 + 8 + lVar8 * 0xc) = fVar3 - fStack_270;
        } while ((int)uVar15 < local_68);
      }
      puStack_288 = &DAT_142f7aa00;
      puVar9 = (undefined8 *)func_0x000142cadee0((int)param_1[6] << 4,0x10,&DAT_142f7aa00,0);
      param_1[1] = (longlong)puVar9;
      *puVar9 = 0;
      *(undefined4 *)(puVar9 + 1) = 0x3f800000;
      lVar7 = param_1[1];
      *(undefined4 *)(lVar7 + 0x10) = 0x80000000;
      *(undefined4 *)(lVar7 + 0x14) = 0x80000000;
      *(undefined4 *)(lVar7 + 0x18) = 0xbf800000;
      *(float *)(param_1[1] + 0xc) = param_4;
      *(float *)(param_1[1] + 0x1c) = param_4;
      uVar11 = uVar13;
      uVar12 = uVar13;
      if (0 < local_68) {
        do {
          uVar4 = *(undefined4 *)((longlong)afStack_168 + uVar11 + 4);
          uVar5 = *(undefined4 *)((longlong)afStack_168 + uVar11 + 8);
          uVar15 = (int)uVar12 + 1;
          lVar7 = param_1[1];
          *(undefined4 *)(uVar11 + 0x20 + lVar7) = *(undefined4 *)((longlong)afStack_168 + uVar11);
          *(undefined4 *)(uVar11 + 0x24 + lVar7) = uVar4;
          *(undefined4 *)(uVar11 + 0x28 + lVar7) = uVar5;
          *(float *)(uVar11 + 0x2c + param_1[1]) =
               *(float *)((longlong)afStack_168 + uVar11 + 4) *
               *(float *)((longlong)local_268 + uVar11 + 4) +
               *(float *)((longlong)afStack_168 + uVar11) * *(float *)((longlong)local_268 + uVar11)
               + *(float *)((longlong)afStack_168 + uVar11 + 8) *
                 *(float *)((longlong)local_268 + uVar11 + 8);
          uVar11 = uVar11 + 0x10;
          uVar12 = (ulonglong)uVar15;
        } while ((int)uVar15 < local_68);
      }
      puStack_288 = &DAT_142f7aa00;
      lVar7 = func_0x000142cadee0(*(int *)((longlong)param_1 + 0x34) << 2,0x10,&DAT_142f7aa00,0);
      param_1[2] = lVar7;
      iVar19 = local_68 * 2;
      iVar18 = local_68 * 4;
      uVar11 = uVar13;
      uVar12 = uVar13;
      if (0 < local_68) {
        do {
          cVar6 = (char)uVar12;
          lVar7 = (longlong)(int)uVar11;
          uVar15 = (int)uVar11 + 2;
          *(undefined1 *)(param_1[2] + lVar7 * 4) = 1;
          *(undefined1 *)(param_1[2] + 4 + lVar7 * 4) = 0xff;
          *(char *)(param_1[2] + 1 + lVar7 * 4) = cVar6;
          uVar17 = (int)uVar12 + 1;
          *(char *)(param_1[2] + 5 + lVar7 * 4) = (char)((int)uVar17 % local_68);
          *(undefined1 *)(param_1[2] + 2 + lVar7 * 4) = 0;
          *(char *)(param_1[2] + 6 + lVar7 * 4) = cVar6 + '\x02';
          *(char *)(param_1[2] + 3 + lVar7 * 4) = (char)((int)uVar15 % (local_68 * 2));
          *(char *)(param_1[2] + 7 + lVar7 * 4) = cVar6 * '\x02' + (char)iVar18;
          uVar11 = (ulonglong)uVar15;
          uVar12 = (ulonglong)uVar17;
        } while ((int)uVar17 < local_68);
      }
      cVar6 = (char)iVar19;
      uVar11 = uVar13;
      if (0 < local_68) {
        do {
          uVar15 = (int)uVar11 + 1;
          lVar7 = (longlong)iVar19;
          iVar19 = iVar19 + 2;
          *(undefined1 *)(param_1[2] + lVar7 * 4) = 1;
          *(undefined1 *)(param_1[2] + 4 + lVar7 * 4) = 0xff;
          *(char *)(param_1[2] + 1 + lVar7 * 4) = (char)uVar11 + (char)local_68;
          *(char *)(param_1[2] + 5 + lVar7 * 4) = (char)((int)uVar15 % local_68) + (char)local_68;
          *(char *)(param_1[2] + 2 + lVar7 * 4) = (char)uVar11 + '\x02';
          *(undefined1 *)(param_1[2] + 6 + lVar7 * 4) = 1;
          *(char *)(param_1[2] + 3 + lVar7 * 4) =
               (char)((int)uVar15 % local_68) * '\x02' + '\x01' + (char)iVar18;
          *(char *)(param_1[2] + 7 + lVar7 * 4) =
               (char)((local_68 + -1 + (int)uVar11) % local_68) * '\x02' + '\x01' + cVar6;
          uVar11 = (ulonglong)uVar15;
        } while ((int)uVar15 < local_68);
      }
      uVar11 = uVar13;
      if (0 < local_68) {
        do {
          cVar16 = (char)uVar11;
          lVar7 = (longlong)iVar18;
          iVar18 = iVar18 + 2;
          *(undefined1 *)(param_1[2] + lVar7 * 4) = 1;
          *(undefined1 *)(param_1[2] + 4 + lVar7 * 4) = 0xff;
          *(char *)(param_1[2] + 1 + lVar7 * 4) = cVar16;
          *(char *)(param_1[2] + 5 + lVar7 * 4) = cVar16 + (char)local_68;
          *(char *)(param_1[2] + 2 + lVar7 * 4) = cVar16 + '\x02';
          iVar19 = (int)uVar11;
          *(char *)(param_1[2] + 6 + lVar7 * 4) =
               (char)((local_68 + -1 + iVar19) % local_68) + '\x02';
          *(char *)(param_1[2] + 3 + lVar7 * 4) = cVar16 * '\x02' + cVar6;
          *(char *)(param_1[2] + 7 + lVar7 * 4) =
               (char)((local_68 + -1 + iVar19) % local_68) * '\x02' + '\x01';
          uVar11 = (ulonglong)(iVar19 + 1U);
        } while ((int)(iVar19 + 1U) < local_68);
      }
      puStack_288 = &DAT_142f7aa00;
      puVar10 = (undefined1 *)func_0x000142cadee0((int)param_1[6],0x10,&DAT_142f7aa00,0);
      param_1[3] = (longlong)puVar10;
      *puVar10 = 0;
      *(char *)(param_1[3] + 1) = (char)local_68 * '\x02' + '\x01';
      if (0 < local_68) {
        do {
          cVar6 = (char)uVar13;
          iVar18 = (int)uVar13;
          uVar15 = iVar18 + 1;
          uVar13 = (ulonglong)uVar15;
          *(char *)((longlong)iVar18 + 2 + param_1[3]) = cVar6 * '\x02' + '\x01';
        } while ((int)uVar15 < local_68);
      }
      FUN_142cd6e50(param_1);
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_58 ^ (ulonglong)auStack_2a8);
}

