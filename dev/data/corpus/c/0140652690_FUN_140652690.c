
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140652690(longlong param_1)

{
  int iVar1;
  longlong lVar2;
  longlong *plVar3;
  longlong lVar4;
  char cVar5;
  uint uVar6;
  undefined4 uVar7;
  ulonglong uVar8;
  byte bVar9;
  uint uVar10;
  int iVar11;
  ulonglong uVar12;
  uint uVar13;
  ulonglong uVar14;
  ulonglong uVar15;
  longlong local_res8;
  int local_res18 [4];
  undefined8 *in_stack_fffffffffffffed8;
  longlong lStack_118;
  ulonglong uStack_110;
  byte bStack_108;
  uint uStack_104;
  uint uStack_100;
  int aiStack_f0 [2];
  undefined8 uStack_e8;
  undefined4 uStack_e0;
  undefined4 uStack_dc;
  undefined4 uStack_d8;
  undefined4 uStack_d4;
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 auStack_b8 [16];
  
  lVar4 = _DAT_144140800;
  lVar2 = *(longlong *)(param_1 + 0x10);
  iVar1 = *(int *)(lVar2 + 0x28);
  *(longlong *)(param_1 + 0x20) =
       *(longlong *)(param_1 + 0x20) + (_DAT_144140800 - *(longlong *)(param_1 + 0x18));
  *(longlong *)(param_1 + 0x18) = lVar4;
  local_res8 = param_1;
  if (0 < iVar1) {
    uVar14 = 0;
    uVar12 = uVar14;
    do {
      plVar3 = *(longlong **)(*(longlong *)(lVar2 + 0x20) + uVar12 * 8);
      cVar5 = (**(code **)(*plVar3 + 0x48))(plVar3,*(longlong *)(param_1 + 0x10) + 0x98);
      if (cVar5 != '\0') {
        if ((*(char *)(param_1 + 0x30) == '\0') ||
           (*(ulonglong *)(param_1 + 0x28) <= *(ulonglong *)(param_1 + 0x20))) {
          uVar12 = *(ulonglong *)(param_1 + 0x28);
          uVar8 = *(longlong *)(param_1 + 0x20) - uVar12;
          if (uVar8 < uVar12) {
            uVar12 = uVar8;
          }
          *(ulonglong *)(param_1 + 0x20) = uVar12;
          local_res18[0] = *(int *)(*(longlong *)(param_1 + 0x10) + 0x98);
          uVar6 = func_0x000142364d80(*(undefined8 *)(*(longlong *)(param_1 + 0x10) + 0x10),
                                      local_res18);
          uVar7 = func_0x000142364d90(*(undefined8 *)(*(longlong *)(param_1 + 0x10) + 0x10),
                                      local_res18);
          if ((uVar6 != 0) && (local_res18[0] != _DAT_143852ab8)) {
            FUN_140caac60(&lStack_118);
            uStack_dc = 0;
            uStack_c0 = 0;
            uStack_e8 = 0;
            uStack_d8 = _DAT_1441880e8;
            uStack_d4 = _DAT_1441880e8;
            aiStack_f0[0] = local_res18[0];
            auStack_b8[0] = 0;
            auStack_b8[1] = 0;
            auStack_b8[2] = 0;
            auStack_b8[3] = 0;
            auStack_b8[4] = 0;
            auStack_b8[5] = 0;
            auStack_b8[6] = 0;
            auStack_b8[7] = 0;
            auStack_b8[8] = 0;
            auStack_b8[9] = 0;
            auStack_b8[10] = 0;
            auStack_b8[0xb] = 0;
            auStack_b8[0xc] = 0;
            auStack_b8[0xd] = 0;
            auStack_b8[0xe] = 0;
            auStack_b8[0xf] = 0;
            uStack_d0 = 0;
            uStack_c8 = 0;
            uStack_e0 = uVar7;
            uStack_e8 = FUN_142694a20();
            uVar15 = (ulonglong)uStack_100;
            uVar10 = (uint)bStack_108;
            uVar12 = uVar14;
            uVar8 = uVar14;
            goto LAB_140652801;
          }
        }
        break;
      }
      uVar12 = uVar12 + 1;
    } while ((longlong)uVar12 < (longlong)iVar1);
  }
  goto LAB_140652936;
  while( true ) {
    iVar11 = uVar10 + (int)uVar15;
    plVar3 = *(longlong **)(*(longlong *)(lVar2 + 0x20) + uVar8 * 8);
    in_stack_fffffffffffffed8 = auStack_b8 + (int)uVar12;
    (**(code **)(*plVar3 + 0x38))
              (plVar3,aiStack_f0,&lStack_118,uVar6 - uVar13,in_stack_fffffffffffffed8);
    uVar7 = (undefined4)((ulonglong)in_stack_fffffffffffffed8 >> 0x20);
    uVar10 = (uint)bStack_108;
    uVar12 = (ulonglong)((int)uVar12 + 1);
    uVar15 = (ulonglong)uStack_100;
    uVar8 = uVar8 + 1;
    uVar14 = (ulonglong)(uVar13 + (uVar10 - iVar11) + uStack_100);
    if ((longlong)iVar1 <= (longlong)uVar8) break;
LAB_140652801:
    uVar7 = (undefined4)((ulonglong)in_stack_fffffffffffffed8 >> 0x20);
    uVar13 = (uint)uVar14;
    if (uVar6 <= uVar13) break;
  }
  param_1 = local_res8;
  bVar9 = (byte)uVar10;
  if (bVar9 != 0) {
    iVar1 = (int)(uVar15 >> 3);
    if (uStack_104 < iVar1 + 8U) {
      uVar6 = iVar1 + 0x107U & 0xffffff00;
      if (uStack_104 == 0) {
        lStack_118 = func_0x000141b1ab00(uVar6);
      }
      else {
        lStack_118 = func_0x000141bb6760(lStack_118,uVar6);
      }
      uVar15 = (ulonglong)uStack_100;
      uStack_104 = uVar6;
      bVar9 = bStack_108;
    }
    *(ulonglong *)((uVar15 >> 3) + lStack_118) = (1L << (bVar9 & 0x3f)) - 1U & uStack_110;
    uVar15 = (ulonglong)uStack_100;
    uVar10 = (uint)bStack_108;
  }
  uVar10 = (int)uVar15 + 7 + uVar10;
  bStack_108 = 0;
  uStack_100 = uVar10 & 0xfffffff8;
  local_res8 = CONCAT71(local_res8._1_7_,1);
  func_0x000142364fe0(*(undefined8 *)(*(longlong *)(param_1 + 0x10) + 0x10),local_res18,&local_res8,
                      lStack_118,CONCAT44(uVar7,uVar10 >> 3),auStack_b8);
  func_0x000141c6b330(&lStack_118);
LAB_140652936:
  func_0x000142364cf0(*(undefined8 *)(*(longlong *)(param_1 + 0x10) + 0x10));
  return;
}

