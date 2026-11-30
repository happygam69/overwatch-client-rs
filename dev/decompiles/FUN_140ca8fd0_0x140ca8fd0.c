
void FUN_140ca8fd0(longlong param_1,undefined4 param_2)

{
  float fVar1;
  
  if (*(longlong *)(param_1 + 0x1ab8) == 0) {
    FUN_140ca5db0(param_1 + -0x20,param_2,0,0);
    if ((*(char *)(param_1 + 0x633) != '\0') && (*(char *)(param_1 + 0x1a64) != '\0')) {
      fVar1 = 0.02;
      if (0.02 <= *(float *)(param_1 + 0x584)) {
        fVar1 = *(float *)(param_1 + 0x584);
      }
      FUN_140ca61a0(param_1 + -0x20,fVar1,*(float *)(param_1 + 0x580) - (fVar1 + fVar1));
    }
  }
  return;
}

