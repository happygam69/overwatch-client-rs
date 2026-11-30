
bool FUN_140654c50(longlong param_1,longlong param_2,longlong *param_3,uint param_4)

{
  undefined1 uVar1;
  uint uVar2;
  longlong lVar3;
  ulonglong uVar4;
  longlong lVar5;
  uint *puVar6;
  ulonglong uVar7;
  float fVar8;
  float fVar9;
  
  lVar3 = FUN_14054abf0(*(longlong *)(param_1 + 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481);
  lVar5 = 0;
  *(undefined4 *)((longlong)param_3 + 0x1c) = 0xffffffff;
  *(undefined4 *)(param_3 + 3) = 0;
  param_3[1] = 0;
  *(undefined1 *)(param_3 + 2) = 0;
  fVar9 = *(float *)(lVar3 + 0xf0);
  fVar8 = (float)func_0x000140be59c0();
  fVar8 = fVar8 + fVar9;
  fVar9 = 0.0;
  if (0.0 <= fVar8) {
    fVar9 = fVar8;
  }
  uVar2 = (uint)(fVar9 * 1000.0);
  if (65535.0 <= fVar9 * 1000.0) {
    uVar2 = 0xffff;
  }
  FUN_1406264c0(param_3,uVar2 & 0xffff,0x10);
  uVar1 = FUN_140798d70();
  FUN_1406264c0(param_3,uVar1,8);
  FUN_140c14280(param_2 + 0xe30,param_3);
  if ((char)param_3[2] != '\0') {
    uVar2 = *(uint *)(param_3 + 3) >> 3;
    if (*(uint *)((longlong)param_3 + 0x14) < uVar2 + 8) {
      uVar2 = uVar2 + 0x107 & 0xffffff00;
      if (*(uint *)((longlong)param_3 + 0x14) == 0) {
        lVar3 = func_0x000141b1ab00(uVar2);
      }
      else {
        lVar3 = func_0x000141bb6760(*param_3,uVar2);
      }
      *param_3 = lVar3;
      *(uint *)((longlong)param_3 + 0x14) = uVar2;
    }
    uVar7 = (ulonglong)(*(uint *)(param_3 + 3) >> 3);
    uVar4 = (1L << (*(byte *)(param_3 + 2) & 0x3f)) - 1;
    *(ulonglong *)(uVar7 + *param_3) =
         ~uVar4 & *(ulonglong *)(uVar7 + *param_3) | uVar4 & param_3[1];
  }
  puVar6 = (uint *)(param_3 + 3);
  *puVar6 = *puVar6 + (uint)*(byte *)(param_3 + 2);
  *(byte *)(param_3 + 2) = 0;
  *(undefined4 *)((longlong)param_3 + 0x1c) = 0;
  if ((*puVar6 + 0x3f & 0xffffffc0) != 0) {
    lVar5 = *(longlong *)*param_3;
  }
  param_3[1] = lVar5;
  *(undefined4 *)(param_1 + 0x50) = *(undefined4 *)(param_2 + 0xe30);
  return *puVar6 <= param_4;
}

