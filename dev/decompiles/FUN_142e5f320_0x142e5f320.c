
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142e5f320(longlong param_1,int *param_2)

{
  char *pcVar1;
  longlong lVar2;
  longlong lVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  int iVar7;
  undefined8 uVar8;
  undefined8 *puVar9;
  undefined8 *puVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  undefined1 auStack_9e8 [32];
  undefined1 uStack_9c8;
  undefined8 uStack_9c0;
  undefined4 uStack_9b8;
  int iStack_9b4;
  char *pcStack_9b0;
  ulonglong uStack_9a8;
  ulonglong uStack_9a0;
  char acStack_998 [16];
  undefined8 local_988;
  char *local_980;
  undefined1 *local_978;
  undefined8 local_970;
  undefined8 local_968;
  undefined4 local_960;
  char *local_958;
  undefined1 local_950 [952];
  undefined8 uStack_598;
  undefined1 *puStack_590;
  ulonglong uStack_588;
  ulonglong uStack_580;
  undefined1 auStack_578 [16];
  undefined1 *puStack_568;
  ulonglong uStack_560;
  ulonglong uStack_558;
  undefined1 auStack_550 [16];
  undefined1 auStack_540 [1000];
  char *pcStack_158;
  ulonglong uStack_150;
  ulonglong uStack_148;
  undefined1 uStack_130;
  undefined1 uStack_12f;
  undefined8 *puStack_128;
  ulonglong uStack_120;
  ulonglong uStack_118;
  undefined1 auStack_100 [136];
  undefined4 uStack_78;
  undefined4 uStack_74;
  undefined4 uStack_70;
  undefined4 uStack_6c;
  undefined4 uStack_68;
  undefined1 uStack_60;
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_9e8;
  if (*param_2 < 1) {
    local_970 = 0x200;
    local_980 = "invalid checkout window width \'%d\'";
    local_978 = local_950;
    local_960 = 4;
    local_958 = "BNL_Checkout";
    local_988 = 0;
    local_968 = 0;
    FUN_14248aa40(&local_988,&DAT_142f7aa00,0);
    FUN_14248aed0(&local_988,*param_2);
  }
  else if (param_2[1] < 0x65) {
    local_970 = 0x200;
    local_980 = "invalid checkout window height \'%d\'";
    local_978 = local_950;
    local_960 = 4;
    local_958 = "BNL_Checkout";
    local_988 = 0;
    local_968 = 0;
    FUN_14248aa40(&local_988,&DAT_142f7aa00,0);
    FUN_14248aed0(&local_988,param_2[1]);
  }
  else {
    if (*(longlong *)(param_2 + 0x18) != 0) {
      FUN_142e5e530(param_1 + 0x148);
      pcVar1 = *(char **)(param_1 + 0x330);
      iVar7 = strcmp(pcVar1,"QA_NAVBAR_URL");
      if ((iVar7 == 0) ||
         ((lVar2 = *(longlong *)(param_1 + 0x338), lVar2 == 0 &&
          (*(char *)(param_1 + 0x1b0) == '\0')))) {
        uStack_9c0 = (undefined8 *)CONCAT44(uStack_9c0._4_4_,2);
LAB_142e5f520:
        uVar8 = FUN_142e5aa70(&pcStack_9b0,param_1 + 0x1e8,&uStack_9c0);
        FUN_14072d770(param_1 + 0x330,uVar8);
        if ((uStack_9a0 & 0x8000000000000000) == 0) {
          thunk_FUN_141baff90(pcStack_9b0);
        }
      }
      else {
        iVar7 = strcmp(pcVar1,"PROD_NAVBAR_URL");
        if ((iVar7 == 0) || ((lVar2 == 0 && (*(char *)(param_1 + 0x1b0) != '\0')))) {
          uStack_9c0 = (undefined8 *)CONCAT44(uStack_9c0._4_4_,4);
          goto LAB_142e5f520;
        }
      }
      pcVar1 = *(char **)(param_1 + 0x358);
      iVar7 = strcmp(pcVar1,"QA_CHECKOUT_URL");
      if ((iVar7 == 0) ||
         ((lVar2 = *(longlong *)(param_1 + 0x360), lVar2 == 0 &&
          (*(char *)(param_1 + 0x1b0) == '\0')))) {
        uStack_9c0 = (undefined8 *)CONCAT44(uStack_9c0._4_4_,2);
LAB_142e5f5b8:
        uVar8 = FUN_142e5a930(&pcStack_9b0,param_1 + 0x1e8,&uStack_9c0);
        FUN_14072d770(param_1 + 0x358,uVar8);
        if ((uStack_9a0 & 0x8000000000000000) == 0) {
          thunk_FUN_141baff90(pcStack_9b0);
        }
      }
      else {
        iVar7 = strcmp(pcVar1,"PROD_CHECKOUT_URL");
        if ((iVar7 == 0) || ((lVar2 == 0 && (*(char *)(param_1 + 0x1b0) == '\0')))) {
          uStack_9c0 = (undefined8 *)CONCAT44(uStack_9c0._4_4_,4);
          goto LAB_142e5f5b8;
        }
      }
      uStack_9b8 = *(undefined4 *)(param_1 + 0x148);
      puVar10 = (undefined8 *)0x0;
      iStack_9b4 = *(int *)(param_1 + 0x14c) + -100;
      *(undefined4 *)(param_1 + 0x78) = 100;
      *(undefined8 *)(param_1 + 0x40) = 0;
      *(ulonglong *)(param_1 + 0x48) = CONCAT44(100,uStack_9b8);
      *(undefined4 *)(param_1 + 0x50) = 0;
      *(undefined4 *)(param_1 + 0x54) = 100;
      *(undefined4 *)(param_1 + 0x58) = uStack_9b8;
      *(int *)(param_1 + 0x5c) = iStack_9b4;
      iVar7 = *(int *)(param_1 + 0x58);
      if (*(int *)(param_1 + 0x58) <= *(int *)(param_1 + 0x48)) {
        iVar7 = *(int *)(param_1 + 0x48);
      }
      uStack_9c0 = (undefined8 *)CONCAT44(*(int *)(param_1 + 0x5c) + *(int *)(param_1 + 0x4c),iVar7)
      ;
      FUN_142e617e0(param_1,&uStack_9c0,1);
      *(undefined1 *)(param_1 + 0xf0) = *(undefined1 *)(param_1 + 0x1b0);
      *(undefined8 *)(param_1 + 0x80) = *(undefined8 *)(param_1 + 0x1a8);
      puStack_590 = auStack_578;
      puStack_568 = auStack_550;
      uStack_598 = 0;
      uStack_588 = 0;
      uStack_580 = 0x800000000000000f;
      auStack_578[0] = 0;
      uStack_560 = 0;
      uStack_558 = 0x800000000000000f;
      auStack_550[0] = 0;
      func_0x000142e5d130(auStack_540);
      func_0x000142e5d2f0(&pcStack_158);
      lVar2 = *(longlong *)(param_1 + 0x150);
      lVar3 = *(longlong *)(param_1 + 0x158);
      uVar12 = lVar2 - (longlong)puStack_590;
      FUN_1405b2d10(&puStack_590,lVar3);
      if (lVar3 != 0) {
        if (uVar12 < uStack_588) {
          FUN_142efe2b0(puStack_590,puStack_590 + uVar12,lVar3);
        }
        else {
          FUN_142efe2b0(puStack_590,lVar2,lVar3);
        }
      }
      puStack_590[lVar3] = 0;
      uStack_588 = lVar3;
      uVar8 = FUN_142e5ed40(param_1,&local_988,0);
      FUN_142e5db80(auStack_540,uVar8);
      FUN_142e5d790(&local_988);
      FUN_142e5e3f0(&pcStack_158,param_2 + 0xbc);
      lVar2 = *(longlong *)(param_2 + 0xb2);
      lVar3 = *(longlong *)(param_2 + 0xb4);
      uVar12 = lVar2 - (longlong)puStack_568;
      uStack_12f = 1;
      FUN_1405b2d10(&puStack_568,lVar3);
      if (lVar3 != 0) {
        if (uVar12 < uStack_560) {
          FUN_142efe2b0(puStack_568,puStack_568 + uVar12,lVar3);
        }
        else {
          FUN_142efe2b0(puStack_568,lVar2,lVar3);
        }
      }
      puStack_568[lVar3] = 0;
      uStack_598 = *(undefined8 *)(param_1 + 0x48);
      uStack_130 = *(char *)(param_1 + 0x1b0) == '\0';
      if (!(bool)uStack_130) {
        *(undefined8 *)(param_1 + 0x3f8) = 0;
      }
      lVar2 = *(longlong *)(param_1 + 0x3d8);
      uStack_78 = *(undefined4 *)(param_1 + 0x3f8);
      uVar8 = *(undefined8 *)(param_1 + 0x3d0);
      uVar12 = lVar2 + 0x15;
      uStack_560 = lVar3;
      if (uVar12 < 0x10) {
        pcStack_9b0 = acStack_998;
        uStack_9a0 = 0x800000000000000f;
      }
      else {
        pcStack_9b0 = (char *)func_0x000141bb6660(lVar2 + 0x16,1);
        uStack_9a0 = uVar12 & 0x7fffffffffffffff;
      }
      builtin_strncpy(pcStack_9b0,"SimpleCheckout/5.3.0/",0x15);
      if (lVar2 != 0) {
        FUN_142efe2b0(pcStack_9b0 + 0x15,uVar8,lVar2);
      }
      pcVar1 = pcStack_9b0;
      pcStack_9b0[uVar12] = '\0';
      uStack_9a8 = uVar12;
      if ((uStack_9a0 & 0x8000000000000000) == 0) {
        if ((uStack_148 & 0x8000000000000000) == 0) {
          thunk_FUN_141baff90(pcStack_158);
          uVar12 = uStack_9a8;
        }
        pcStack_158 = pcStack_9b0;
        uStack_148 = uStack_9a0 & 0x7fffffffffffffff;
        uStack_9a8 = 0;
        pcStack_9b0 = acStack_998;
        uStack_9a0 = 0x800000000000000f;
        acStack_998[0] = '\0';
      }
      else {
        uVar11 = (longlong)pcStack_9b0 - (longlong)pcStack_158;
        FUN_1405b2d10(&pcStack_158,uVar12);
        if (uVar12 != 0) {
          if (uVar11 < uStack_150) {
            FUN_142efe2b0(pcStack_158,pcStack_158 + uVar11,uVar12);
          }
          else {
            FUN_142efe2b0(pcStack_158,pcVar1,uVar12);
          }
        }
        pcStack_158[uVar12] = '\0';
      }
      uStack_150 = uVar12;
      if ((uStack_9a0 & 0x8000000000000000) == 0) {
        thunk_FUN_141baff90(pcStack_9b0);
      }
      uVar12 = (longlong)"about:blank" - (longlong)puStack_128;
      uStack_74 = _DAT_143b777a0;
      uStack_70 = uRam0000000143b777a4;
      uStack_6c = uRam0000000143b777a8;
      uStack_68 = uRam0000000143b777ac;
      if ((uStack_118 & 0x7fffffffffffffff) < 0xb) {
        uVar11 = (uStack_118 & 0x7fffffffffffffff) + (uStack_118 >> 1 & 0x3fffffffffffffff);
        if (uVar11 < 0xb) {
          uVar11 = 0xb;
        }
        uStack_118 = uStack_118 & 0x8000000000000000 | uVar11 & 0x7fffffffffffffff;
        puVar9 = (undefined8 *)func_0x000141bb6660(uVar11 + 1,1);
        if (uStack_120 != 0xffffffffffffffff) {
          FUN_142efe2b0(puVar9,puStack_128);
        }
        if ((uStack_118 & 0x8000000000000000) == 0) {
          thunk_FUN_141baff90(puStack_128);
        }
        uStack_118 = uStack_118 & 0x7fffffffffffffff;
        puStack_128 = puVar9;
      }
      if (uVar12 < uStack_120) {
        FUN_142efe2b0(puStack_128,(longlong)puStack_128 + uVar12,0xb);
      }
      else {
        *puStack_128 = 0x6c623a74756f6261;
        *(undefined2 *)(puStack_128 + 1) = 0x6e61;
        *(undefined1 *)((longlong)puStack_128 + 10) = 0x6b;
      }
      *(undefined1 *)((longlong)puStack_128 + 0xb) = 0;
      uStack_120 = 0xb;
      uStack_60 = 0;
      FUN_1405e1680(auStack_100,"%s\\CheckoutWindow\\%s",*(undefined8 *)(param_2 + 0xc),
                    &DAT_143611b50);
      puVar9 = (undefined8 *)FUN_142ec3ba0(&uStack_9c0,&uStack_598);
      uVar8 = *puVar9;
      *puVar9 = 0;
      puVar9 = *(undefined8 **)(param_1 + 0x108);
      *(undefined8 *)(param_1 + 0x108) = uVar8;
      if (puVar9 != (undefined8 *)0x0) {
        (**(code **)*puVar9)(puVar9,5);
      }
      if (uStack_9c0 != (undefined8 *)0x0) {
        (**(code **)*uStack_9c0)(uStack_9c0,5);
      }
      if (*(longlong *)(param_1 + 0x108) == 0) {
        local_980 = "failed to create navbar browser.";
LAB_142e5fcaa:
        local_978 = local_950;
        local_988 = 0;
        local_970 = 0x200;
        local_958 = "BNL_Checkout";
        local_968 = 0;
        local_960 = 4;
        FUN_14248aa40(&local_988,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_988);
        func_0x00014248b130(&local_988);
      }
      else {
        uStack_598 = *(undefined8 *)(param_1 + 0x58);
        uStack_78 = *(undefined4 *)(param_1 + 0x3fc);
        if (*(longlong *)(param_2 + 0x16) != 0) {
          puVar9 = (undefined8 *)func_0x000141b1ab00(0x20,uStack_9c8,uStack_9c8);
          if (puVar9 != (undefined8 *)0x0) {
            uVar8 = *(undefined8 *)(param_2 + 0x16);
            *puVar9 = &PTR_FUN_143611a58;
            puVar9[1] = uVar8;
            puVar9[2] = 0;
            puVar9[3] = 0;
            puVar10 = puVar9;
          }
          uVar4 = *(undefined4 *)(param_1 + 0x54);
          uVar5 = *(undefined4 *)(param_1 + 0x58);
          uVar6 = *(undefined4 *)(param_1 + 0x5c);
          *(undefined8 **)(param_1 + 0xf8) = puVar10;
          *(undefined4 *)(puVar10 + 2) = *(undefined4 *)(param_1 + 0x50);
          *(undefined4 *)((longlong)puVar10 + 0x14) = uVar4;
          *(undefined4 *)(puVar10 + 3) = uVar5;
          *(undefined4 *)((longlong)puVar10 + 0x1c) = uVar6;
        }
        uStack_60 = 1;
        uVar8 = FUN_142e5ea10(param_1,&pcStack_9b0,param_1 + 0x358);
        FUN_14072d770(param_1 + 0x358,uVar8);
        if ((uStack_9a0 & 0x8000000000000000) == 0) {
          thunk_FUN_141baff90(pcStack_9b0);
        }
        uVar8 = FUN_142e5ed40(param_1,&local_988,1);
        FUN_142e5db80(auStack_540,uVar8);
        FUN_142e5d790(&local_988);
        FUN_1405e1680(auStack_100,"%s\\CheckoutWindow\\%s",*(undefined8 *)(param_2 + 0xc),"content")
        ;
        puVar10 = (undefined8 *)FUN_142ec3ba0(&uStack_9c0,&uStack_598);
        uVar8 = *puVar10;
        *puVar10 = 0;
        puVar10 = *(undefined8 **)(param_1 + 0x110);
        *(undefined8 *)(param_1 + 0x110) = uVar8;
        if (puVar10 != (undefined8 *)0x0) {
          (**(code **)*puVar10)(puVar10,5);
        }
        if (uStack_9c0 != (undefined8 *)0x0) {
          (**(code **)*uStack_9c0)(uStack_9c0,5);
        }
        if (*(longlong *)(param_1 + 0x110) == 0) {
          local_980 = "failed to create content browser.";
          goto LAB_142e5fcaa;
        }
      }
      FUN_142e5b260(&pcStack_158);
      FUN_142e5d790(auStack_540);
      if ((uStack_558 & 0x8000000000000000) == 0) {
        thunk_FUN_141baff90(puStack_568);
      }
      if ((uStack_580 & 0x8000000000000000) == 0) {
        thunk_FUN_141baff90(puStack_590);
      }
      goto LAB_142e5fd57;
    }
    local_970 = 0x200;
    local_988 = 0;
    local_980 = "missing checkout listener";
    local_978 = local_950;
    local_968 = 0;
    local_960 = 4;
    local_958 = "BNL_Checkout";
    FUN_14248aa40(&local_988,&DAT_142f7aa00,0);
  }
  FUN_14248ad50(&local_988);
  func_0x00014248b130(&local_988);
LAB_142e5fd57:
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_9e8);
  return;
}

