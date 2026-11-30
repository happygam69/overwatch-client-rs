
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cbf950(longlong param_1,longlong param_2,undefined8 param_3,undefined8 param_4)

{
  uint *puVar1;
  char cVar2;
  char cVar3;
  float fVar4;
  undefined1 auStack_e68 [64];
  undefined1 uStack_e28;
  undefined1 uStack_e27;
  undefined8 uStack_df8;
  undefined1 auStack_dd8 [3312];
  ulonglong local_e8;
  
  local_e8 = _DAT_143ac5f40 ^ (ulonglong)auStack_e68;
  puVar1 = (uint *)(param_1 + 0x10d0);
  *(undefined4 *)(param_1 + 0x19b8) = 0x3f800000;
  *puVar1 = *puVar1 | 0x8000000;
  fVar4 = *(float *)(param_2 + 0x84) * 127.0;
  if (127.0 <= fVar4) {
    fVar4 = 127.0;
  }
  if (fVar4 <= -127.0) {
    fVar4 = -127.0;
  }
  cVar3 = (char)(int)fVar4;
  *(char *)(param_1 + 0x10f1) = cVar3;
  fVar4 = *(float *)(param_2 + 0x80) * 127.0;
  if (127.0 <= fVar4) {
    fVar4 = 127.0;
  }
  if (fVar4 <= -127.0) {
    fVar4 = -127.0;
  }
  cVar2 = (char)(int)fVar4;
  *(char *)(param_1 + 0x10f0) = cVar2;
  if ((cVar3 != '\0') || (cVar2 != '\0')) {
    *(undefined4 *)(param_1 + 0x10f4) = *(undefined4 *)(param_1 + 0xe4);
    *(char *)(param_1 + 0x10f2) = cVar2;
    *(char *)(param_1 + 0x10f3) = cVar3;
  }
  uStack_e28 = 0;
  uStack_e27 = 0;
  uStack_df8 = param_4;
                    // WARNING: Subroutine does not return
  FUN_140c9e670(puVar1,auStack_dd8);
}

