
// WARNING: Type propagation algorithm not settling

undefined8
FUN_142e4e8e0(longlong param_1,uint *param_2,longlong *param_3,undefined8 param_4,longlong *param_5)

{
  short sVar1;
  int iVar2;
  undefined8 *puVar3;
  longlong lVar4;
  undefined8 uVar5;
  int iVar6;
  uint uVar7;
  int iVar8;
  ulonglong uVar9;
  int *piVar10;
  ulonglong uVar11;
  longlong lVar12;
  ulonglong uVar13;
  ulonglong uVar14;
  uint uVar15;
  int iVar16;
  uint uVar17;
  ulonglong uVar18;
  bool bVar19;
  undefined8 local_res10;
  int local_68 [2];
  undefined4 local_60 [2];
  undefined4 local_58 [2];
  undefined4 local_50 [2];
  int local_48 [2];
  undefined4 local_40 [2];
  int local_38;
  int local_34 [3];
  
  uVar15 = *param_2;
  if (uVar15 < 0x4543524e) {
    if (uVar15 == 0x4543524d) {
      if (*(short *)((longlong)param_2 + 0xe) != 2) {
        return 7;
      }
      lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
      if (*(longlong *)(param_2 + 6) == 0) {
        lVar4 = 0;
      }
      *(longlong *)(param_2 + 6) = lVar4;
      puVar3 = (undefined8 *)
               (**(code **)(*(longlong *)(param_1 + 0xa8) + 0x30))
                         ((longlong *)(param_1 + 0xa8),0x38,0x10);
      puVar3[1] = param_2;
      *puVar3 = &PTR_SUB_143610348;
      puVar3[2] = 0;
      puVar3[3] = 0;
      puVar3[4] = 0;
      puVar3[5] = 0;
      puVar3[6] = 0;
      goto LAB_142e4e9f2;
    }
    if (uVar15 < 0x45434542) {
      if (uVar15 != 0x45434541) {
        if (uVar15 < 0x45434343) {
          if (uVar15 == 0x45434342) {
            if (*(short *)((longlong)param_2 + 0xe) != 0) {
              return 7;
            }
            lVar12 = 0;
            lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
            if (*(longlong *)(param_2 + 4) == 0) {
              lVar4 = lVar12;
            }
            *(longlong *)(param_2 + 4) = lVar4;
            lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
            if (*(longlong *)(param_2 + 6) == 0) {
              lVar4 = lVar12;
            }
            *(longlong *)(param_2 + 6) = lVar4;
            lVar4 = lVar12;
            if (*(longlong *)(param_2 + 8) != 0) {
              lVar4 = *(longlong *)(param_2 + 8) + 0x10 + (longlong)param_2;
            }
            *(longlong *)(param_2 + 8) = lVar4;
            if (*(longlong *)(param_2 + 10) != 0) {
              lVar12 = (longlong)param_2 + *(longlong *)(param_2 + 10) + 0x10;
            }
            *(longlong *)(param_2 + 10) = lVar12;
            param_5[2] = (longlong)param_2;
            return 0;
          }
          if (uVar15 < 0x4543414e) {
            if (uVar15 == 0x4543414d) {
              lVar12 = 0;
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
              if (*(longlong *)(param_2 + 4) == 0) {
                lVar4 = lVar12;
              }
              *(longlong *)(param_2 + 4) = lVar4;
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
              if (*(longlong *)(param_2 + 6) == 0) {
                lVar4 = lVar12;
              }
              *(longlong *)(param_2 + 6) = lVar4;
              lVar4 = lVar12;
              if (*(longlong *)(param_2 + 8) != 0) {
                lVar4 = *(longlong *)(param_2 + 8) + 0x10 + (longlong)param_2;
              }
              *(longlong *)(param_2 + 8) = lVar4;
              lVar4 = lVar12;
              if (*(longlong *)(param_2 + 10) != 0) {
                lVar4 = *(longlong *)(param_2 + 10) + 0x10 + (longlong)param_2;
              }
              *(longlong *)(param_2 + 10) = lVar4;
              if (*(longlong *)(param_2 + 0xc) != 0) {
                lVar12 = (longlong)param_2 + *(longlong *)(param_2 + 0xc) + 0x10;
              }
              *(longlong *)(param_2 + 0xc) = lVar12;
              (**(code **)*param_5)();
              return 0;
            }
            if (uVar15 == 0x424c4e44) goto LAB_142e4ec66;
            if (uVar15 == 0x434c424e) {
              if (*(short *)((longlong)param_2 + 0xe) != 1) {
                return 7;
              }
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
              if (*(longlong *)(param_2 + 4) == 0) {
                lVar4 = 0;
              }
              *(longlong *)(param_2 + 4) = lVar4;
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
              if (*(longlong *)(param_2 + 6) == 0) {
                lVar4 = 0;
              }
              *(longlong *)(param_2 + 6) = lVar4;
              goto LAB_142e4e9e7;
            }
            if (uVar15 == 0x434c544e) {
              bVar19 = *(short *)((longlong)param_2 + 0xe) == 1;
              goto LAB_142e4e9c6;
            }
            if (uVar15 == 0x45415750) {
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
              if (*(longlong *)(param_2 + 4) == 0) {
                lVar4 = 0;
              }
              *(longlong *)(param_2 + 4) = lVar4;
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
              if (*(longlong *)(param_2 + 6) == 0) {
                lVar4 = 0;
              }
              *(longlong *)(param_2 + 6) = lVar4;
              (**(code **)(*param_5 + 8))();
              return 0;
            }
            if (uVar15 != 0x45434142) {
              return 6;
            }
          }
          else {
            if (uVar15 == 0x45434152) goto LAB_142e4f6ed;
            if (uVar15 != 0x45434154) {
              if (uVar15 != 0x45434242) {
                if (uVar15 != 0x45434254) {
                  return 6;
                }
                if (*(short *)((longlong)param_2 + 0xe) != 0) {
                  return 7;
                }
                param_5[3] = (longlong)param_2;
                return 0;
              }
LAB_142e4f9ce:
              bVar19 = *(short *)((longlong)param_2 + 0xe) == 1;
              goto LAB_142e4f9d3;
            }
          }
        }
        else if (uVar15 < 0x4543436e) {
          if (uVar15 == 0x4543436d) goto LAB_142e4ec66;
          if ((((uVar15 != 0x45434345) && (uVar15 != 0x45434347)) && (uVar15 != 0x4543434e)) &&
             (uVar15 != 0x45434353)) {
            if (uVar15 != 0x45434356) {
              return 6;
            }
            if (*(short *)((longlong)param_2 + 0xe) != 0) {
              return 7;
            }
            lVar12 = 0;
            lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
            if (*(longlong *)(param_2 + 4) == 0) {
              lVar4 = lVar12;
            }
            *(longlong *)(param_2 + 4) = lVar4;
            lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
            if (*(longlong *)(param_2 + 6) == 0) {
              lVar4 = lVar12;
            }
            *(longlong *)(param_2 + 6) = lVar4;
            lVar4 = lVar12;
            if (*(longlong *)(param_2 + 10) != 0) {
              lVar4 = *(longlong *)(param_2 + 10) + 0x10 + (longlong)param_2;
            }
            *(longlong *)(param_2 + 10) = lVar4;
            if (*(longlong *)(param_2 + 0xc) != 0) {
              lVar12 = (longlong)param_2 + *(longlong *)(param_2 + 0xc) + 0x10;
            }
            *(longlong *)(param_2 + 0xc) = lVar12;
            param_5[2] = (longlong)param_2;
            return 0;
          }
        }
        else if (uVar15 != 0x45434443) {
          if (uVar15 == 0x45434446) goto LAB_142e4ec76;
          iVar2 = uVar15 + 0xbabcbbb6;
          if (iVar2 != 0) goto LAB_142e4ec5d;
          goto LAB_142e4fa11;
        }
        goto LAB_142e4e97d;
      }
      goto LAB_142e4ec66;
    }
    if (uVar15 < 0x45434b43) {
      if (uVar15 == 0x45434b42) goto LAB_142e4ec66;
      if (uVar15 < 0x45434654) {
        if (uVar15 == 0x45434653) goto LAB_142e4ec66;
        switch(uVar15) {
        case 0x45434543:
        case 0x45434545:
        case 0x45434546:
          goto switchD_142e4ed01_caseD_45434543;
        default:
          goto LAB_142e4ea03;
        case 0x4543454c:
          (**(code **)(*param_5 + 0x18))(param_5,param_2);
          return 0;
        case 0x4543454e:
          goto switchD_142e4ed01_caseD_4543454e;
        case 0x45434550:
          if (*(short *)((longlong)param_2 + 0xe) != 5) {
            return 7;
          }
          lVar12 = 0;
          lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
          if (*(longlong *)(param_2 + 4) == 0) {
            lVar4 = lVar12;
          }
          *(longlong *)(param_2 + 4) = lVar4;
          lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
          if (*(longlong *)(param_2 + 6) == 0) {
            lVar4 = lVar12;
          }
          *(longlong *)(param_2 + 6) = lVar4;
          if (*(longlong *)(param_2 + 8) != 0) {
            lVar12 = (longlong)param_2 + *(longlong *)(param_2 + 8) + 0x10;
          }
          *(longlong *)(param_2 + 8) = lVar12;
          goto LAB_142e4e9e7;
        case 0x45434553:
          sVar1 = *(short *)((longlong)param_2 + 0xe);
        }
        goto joined_r0x000142e4ed1b;
      }
      if (0x4543494d < uVar15) {
        if (uVar15 == 0x4543494e) {
          if (*(short *)((longlong)param_2 + 0xe) != 0) {
            return 7;
          }
          lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
          if (*(longlong *)(param_2 + 4) == 0) {
            lVar4 = 0;
          }
          *(longlong *)(param_2 + 4) = lVar4;
          lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
          if (*(longlong *)(param_2 + 6) == 0) {
            lVar4 = 0;
          }
          *(longlong *)(param_2 + 6) = lVar4;
          param_5[2] = (longlong)param_2;
          return 0;
        }
        bVar19 = uVar15 == 0x4543495f;
        goto LAB_142e4edda;
      }
      if (uVar15 == 0x4543494d) goto LAB_142e4e97d;
      if ((uVar15 != 0x45434750) && (uVar15 != 0x45434753)) {
        bVar19 = uVar15 == 0x45434941;
        goto LAB_142e4f6e7;
      }
LAB_142e4edc6:
      bVar19 = *(short *)((longlong)param_2 + 0xe) == 0;
LAB_142e4e9c6:
      if (!bVar19) {
        return 7;
      }
      lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
      if (*(longlong *)(param_2 + 4) == 0) {
        lVar4 = 0;
      }
      *(longlong *)(param_2 + 4) = lVar4;
    }
    else {
      if (uVar15 < 0x45434d45) {
        if (uVar15 == 0x45434d44) goto LAB_142e4fa11;
        switch(uVar15) {
        case 0x45434c41:
        case 0x45434c47:
        case 0x45434c4e:
          goto switchD_142e4ee62_caseD_45434c41;
        default:
          goto LAB_142e4ea03;
        case 0x45434c45:
          sVar1 = *(short *)((longlong)param_2 + 0xe);
joined_r0x000142e4ee73:
          if (sVar1 != 3) {
            return 7;
          }
          goto LAB_142e4e9e7;
        case 0x45434c46:
switchD_142e4ed01_caseD_45434543:
          sVar1 = *(short *)((longlong)param_2 + 0xe);
          goto joined_r0x000142e4ec6b;
        case 0x45434c54:
switchD_142e4ed01_caseD_4543454e:
          sVar1 = *(short *)((longlong)param_2 + 0xe);
        }
      }
      else {
        if (uVar15 < 0x45435053) {
          if (uVar15 != 0x45435052) {
            if (uVar15 != 0x45434d45) {
              if (uVar15 != 0x45434d50) {
                if (uVar15 != 0x45434e53) {
                  return 6;
                }
                bVar19 = *(short *)((longlong)param_2 + 0xe) == 0;
                goto LAB_142e4f9d3;
              }
              if (*(short *)((longlong)param_2 + 0xe) != 0) {
                return 7;
              }
              uVar13 = 0;
              uVar9 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
              if (*(longlong *)(param_2 + 4) == 0) {
                uVar9 = uVar13;
              }
              *(ulonglong *)(param_2 + 4) = uVar9;
              uVar9 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
              if (*(longlong *)(param_2 + 6) == 0) {
                uVar9 = uVar13;
              }
              *(ulonglong *)(param_2 + 6) = uVar9;
              puVar3 = (undefined8 *)
                       (**(code **)(*(longlong *)(param_1 + 0xa8) + 0x30))
                                 ((longlong *)(param_1 + 0xa8),0x30,0x10);
              puVar3[1] = param_2;
              *puVar3 = &PTR_SUB_143610378;
              puVar3[2] = 0;
              puVar3[3] = 0;
              puVar3[4] = 0;
              puVar3[5] = 0;
              *param_3 = (longlong)puVar3;
              iVar2 = *(int *)(param_1 + 0x24) * 2;
              iVar6 = iVar2 >> 1;
              uVar17 = *(int *)(param_1 + 0x20) + 1;
              uVar15 = 0;
              if (iVar6 < (int)uVar17) {
                uVar7 = uVar17;
                if ((iVar6 != 0) && (uVar7 = iVar6 + (iVar2 >> 2), (int)uVar7 < (int)uVar17)) {
                  uVar7 = uVar17;
                }
                lVar4 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar7 * 8,1);
                if (lVar4 == 0) {
                  lVar4 = *(longlong *)(param_1 + 0x18);
                  uVar15 = *(uint *)(param_1 + 0x24) >> 0x1f;
                  uVar7 = (int)(*(uint *)(param_1 + 0x24) * 2) >> 1;
                  if (lVar4 == 0) goto LAB_142e4efff;
                }
                uVar17 = *(uint *)(param_1 + 0x20);
                if ((int)uVar7 < (int)*(uint *)(param_1 + 0x20)) {
                  uVar17 = uVar7;
                }
                local_res10 = FUN_142efe2b0(lVar4,*(undefined8 *)(param_1 + 0x18),
                                            (longlong)(int)uVar17 << 3);
                if (-1 < *(int *)(param_1 + 0x24)) {
                  FUN_140578190(&PTR_PTR_143a01d18,*(undefined8 *)(param_1 + 0x18));
                }
                *(undefined8 *)(param_1 + 0x18) = local_res10;
                *(uint *)(param_1 + 0x24) = uVar7 & 0x7fffffff | uVar15 << 0x1f;
                *(uint *)(param_1 + 0x20) = uVar17;
              }
              *(undefined8 **)
               (*(longlong *)(param_1 + 0x18) + (longlong)*(int *)(param_1 + 0x20) * 8) = puVar3;
              *(int *)(param_1 + 0x20) = *(int *)(param_1 + 0x20) + 1;
LAB_142e4efff:
              if (*(char *)((longlong)param_2 + 0x76) == '\0') {
                return 0;
              }
              puVar3 = (undefined8 *)(param_1 + 0x98);
              uVar9 = uVar13;
              uVar18 = uVar13;
              do {
                local_60[0] = *(undefined4 *)(uVar18 + *(longlong *)(param_2 + 4));
                FUN_141c6c830(&local_res10,local_60,1);
                if (0 < *(int *)(param_1 + 0x90)) {
                  piVar10 = *(int **)(param_1 + 0x88);
                  uVar11 = uVar13;
                  uVar14 = uVar13;
                  do {
                    if (*piVar10 == (int)local_res10) {
                      if ((int)uVar14 != -1) goto LAB_142e4f087;
                      break;
                    }
                    uVar14 = (ulonglong)((int)uVar14 + 1);
                    uVar11 = uVar11 + 1;
                    piVar10 = piVar10 + 1;
                  } while ((longlong)uVar11 < (longlong)*(int *)(param_1 + 0x90));
                }
                FUN_1405c3690((undefined8 *)(param_1 + 0x88),&local_res10);
LAB_142e4f087:
                local_58[0] = *(undefined4 *)(uVar18 + *(longlong *)(param_2 + 4));
                FUN_141c6c830(local_68,local_58,1);
                if (0 < *(int *)(param_1 + 0xa0)) {
                  piVar10 = (int *)*puVar3;
                  uVar11 = uVar13;
                  uVar14 = uVar13;
                  do {
                    if (*piVar10 == local_68[0]) {
                      if ((int)uVar14 != -1) goto LAB_142e4f0e7;
                      break;
                    }
                    uVar14 = (ulonglong)((int)uVar14 + 1);
                    uVar11 = uVar11 + 1;
                    piVar10 = piVar10 + 1;
                  } while ((longlong)uVar11 < (longlong)*(int *)(param_1 + 0xa0));
                }
                FUN_1405c3690(puVar3,local_68);
LAB_142e4f0e7:
                local_50[0] = *(undefined4 *)(uVar18 + *(longlong *)(param_2 + 6));
                FUN_141c6c830(local_48,local_50,1);
                iVar2 = local_48[0];
                local_40[0] = *(undefined4 *)(uVar18 + *(longlong *)(param_2 + 4));
                FUN_141c6c830(&local_38,local_40,1);
                local_34[0] = local_38 + iVar2;
                if (0 < *(int *)(param_1 + 0xa0)) {
                  piVar10 = (int *)*puVar3;
                  uVar11 = uVar13;
                  uVar14 = uVar13;
                  do {
                    if (*piVar10 == local_34[0]) {
                      if ((int)uVar14 != -1) goto LAB_142e4f177;
                      break;
                    }
                    uVar14 = (ulonglong)((int)uVar14 + 1);
                    uVar11 = uVar11 + 1;
                    piVar10 = piVar10 + 1;
                  } while ((longlong)uVar11 < (longlong)*(int *)(param_1 + 0xa0));
                }
                FUN_1405c3690(puVar3,local_34);
LAB_142e4f177:
                uVar15 = (int)uVar9 + 1;
                uVar9 = (ulonglong)uVar15;
                uVar18 = uVar18 + 4;
                if ((int)(uint)*(byte *)((longlong)param_2 + 0x76) <= (int)uVar15) {
                  return 0;
                }
              } while( true );
            }
            bVar19 = *(short *)((longlong)param_2 + 0xe) == 3;
            goto LAB_142e4e9c6;
          }
        }
        else {
          if (uVar15 == 0x45435242) goto LAB_142e4edc6;
          bVar19 = uVar15 == 0x45435245;
LAB_142e4edda:
          if (!bVar19) {
LAB_142e4ea03:
            return 6;
          }
        }
LAB_142e4ede0:
        sVar1 = *(short *)((longlong)param_2 + 0xe);
      }
      if (sVar1 != 2) {
        return 7;
      }
    }
  }
  else {
    if (uVar15 < 0x45534742) {
      if (uVar15 != 0x45534741) {
        if (0x45435343 < uVar15) {
          if (uVar15 < 0x45435444) {
            if (uVar15 == 0x45435443) goto LAB_142e4e97d;
            switch(uVar15) {
            case 0x45435344:
            case 0x4543534d:
            case 0x45435364:
              goto switchD_142e4ee62_caseD_45434c41;
            default:
              goto LAB_142e4ea03;
            case 0x45435347:
              if (*(short *)((longlong)param_2 + 0xe) != 0) {
                return 7;
              }
              puVar3 = (undefined8 *)
                       (**(code **)(*(longlong *)(param_1 + 0xa8) + 0x30))
                                 ((longlong *)(param_1 + 0xa8),0x18,0x10);
              puVar3[1] = param_2;
              *puVar3 = &PTR_tls_callback_0_1436103d8;
              puVar3[2] = 0;
              *param_3 = (longlong)puVar3;
              iVar2 = *(int *)(param_1 + 0x44) * 2;
              iVar6 = iVar2 >> 1;
              iVar16 = *(int *)(param_1 + 0x40) + 1;
              if (iVar6 < iVar16) {
                iVar8 = iVar16;
                if ((iVar6 != 0) && (iVar8 = iVar6 + (iVar2 >> 2), iVar8 < iVar16)) {
                  iVar8 = iVar16;
                }
                lVar4 = func_0x000141c23490(&PTR_PTR_143a01d18,iVar8 * 8,1);
                if (lVar4 == 0) {
                  lVar4 = *(longlong *)(param_1 + 0x38);
                  iVar8 = *(int *)(param_1 + 0x44) * 2 >> 1;
                  if (lVar4 == 0) {
                    return 0;
                  }
                }
                iVar2 = *(int *)(param_1 + 0x40);
                if (iVar8 < *(int *)(param_1 + 0x40)) {
                  iVar2 = iVar8;
                }
                uVar5 = FUN_142efe2b0(lVar4,*(undefined8 *)(param_1 + 0x38),(longlong)iVar2 << 3);
                return uVar5;
              }
              *(undefined8 **)
               (*(longlong *)(param_1 + 0x38) + (longlong)*(int *)(param_1 + 0x40) * 8) = puVar3;
              *(int *)(param_1 + 0x40) = *(int *)(param_1 + 0x40) + 1;
              return 0;
            case 0x45435348:
              if (*(short *)((longlong)param_2 + 0xe) != 4) {
                return 7;
              }
              break;
            case 0x4543534c:
              if (*(short *)((longlong)param_2 + 0xe) != 0) {
                return 7;
              }
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
              if (*(longlong *)(param_2 + 4) == 0) {
                lVar4 = 0;
              }
              *(longlong *)(param_2 + 4) = lVar4;
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
              if (*(longlong *)(param_2 + 6) == 0) {
                lVar4 = 0;
              }
              *(longlong *)(param_2 + 6) = lVar4;
              param_5[2] = (longlong)param_2;
              return 0;
            case 0x4543534f:
            case 0x45435351:
              sVar1 = *(short *)((longlong)param_2 + 0xe);
              goto joined_r0x000142e4ec6b;
            case 0x45435353:
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
              if (*(longlong *)(param_2 + 4) == 0) {
                lVar4 = 0;
              }
              *(longlong *)(param_2 + 4) = lVar4;
              (**(code **)(*param_5 + 0x10))(param_5,param_2);
              return 0;
            case 0x45435354:
              if (*(short *)((longlong)param_2 + 0xe) != 0) {
                return 7;
              }
              lVar12 = 0;
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
              if (*(longlong *)(param_2 + 4) == 0) {
                lVar4 = lVar12;
              }
              *(longlong *)(param_2 + 4) = lVar4;
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
              if (*(longlong *)(param_2 + 6) == 0) {
                lVar4 = lVar12;
              }
              *(longlong *)(param_2 + 6) = lVar4;
              if (*(longlong *)(param_2 + 8) != 0) {
                lVar12 = *(longlong *)(param_2 + 8) + 0x10 + (longlong)param_2;
              }
              *(longlong *)(param_2 + 8) = lVar12;
              puVar3 = (undefined8 *)
                       (**(code **)(*(longlong *)(param_1 + 0xa8) + 0x30))
                                 ((longlong *)(param_1 + 0xa8),0x10,0x10);
              puVar3[1] = param_2;
              *puVar3 = &PTR_tls_callback_0_143610408;
              *param_3 = (longlong)puVar3;
              iVar2 = *(int *)(param_1 + 0x54) * 2;
              iVar6 = iVar2 >> 1;
              iVar16 = *(int *)(param_1 + 0x50) + 1;
              if (iVar6 < iVar16) {
                iVar8 = iVar16;
                if ((iVar6 != 0) && (iVar8 = iVar6 + (iVar2 >> 2), iVar8 < iVar16)) {
                  iVar8 = iVar16;
                }
                lVar4 = func_0x000141c23490(&PTR_PTR_143a01d18,iVar8 * 8,1);
                if (lVar4 == 0) {
                  lVar4 = *(longlong *)(param_1 + 0x48);
                  iVar8 = *(int *)(param_1 + 0x54) * 2 >> 1;
                  if (lVar4 == 0) {
                    return 0;
                  }
                }
                iVar2 = *(int *)(param_1 + 0x50);
                if (iVar8 < *(int *)(param_1 + 0x50)) {
                  iVar2 = iVar8;
                }
                uVar5 = FUN_142efe2b0(lVar4,*(undefined8 *)(param_1 + 0x48),(longlong)iVar2 << 3);
                return uVar5;
              }
              *(undefined8 **)
               (*(longlong *)(param_1 + 0x48) + (longlong)*(int *)(param_1 + 0x50) * 8) = puVar3;
              *(int *)(param_1 + 0x50) = *(int *)(param_1 + 0x50) + 1;
              return 0;
            case 0x45435362:
              if (*(short *)((longlong)param_2 + 0xe) != 0) {
                return 7;
              }
              lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
              if (*(longlong *)(param_2 + 4) == 0) {
                lVar4 = 0;
              }
              *(longlong *)(param_2 + 4) = lVar4;
              param_5[2] = (longlong)param_2;
              return 0;
            }
          }
          else {
            if (uVar15 < 0x45435654) {
              if (uVar15 == 0x45435653) goto LAB_142e4fa11;
              if (uVar15 != 0x45435444) {
                if (uVar15 != 0x4543544c) {
                  if (uVar15 == 0x45435452) {
                    if (*(short *)((longlong)param_2 + 0xe) != 0) {
                      return 7;
                    }
                    puVar3 = (undefined8 *)
                             (**(code **)(*(longlong *)(param_1 + 0xa8) + 0x30))
                                       ((longlong *)(param_1 + 0xa8),0x18,0x10);
                    uVar15 = 0;
                    puVar3[1] = param_2;
                    *puVar3 = &PTR_tls_callback_0_1436103a8;
                    puVar3[2] = 0;
                    *param_3 = (longlong)puVar3;
                    iVar2 = *(int *)(param_1 + 0x34) * 2;
                    iVar6 = iVar2 >> 1;
                    uVar17 = *(int *)(param_1 + 0x30) + 1;
                    if (iVar6 < (int)uVar17) {
                      uVar7 = uVar17;
                      if ((iVar6 != 0) && (uVar7 = iVar6 + (iVar2 >> 2), (int)uVar7 < (int)uVar17))
                      {
                        uVar7 = uVar17;
                      }
                      lVar4 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar7 * 8,1);
                      if (lVar4 == 0) {
                        lVar4 = *(longlong *)(param_1 + 0x28);
                        uVar15 = *(uint *)(param_1 + 0x34) >> 0x1f;
                        uVar7 = (int)(*(uint *)(param_1 + 0x34) * 2) >> 1;
                        if (lVar4 == 0) {
                          return 0;
                        }
                      }
                      uVar17 = *(uint *)(param_1 + 0x30);
                      if ((int)uVar7 < (int)*(uint *)(param_1 + 0x30)) {
                        uVar17 = uVar7;
                      }
                      uVar5 = FUN_142efe2b0(lVar4,*(undefined8 *)(param_1 + 0x28),
                                            (longlong)(int)uVar17 << 3);
                      if (-1 < *(int *)(param_1 + 0x34)) {
                        FUN_140578190(&PTR_PTR_143a01d18,*(undefined8 *)(param_1 + 0x28));
                      }
                      *(undefined8 *)(param_1 + 0x28) = uVar5;
                      *(uint *)(param_1 + 0x34) = uVar7 & 0x7fffffff | uVar15 << 0x1f;
                      *(uint *)(param_1 + 0x30) = uVar17;
                    }
                    *(undefined8 **)
                     (*(longlong *)(param_1 + 0x28) + (longlong)*(int *)(param_1 + 0x30) * 8) =
                         puVar3;
                    *(int *)(param_1 + 0x30) = *(int *)(param_1 + 0x30) + 1;
                    return 0;
                  }
                  bVar19 = uVar15 == 0x45435453;
                  goto LAB_142e4ec60;
                }
                goto LAB_142e4ec66;
              }
              goto LAB_142e4e97d;
            }
            if (uVar15 != 0x45454c42) {
              if (uVar15 == 0x45464354) {
                if (*(short *)((longlong)param_2 + 0xe) == 5) {
                  lVar12 = 0;
                  lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
                  if (*(longlong *)(param_2 + 4) == 0) {
                    lVar4 = lVar12;
                  }
                  *(longlong *)(param_2 + 4) = lVar4;
                  lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
                  if (*(longlong *)(param_2 + 6) == 0) {
                    lVar4 = lVar12;
                  }
                  *(longlong *)(param_2 + 6) = lVar4;
                  lVar4 = lVar12;
                  if (*(longlong *)(param_2 + 8) != 0) {
                    lVar4 = *(longlong *)(param_2 + 8) + 0x10 + (longlong)param_2;
                  }
                  *(longlong *)(param_2 + 8) = lVar4;
                  lVar4 = lVar12;
                  if (*(longlong *)(param_2 + 10) != 0) {
                    lVar4 = *(longlong *)(param_2 + 10) + 0x10 + (longlong)param_2;
                  }
                  *(longlong *)(param_2 + 10) = lVar4;
                  lVar4 = lVar12;
                  if (*(longlong *)(param_2 + 0xc) != 0) {
                    lVar4 = *(longlong *)(param_2 + 0xc) + 0x10 + (longlong)param_2;
                  }
                  *(longlong *)(param_2 + 0xc) = lVar4;
                  if (*(longlong *)(param_2 + 0xe) != 0) {
                    lVar12 = (longlong)param_2 + *(longlong *)(param_2 + 0xe) + 0x10;
                  }
                  *(longlong *)(param_2 + 0xe) = lVar12;
                  puVar3 = (undefined8 *)
                           (**(code **)(*(longlong *)(param_1 + 0xa8) + 0x30))
                                     ((longlong *)(param_1 + 0xa8),0x28,0x10);
                  puVar3[1] = param_2;
                  *puVar3 = &PTR_tls_callback_0_143610318;
                  puVar3[2] = 0;
                  puVar3[3] = 0;
                  puVar3[4] = 0;
                  *(undefined8 **)(param_1 + 0x10) = puVar3;
                  *param_3 = (longlong)puVar3;
                  return 0;
                }
                return 7;
              }
              bVar19 = uVar15 == 0x454c4f44;
LAB_142e4f6e7:
              if (!bVar19) {
                return 6;
              }
LAB_142e4f6ed:
              if (*(short *)((longlong)param_2 + 0xe) == 0) {
                lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
                if (*(longlong *)(param_2 + 4) == 0) {
                  lVar4 = 0;
                }
                *(longlong *)(param_2 + 4) = lVar4;
                param_5[2] = (longlong)param_2;
                return 0;
              }
              return 7;
            }
            if (*(short *)((longlong)param_2 + 0xe) != 1) {
              return 7;
            }
            lVar12 = 0;
            lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
            if (*(longlong *)(param_2 + 6) == 0) {
              lVar4 = lVar12;
            }
            *(longlong *)(param_2 + 6) = lVar4;
            lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 8) + 0x10;
            if (*(longlong *)(param_2 + 8) == 0) {
              lVar4 = lVar12;
            }
            *(longlong *)(param_2 + 8) = lVar4;
            if (*(longlong *)(param_2 + 4) != 0) {
              lVar12 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
            }
            *(longlong *)(param_2 + 4) = lVar12;
          }
          goto LAB_142e4e9e7;
        }
        if (uVar15 == 0x45435343) goto LAB_142e4ec66;
        if (uVar15 != 0x4543524e) {
          iVar2 = uVar15 + 0xbabcadb0;
          if (iVar2 == 0) {
            bVar19 = *(short *)((longlong)param_2 + 0xe) == 2;
            goto LAB_142e4e9c6;
          }
LAB_142e4ec5d:
          bVar19 = iVar2 == 2;
          goto LAB_142e4ec60;
        }
      }
LAB_142e4e97d:
      bVar19 = *(short *)((longlong)param_2 + 0xe) == 0;
LAB_142e4f9d3:
      if (bVar19) {
        param_5[2] = (longlong)param_2;
        return 0;
      }
      return 7;
    }
    if (uVar15 < 0x45534855) {
      if (uVar15 == 0x45534854) {
        if (*(short *)((longlong)param_2 + 0xe) != 0) {
          return 7;
        }
        puVar3 = (undefined8 *)
                 (**(code **)(*(longlong *)(param_1 + 0xa8) + 0x30))
                           ((longlong *)(param_1 + 0xa8),0x10,0x10);
        puVar3[1] = param_2;
        *puVar3 = &PTR_tls_callback_0_143610438;
        *param_3 = (longlong)puVar3;
        iVar2 = *(int *)(param_1 + 100) * 2;
        iVar6 = iVar2 >> 1;
        uVar15 = *(int *)(param_1 + 0x60) + 1;
        if (iVar6 < (int)uVar15) {
          uVar17 = uVar15;
          if ((iVar6 != 0) && (uVar17 = iVar6 + (iVar2 >> 2), (int)uVar17 < (int)uVar15)) {
            uVar17 = uVar15;
          }
          lVar4 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar17 * 8,1);
          uVar15 = 0;
          if (lVar4 == 0) {
            lVar4 = *(longlong *)(param_1 + 0x58);
            uVar15 = *(uint *)(param_1 + 100) >> 0x1f;
            uVar17 = (int)(*(uint *)(param_1 + 100) * 2) >> 1;
            if (lVar4 == 0) {
              return 0;
            }
          }
          uVar7 = *(uint *)(param_1 + 0x60);
          if ((int)uVar17 < (int)*(uint *)(param_1 + 0x60)) {
            uVar7 = uVar17;
          }
          uVar5 = FUN_142efe2b0(lVar4,*(undefined8 *)(param_1 + 0x58),(longlong)(int)uVar7 << 3);
          if (-1 < *(int *)(param_1 + 100)) {
            FUN_140578190(&PTR_PTR_143a01d18,*(undefined8 *)(param_1 + 0x58));
          }
          *(undefined8 *)(param_1 + 0x58) = uVar5;
          *(uint *)(param_1 + 100) = uVar17 & 0x7fffffff | uVar15 << 0x1f;
          *(uint *)(param_1 + 0x60) = uVar7;
        }
        *(undefined8 **)(*(longlong *)(param_1 + 0x58) + (longlong)*(int *)(param_1 + 0x60) * 8) =
             puVar3;
        *(int *)(param_1 + 0x60) = *(int *)(param_1 + 0x60) + 1;
        return 0;
      }
      switch(uVar15) {
      case 0x45534742:
      case 0x45534743:
      case 0x45534745:
      case 0x45534748:
      case 0x4553474c:
      case 0x45534750:
      case 0x45534752:
      case 0x45534753:
      case 0x45534755:
      case 0x45534763:
      case 0x45534773:
switchD_142e4ee62_caseD_45434c41:
        bVar19 = *(short *)((longlong)param_2 + 0xe) == 0;
        break;
      case 0x45534744:
        bVar19 = *(short *)((longlong)param_2 + 0xe) == 1;
        break;
      default:
        goto LAB_142e4ea03;
      case 0x4553474d:
        bVar19 = *(short *)((longlong)param_2 + 0xe) == 2;
      }
      goto LAB_142e4f9d3;
    }
    if (uVar15 < 0x54434350) {
      if (uVar15 == 0x5443434f) {
LAB_142e4fa11:
        sVar1 = *(short *)((longlong)param_2 + 0xe);
joined_r0x000142e4ed1b:
        if (sVar1 != 1) {
          return 7;
        }
        goto LAB_142e4e9e7;
      }
      if (uVar15 < 0x53484253) {
        if (uVar15 != 0x53484252) {
          if (uVar15 == 0x45634342) {
            sVar1 = *(short *)((longlong)param_2 + 0xe);
            goto joined_r0x000142e4ee73;
          }
          if (uVar15 != 0x45634353) {
            if (uVar15 == 0x45634446) goto LAB_142e4f9ce;
            bVar19 = uVar15 == 0x50525452;
            goto LAB_142e4ec60;
          }
        }
      }
      else {
        if (uVar15 == 0x5443414d) {
          lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
          if (*(longlong *)(param_2 + 4) == 0) {
            lVar4 = 0;
          }
          *(longlong *)(param_2 + 4) = lVar4;
          (**(code **)(*param_5 + 0x20))();
          return 0;
        }
        if (uVar15 != 0x54434343) {
          if (uVar15 != 0x54434345) {
            return 6;
          }
          goto LAB_142e4fa11;
        }
      }
LAB_142e4ec66:
      sVar1 = *(short *)((longlong)param_2 + 0xe);
    }
    else {
      if (uVar15 < 0x54434945) {
        if (uVar15 == 0x54434944) {
          return 0;
        }
        if ((uVar15 != 0x54434354) && (uVar15 != 0x54434446)) {
          if (uVar15 == 0x54434552) goto LAB_142e4ede0;
          bVar19 = uVar15 == 0x5443474d;
LAB_142e4ec60:
          if (!bVar19) {
            return 6;
          }
        }
        goto LAB_142e4ec66;
      }
      if (uVar15 != 0x54434d42) {
        if (uVar15 != 0x54434d46) {
          if (uVar15 != 0x54435345) {
            return 6;
          }
LAB_142e4ec76:
          if (*(short *)((longlong)param_2 + 0xe) != 0) {
            return 7;
          }
          lVar12 = 0;
          lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 4) + 0x10;
          if (*(longlong *)(param_2 + 4) == 0) {
            lVar4 = lVar12;
          }
          *(longlong *)(param_2 + 4) = lVar4;
          lVar4 = (longlong)param_2 + *(longlong *)(param_2 + 6) + 0x10;
          if (*(longlong *)(param_2 + 6) == 0) {
            lVar4 = lVar12;
          }
          *(longlong *)(param_2 + 6) = lVar4;
          if (*(longlong *)(param_2 + 8) != 0) {
            lVar12 = (longlong)param_2 + *(longlong *)(param_2 + 8) + 0x10;
          }
          *(longlong *)(param_2 + 8) = lVar12;
          goto LAB_142e4e9e7;
        }
        goto LAB_142e4ec66;
      }
      sVar1 = *(short *)((longlong)param_2 + 0xe);
    }
joined_r0x000142e4ec6b:
    if (sVar1 != 0) {
      return 7;
    }
  }
LAB_142e4e9e7:
  puVar3 = (undefined8 *)FUN_142e4a180(param_1,param_2,0x10);
LAB_142e4e9f2:
  *param_3 = (longlong)puVar3;
  param_5[5] = (longlong)puVar3;
  param_5[2] = (longlong)param_2;
  return 0;
}

