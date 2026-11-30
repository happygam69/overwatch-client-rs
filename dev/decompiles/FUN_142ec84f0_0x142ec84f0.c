
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142ec84f0(longlong param_1)

{
  longlong lVar1;
  longlong lVar2;
  longlong lVar3;
  undefined1 *puVar4;
  char cVar5;
  undefined8 uVar6;
  undefined8 *puVar7;
  ulonglong uVar8;
  ulonglong uVar9;
  undefined1 auStack_538 [32];
  undefined8 *puStack_518;
  undefined1 *puStack_510;
  ulonglong uStack_508;
  ulonglong uStack_500;
  undefined1 auStack_4f8 [16];
  char *pcStack_4e8;
  undefined8 uStack_4e0;
  ulonglong uStack_4d8;
  char acStack_4d0 [24];
  undefined8 uStack_4b8;
  undefined1 *puStack_4b0;
  ulonglong uStack_4a8;
  ulonglong uStack_4a0;
  undefined1 auStack_498 [16];
  undefined1 *puStack_488;
  ulonglong uStack_480;
  ulonglong uStack_478;
  undefined1 auStack_470 [16];
  undefined1 *puStack_460;
  ulonglong uStack_458;
  ulonglong uStack_450;
  undefined1 auStack_448 [16];
  undefined4 local_438;
  undefined8 uStack_430;
  undefined8 uStack_428;
  code *pcStack_420;
  undefined8 uStack_408;
  code *pcStack_400;
  undefined8 uStack_3e8;
  code *pcStack_3e0;
  undefined8 uStack_3c8;
  code *pcStack_3c0;
  undefined8 uStack_3a8;
  code *pcStack_3a0;
  undefined8 uStack_388;
  code *pcStack_380;
  undefined8 uStack_368;
  code *pcStack_360;
  undefined8 uStack_348;
  code *pcStack_340;
  undefined8 uStack_328;
  code *pcStack_320;
  undefined8 uStack_308;
  code *pcStack_300;
  undefined8 uStack_2e8;
  code *pcStack_2e0;
  undefined8 uStack_2c8;
  code *pcStack_2c0;
  undefined8 uStack_2a8;
  longlong lStack_2a0;
  ulonglong uStack_298;
  undefined8 uStack_278;
  char *pcStack_270;
  undefined1 *puStack_268;
  undefined8 uStack_260;
  undefined8 uStack_258;
  undefined4 uStack_250;
  char *pcStack_248;
  undefined1 auStack_240 [520];
  ulonglong local_38;
  
  local_38 = _DAT_143ac5f40 ^ (ulonglong)auStack_538;
  cVar5 = FUN_142ecab00();
  if (cVar5 == '\0') goto LAB_142ec8a91;
  puStack_4b0 = auStack_498;
  puStack_488 = auStack_470;
  puStack_460 = auStack_448;
  pcStack_420 = tls_callback_0;
  pcStack_400 = tls_callback_0;
  pcStack_3e0 = tls_callback_0;
  pcStack_3c0 = tls_callback_0;
  pcStack_3a0 = tls_callback_0;
  pcStack_380 = tls_callback_0;
  pcStack_360 = tls_callback_0;
  pcStack_340 = tls_callback_0;
  pcStack_320 = tls_callback_0;
  pcStack_300 = tls_callback_0;
  pcStack_2e0 = tls_callback_0;
  pcStack_2c0 = tls_callback_0;
  uStack_4b8 = *(undefined8 *)(param_1 + 0x38);
  uStack_4a8 = 0;
  uStack_4a0 = 0x800000000000000f;
  auStack_498[0] = 0;
  uStack_480 = 0;
  uStack_478 = 0x800000000000000f;
  auStack_470[0] = 0;
  uStack_458 = 0;
  uStack_450 = 0x800000000000000f;
  auStack_448[0] = 0;
  local_438 = 1;
  uStack_430 = 0;
  uStack_428 = 0;
  uStack_408 = 0;
  uStack_3e8 = 0;
  uStack_3c8 = 0;
  uStack_3a8 = 0;
  uStack_388 = 0;
  uStack_368 = 0;
  uStack_348 = 0;
  uStack_328 = 0;
  uStack_308 = 0;
  uStack_2e8 = 0;
  uStack_2c8 = 0;
  uVar6 = FUN_142ec6190(param_1,&uStack_278);
  FUN_142ec54d0(&uStack_428,uVar6);
  FUN_142ec5360(&uStack_278);
  lVar1 = *(longlong *)(param_1 + 0x4f8);
  lVar2 = *(longlong *)(param_1 + 0x500);
  uVar8 = lVar1 - (longlong)puStack_488;
  FUN_1405b2d10(&puStack_488,lVar2);
  if (lVar2 != 0) {
    if (uVar8 < uStack_480) {
      FUN_142efe2b0(puStack_488,puStack_488 + uVar8,lVar2);
    }
    else {
      FUN_142efe2b0(puStack_488,lVar1,lVar2);
    }
  }
  puStack_488[lVar2] = 0;
  lVar1 = *(longlong *)(param_1 + 0x520);
  lVar3 = *(longlong *)(param_1 + 0x528);
  uVar8 = lVar1 - (longlong)puStack_460;
  uStack_480 = lVar2;
  FUN_1405b2d10(&puStack_460,lVar3);
  if (lVar3 != 0) {
    if (uVar8 < uStack_458) {
      FUN_142efe2b0(puStack_460,puStack_460 + uVar8,lVar3);
    }
    else {
      FUN_142efe2b0(puStack_460,lVar1,lVar3);
    }
  }
  puStack_460[lVar3] = 0;
  uVar8 = *(ulonglong *)(param_1 + 0x70);
  uVar6 = *(undefined8 *)(param_1 + 0x68);
  local_438 = *(undefined4 *)(param_1 + 0x548);
  uStack_430 = *(undefined8 *)(param_1 + 0x550);
  lVar1 = uVar8 + 1;
  uStack_458 = lVar3;
  if (uVar8 < 0x10) {
    puStack_510 = auStack_4f8;
    uStack_500 = 0x800000000000000f;
  }
  else {
    puStack_510 = (undefined1 *)func_0x000141bb6660(lVar1,1);
    uStack_500 = uVar8 & 0x7fffffffffffffff;
  }
  if (lVar1 != 0) {
    FUN_142efe2b0(puStack_510,uVar6,lVar1);
  }
  uStack_508 = uVar8;
  FUN_142ee4290(param_1 + 0x68,&puStack_510);
  uVar8 = uStack_508;
  puVar4 = puStack_510;
  uVar9 = (longlong)puStack_510 - (longlong)puStack_4b0;
  FUN_1405b2d10(&puStack_4b0,uStack_508);
  if (uVar8 != 0) {
    if (uVar9 < uStack_4a8) {
      FUN_142efe2b0(puStack_4b0,puStack_4b0 + uVar9,uVar8);
    }
    else {
      FUN_142efe2b0(puStack_4b0,puVar4,uVar8);
    }
  }
  puStack_4b0[uVar8] = 0;
  uStack_4a8 = uVar8;
  puVar7 = (undefined8 *)FUN_142ee48b0(&puStack_518,&uStack_4b8);
  uVar6 = *puVar7;
  *puVar7 = 0;
  puVar7 = *(undefined8 **)(param_1 + 0xc90);
  *(undefined8 *)(param_1 + 0xc90) = uVar6;
  if (puVar7 != (undefined8 *)0x0) {
    (**(code **)*puVar7)(puVar7,5);
  }
  if (puStack_518 != (undefined8 *)0x0) {
    (**(code **)*puStack_518)(puStack_518,5);
  }
  if (*(longlong *)(param_1 + 0xc90) == 0) {
    uStack_278 = 0;
    pcStack_270 = "Failed to create scene window.";
    puStack_268 = auStack_240;
    uStack_260 = 0x200;
    uStack_258 = 0;
    pcStack_248 = "BNL_Browser";
    uStack_250 = 4;
    FUN_14248aa40(&uStack_278,&DAT_142f7aa00,0);
    FUN_14248ad50(&uStack_278);
    func_0x00014248b130(&uStack_278);
  }
  else {
    FUN_142ec7800(param_1,&uStack_2a8);
    if (lStack_2a0 == 0) {
      pcStack_270 = "Could not find service executable | Path: \'%s\'";
      pcStack_248 = "BNL_Scene";
LAB_142ec89a4:
      puStack_268 = auStack_240;
      uStack_278 = 0;
      uStack_260 = 0x200;
      uStack_258 = 0;
      uStack_250 = 4;
      FUN_14248aa40(&uStack_278,&DAT_142f7aa00,0);
      FUN_14248b010(&uStack_278,*(undefined8 *)(param_1 + 0x40));
      FUN_14248ad50(&uStack_278);
      func_0x00014248b130(&uStack_278);
    }
    else {
      pcStack_4e8 = acStack_4d0;
      uStack_4d8 = 0x800000000000000f;
      builtin_strncpy(acStack_4d0,"BlizzardBrowser",0x10);
      uStack_4e0 = 0xf;
      cVar5 = func_0x000142ee5220(*(undefined8 *)(param_1 + 0xc90),&uStack_2a8,&pcStack_4e8);
      if ((uStack_4d8 & 0x8000000000000000) == 0) {
        thunk_FUN_141baff90(pcStack_4e8);
      }
      if (cVar5 == '\0') {
        pcStack_270 = "Failed to launch browser service. | Path: \'%s\'";
        pcStack_248 = "BNL_Browser";
        goto LAB_142ec89a4;
      }
    }
    if ((uStack_298 & 0x8000000000000000) == 0) {
      thunk_FUN_141baff90(uStack_2a8);
    }
  }
  if ((uStack_500 & 0x8000000000000000) == 0) {
    thunk_FUN_141baff90(puStack_510);
  }
  FUN_142ec5360(&uStack_428);
  if ((uStack_450 & 0x8000000000000000) == 0) {
    thunk_FUN_141baff90(puStack_460);
  }
  if ((uStack_478 & 0x8000000000000000) == 0) {
    thunk_FUN_141baff90(puStack_488);
  }
  if ((uStack_4a0 & 0x8000000000000000) == 0) {
    thunk_FUN_141baff90(puStack_4b0);
  }
LAB_142ec8a91:
  FUN_1426c3d40(local_38 ^ (ulonglong)auStack_538);
  return;
}

