
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1423aca10(char *param_1,ulonglong param_2,int *param_3,undefined8 *param_4,int *param_5,
                  char *param_6)

{
  byte bVar1;
  byte bVar2;
  undefined1 uVar3;
  undefined4 uVar4;
  char *pcVar5;
  int *piVar6;
  char cVar7;
  char cVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  longlong lVar12;
  size_t sVar13;
  char *pcVar14;
  char cVar15;
  uint uVar16;
  char *pcVar17;
  ushort uVar18;
  uint uVar19;
  int iVar20;
  uint uVar21;
  longlong lVar22;
  ulonglong uVar23;
  byte *pbVar24;
  char *pcVar25;
  int iVar26;
  undefined1 *puVar27;
  undefined1 uVar28;
  undefined4 *puVar29;
  longlong lVar30;
  uint uVar31;
  undefined4 auStackX_8 [2];
  longlong alStackX_10 [2];
  int iStackX_20;
  uint uStackX_24;
  uint local_12f8 [2];
  char *local_12f0;
  int local_12e8;
  char *local_12e0;
  char *local_12d8;
  uint local_12d0;
  int local_12cc;
  uint local_12c8;
  int local_12c4;
  uint local_12c0;
  char *local_12b8;
  char *local_12b0;
  longlong *****local_12a8;
  char *local_12a0;
  int *local_1298;
  undefined8 *local_1290;
  longlong local_1288;
  int *local_1280;
  char *local_1278;
  char *local_1270;
  longlong *****local_1268;
  ushort local_1260;
  undefined2 local_125e;
  char *local_1258;
  char *local_1250;
  char *local_1248;
  char *local_1240;
  char *local_1238;
  char *local_1230;
  char *local_1228;
  char *local_1220;
  char *local_1218;
  longlong *****local_1210;
  undefined1 *local_1208;
  undefined1 *local_1200;
  undefined8 local_11f8;
  int local_11f0;
  int local_11ec;
  uint local_11e8;
  undefined8 local_11e4;
  undefined8 local_11dc;
  undefined4 local_11d4;
  undefined4 uStack_11d0;
  undefined4 local_11cc;
  uint local_11c8;
  uint local_11c4;
  undefined8 local_11c0;
  undefined8 local_11b8;
  undefined8 local_11b0;
  undefined4 local_11a8;
  undefined4 local_11a4;
  undefined4 local_11a0;
  undefined2 local_119c;
  undefined1 local_1198 [320];
  char local_1058;
  undefined2 local_1057;
  char local_1055;
  undefined1 local_1054;
  ulonglong local_58;
  undefined8 uStack_48;
  
  uStack_48 = 0x1423aca2f;
  lVar12 = __chkstk();
  piVar6 = param_5;
  lVar12 = -lVar12;
  local_58 = _DAT_143ac5f40 ^ (ulonglong)(&stack0xffffffffffffffc0 + lVar12);
  local_1290 = param_4;
  *(undefined4 *)((longlong)&param_6 + lVar12) = 0xffffffff;
  *(undefined4 *)((longlong)&param_6 + lVar12 + 4) = 0xffffffff;
  uVar31 = (uint)param_2;
  *(uint *)((longlong)&param_5 + lVar12 + 4) = uVar31;
  local_1298 = param_3;
  uVar23 = param_2 & 0xffffffff;
  iVar26 = 0;
  local_1280 = param_5;
  local_12c4 = 1;
  *(undefined4 *)((longlong)&iStackX_20 + lVar12) = 0;
  local_1208 = local_1198;
  local_11f0 = 0x14;
  local_12f0 = param_1;
  local_12b8 = param_1;
  if (param_4 == (undefined8 *)0x0) {
    if (param_3 != (int *)0x0) {
      *param_3 = 99;
    }
    goto LAB_1423add5a;
  }
  *param_4 = 0;
  if (param_3 != (int *)0x0) {
    *param_3 = 0;
  }
  if (piVar6 == (int *)0x0) {
    iVar26 = 0x10;
    goto LAB_1423add21;
  }
  *piVar6 = 0;
  local_12b0 = "";
  if (param_6 != (char *)0x0) {
    local_12b0 = param_6;
  }
  local_1258 = local_12b0;
  local_1250 = local_12b0 + 0x100;
  local_1248 = local_12b0 + 0x200;
  local_1240 = local_12b0 + 0x340;
  if ((param_2 & 0xd8008580) == 0) {
    uVar19 = uVar31 & 0x10000;
    local_11c4 = 0;
    cVar7 = *param_1;
    *(uint *)((longlong)&param_5 + lVar12) = uVar19;
    if (cVar7 == '(') {
      uVar21 = 0xffffffff;
      iVar26 = 0;
      do {
        uVar31 = (uint)uVar23;
        if (param_1[(longlong)iVar26 + 1] != '*') break;
        pcVar17 = param_1 + (longlong)iVar26 + 2;
        *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acb8a;
        iVar20 = strncmp(pcVar17,"UTF8)",5);
        if (iVar20 == 0) {
          iVar26 = iVar26 + 7;
          uVar23 = (ulonglong)(uVar31 | 0x800);
        }
        else {
          *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acbb0;
          iVar20 = strncmp(pcVar17,"UTF)",4);
          if (iVar20 == 0) {
            iVar26 = iVar26 + 6;
            uVar23 = (ulonglong)(uVar31 | 0x800);
          }
          else {
            *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acbd6;
            iVar20 = strncmp(pcVar17,"UCP)",4);
            if (iVar20 == 0) {
              iVar26 = iVar26 + 6;
              uVar23 = (ulonglong)(uVar31 | 0x20000000);
            }
            else {
              *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acbf9;
              iVar20 = strncmp(pcVar17,"NO_AUTO_POSSESS)",0x10);
              if (iVar20 == 0) {
                iVar26 = iVar26 + 0x12;
                uVar23 = (ulonglong)(uVar31 | 0x20000);
              }
              else {
                *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acc1f;
                iVar20 = strncmp(pcVar17,"NO_START_OPT)",0xd);
                if (iVar20 == 0) {
                  iVar26 = iVar26 + 0xf;
                  uVar23 = (ulonglong)(uVar31 | 0x4000000);
                }
                else {
                  *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acc45;
                  iVar20 = strncmp(pcVar17,"LIMIT_MATCH=",0xc);
                  if (iVar20 == 0) {
                    iVar20 = iVar26 + 0xe;
                    pbVar24 = (byte *)(param_1 + iVar20);
                    bVar1 = *pbVar24;
                    *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acc5d;
                    iVar9 = isdigit((uint)bVar1);
                    param_1 = local_12b8;
                    for (uVar19 = 0; (local_12b8 = param_1, iVar9 != 0 && (uVar19 < 0x19999999));
                        uVar19 = (uint)bVar1 + uVar19 * 10 + -0x30) {
                      bVar1 = *pbVar24;
                      pbVar24 = pbVar24 + 1;
                      iVar20 = iVar20 + 1;
                      bVar2 = *pbVar24;
                      *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acc83;
                      iVar9 = isdigit((uint)bVar2);
                      param_1 = local_12b8;
                    }
                    if (param_1[iVar20] != ')') break;
                    if (uVar19 < uVar21) {
                      local_11c4 = local_11c4 | 0x2000;
                      uVar21 = uVar19;
                    }
                    iVar26 = iVar20 + 1;
                  }
                  else {
                    *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423accc5;
                    iVar20 = strncmp(pcVar17,"LIMIT_RECURSION=",0x10);
                    if (iVar20 == 0) {
                      iVar20 = iVar26 + 0x12;
                      pbVar24 = (byte *)(param_1 + iVar20);
                      bVar1 = *pbVar24;
                      *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423accdd;
                      iVar9 = isdigit((uint)bVar1);
                      param_1 = local_12b8;
                      for (uVar19 = 0; (local_12b8 = param_1, iVar9 != 0 && (uVar19 < 0x19999999));
                          uVar19 = (uint)bVar1 + uVar19 * 10 + -0x30) {
                        bVar1 = *pbVar24;
                        pbVar24 = pbVar24 + 1;
                        iVar20 = iVar20 + 1;
                        bVar2 = *pbVar24;
                        *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acd03;
                        iVar9 = isdigit((uint)bVar2);
                        param_1 = local_12b8;
                      }
                      if (param_1[iVar20] != ')') break;
                      if (uVar19 < *(uint *)((longlong)&param_6 + lVar12 + 4)) {
                        local_11c4 = local_11c4 | 0x4000;
                        *(uint *)((longlong)&param_6 + lVar12 + 4) = uVar19;
                      }
                      iVar26 = iVar20 + 1;
                    }
                    else {
                      *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acd4a;
                      iVar20 = strncmp(pcVar17,"CR)",3);
                      if (iVar20 == 0) {
                        iVar26 = iVar26 + 5;
                        uVar23 = (ulonglong)(uVar31 & 0xff8fffff | 0x100000);
                      }
                      else {
                        *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acd7a;
                        iVar20 = strncmp(pcVar17,"LF)",3);
                        if (iVar20 == 0) {
                          iVar26 = iVar26 + 5;
                          uVar23 = (ulonglong)(uVar31 & 0xff8fffff | 0x200000);
                        }
                        else {
                          *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acdaa;
                          iVar20 = strncmp(pcVar17,"CRLF)",5);
                          if (iVar20 == 0) {
                            iVar26 = iVar26 + 7;
                            uVar23 = (ulonglong)(uVar31 & 0xff8fffff | 0x300000);
                          }
                          else {
                            *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423acdda;
                            iVar20 = strncmp(pcVar17,"ANY)",4);
                            if (iVar20 == 0) {
                              iVar26 = iVar26 + 6;
                              uVar23 = (ulonglong)(uVar31 & 0xff8fffff | 0x400000);
                            }
                            else {
                              *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ace0a;
                              iVar20 = strncmp(pcVar17,"ANYCRLF)",8);
                              if (iVar20 == 0) {
                                iVar26 = iVar26 + 10;
                                uVar23 = (ulonglong)(uVar31 & 0xff8fffff | 0x500000);
                              }
                              else {
                                *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ace37;
                                iVar20 = strncmp(pcVar17,"BSR_ANYCRLF)",0xc);
                                if (iVar20 == 0) {
                                  uVar19 = 0x800000;
                                }
                                else {
                                  *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ace57;
                                  iVar20 = strncmp(pcVar17,"BSR_UNICODE)",0xc);
                                  if (iVar20 != 0) break;
                                  uVar19 = 0x1000000;
                                }
                                uVar23 = (ulonglong)(uVar31 & 0xfe7fffff | uVar19);
                                iVar26 = iVar26 + 0xe;
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
        uVar31 = (uint)uVar23;
      } while (param_1[iVar26] == '(');
      uVar19 = *(uint *)((longlong)&param_5 + lVar12);
      *(uint *)((longlong)&param_6 + lVar12) = uVar21;
      *(uint *)((longlong)&param_5 + lVar12 + 4) = uVar31;
    }
    param_4 = local_1290;
    param_3 = local_1298;
    pcVar17 = local_12f0;
    local_12c0 = (uint)((uVar31 >> 0xb & 1) != 0);
    if ((uVar31 >> 0xb & 1) == 0) {
LAB_1423aceed:
      pcVar14 = local_12b8;
      if ((uVar31 & 0x1800000) == 0x1800000) {
LAB_1423adce8:
        iVar26 = 0x38;
        goto LAB_1423adcee;
      }
      uVar19 = uVar31 & 0x700000;
      if (uVar19 < 0x300001) {
        if (uVar19 == 0x300000) {
          local_11a4 = 0;
          local_11a0 = 2;
          local_119c = 0xa0d;
        }
        else {
          if (uVar19 != 0) {
            if (uVar19 == 0x100000) {
              local_11a4 = 0;
              local_119c = CONCAT11(local_119c._1_1_,0xd);
              local_11a0 = 1;
              goto LAB_1423acfa1;
            }
            if (uVar19 != 0x200000) goto LAB_1423adce8;
          }
          local_11a4 = 0;
          local_119c = CONCAT11(local_119c._1_1_,10);
          local_11a0 = 1;
        }
      }
      else if (uVar19 == 0x400000) {
        local_11a4 = 1;
      }
      else {
        if (uVar19 != 0x500000) goto LAB_1423adce8;
        local_11a4 = 2;
      }
LAB_1423acfa1:
      local_1230 = &local_1058;
      local_11dc = 0;
      local_11e4 = 0;
      local_11e8 = 0;
      local_11f8 = 0;
      local_1200 = (undefined1 *)0x0;
      local_11b0 = 0;
      local_11d4 = 0;
      uStack_11d0 = 0;
      local_11a8 = 0;
      local_11ec = 0x1000;
      local_1228 = local_12b8;
      *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad027;
      local_1238 = &local_1058;
      local_1218 = &local_1058;
      sVar13 = strlen(local_12b8);
      lVar30 = (longlong)iVar26;
      uVar18 = 0;
      local_1220 = pcVar14 + sVar13;
      *(undefined4 *)(&stack0x00000038 + lVar12) = *(undefined4 *)((longlong)&param_5 + lVar12 + 4);
      local_1210 = (longlong *****)0x0;
      pcVar17 = pcVar14 + lVar30;
      local_11c0 = local_11c0 & 0xffffffff00000000;
      local_11cc = 0;
      local_1058 = -0x7d;
      pcVar14 = &local_1058;
      pcVar25 = &local_1058;
      local_12f0 = pcVar17;
      local_1288 = lVar30;
      local_11c8 = uVar31;
      uVar31 = 0;
      if (_DAT_1441f31a8 != (code *)0x0) {
        *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad07e;
        iVar26 = (*_DAT_1441f31a8)();
        pcVar14 = local_1218;
        pcVar25 = local_1238;
        uVar31 = local_11e8;
        if (iVar26 != 0) {
          iVar26 = 0x55;
          goto LAB_1423adcee;
        }
      }
      local_1278 = (char *)0x0;
      *(undefined4 *)((longlong)&uStackX_24 + lVar12) = 6;
      local_1270 = &local_1058;
      if (local_1058 == -0x7b) {
        uVar18 = CONCAT11(local_1055,local_1054);
        local_12a0._0_4_ = (uint)uVar18;
        local_12a8 = local_1210;
        local_1210 = (longlong *****)&local_12a8;
      }
      local_12d8 = &local_1055;
      local_1057 = 0;
      *(longlong *)((longlong)alStackX_10 + lVar12 + 8) = (longlong)&uStackX_24 + lVar12;
      *(char ***)((longlong)alStackX_10 + lVar12) = &local_1258;
      *(undefined4 *)((longlong)auStackX_8 + lVar12) = 0;
      *(char ***)(&stack0x00000000 + lVar12) = &local_1278;
      *(longlong *)(&stack0xfffffffffffffff8 + lVar12) = (longlong)&param_5 + lVar12;
      *(uint **)(&stack0xfffffffffffffff0 + lVar12) = local_12f8;
      *(int **)(&stack0xffffffffffffffe8 + lVar12) = &local_12cc;
      *(uint **)(&stack0xffffffffffffffe0 + lVar12) = &local_12d0;
      *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad168;
      iVar26 = FUN_1423a5a70(&stack0x00000038 + lVar12,&local_12d8,&local_12f0,
                             (longlong)&iStackX_20 + lVar12);
      param_1 = local_12f0;
      pcVar17 = local_12d8;
      while (local_12f0 = param_1, local_12d8 = pcVar17, iVar26 != 0) {
        uVar19 = local_11e8;
        if (local_11e8 <= uVar31) {
          uVar19 = uVar31;
        }
        if (*param_1 != '|') {
          *pcVar17 = 'x';
          pcVar17[1] = (char)((uint)((int)pcVar17 - (int)&local_1058) >> 8);
          pcVar17[2] = (char)pcVar17 - (char)&local_1058;
          if (uVar18 == 0) {
            iVar26 = *(int *)((longlong)&uStackX_24 + lVar12);
          }
          else if (*(short *)((longlong)local_1210 + 10) == 0) {
            iVar26 = *(int *)((longlong)&uStackX_24 + lVar12);
            local_1210 = (longlong *****)*local_1210;
          }
          else {
            uVar31 = *(uint *)(&stack0x00000038 + lVar12);
            pcVar17[3] = '\0';
            *(longlong *)(&stack0xffffffffffffffe0 + lVar12) = (longlong)pcVar14 - (longlong)pcVar25
            ;
            *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad2c8;
            FUN_1423a3aa0(&local_1058,3,uVar31 >> 0xb & 1,&local_1258);
            *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad2e8;
            FUN_142efe2b0(&local_1055,&local_1058,(longlong)(pcVar17 + 3) - (longlong)&local_1058);
            pcVar14 = pcVar17 + 6;
            local_1058 = -0x7f;
            cVar8 = (char)((uint)((int)pcVar14 - (int)&local_1058) >> 8);
            cVar7 = (char)pcVar14 - (char)&local_1058;
            local_1057 = CONCAT11(cVar7,cVar8);
            *pcVar14 = 'x';
            pcVar17[7] = cVar8;
            pcVar17[8] = cVar7;
            iVar26 = *(int *)((longlong)&uStackX_24 + lVar12) + 6;
            *(int *)((longlong)&uStackX_24 + lVar12) = iVar26;
            local_1210 = (longlong *****)*local_1210;
          }
          local_11e8 = uVar19;
          local_12c8 = 0xfffffffe;
          local_12e8 = 0;
          *(undefined4 *)(&stack0x00000038 + lVar12) = 0xfffffffe;
          if (0x7fffffea < iVar26) goto LAB_1423ad250;
          local_12c4 = iVar26 + 1;
          goto LAB_1423ad236;
        }
        *(int *)((longlong)&uStackX_24 + lVar12) = *(int *)((longlong)&uStackX_24 + lVar12) + 3;
        local_12d8 = &local_1055;
        local_12f0 = param_1 + 1;
        *(longlong *)((longlong)alStackX_10 + lVar12 + 8) = (longlong)&uStackX_24 + lVar12;
        *(char ***)((longlong)alStackX_10 + lVar12) = &local_1258;
        *(undefined4 *)((longlong)auStackX_8 + lVar12) = 0;
        *(char ***)(&stack0x00000000 + lVar12) = &local_1278;
        *(longlong *)(&stack0xfffffffffffffff8 + lVar12) = (longlong)&param_5 + lVar12;
        *(uint **)(&stack0xfffffffffffffff0 + lVar12) = local_12f8;
        *(int **)(&stack0xffffffffffffffe8 + lVar12) = &local_12cc;
        *(uint **)(&stack0xffffffffffffffe0 + lVar12) = &local_12d0;
        *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad214;
        iVar26 = FUN_1423a5a70(&stack0x00000038 + lVar12,&local_12d8,&local_12f0,
                               (longlong)&iStackX_20 + lVar12);
        param_1 = local_12f0;
        pcVar17 = local_12d8;
        uVar31 = uVar19;
      }
      *(undefined4 *)(&stack0x00000038 + lVar12) = *(undefined4 *)((longlong)&param_5 + lVar12);
      local_12e8 = *(int *)((longlong)&param_5 + lVar12);
LAB_1423ad236:
      pcVar17 = (char *)0x0;
      iVar26 = *(int *)((longlong)&iStackX_20 + lVar12);
      if (iVar26 == 0) {
        if (local_12c4 < 0x10001) {
          lVar22 = (longlong)(int)(local_11f8._4_4_ * (uint)local_11f8 + local_12c4) + 0x40;
          *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad397;
          pcVar14 = (char *)(*(code *)PTR_LAB_143aab320)(lVar22);
          uVar31 = local_11e8;
          if (pcVar14 != (char *)0x0) {
            *(undefined4 *)pcVar14 = 0x50435245;
            *(int *)((longlong)pcVar14 + 4) = (int)lVar22;
            *(uint *)((longlong)pcVar14 + 8) = local_11c8;
            *(uint *)((longlong)pcVar14 + 0xc) = local_11c4;
            *(undefined4 *)((longlong)pcVar14 + 0x10) = *(undefined4 *)((longlong)&param_6 + lVar12)
            ;
            *(undefined4 *)((longlong)pcVar14 + 0x14) =
                 *(undefined4 *)((longlong)&param_6 + lVar12 + 4);
            *(undefined2 *)((longlong)pcVar14 + 0x22) = 0x40;
            *(undefined4 *)((longlong)pcVar14 + 0x18) = 0;
            *(undefined2 *)((longlong)pcVar14 + 0x24) = local_11f8._4_2_;
            *(undefined2 *)((longlong)pcVar14 + 0x26) = (undefined2)local_11f8;
            *(undefined8 *)((longlong)pcVar14 + 0x28) = 0;
            *(undefined8 *)((longlong)pcVar14 + 0x38) = 0;
            pcVar25 = local_12b0;
            if (local_12b0 == "") {
              pcVar25 = pcVar17;
            }
            *(char **)((longlong)pcVar14 + 0x30) = pcVar25;
            local_11e8 = 0;
            uStack_11d0 = 0;
            local_11cc = 0;
            local_11e4 = (ulonglong)uVar31;
            local_1200 = (undefined1 *)
                         ((ulonglong)*(ushort *)((longlong)pcVar14 + 0x22) + (longlong)pcVar14);
            local_1218 = local_1238;
            local_11a8 = 0;
            local_11c0 = 0;
            pcVar25 = local_1200 +
                      (int)((uint)*(ushort *)((longlong)pcVar14 + 0x24) *
                           (uint)*(ushort *)((longlong)pcVar14 + 0x26));
            local_1230 = pcVar25;
            local_11b8 = 0;
            local_1210 = (longlong *****)0x0;
            local_12f8[0] = (uint)local_11f8;
            local_12e0 = pcVar14;
            if (0 < (int)(uint)local_11f8) {
              local_11f8 = local_11f8 & 0xffffffff00000000;
              puVar29 = (undefined4 *)(local_1208 + 8);
              do {
                iVar20 = 0;
                *(undefined4 *)((longlong)&param_5 + lVar12) = puVar29[1];
                *(undefined4 *)((longlong)&param_6 + lVar12) = *puVar29;
                local_12d8 = *(char **)(puVar29 + -2);
                iVar26 = (int)pcVar17;
                puVar27 = local_1200;
                if (0 < iVar26) {
                  iVar9 = *(int *)((longlong)&param_6 + lVar12);
                  iVar11 = local_11f8._4_4_;
                  lVar30 = (longlong)local_11f8._4_4_;
                  do {
                    *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad50f;
                    iVar10 = Memcmp(local_12d8,puVar27 + 2,(longlong)iVar9);
                    if (iVar10 == 0) {
                      if (puVar27[(longlong)iVar9 + 2] != '\0') {
LAB_1423ad51a:
                        *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad530;
                        FUN_142efe2b0(puVar27 + lVar30,puVar27,
                                      (longlong)((iVar26 - iVar20) * iVar11));
                        break;
                      }
                    }
                    else if (iVar10 < 0) goto LAB_1423ad51a;
                    puVar27 = puVar27 + lVar30;
                    iVar20 = iVar20 + 1;
                  } while (iVar20 < iVar26);
                }
                uVar4 = *(undefined4 *)((longlong)&param_5 + lVar12);
                iVar26 = *(int *)((longlong)&param_6 + lVar12);
                puVar27[1] = (char)uVar4;
                *puVar27 = (char)((uint)uVar4 >> 8);
                *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad553;
                FUN_142efe2b0(puVar27 + 2,local_12d8,(longlong)iVar26);
                lVar30 = local_1288;
                pcVar14 = local_12e0;
                puVar29 = puVar29 + 4;
                puVar27[(longlong)iVar26 + 2] = 0;
                local_12f8[0] = local_12f8[0] - 1;
                pcVar17 = (char *)(ulonglong)((uint)local_11f8 + 1);
                local_11f8 = CONCAT44(local_11f8._4_4_,(uint)local_11f8 + 1);
              } while (0 < (int)local_12f8[0]);
              if (0x14 < local_11f0) {
                *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad5b9;
                (*(code *)PTR_SUB_143aab328)(local_1208);
              }
              local_11f0 = 0;
            }
            uVar31 = 0xfffffffe;
            pcVar17 = local_12b8 + lVar30;
            *pcVar25 = -0x7d;
            local_12f8[0] = *(uint *)((longlong)pcVar14 + 8);
            *(undefined4 *)((longlong)&param_5 + lVar12) = 0;
            cVar7 = (char)pcVar25;
            iVar26 = (int)pcVar25;
            local_12d8 = pcVar17;
            if (_DAT_1441f31a8 == (code *)0x0) {
LAB_1423ad604:
              iVar20 = 0;
              local_1288 = (longlong)local_1218 - (longlong)local_1238;
              local_12a8 = (longlong *****)0x0;
              uVar19 = 0xfffffffe;
              if (*pcVar25 == -0x7b) {
                local_1260 = CONCAT11(pcVar25[3],pcVar25[4]);
                local_125e = 0;
                local_1268 = local_1210;
                local_1210 = (longlong *****)&local_1268;
                *(uint *)((longlong)&param_5 + lVar12) = (uint)local_1260;
              }
              *(undefined8 *)((longlong)alStackX_10 + lVar12 + 8) = 0;
              local_12b0 = pcVar25 + 3;
              pcVar25[1] = '\0';
              pcVar25[2] = '\0';
              *(uint *)((longlong)&param_6 + lVar12) = local_11e8;
              *(char ***)((longlong)alStackX_10 + lVar12) = &local_1258;
              *(undefined4 *)((longlong)auStackX_8 + lVar12) = 0;
              local_12a0 = pcVar25;
              local_1278 = local_12b0;
              *(longlong *******)(&stack0x00000000 + lVar12) = &local_12a8;
              *(longlong *)(&stack0xfffffffffffffff8 + lVar12) = (longlong)&uStackX_24 + lVar12;
              *(longlong *)(&stack0xfffffffffffffff0 + lVar12) = (longlong)&param_6 + lVar12 + 4;
              *(uint **)(&stack0xffffffffffffffe8 + lVar12) = &local_12d0;
              *(int **)(&stack0xffffffffffffffe0 + lVar12) = &local_12cc;
              *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad6c9;
              local_12f0 = pcVar25;
              iVar11 = FUN_1423a5a70(local_12f8,&local_12b0,&local_12d8,
                                     (longlong)&iStackX_20 + lVar12);
              pcVar17 = pcVar25;
              iVar9 = iVar20;
              if (iVar11 != 0) {
LAB_1423ad6d1:
                pcVar5 = local_12b0;
                uVar21 = local_11e8;
                if (local_11e8 <= *(uint *)((longlong)&param_6 + lVar12)) {
                  uVar21 = *(uint *)((longlong)&param_6 + lVar12);
                }
                cVar8 = *pcVar17;
                *(uint *)((longlong)&param_6 + lVar12) = uVar21;
                if (cVar8 == 'w') {
                  if ((int)uVar19 < 0) {
LAB_1423ad722:
                    if ((int)local_12d0 < 0) goto LAB_1423ad73a;
                    uVar16 = *(uint *)((longlong)&uStackX_24 + lVar12);
                    if ((int)*(uint *)((longlong)&uStackX_24 + lVar12) < 0) {
                      *(int *)((longlong)&param_6 + lVar12 + 4) = local_12cc;
                      *(uint *)((longlong)&uStackX_24 + lVar12) = local_12d0;
                      uVar16 = local_12d0;
                    }
                  }
                  else {
                    if ((uVar19 != local_12d0) || (iVar20 != local_12cc)) {
                      if ((int)uVar31 < 0) {
                        uVar31 = uVar19;
                        iVar9 = iVar20;
                      }
                      uVar19 = 0xffffffff;
                      goto LAB_1423ad722;
                    }
LAB_1423ad73a:
                    uVar16 = *(uint *)((longlong)&uStackX_24 + lVar12);
                  }
                  if ((((uVar16 ^ uVar31) & 0xfffffffd) == 0) &&
                     (iVar11 = *(int *)((longlong)&param_6 + lVar12 + 4), iVar9 == iVar11)) {
                    uVar31 = uVar31 | uVar16;
                    iVar9 = iVar11;
                  }
                  else {
                    uVar31 = 0xffffffff;
                  }
                }
                else {
                  uVar31 = *(uint *)((longlong)&uStackX_24 + lVar12);
                  uVar19 = local_12d0;
                  iVar20 = local_12cc;
                  iVar9 = *(int *)((longlong)&param_6 + lVar12 + 4);
                }
                local_12f0 = local_12d8;
                iVar11 = (int)local_12b0;
                if (*local_12d8 == '|') goto code_r0x0001423ad772;
                uVar16 = iVar11 - (int)pcVar17;
                do {
                  cVar8 = pcVar17[2];
                  uVar18 = CONCAT11(pcVar17[1],cVar8);
                  pcVar17[2] = (char)uVar16;
                  pcVar17[1] = (char)(uVar16 >> 8);
                  pcVar17 = pcVar17 + -(ulonglong)(uint)uVar18;
                  uVar16 = (uint)uVar18;
                } while (uVar18 != 0);
                *local_12b0 = 'x';
                pcVar17 = local_12b0 + 3;
                local_12b0[1] = (char)((uint)(iVar11 - iVar26) >> 8);
                local_12b0[2] = (char)local_12b0 - cVar7;
                local_12e0 = pcVar17;
                if (*(int *)((longlong)&param_5 + lVar12) != 0) {
                  if (*(short *)((longlong)local_1210 + 10) != 0) {
                    *pcVar17 = cVar8;
                    *(longlong *)(&stack0xffffffffffffffe0 + lVar12) = local_1288;
                    *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad931;
                    FUN_1423a3aa0(pcVar25,3,local_12f8[0] >> 0xb & 1,&local_1258);
                    *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad943;
                    FUN_142efe2b0(local_1278,pcVar25,(longlong)pcVar17 - (longlong)pcVar25);
                    uVar21 = *(uint *)((longlong)&param_6 + lVar12);
                    pcVar17 = pcVar5 + 6;
                    *pcVar25 = -0x7f;
                    local_12e0 = pcVar5 + 9;
                    cVar15 = (char)((uint)((int)pcVar17 - iVar26) >> 8);
                    pcVar25[1] = cVar15;
                    cVar8 = (char)pcVar17 - cVar7;
                    pcVar25[2] = cVar8;
                    *pcVar17 = 'x';
                    pcVar5[7] = cVar15;
                    pcVar5[8] = cVar8;
                  }
                  local_1210 = (longlong *****)*local_1210;
                }
                local_11e8 = uVar21;
                *(uint *)(&stack0x00000038 + lVar12) = uVar31;
                pcVar17 = local_12f0;
                local_12e8 = iVar9;
                local_12c8 = uVar19;
                goto LAB_1423ad811;
              }
LAB_1423ad802:
              local_12f0 = local_12d8;
              pcVar17 = local_12d8;
              local_12e0 = pcVar25;
              iVar20 = local_12e8;
            }
            else {
              *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad5f1;
              local_12f0 = pcVar17;
              iVar20 = (*_DAT_1441f31a8)();
              if (iVar20 == 0) goto LAB_1423ad604;
              *(undefined4 *)((longlong)&iStackX_20 + lVar12) = 0x55;
              local_12e0 = pcVar25;
              iVar20 = local_12e8;
            }
LAB_1423ad811:
            uVar18 = (ushort)iVar20;
            lVar30 = 0;
            *(undefined2 *)((longlong)pcVar14 + 0x1e) = (undefined2)local_11e8;
            *(undefined2 *)((longlong)pcVar14 + 0x20) = (undefined2)local_11dc;
            *(undefined2 *)((longlong)pcVar14 + 0x1c) = local_11e4._4_2_;
            *(uint *)((longlong)pcVar14 + 0xc) = local_11c4 | 1;
            if (local_11c0._4_4_ != 0) {
              local_12e8 = 0;
              *(undefined4 *)(&stack0x00000038 + lVar12) = 0xffffffff;
            }
            if ((*(int *)((longlong)&iStackX_20 + lVar12) == 0) && (*pcVar17 != '\0')) {
              *(undefined4 *)((longlong)&iStackX_20 + lVar12) = 0x16;
            }
            *local_12e0 = '\0';
            local_12e0 = local_12e0 + 1;
            if ((longlong)local_12c4 < (longlong)local_12e0 - (longlong)pcVar25) {
              iVar20 = 0x17;
              *(undefined4 *)((longlong)&iStackX_20 + lVar12) = 0x17;
            }
            else {
              iVar20 = *(int *)((longlong)&iStackX_20 + lVar12);
            }
            pcVar17 = local_1238;
            if (local_1238 < local_1218) {
              uVar31 = 0xffffffff;
              pcVar5 = local_1218;
              while( true ) {
                local_1238 = pcVar17;
                local_1218 = pcVar5;
                if ((iVar20 != 0) || (pcVar5 <= pcVar17)) goto LAB_1423ada55;
                local_1218 = pcVar5 + -2;
                uVar19 = (uint)CONCAT11(pcVar5[-2],pcVar5[-1]);
                if ((uVar19 == 0) || (pcVar25[(ulonglong)uVar19 - 1] != 'u')) break;
                uVar21 = (uint)CONCAT11(pcVar25[uVar19],pcVar25[(ulonglong)uVar19 + 1]);
                if (uVar21 != uVar31) {
                  *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ada10;
                  lVar30 = FUN_1423a3060(pcVar25,local_12c0,uVar21);
                  uVar31 = uVar21;
                }
                if (lVar30 == 0) {
                  iVar20 = 0x35;
                  goto LAB_1423ada4d;
                }
                pcVar25[uVar19] = (char)((uint)((int)lVar30 - iVar26) >> 8);
                pcVar25[(ulonglong)uVar19 + 1] = (char)lVar30 - cVar7;
                iVar20 = *(int *)((longlong)&iStackX_20 + lVar12);
                pcVar17 = local_1238;
                pcVar5 = local_1218;
              }
              iVar20 = 10;
LAB_1423ada4d:
              *(int *)((longlong)&iStackX_20 + lVar12) = iVar20;
            }
LAB_1423ada55:
            pcVar5 = local_12e0;
            if (0x1000 < local_11ec) {
              *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ada6a;
              (*(code *)PTR_SUB_143aab328)(pcVar17);
              iVar20 = *(int *)((longlong)&iStackX_20 + lVar12);
            }
            uVar31 = local_12c0;
            local_1238 = (char *)0x0;
            if (iVar20 == 0) {
              if (*(ushort *)((longlong)pcVar14 + 0x20) <= *(ushort *)((longlong)pcVar14 + 0x1e)) {
                if ((*(uint *)((longlong)&param_5 + lVar12 + 4) & 0x20000) == 0) {
                  *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423adac2;
                  FUN_1423a3d10(pcVar25,local_12c0,&local_1258);
                  if (*(int *)((longlong)&iStackX_20 + lVar12) != 0) goto LAB_1423ada8e;
                }
                if (local_11b8._4_4_ != 0) {
                  *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423adae5;
                  lVar30 = FUN_1423a3060(pcVar25,uVar31,0xffffffff);
                  if (lVar30 != 0) {
                    do {
                      uVar3 = *(undefined1 *)(lVar30 + 2);
                      if (CONCAT11(*(undefined1 *)(lVar30 + 1),uVar3) == 0) {
                        uVar23 = (ulonglong)
                                 CONCAT11(*(undefined1 *)(lVar30 + -2),*(undefined1 *)(lVar30 + -1))
                        ;
                        *(undefined8 *)(&stack0xffffffffffffffe0 + lVar12) = 0;
                        uVar28 = *(undefined1 *)((uVar23 - 3) + lVar30);
                        *(undefined1 *)((uVar23 - 3) + lVar30) = uVar3;
                        uVar19 = *(uint *)((longlong)pcVar14 + 8);
                        *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423adb3d;
                        iVar26 = FUN_1423ab8d0(lVar30,uVar19 >> 0xb & 1,1,&local_1258);
                        *(undefined1 *)((uVar23 - 3) + lVar30) = uVar28;
                        if (iVar26 < 0) {
                          if (iVar26 == -2) {
                            iVar20 = 0x24;
                            *(undefined4 *)((longlong)&iStackX_20 + lVar12) = 0x24;
                          }
                          else {
                            iVar20 = 0x19;
                            if (iVar26 == -4) {
                              iVar20 = 0x46;
                            }
                            *(int *)((longlong)&iStackX_20 + lVar12) = iVar20;
                          }
                          goto LAB_1423adb81;
                        }
                        if (local_11e4._4_4_ < iVar26) {
                          local_11e4 = CONCAT44(iVar26,(undefined4)local_11e4);
                        }
                        *(char *)(lVar30 + 2) = (char)iVar26;
                        *(char *)(lVar30 + 1) = (char)((uint)iVar26 >> 8);
                      }
                      *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423adb71;
                      lVar30 = FUN_1423a3060(lVar30 + 3,uVar31,0xffffffff);
                    } while (lVar30 != 0);
                    iVar20 = *(int *)((longlong)&iStackX_20 + lVar12);
LAB_1423adb81:
                    if (iVar20 != 0) goto LAB_1423ada8e;
                  }
                }
                uVar19 = *(uint *)((longlong)pcVar14 + 8);
                if ((uVar19 & 0x10) == 0) {
                  *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423adbb0;
                  iVar26 = FUN_1423ac340(pcVar25,0,&local_1258,0);
                  if (iVar26 == 0) {
                    if ((int)local_12c8 < 0) {
                      *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423adbfe;
                      uVar18 = FUN_1423ab620(pcVar25,&local_12c8,0);
                      if ((int)local_12c8 < 0) {
                        *(undefined4 *)(&stack0xffffffffffffffe0 + lVar12) = 0;
                        *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423adc1d;
                        iVar26 = FUN_1423ac5f0(pcVar25,0,&local_1258,0);
                        if (iVar26 != 0) {
                          *(uint *)((longlong)pcVar14 + 0xc) =
                               *(uint *)((longlong)pcVar14 + 0xc) | 0x100;
                        }
                        goto LAB_1423adc58;
                      }
                    }
                    uVar18 = uVar18 & 0xff;
                    *(ushort *)((longlong)pcVar14 + 0x18) = uVar18;
                    if (((local_12c8 & 1) != 0) && ((byte)local_1250[uVar18] != uVar18)) {
                      *(uint *)((longlong)pcVar14 + 0xc) = *(uint *)((longlong)pcVar14 + 0xc) | 0x20
                      ;
                    }
                    *(uint *)((longlong)pcVar14 + 0xc) = *(uint *)((longlong)pcVar14 + 0xc) | 0x10;
                  }
                  else {
                    *(uint *)((longlong)pcVar14 + 8) = uVar19 | 0x10;
                  }
                }
LAB_1423adc58:
                uVar19 = *(uint *)(&stack0x00000038 + lVar12);
                if ((-1 < (int)uVar19) &&
                   (((*(byte *)((longlong)pcVar14 + 8) & 0x10) == 0 || ((uVar19 & 2) != 0)))) {
                  uVar18 = (ushort)local_12e8 & 0xff;
                  *(ushort *)((longlong)pcVar14 + 0x1a) = uVar18;
                  if (((uVar19 & 1) != 0) && ((byte)local_1250[uVar18] != uVar18)) {
                    *(uint *)((longlong)pcVar14 + 0xc) = *(uint *)((longlong)pcVar14 + 0xc) | 0x80;
                  }
                  *(uint *)((longlong)pcVar14 + 0xc) = *(uint *)((longlong)pcVar14 + 0xc) | 0x40;
                }
                do {
                  *(undefined8 *)(&stack0xffffffffffffffe0 + lVar12) = 0;
                  *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423adcb7;
                  iVar26 = FUN_1423aae90(pcVar25,pcVar5,uVar31,&local_1258);
                  if (iVar26 != 0) {
                    *(uint *)((longlong)pcVar14 + 0xc) = *(uint *)((longlong)pcVar14 + 0xc) | 0x8000
                    ;
                    break;
                  }
                  pcVar25 = pcVar25 + CONCAT11(pcVar25[1],pcVar25[2]);
                } while (*pcVar25 == 'w');
                goto LAB_1423add5a;
              }
              *(undefined4 *)((longlong)&iStackX_20 + lVar12) = 0xf;
            }
LAB_1423ada8e:
            *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ada97;
            (*(code *)PTR_SUB_143aab328)(pcVar14);
            iVar26 = *(int *)((longlong)&iStackX_20 + lVar12);
            param_1 = local_12f0;
            goto LAB_1423adcf3;
          }
          iVar26 = 0x15;
          local_12e0 = (char *)0x0;
          pcVar17 = local_12f0;
        }
        else {
LAB_1423ad250:
          iVar26 = 0x14;
          pcVar17 = param_1;
        }
LAB_1423adcee:
        *(int *)((longlong)&iStackX_20 + lVar12) = iVar26;
        param_1 = pcVar17;
      }
LAB_1423adcf3:
      if (0x14 < local_11f0) {
        *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423add06;
        (*(code *)PTR_SUB_143aab328)(local_1208);
        iVar26 = *(int *)((longlong)&iStackX_20 + lVar12);
      }
      goto LAB_1423add17;
    }
    if (uVar19 == 0) {
      if ((uVar31 >> 0xd & 1) == 0) {
        *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423aced7;
        iVar20 = FUN_1423bf290(param_1,0xffffffff);
        *(int *)((longlong)&iStackX_20 + lVar12) = iVar20;
        if (iVar20 != 0) {
          iVar26 = 0x2c;
          goto LAB_1423add21;
        }
      }
      goto LAB_1423aceed;
    }
    iVar26 = 0x4e;
  }
  else {
    iVar26 = 0x11;
LAB_1423add17:
    *local_1280 = (int)param_1 - (int)local_12b8;
    param_3 = local_1298;
    param_4 = local_1290;
  }
LAB_1423add21:
  pcVar17 = "no error";
  for (iVar20 = iVar26; 0 < iVar20; iVar20 = iVar20 + -1) {
    do {
      cVar7 = *pcVar17;
      pcVar17 = pcVar17 + 1;
    } while (cVar7 != '\0');
    if (*pcVar17 == '\0') {
      pcVar17 = "Error text not found (please report)";
      break;
    }
  }
  *param_4 = pcVar17;
  if (param_3 != (int *)0x0) {
    *param_3 = iVar26;
  }
LAB_1423add5a:
  *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423add69;
  FUN_1426c3d40(local_58 ^ (ulonglong)(&stack0xffffffffffffffc0 + lVar12));
  return;
code_r0x0001423ad772:
  local_12d8 = local_12d8 + 1;
  *local_12b0 = 'w';
  local_12b0[1] = (char)((uint)(iVar11 - (int)pcVar17) >> 8);
  local_12b0[2] = (char)local_12b0 - (char)pcVar17;
  local_12a0 = local_12b0;
  local_12b0 = local_12b0 + 3;
  *(undefined8 *)((longlong)alStackX_10 + lVar12 + 8) = 0;
  *(char ***)((longlong)alStackX_10 + lVar12) = &local_1258;
  *(undefined4 *)((longlong)auStackX_8 + lVar12) = 0;
  *(longlong *******)(&stack0x00000000 + lVar12) = &local_12a8;
  *(longlong *)(&stack0xfffffffffffffff8 + lVar12) = (longlong)&uStackX_24 + lVar12;
  *(longlong *)(&stack0xfffffffffffffff0 + lVar12) = (longlong)&param_6 + lVar12 + 4;
  *(uint **)(&stack0xffffffffffffffe8 + lVar12) = &local_12d0;
  *(int **)(&stack0xffffffffffffffe0 + lVar12) = &local_12cc;
  *(undefined8 *)((longlong)&uStack_48 + lVar12) = 0x1423ad7fa;
  iVar11 = FUN_1423a5a70(local_12f8,&local_12b0,&local_12d8,(longlong)&iStackX_20 + lVar12);
  pcVar17 = pcVar5;
  if (iVar11 == 0) goto LAB_1423ad802;
  goto LAB_1423ad6d1;
}

