
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140caab00(char *param_1)

{
  uint uVar1;
  int iVar2;
  ulonglong uVar3;
  undefined1 auStack_48 [32];
  undefined1 auStack_28 [16];
  ulonglong local_18;
  
  local_18 = _DAT_143ac5f40 ^ (ulonglong)auStack_48;
  uVar3 = 0;
  if (param_1 != (char *)0x0) {
    uVar1 = func_0x000141bb7cb0();
    if (uVar1 < 9) {
      auStack_28[0] = 0;
      if ((*param_1 != '0') || (iVar2 = tolower((int)param_1[1]), iVar2 != 0x78)) {
        if (DAT_143872b03 != '\0') {
          if ((_DAT_143872b00 & 0xffffff) != 0) {
            do {
              uVar1 = (uint)uVar3 + 1;
              (&DAT_143872b04)[uVar3] = (&DAT_143872b04)[uVar3] ^ (&DAT_143872af8)[(uint)uVar3 & 7];
              uVar3 = (ulonglong)uVar1;
            } while (uVar1 < (_DAT_143872b00 & 0xffffff));
          }
          _DAT_143872b00 = _DAT_143872b00 & 0xffffff;
        }
        uVar1 = func_0x000141bb7cb0(auStack_28);
        func_0x000141bb7bf0(auStack_28 + uVar1,0xb - uVar1,&DAT_143872b04);
      }
      uVar1 = func_0x000141bb7cb0(auStack_28);
      func_0x000141bb7bf0(auStack_28 + uVar1,0xb - uVar1,param_1);
      FUN_141bb7950(auStack_28);
    }
    else {
      FUN_141bb7950(param_1);
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_18 ^ (ulonglong)auStack_48);
}

