// FUN_140833530 undefined FUN_140833530(void)
// size 675
// callers: [{"name": "FUN_1408334d0", "address": "1408334d0"}]
// callees: [{"name": "FUN_140578190", "address": "140578190"}, {"name": "FUN_1405de980", "address": "1405de980"}, {"name": "FUN_14060d8d0", "address": "14060d8d0"}, {"name": "FUN_142d31110", "address": "142d31110"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140833530(longlong *param_1)

{
  longlong lVar1;
  char cVar2;
  int iVar3;
  byte *pbVar4;
  longlong lVar5;
  ulonglong uVar6;
  longlong lVar7;
  uint uVar8;
  longlong lVar9;
  int iVar10;
  undefined1 local_res10 [8];
  undefined1 local_res18 [8];
  longlong local_res20;
  longlong local_58;
  int local_50;
  uint local_4c;
  longlong local_48;
  undefined8 local_40;
  
  lVar7 = _DAT_143b7f410;
  pbVar4 = (byte *)func_0x0001407a61e0(local_res10);
  lVar1 = _DAT_143b7f410;
  uVar6 = *(longlong *)(lVar7 + 0x160) + 0x3fa981c8e7192fa6;
  uVar6 = (uVar6 >> 0x1f | uVar6 << 0x21) ^ 0x8784b4333a580288;
  lVar7 = *(longlong *)
           ((uVar6 >> 0x29 | uVar6 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar4 * 8);
  local_res20 = lVar7;
  pbVar4 = (byte *)func_0x0001407b0820(local_res18);
  uVar6 = *(longlong *)(lVar1 + 0x160) + 0x3fa981c8e7192fa6;
  uVar6 = (uVar6 >> 0x1f | uVar6 << 0x21) ^ 0x8784b4333a580288;
  lVar1 = *(longlong *)
           ((uVar6 >> 0x29 | uVar6 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar4 * 8);
  if (lVar1 == 0) {
    lVar5 = 0;
  }
  else {
    lVar5 = func_0x000140be2de0(lVar1,lVar7 + 0x1b0);
    if (*(longlong *)(lVar1 + 0x38) != 0) {
      local_58 = *(longlong *)(lVar1 + 0x30);
      goto LAB_1408335f5;
    }
  }
  local_58 = 0;
LAB_1408335f5:
  lVar9 = 0;
  if ((((lVar7 == 0) || (lVar1 == 0)) || (lVar5 == 0)) ||
     ((*(longlong *)(lVar5 + 0x140) == 0 || (local_58 == 0)))) {
    local_50 = 0;
    iVar10 = 0;
    local_58 = 0;
    local_4c = 0;
    if (0 < (int)param_1[1]) {
      do {
        uVar6 = 0;
        do {
          if (*(longlong *)(&DAT_143048090 + uVar6 * 8) == *(longlong *)(lVar9 + *param_1))
          goto LAB_140833751;
          uVar8 = (int)uVar6 + 1;
          uVar6 = (ulonglong)uVar8;
        } while ((int)uVar8 < 4);
        uVar6 = 4;
LAB_140833751:
        cVar2 = FUN_14060d8d0(&local_58,local_50 + 1);
        if (cVar2 != '\0') {
          *(char *)(local_50 + local_58) = (char)uVar6;
          local_50 = local_50 + 1;
        }
        iVar10 = iVar10 + 1;
        lVar9 = lVar9 + 8;
      } while (iVar10 < (int)param_1[1]);
    }
    FUN_1405de980(*(undefined8 *)(_DAT_143b7f410 + 0x398),&local_58);
    uVar8 = local_4c;
    if (local_58 == 0) {
      return;
    }
  }
  else {
    local_58 = local_58 + 0x18;
    iVar10 = 0;
    local_48 = 0;
    local_40 = 0;
    if (0 < (int)param_1[1]) {
      do {
        uVar8 = 0;
        while (*(longlong *)(&DAT_143048090 + (longlong)(int)uVar8 * 8) !=
               *(longlong *)(lVar9 + *param_1)) {
          uVar8 = uVar8 + 1;
          if (3 < (int)uVar8) goto LAB_1408336ee;
        }
        if ((char)uVar8 == '\x04') goto LAB_1408336ee;
        iVar3 = FUN_142d31110(local_58,lVar1 + 0x18,lVar7 + 0x1b0,uVar8 & 0xff);
        if (iVar3 == 0) {
          cVar2 = FUN_14060d8d0(&local_48,(int)local_40 + 1);
          if (cVar2 != '\0') {
            *(char *)((int)local_40 + local_48) = (char)uVar8;
            local_40 = CONCAT44(local_40._4_4_,(int)local_40 + 1);
          }
        }
        iVar10 = iVar10 + 1;
        lVar9 = lVar9 + 8;
        lVar7 = local_res20;
      } while (iVar10 < (int)param_1[1]);
    }
    FUN_1405de980(*(undefined8 *)(_DAT_143b7f410 + 0x398),&local_48);
LAB_1408336ee:
    if (local_48 == 0) {
      return;
    }
    uVar8 = local_40._4_4_;
  }
  if ((uVar8 & 0x80000000) == 0) {
    FUN_140578190(&PTR_PTR_143a01d18);
  }
  return;
}

