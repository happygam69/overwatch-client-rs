
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_140c12750(undefined8 *param_1)

{
  longlong lVar1;
  longlong *plVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  ulonglong uVar5;
  byte bVar6;
  ulonglong uVar7;
  ulonglong auStackX_8 [2];
  
  *param_1 = &PTR_FUN_1430a3fc0;
  if (param_1[3] != 0) {
    FUN_1405a21c0(param_1[3],(longlong)*(int *)(param_1 + 4));
    if (-1 < *(int *)((longlong)param_1 + 0x24)) {
      func_0x000140578190(&PTR_PTR_143a01d18,param_1[3]);
      *(uint *)((longlong)param_1 + 0x24) = *(uint *)((longlong)param_1 + 0x24) & 0x80000000;
      param_1[3] = 0;
    }
  }
  *(undefined4 *)(param_1 + 4) = 0;
  *param_1 = &PTR_FUN_142f81740;
  plVar2 = _DAT_143b795a0;
  lVar1 = _DAT_143b79598;
  if (_DAT_143b795a0 == (longlong *)0x0) {
    auStackX_8[0] = CONCAT71(auStackX_8[0]._1_7_,0xdf);
    func_0x000140539fc0(auStackX_8);
    goto LAB_140578d35;
  }
  auStackX_8[0] = 0xfd749dd6ef1fd0d4;
  func_0x000140539fa0(auStackX_8);
  uVar3 = auStackX_8[0];
  func_0x000140539f70(auStackX_8);
  uVar7 = (ulonglong)DAT_143847fe4 ^ *(ulonglong *)(lVar1 + 200);
  uVar5 = plVar2[1];
  uVar4 = uVar7 ^ auStackX_8[0];
  if ((uVar4 >> 3 | uVar4 << 0x3d) + 0x6b908d0a871ab72d < uVar5) {
LAB_140578ce1:
    bVar6 = 0xd1;
  }
  else {
    auStackX_8[0] = uVar3;
    func_0x000140539f70(auStackX_8);
    uVar7 = uVar7 ^ auStackX_8[0];
    bVar6 = 0xcf;
    if (*plVar2 + uVar5 <= (uVar7 >> 3 | uVar7 << 0x3d) + 0x6b908d0a871ab72d) goto LAB_140578ce1;
  }
  bVar6 = bVar6 >> 3 | bVar6 << 5;
  auStackX_8[0] =
       CONCAT71(auStackX_8[0]._1_7_,
                (&UNK_142f7aa08)[bVar6 >> 4] << 4 | (&UNK_142f7aa08)[bVar6 & 0xf]);
  func_0x000140539fc0(auStackX_8);
LAB_140578d35:
  func_0x000140539f90(auStackX_8);
  uVar5 = (ulonglong)((byte)auStackX_8[0] >> 4);
  bVar6 = ((&UNK_142f7aa18)[uVar5] << 4 | (&UNK_142f7aa18)[(byte)auStackX_8[0] & 0xf]) ^
          DAT_143847d9b;
  bVar6 = (bVar6 >> 5 | bVar6 << 3) + 0x69 ^ *(byte *)(lVar1 + 0x26b);
  if ((byte)((bVar6 ^ 200) >> 1) == 0 && (bVar6 & 1) == 0) {
    uVar5 = (ulonglong)DAT_00000000;
  }
  return uVar5;
}

