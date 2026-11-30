// ===== sub_1424fb1c0 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Serves an unaligned archive range from the page cache: head page, direct whole-page run and tail
   page */

void PageCacheRead(longlong param_1,longlong param_2,undefined8 param_3,uint *param_4,
                  undefined4 param_5,uint *param_6,uint *param_7)

{
  longlong *plVar1;
  char cVar2;
  int iVar3;
  longlong lVar4;
  uint uVar5;
  longlong lVar6;
  undefined1 auStack_218 [32];
  uint *local_1f8;
  undefined8 local_1f0;
  undefined8 local_1e8;
  undefined8 local_1e0;
  char local_1d8 [4];
  uint local_1d4 [3];
  undefined8 local_1c8;
  undefined8 local_1c0;
  longlong *local_1b8;
  undefined8 uStack_1b0;
  undefined8 local_1a8;
  undefined8 local_1a0;
  longlong local_198;
  longlong lStack_190;
  undefined8 local_188;
  undefined8 uStack_180;
  uint local_178;
  uint uStack_174;
  undefined2 local_170;
  longlong local_168;
  ulonglong local_160;
  uint local_158;
  undefined8 local_150;
  undefined8 uStack_148;
  undefined8 local_140;
  undefined8 uStack_138;
  uint local_130;
  uint uStack_12c;
  undefined8 local_128;
  undefined8 uStack_120;
  undefined4 local_118;
  undefined4 uStack_114;
  undefined4 uStack_110;
  undefined4 uStack_10c;
  undefined8 local_108;
  undefined8 local_100;
  longlong *local_f8;
  undefined8 local_f0;
  undefined8 local_e8;
  undefined8 local_e0;
  longlong local_d8;
  longlong lStack_d0;
  ulonglong local_c8;
  undefined8 uStack_c0;
  ulonglong local_b8;
  undefined1 local_b0;
  undefined1 local_af;
  longlong local_a8;
  ulonglong local_a0;
  uint local_98;
  undefined8 local_90;
  undefined8 uStack_88;
  ulonglong local_80;
  undefined8 uStack_78;
  undefined8 local_70;
  undefined8 local_68;
  undefined8 uStack_60;
  undefined4 local_58;
  undefined4 uStack_54;
  undefined4 uStack_50;
  undefined4 uStack_4c;
  ulonglong local_48;
  ulonglong uVar7;
  
  uStack_10c = _UNK_14347498c;
  uStack_110 = _UNK_143474988;
  uStack_114 = _UNK_143474984;
  local_118 = _DAT_143474980;
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_218;
  uVar7 = 0;
  local_1e0 = 0;
  local_1e8 = 0;
  local_1f0 = CONCAT44(local_1f0._4_4_,param_5);
  local_1b8 = (longlong *)0x0;
  uStack_1b0 = 0;
  local_198 = 0;
  lStack_190 = 0;
  *(char *)param_6 = '\0';
  local_1c8 = 0;
  local_1c0 = 0;
  local_1a8 = 0;
  local_1a0 = 0;
  local_188 = 0;
  uStack_180 = 0;
  local_178 = 0;
  uStack_174 = uStack_174 & 0xffffff00;
  local_170 = 1;
  local_168 = 0;
  local_160 = 0;
  local_158 = 0;
  local_150 = 0;
  uStack_148 = 0;
  local_140 = 0;
  uStack_138 = 0;
  local_130 = 0;
  uStack_12c = uStack_12c & 0xffffff00;
  local_1f8 = param_4;
  PageReadPlan(*(undefined8 *)(param_1 + 0x30),&local_1c8,param_2,param_3);
  lVar6 = *(longlong *)(param_1 + 0x30) + 0x10;
  func_0x000142694c20(lVar6);
  if (*(char *)(*(longlong *)(param_1 + 0x30) + 0x30) == '\0') {
    if ((uint)local_188 != 0) {
      local_1f8 = (uint *)local_1d8;
      local_1f0 = 0;
      lVar4 = PageSlotFind(*(undefined8 *)(param_1 + 0x30),local_1b8[3],lStack_190,
                           local_178 + (uint)local_188);
      if (local_1d8[0] != '\0') {
        FUN_142efe2b0(local_198,(ulonglong)local_178 + *(longlong *)(lVar4 + 0x18),
                      local_188 & 0xffffffff);
        local_188 = CONCAT44((uint)local_188,(uint)local_188);
      }
    }
    if ((int)local_140 != 0) {
      local_1f8 = (uint *)local_1d8;
      local_1f0 = 0;
      lVar4 = PageSlotFind(*(undefined8 *)(param_1 + 0x30),local_1b8[3],uStack_148,
                           local_130 + (int)local_140);
      if (local_1d8[0] != '\0') {
        FUN_142efe2b0(local_150,(ulonglong)local_130 + *(longlong *)(lVar4 + 0x18),
                      local_140 & 0xffffffff);
        local_140 = CONCAT44((int)local_140,(int)local_140);
      }
    }
    FUN_142694c50(lVar6);
    if (((uint)local_188 != 0) && (local_188._4_4_ == 0)) {
      local_1f8 = param_6;
      cVar2 = PageLoad(param_1,param_2 + 0x30,&local_1c8,&local_198);
      if (cVar2 == '\0') {
        *param_7 = 0;
        goto LAB_1424fb603;
      }
    }
    local_1d4[0] = 0;
    if (local_158 != 0) {
      if (local_188._4_4_ == (uint)local_188) {
        if ((*(char *)(param_1 + 0x10) == '\0') &&
           ((local_160 & (ulonglong)*(uint *)(*(longlong *)(param_1 + 0x30) + 0xc) - 1) != 0)) {
          local_108 = local_1c8;
          local_100 = local_1c0;
          local_f8 = local_1b8;
          if (local_1b8 != (longlong *)0x0) {
            LOCK();
            *(int *)(local_1b8 + 1) = (int)local_1b8[1] + 1;
            UNLOCK();
          }
          local_98 = local_158;
          local_d8 = local_198;
          lStack_d0 = lStack_190;
          local_b8 = CONCAT44(uStack_174,local_178);
          local_f0 = uStack_1b0;
          local_e8 = local_1a8;
          local_c8 = local_188;
          uStack_c0 = uStack_180;
          local_e0 = local_1a0;
          local_b0 = (undefined1)local_170;
          local_af = local_170._1_1_;
          local_a8 = local_168;
          local_a0 = local_160;
          local_90 = local_150;
          uStack_88 = uStack_148;
          local_70 = CONCAT44(uStack_12c,local_130);
          local_58 = local_118;
          uStack_54 = uStack_114;
          uStack_50 = uStack_110;
          uStack_4c = uStack_10c;
          local_80 = local_140;
          uStack_78 = uStack_138;
          local_68 = local_128;
          uStack_60 = uStack_120;
          if (local_158 != 0) {
            do {
              local_1f8 = param_6;
              local_d8 = uVar7 + local_160;
              lStack_d0 = uVar7 + local_168;
              local_c8 = (ulonglong)*(uint *)(*(longlong *)(param_1 + 0x30) + 0xc);
              uStack_c0 = 0;
              local_b8 = local_b8 & 0xffffff0000000000;
              cVar2 = PageLoad(param_1,param_2 + 0x30,&local_108,&local_d8);
              if (cVar2 == '\0') {
                *param_7 = 0;
                if (local_f8 != (longlong *)0x0) {
                  LOCK();
                  plVar1 = local_f8 + 1;
                  lVar6 = *plVar1;
                  *(int *)plVar1 = (int)*plVar1 + -1;
                  UNLOCK();
                  if ((int)lVar6 == 1) {
                    (**(code **)(*local_f8 + 8))();
                  }
                }
                goto LAB_1424fb603;
              }
              iVar3 = *(int *)(*(longlong *)(param_1 + 0x30) + 0xc);
              uVar5 = (int)uVar7 + iVar3;
              uVar7 = (ulonglong)uVar5;
              local_1d4[0] = local_1d4[0] + iVar3;
            } while (uVar5 < local_158);
          }
          if (local_f8 != (longlong *)0x0) {
            LOCK();
            plVar1 = local_f8 + 1;
            lVar6 = *plVar1;
            *(int *)plVar1 = (int)*plVar1 + -1;
            UNLOCK();
            if ((int)lVar6 == 1) {
              (**(code **)(*local_f8 + 8))();
            }
          }
        }
        else {
          local_1f8 = local_1d4;
          iVar3 = FUN_14269e470(param_2 + 0x30,local_160,local_158,local_168);
          if (iVar3 != 0) {
            FUN_1424fbe70(*(undefined8 *)(param_2 + 0x18),iVar3);
            *param_7 = 0;
            goto LAB_1424fb603;
          }
        }
      }
    }
    if ((((int)local_140 != 0) && (local_1d4[0] == local_158)) && (local_140._4_4_ == 0)) {
      local_1f8 = param_6;
      cVar2 = PageLoad(param_1,param_2 + 0x30,&local_1c8,&local_150);
      if (cVar2 == '\0') {
        *param_7 = 0;
        goto LAB_1424fb603;
      }
    }
    if (local_188._4_4_ < (uint)local_188) {
      *param_7 = local_188._4_4_;
    }
    else if (local_1d4[0] < local_158) {
      *param_7 = local_1d4[0] + local_188._4_4_;
    }
    else {
      *param_7 = local_140._4_4_ + local_1d4[0] + local_188._4_4_;
    }
  }
  else {
    *(char *)param_6 = '\x01';
    FUN_142694c50(lVar6);
  }
LAB_1424fb603:
  if (local_1b8 != (longlong *)0x0) {
    LOCK();
    plVar1 = local_1b8 + 1;
    lVar6 = *plVar1;
    *(int *)plVar1 = (int)*plVar1 + -1;
    UNLOCK();
    if ((int)lVar6 == 1) {
      (**(code **)(*local_1b8 + 8))();
    }
  }
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_218);
  return;
}


// ===== sub_1424fa540 =====

/* Loads one whole page into its slot and serves the waiting fragment */

undefined8
PageLoad(longlong param_1,undefined8 param_2,ulonglong *param_3,undefined8 *param_4,
        undefined1 *param_5)

{
  longlong lVar1;
  longlong lVar2;
  int iVar3;
  longlong lVar4;
  longlong lVar5;
  ulonglong uVar6;
  ulonglong uVar7;
  ulonglong *puVar8;
  ulonglong uVar9;
  longlong lVar10;
  uint uVar11;
  longlong lVar12;
  bool bVar13;
  ulonglong *local_res18;
  undefined8 *local_res20;
  undefined1 local_50 [24];
  
  *param_5 = 0;
  lVar1 = param_4[1];
  lVar2 = *(longlong *)(param_3[2] + 0x18);
  local_res18 = param_3;
  local_res20 = param_4;
  do {
    lVar12 = *(longlong *)(param_1 + 0x30) + 0x10;
    func_0x000142694c20(lVar12);
    puVar8 = local_res18;
    lVar10 = *(longlong *)(param_1 + 0x30);
    uVar6 = 0;
    bVar13 = false;
    uVar7 = 0;
    if (*(uint *)(lVar10 + 8) != 0) {
      lVar5 = 0;
      do {
        lVar4 = uVar7 * 0x70 + *(longlong *)(lVar10 + 0x28);
        if ((((*(char *)(lVar4 + 0x2d) == '\0') && (*(longlong *)(lVar4 + 8) == lVar2)) &&
            (*(longlong *)(lVar4 + 0x10) == lVar1)) &&
           (((uint)(*(int *)(param_4 + 4) + *(int *)(param_4 + 2)) <= *(uint *)(lVar4 + 0x28) ||
            (*(char *)(lVar4 + 0x2e) != '\0')))) {
          bVar13 = *(char *)(lVar4 + 0x2e) == '\0';
          break;
        }
        if ((*(char *)(lVar4 + 0x2e) == '\0') &&
           ((uVar9 = *(longlong *)(lVar10 + 0x20) - *(longlong *)(lVar4 + 0x20), uVar6 < uVar9 ||
            (lVar5 == 0)))) {
          lVar5 = lVar4;
          uVar6 = uVar9;
        }
        lVar4 = lVar5;
        uVar11 = (int)uVar7 + 1;
        uVar7 = (ulonglong)uVar11;
        lVar5 = lVar4;
      } while (uVar11 < *(uint *)(lVar10 + 8));
      if (lVar4 != 0) {
        lVar5 = *(longlong *)(lVar10 + 0x20) + 1;
        *(longlong *)(lVar10 + 0x20) = lVar5;
        *(longlong *)(lVar4 + 0x20) = lVar5;
        if (bVar13) {
          FUN_142efe2b0(*param_4,(ulonglong)*(uint *)(param_4 + 4) + *(longlong *)(lVar4 + 0x18),
                        *(undefined4 *)(param_4 + 2));
          *(undefined4 *)((longlong)param_4 + 0x14) = *(undefined4 *)(param_4 + 2);
          FUN_142694c50(lVar12);
          return 1;
        }
        if (*local_res18 == 0) {
          uVar6 = func_0x0001424f83f0(0);
          *puVar8 = uVar6;
        }
        func_0x000142694c20(param_1 + 0x38);
        uVar6 = *puVar8;
        uVar7 = (uVar6 >> 0x21 ^ uVar6) * -0xae502812aa7333;
        lVar10 = (uVar7 >> 0x21 ^ uVar7) * -0x3b314601e57a13ad;
        uVar7 = (ulonglong)
                (((uint)((ulonglong)lVar10 >> 0x21) ^ (uint)lVar10) & *(int *)(param_1 + 0x68) - 1U)
        ;
        if (*(longlong *)(param_1 + 0x48) == 0) goto LAB_1424fa762;
        uVar11 = *(uint *)(*(longlong *)(param_1 + 0x48) + uVar7 * 4);
        uVar9 = (ulonglong)uVar11;
        if (uVar11 == 0xffffffff) goto LAB_1424fa737;
        break;
      }
    }
    FUN_142694c50(lVar12);
    if (*(char *)(param_1 + 0x10) != '\0') {
      *param_5 = 1;
      return 0;
    }
    func_0x00014269db40(*(longlong *)(param_1 + 0x30) + 0x18);
  } while( true );
  while (uVar11 = *(uint *)(*(longlong *)(param_1 + 0x58) + uVar9 * 4), uVar9 = (ulonglong)uVar11,
        uVar11 != 0xffffffff) {
    if (*(ulonglong *)(*(longlong *)(param_1 + 0x50) + uVar9 * 0x10) == uVar6) break;
  }
LAB_1424fa737:
  if ((int)uVar9 == -1) {
LAB_1424fa762:
    puVar8 = (ulonglong *)FUN_14248c7a0(param_1 + 0x48,uVar7);
    *puVar8 = *local_res18;
    puVar8[1] = (ulonglong)local_res18;
    if (*(uint *)(param_1 + 0x68) < *(uint *)(param_1 + 0x6c)) {
      FUN_14248c8c0(param_1 + 0x48,*(uint *)(param_1 + 0x68) * 2);
    }
  }
  else {
    *(ulonglong **)(*(longlong *)(param_1 + 0x50) + 8 + uVar9 * 0x10) = puVar8;
  }
  lVar10 = param_1 + 0x48;
  lVar5 = param_1 + 0x38;
  FUN_142694c50(lVar5);
  local_res20[3] = lVar4;
  FUN_142383190(lVar4 + 0x38,local_50,local_res18);
  if (*(char *)(lVar4 + 0x2e) == '\0') {
    *(longlong *)(lVar4 + 8) = lVar2;
    *(longlong *)(lVar4 + 0x10) = lVar1;
    *(undefined4 *)(lVar4 + 0x28) = 0;
    *(undefined1 *)(lVar4 + 0x2c) = 1;
    *(undefined1 *)(lVar4 + 0x2e) = 1;
    func_0x00014269ead0(lVar4 + 0x68);
    FUN_142694c50(*(longlong *)(param_1 + 0x30) + 0x10);
    iVar3 = FUN_14269e470(param_2,*(undefined8 *)(lVar4 + 0x18),
                          *(undefined4 *)(*(longlong *)(param_1 + 0x30) + 0xc),
                          *(undefined8 *)(lVar4 + 0x10),&local_res20);
    if (iVar3 == 0) {
      PageLoadComplete(param_1,lVar4,(ulonglong)local_res20 & 0xffffffff,0);
      func_0x000142694c20(*(longlong *)(param_1 + 0x30) + 0x10);
LAB_1424fa91a:
      func_0x000142694c20(lVar5);
      local_res18 = (ulonglong *)*local_res18;
      FUN_1424f11f0(lVar10,&local_res18);
      if ((*(char *)(param_1 + 0x12) != '\0') && (*(int *)(param_1 + 0x6c) == 0)) {
        *(undefined1 *)(param_1 + 0x12) = 0;
        func_0x00014269dad0(param_1 + 0x40);
      }
      FUN_142694c50(lVar5);
      FUN_142694c50(lVar12);
      return 1;
    }
    FUN_1424fbe70(lVar2,iVar3);
    PageLoadComplete(param_1,lVar4,0,7);
    func_0x000142694c20(param_1 + 0x38);
    local_res18 = (ulonglong *)*local_res18;
    FUN_1424f11f0(lVar10,&local_res18);
    if ((*(char *)(param_1 + 0x12) != '\0') && (*(int *)(param_1 + 0x6c) == 0)) {
      *(undefined1 *)(param_1 + 0x12) = 0;
      func_0x00014269dad0(param_1 + 0x40);
    }
  }
  else {
    FUN_142694c50(*(longlong *)(param_1 + 0x30) + 0x10);
    if (local_res20[3] == lVar4) {
      func_0x00014269db40(lVar4 + 0x68);
    }
    if (*(char *)((longlong)local_res20 + 0x24) == '\0') {
      func_0x000142694c20(*(longlong *)(param_1 + 0x30) + 0x10);
      goto LAB_1424fa91a;
    }
    func_0x000142694c20(param_1 + 0x38);
    local_res18 = (ulonglong *)*local_res18;
    FUN_1424f11f0(lVar10,&local_res18);
    if ((*(char *)(param_1 + 0x12) != '\0') && (*(int *)(param_1 + 0x6c) == 0)) {
      *(undefined1 *)(param_1 + 0x12) = 0;
      func_0x00014269dad0(param_1 + 0x40);
    }
  }
  FUN_142694c50(param_1 + 0x38);
  func_0x000142694c20(*(longlong *)(param_1 + 0x30) + 0x10);
  FUN_142694c50(lVar12);
  return 0;
}


