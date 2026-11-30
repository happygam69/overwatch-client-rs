
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Checks a browser callback config against the client's own table: onConnected and onDisconnect
// required, the optional names accepted, the deprecated ones allowed, every name logged by itself

void ValidateBrowserCallbackTable(longlong param_1)

{
  undefined1 auStack_278 [32];
  undefined8 local_258;
  char *local_250;
  undefined1 *local_248;
  undefined8 local_240;
  undefined8 local_238;
  undefined4 local_230;
  char *local_228;
  undefined1 local_220 [520];
  ulonglong local_18;
  
  local_18 = _DAT_143ac5f40 ^ (ulonglong)auStack_278;
  if (*(longlong *)(param_1 + 0x98) == 0) {
    local_250 = "missing required \'onConnected\' callback";
  }
  else {
    if ((*(longlong *)(param_1 + 0xd8) != 0) || (*(longlong *)(param_1 + 0xb8) != 0)) {
      if (*(longlong *)(param_1 + 0x118) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onWindowSizeRequested\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x158) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onBufferTextureUpdated\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x178) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onSharedTextureUpdated\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x198) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onCursorChangeRequest\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x1b8) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onPageLoadBegin\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x1d8) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onPageLoadCompleted\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x218) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onDataPost\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x238) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onRegisteredFunctionCalled\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x278) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onExternalLink\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x298) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onScrollPositionChanged\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x2b8) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onScrollSizeChanged\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x2d8) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onTitleChanged\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x2f8) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onAudioStateChanged\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x318) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onGetZoom\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x338) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onGetCookie\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x358) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onCookiesCleared\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x378) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onPermissionsCleared\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x398) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onJavascriptDialog\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 600) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onAssetUrlRequested\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x458) == 0) {
        local_258 = 0;
        local_250 = "missing optional \'onBrowserReset\' callback";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0xb8) != 0) {
        local_258 = 0;
        local_250 = "onDisconnected is deprecated. Please switch to \'onDisconnect\'";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0x138) != 0) {
        local_258 = 0;
        local_250 = "onBufferUpdated is deprecated. Please switch to \'onBufferTextureUpdated\'";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      if (*(longlong *)(param_1 + 0xf8) != 0) {
        local_258 = 0;
        local_250 = "onWindowResized is deprecated. Please switch to the new \'SetWindowSize\'.";
        local_248 = local_220;
        local_240 = 0x200;
        local_238 = 0;
        local_230 = 3;
        local_228 = "BNL_Browser";
        FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
        FUN_14248ad50(&local_258);
        func_0x00014248b130(&local_258);
      }
      goto LAB_142ec76c7;
    }
    local_250 = "missing required \'onDisconnect\' callback";
  }
  local_248 = local_220;
  local_240 = 0x200;
  local_258 = 0;
  local_238 = 0;
  local_230 = 4;
  local_228 = "BNL_Browser";
  FUN_14248aa40(&local_258,&DAT_142f7aa00,0);
  FUN_14248ad50(&local_258);
  func_0x00014248b130(&local_258);
LAB_142ec76c7:
  FUN_1426c3d40(local_18 ^ (ulonglong)auStack_278);
  return;
}

