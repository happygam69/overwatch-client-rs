
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// BLTE frame header: 'BLTE', u32 headerSize, type 0x0F (24-byte records) or 0x10 (40-byte records),
// u24 count; headerSize = 12 + recordSize*count. Hashes the header and compares it to the caller's
// expected hash; chunk 0 starts at headerSize.
// 
// Validates a BLTE frame header (type 0x0f or 0x10) and its MD5, and decodes the per-chunk stored
// and decoded sizes

void BlteFrameHeaderParse
               (void *param_1,byte param_2,int *param_3,uint param_4,char param_5,longlong *param_6,
               uint *param_7)

{
  undefined4 *puVar1;
  char cVar2;
  longlong lVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  int iVar7;
  undefined8 *puVar8;
  ulonglong *puVar9;
  undefined8 uVar10;
  ulonglong uVar11;
  ulonglong *puVar12;
  ulonglong *puVar13;
  uint uVar14;
  int *piVar15;
  uint uVar16;
  undefined1 *puVar17;
  ulonglong uVar18;
  undefined1 auStack_128 [32];
  undefined1 uStack_108;
  undefined *puStack_100;
  undefined4 uStack_f8;
  byte local_e8;
  undefined4 uStack_e0;
  undefined4 uStack_dc;
  undefined4 uStack_d8;
  undefined4 uStack_d4;
  undefined1 auStack_c8 [96];
  undefined1 auStack_68 [40];
  ulonglong local_40;
  
  local_40 = _DAT_143ac5f40 ^ (ulonglong)auStack_128;
  puVar13 = (ulonglong *)0x0;
  *param_7 = 0;
  local_e8 = param_2;
  if (param_4 < 0x24) {
    *param_7 = 0x24;
  }
  else if ((((*param_3 == 0x45544c42) &&
            (uVar16 = CONCAT31(CONCAT21(CONCAT11((char)param_3[1],
                                                 *(undefined1 *)((longlong)param_3 + 5)),
                                        *(undefined1 *)((longlong)param_3 + 6)),
                               *(undefined1 *)((longlong)param_3 + 7)), uVar16 != 0)) &&
           ((cVar2 = (char)param_3[2], cVar2 == '\x0f' || (cVar2 == '\x10')))) &&
          (uVar14 = (uint)CONCAT21(CONCAT11(*(undefined1 *)((longlong)param_3 + 9),
                                            *(undefined1 *)((longlong)param_3 + 10)),
                                   *(undefined1 *)((longlong)param_3 + 0xb)), uVar14 != 0)) {
    iVar7 = 0x28;
    if (cVar2 != '\x10') {
      iVar7 = 0x18;
    }
    if (uVar16 == iVar7 * uVar14 + 0xc) {
      if (param_4 < uVar16) {
        *param_7 = uVar16;
      }
      else {
        Md5Init(auStack_c8);
        Md5Update(auStack_c8,param_3,uVar16);
        Md5Final(auStack_c8,&uStack_e0);
        if ((param_5 == '\0') ||
           (iVar7 = memcmp(&uStack_e0,param_1,(ulonglong)local_e8), iVar7 == 0)) {
          uStack_f8 = 0;
          puStack_100 = &DAT_142f7aa00;
          uStack_108 = 0;
          puVar8 = (undefined8 *)(*(code *)PTR_FUN_143aafdc8)(_DAT_143aafdd0,0,0x28,8);
          uStack_f8 = 0;
          uVar18 = (ulonglong)uVar14;
          *puVar8 = 0;
          puVar8[1] = 0;
          puVar8[3] = 0;
          puVar8[2] = 0;
          puVar8[4] = 0;
          *param_6 = (longlong)puVar8;
          *(undefined4 *)puVar8 = uStack_e0;
          *(undefined4 *)((longlong)puVar8 + 4) = uStack_dc;
          *(undefined4 *)(puVar8 + 1) = uStack_d8;
          *(undefined4 *)((longlong)puVar8 + 0xc) = uStack_d4;
          puStack_100 = &DAT_142f7aa00;
          uStack_108 = 0;
          puVar9 = (ulonglong *)(*(code *)PTR_FUN_143aafdc8)(_DAT_143aafdd0,0,uVar14 * 0x18 + 8,4);
          puVar12 = puVar13;
          if (puVar9 != (ulonglong *)0x0) {
            *puVar9 = uVar18;
            puVar12 = puVar9 + 1;
            puVar9 = puVar12;
            uVar11 = uVar18;
            if (uVar14 != 0) {
              do {
                *puVar9 = 0;
                uVar11 = uVar11 - 1;
                puVar9 = puVar9 + 3;
              } while (uVar11 != 0);
            }
          }
          *(ulonglong **)(*param_6 + 0x10) = puVar12;
          *(uint *)(*param_6 + 0x18) = uVar14;
          if (cVar2 == '\x10') {
            uStack_f8 = 0;
            puStack_100 = &DAT_142f7aa00;
            uStack_108 = 0;
            uVar10 = (*(code *)PTR_FUN_143aafdc8)(_DAT_143aafdd0,0,uVar18 << 4,1);
            *(undefined8 *)(*param_6 + 0x20) = uVar10;
          }
          piVar15 = param_3 + 3;
          *param_7 = uVar16;
          if (uVar14 != 0) {
            puVar17 = (undefined1 *)((longlong)param_3 + 0x12);
            puVar12 = puVar13;
            if (cVar2 == '\x10') {
              do {
                puVar13 = puVar13 + 2;
                puVar12 = puVar12 + 3;
                lVar3 = *(longlong *)(*param_6 + 0x10);
                *(uint *)(lVar3 + -0x14 + (longlong)puVar12) =
                     CONCAT31(CONCAT21(CONCAT11((char)*piVar15,puVar17[-5]),puVar17[-4]),puVar17[-3]
                             );
                *(uint *)(lVar3 + -0x18 + (longlong)puVar12) =
                     CONCAT31(CONCAT21(CONCAT11(puVar17[-2],puVar17[-1]),*puVar17),puVar17[1]);
                uVar10 = *(undefined8 *)(puVar17 + 10);
                puVar8 = (undefined8 *)(lVar3 + -0x10 + (longlong)puVar12);
                *puVar8 = *(undefined8 *)(puVar17 + 2);
                puVar8[1] = uVar10;
                uVar4 = *(undefined4 *)(puVar17 + 0x16);
                uVar5 = *(undefined4 *)(puVar17 + 0x1a);
                uVar6 = *(undefined4 *)(puVar17 + 0x1e);
                puVar1 = (undefined4 *)(*(longlong *)(*param_6 + 0x20) + -0x10 + (longlong)puVar13);
                *puVar1 = *(undefined4 *)(puVar17 + 0x12);
                puVar1[1] = uVar4;
                puVar1[2] = uVar5;
                puVar1[3] = uVar6;
                uVar18 = uVar18 - 1;
                piVar15 = piVar15 + 10;
                puVar17 = puVar17 + 0x28;
              } while (uVar18 != 0);
            }
            else {
              do {
                puVar13 = puVar13 + 3;
                iVar7 = *piVar15;
                piVar15 = piVar15 + 6;
                lVar3 = *(longlong *)(*param_6 + 0x10);
                *(uint *)(lVar3 + -0x14 + (longlong)puVar13) =
                     CONCAT31(CONCAT21(CONCAT11((char)iVar7,puVar17[-5]),puVar17[-4]),puVar17[-3]);
                *(uint *)(lVar3 + -0x18 + (longlong)puVar13) =
                     CONCAT31(CONCAT21(CONCAT11(puVar17[-2],puVar17[-1]),*puVar17),puVar17[1]);
                uVar4 = *(undefined4 *)(puVar17 + 6);
                uVar5 = *(undefined4 *)(puVar17 + 10);
                uVar6 = *(undefined4 *)(puVar17 + 0xe);
                puVar1 = (undefined4 *)(lVar3 + -0x10 + (longlong)puVar13);
                *puVar1 = *(undefined4 *)(puVar17 + 2);
                puVar1[1] = uVar4;
                puVar1[2] = uVar5;
                puVar1[3] = uVar6;
                uVar18 = uVar18 - 1;
                puVar17 = puVar17 + 0x18;
              } while (uVar18 != 0);
            }
          }
        }
        else {
          FUN_14248f0b0(auStack_68,0x21,param_1);
        }
      }
    }
  }
  FUN_1426c3d40(local_40 ^ (ulonglong)auStack_128);
  return;
}

