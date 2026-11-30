
// Submits a command to every controller bound to the handle

void SubmitCharacterControllerCommand(longlong param_1,undefined8 param_2)

{
  longlong lVar1;
  ulonglong uVar2;
  
  if ((param_1 != 0) && (0 < (int)*(uint *)(param_1 + 0x34))) {
    lVar1 = 0;
    uVar2 = (ulonglong)*(uint *)(param_1 + 0x34);
    do {
      FUN_142cbaaa0(*(undefined8 *)(*(longlong *)(param_1 + 0x28) + lVar1),param_2);
      lVar1 = lVar1 + 8;
      uVar2 = uVar2 - 1;
    } while (uVar2 != 0);
  }
  return;
}

