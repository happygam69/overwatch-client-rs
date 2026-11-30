
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cbaee0(longlong param_1,int *param_2,int *param_3)

{
  char cVar1;
  ulonglong uVar2;
  
  uVar2 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar2 = (uVar2 >> 0x22 | uVar2 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar2 = uVar2 >> 0x2b | uVar2 << 0x15;
  FUN_140c9a640(param_1 + 0x10d0,uVar2,
                (*(longlong *)(uVar2 + 0x28) + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) +
                0xb9e8ebfc25914309,*(undefined4 *)(param_1 + 0xe4));
  if ((*param_2 != *(int *)(param_1 + 0x1520)) || (*param_3 != *(int *)(param_1 + 0x1524))) {
    cVar1 = FUN_140caa5a0(param_1,param_2);
    if (cVar1 == '\0') {
      *param_2 = _DAT_1441880e8;
      *param_3 = 0;
    }
    *(uint *)(param_1 + 0x10d0) = *(uint *)(param_1 + 0x10d0) & 0xffff7fff;
    FUN_140ca5a90(param_1);
    uVar2 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
    uVar2 = (uVar2 >> 0x22 | uVar2 * 0x40000000) ^ 0xe1379e3cb308170d;
    func_0x000140ca2710(param_1 + 0x10d0,param_2,*param_3,
                        (*(longlong *)((uVar2 >> 0x2b | uVar2 << 0x15) + 0x28) + 0x8de7b99822d387dfU
                        ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914309);
    *(undefined1 *)(param_1 + 0x1a77) = 0;
    MoverWishUpdate(param_1);
    FUN_140ca9680(param_1);
  }
  return;
}

