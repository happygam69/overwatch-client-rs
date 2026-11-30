
undefined8 * FUN_142cde6b0(longlong param_1,undefined8 *param_2,char *param_3,float param_4)

{
  float fVar1;
  undefined2 uVar2;
  float fVar3;
  undefined8 uVar4;
  float *pfVar5;
  int iVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float extraout_XMM0_Dc;
  undefined1 auStack_b8 [176];
  
  uVar4 = FUN_142cc3ea0(*(undefined2 *)(param_1 + 0x58),param_3);
  uVar2 = *(undefined2 *)(param_1 + 0x58);
  *param_2 = uVar4;
  uVar4 = func_0x000142cc44c0(uVar2);
  fVar12 = (float)((ulonglong)uVar4 >> 0x20);
  fVar7 = (float)uVar4;
  uVar4 = *(undefined8 *)(param_3 + 0xc);
  fVar8 = (float)func_0x000142cb45a0(uVar4);
  if (*param_3 == '\x05') {
    func_0x000142cda540(*param_2,fVar8 * param_4 *
                                 SQRT(fVar7 * fVar7 + fVar12 * fVar12 +
                                      extraout_XMM0_Dc * extraout_XMM0_Dc));
  }
  else if ((byte)(*param_3 - 6U) < 3) {
    fVar9 = (float)func_0x000142cb4040(uVar4);
    pfVar5 = (float *)func_0x000142cb43d0(auStack_b8,uVar4);
    fVar3 = *pfVar5;
    fVar11 = pfVar5[5];
    fVar1 = pfVar5[10];
    fVar10 = (float)func_0x000142cda2b0(*param_2);
    fVar11 = SQRT((fVar11 + fVar3 + fVar1) * fVar9 * 0.33333334);
    if (fVar10 <= fVar11) {
      fVar10 = fVar11;
    }
    func_0x000142cda5f0(*param_2,fVar10 * fVar8 *
                                 SQRT(fVar7 * fVar7 + fVar12 * fVar12 +
                                      extraout_XMM0_Dc * extraout_XMM0_Dc) * param_4);
  }
  iVar6 = *(int *)(param_1 + 0x30);
  if (*(int *)(param_1 + 0x34) == iVar6) {
    iVar6 = iVar6 + (iVar6 >> 1);
    if (iVar6 < 2) {
      iVar6 = 2;
    }
    *(int *)(param_1 + 0x30) = iVar6;
    uVar4 = func_0x000142cadee0(iVar6 * 8,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(uVar4,*(undefined8 *)(param_1 + 0x28),(longlong)*(int *)(param_1 + 0x34) << 3);
  }
  *(undefined8 *)(*(longlong *)(param_1 + 0x28) + (longlong)*(int *)(param_1 + 0x34) * 8) = *param_2
  ;
  *(int *)(param_1 + 0x34) = *(int *)(param_1 + 0x34) + 1;
  return param_2;
}

