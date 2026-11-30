
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_140cae930(undefined8 *param_1)

{
  longlong lVar1;
  longlong *plVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  byte *pbVar5;
  longlong lVar6;
  byte bVar7;
  ulonglong uVar8;
  ulonglong uVar9;
  ulonglong uStackX_8;
  
  *param_1 = &PTR_FUN_143110788;
  if (*(char *)((longlong)param_1 + 0xb4) != '\0') {
    uVar9 = (param_1[1] + 0x1e2421a4798a328 >> 0x22 | (param_1[1] + 0x1e2421a4798a328) * 0x40000000)
            ^ 0xe1379e3cb308170d;
    lVar1 = *(longlong *)((uVar9 >> 0x2b | uVar9 << 0x15) + 0x28);
    pbVar5 = (byte *)func_0x000140c3f4a0(&uStackX_8);
    uVar9 = *(longlong *)((lVar1 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914469) +
            0x3fa981c8e7192fa6;
    uVar9 = (uVar9 >> 0x1f | uVar9 << 0x21) ^ 0x8784b4333a580288;
    lVar1 = *(longlong *)
             ((uVar9 >> 0x29 | uVar9 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar5 * 8);
    if (lVar1 != 0) {
      lVar6 = func_0x000140c8d9d0(lVar1 + 0x20,param_1[8]);
      if (lVar6 != 0) {
        FUN_140c93bc0(lVar1 + 0x20,param_1[8],lVar6);
      }
    }
    *(undefined1 *)((longlong)param_1 + 0xb4) = 0;
  }
  if ((param_1[0x9e] != 0) && (-1 < *(int *)((longlong)param_1 + 0x4fc))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0x4fc) = *(uint *)((longlong)param_1 + 0x4fc) & 0x80000000;
    param_1[0x9e] = 0;
  }
  *(undefined4 *)(param_1 + 0x9f) = 0;
  if ((param_1[0x98] != 0) && (-1 < *(int *)((longlong)param_1 + 0x4cc))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0x4cc) = *(uint *)((longlong)param_1 + 0x4cc) & 0x80000000;
    param_1[0x98] = 0;
  }
  *(undefined4 *)(param_1 + 0x99) = 0;
  FUN_14213f630(param_1 + 0x8b);
  FUN_140809570(param_1 + 0x2e);
  FUN_1405a8a70(param_1 + 0x26);
  if ((param_1[0x1b] != 0) && (-1 < *(int *)((longlong)param_1 + 0xe4))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0xe4) = *(uint *)((longlong)param_1 + 0xe4) & 0x80000000;
    param_1[0x1b] = 0;
  }
  *(undefined4 *)(param_1 + 0x1c) = 0;
  if ((param_1[0x17] != 0) && (-1 < *(int *)((longlong)param_1 + 0xc4))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0xc4) = *(uint *)((longlong)param_1 + 0xc4) & 0x80000000;
    param_1[0x17] = 0;
  }
  *(undefined4 *)(param_1 + 0x18) = 0;
  *param_1 = &PTR_FUN_142f7d418;
  plVar2 = _DAT_143b795a0;
  lVar1 = _DAT_143b79598;
  if (_DAT_143b795a0 == (longlong *)0x0) {
    uStackX_8 = CONCAT71(uStackX_8._1_7_,0xdf);
    func_0x000140539fc0(&uStackX_8);
    goto LAB_140547c85;
  }
  uStackX_8 = 0xfd749dd6ef1c3714;
  func_0x000140539fa0(&uStackX_8);
  uVar3 = uStackX_8;
  func_0x000140539f70(&uStackX_8);
  uVar8 = (ulonglong)DAT_143847fe4 ^ *(ulonglong *)(lVar1 + 200);
  uVar9 = plVar2[1];
  uVar4 = uVar8 ^ uStackX_8;
  if ((uVar4 >> 3 | uVar4 << 0x3d) + 0x6b908d0a871ab72d < uVar9) {
LAB_140547c31:
    bVar7 = 0xd1;
  }
  else {
    uStackX_8 = uVar3;
    func_0x000140539f70(&uStackX_8);
    uVar8 = uVar8 ^ uStackX_8;
    bVar7 = 0xcf;
    if (*plVar2 + uVar9 <= (uVar8 >> 3 | uVar8 << 0x3d) + 0x6b908d0a871ab72d) goto LAB_140547c31;
  }
  bVar7 = bVar7 >> 3 | bVar7 << 5;
  uStackX_8 = CONCAT71(uStackX_8._1_7_,
                       (&UNK_142f7aa08)[bVar7 >> 4] << 4 | (&UNK_142f7aa08)[bVar7 & 0xf]);
  func_0x000140539fc0(&uStackX_8);
LAB_140547c85:
  func_0x000140539f90(&uStackX_8);
  uVar9 = (ulonglong)((byte)uStackX_8 >> 4);
  bVar7 = ((&UNK_142f7aa18)[uVar9] << 4 | (&UNK_142f7aa18)[(byte)uStackX_8 & 0xf]) ^ DAT_143847d9b;
  bVar7 = (bVar7 >> 5 | bVar7 << 3) + 0x69 ^ *(byte *)(lVar1 + 0x26b);
  if ((byte)((bVar7 ^ 200) >> 1) == 0 && (bVar7 & 1) == 0) {
    uVar9 = (ulonglong)DAT_00000000;
  }
  return uVar9;
}

