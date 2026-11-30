
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_140caa5a0(longlong param_1,uint *param_2)

{
  uint uVar1;
  uint *puVar2;
  ulonglong uVar3;
  undefined1 local_30 [24];
  
  uVar1 = *param_2;
  if ((uVar1 != _DAT_1441880e8) && (uVar1 = uVar1 & 0x1fffffff, uVar1 != 0x1fffffff)) {
    puVar2 = (uint *)FUN_14054a780();
    if (*param_2 != *puVar2) {
      uVar3 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
      uVar3 = (uVar3 >> 0x22 | uVar3 * 0x40000000) ^ 0xe1379e3cb308170d;
      uVar3 = *(longlong *)((uVar3 >> 0x2b | uVar3 << 0x15) + 0x28) + 0x8de7b99822d387dfU ^
              0x8ef3269b22f53799;
                    // WARNING: Subroutine does not return
      FUN_140567590(local_30,*(undefined1 *)(uVar3 + 0xb9e8ebfc25914311),uVar3 + 0xb9e8ebfc25914315)
      ;
    }
    return (ulonglong)puVar2 & 0xffffffffffffff00;
  }
  return CONCAT71((uint7)(uint3)(uVar1 >> 8),1);
}

