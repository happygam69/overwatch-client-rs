
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142ecab00(longlong param_1)

{
  longlong lVar1;
  ulonglong uVar2;
  longlong lVar3;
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
  if ((*(int *)(param_1 + 0x38) == 0) || (*(int *)(param_1 + 0x3c) == 0)) {
    local_250 = "Missing required window size for BrowserClient.";
  }
  else if (*(longlong *)(param_1 + 0x48) == 0) {
    local_250 = "Missing required browser directory.";
  }
  else {
    lVar3 = 0;
    if (*(longlong *)(param_1 + 0x4b0) != 0) {
      lVar1 = *(longlong *)(param_1 + 0x4a8);
      if (6 < *(ulonglong *)(param_1 + 0x4b0)) {
        uVar2 = 7;
        do {
          if (((*(int *)(lVar1 + -7 + uVar2) == 0x656c6966) &&
              (*(short *)(lVar1 + -3 + uVar2) == 0x2f3a)) && (*(char *)(lVar1 + -1 + uVar2) == '/'))
          {
            if (lVar3 != -1) {
              local_250 = "Invalid start URL.";
              goto LAB_142ecabcd;
            }
            break;
          }
          lVar3 = lVar3 + 1;
          uVar2 = uVar2 + 1;
        } while (uVar2 <= *(ulonglong *)(param_1 + 0x4b0));
      }
      ValidateBrowserCallbackTable();
      goto LAB_142ecac2a;
    }
    local_250 = "Start URL cannot be empty string.";
  }
LAB_142ecabcd:
  local_248 = local_220;
  local_258 = 0;
  local_240 = 0x200;
  local_228 = "BNL_Browser";
  local_238 = 0;
  local_230 = 4;
  FUN_14248aa40(&local_258,&DAT_142f7aa00);
  FUN_14248ad50(&local_258);
  func_0x00014248b130(&local_258);
LAB_142ecac2a:
  FUN_1426c3d40(local_18 ^ (ulonglong)auStack_278);
  return;
}

