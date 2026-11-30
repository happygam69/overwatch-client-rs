
// The residual query the step entry loops on (threshold 0.5 at DAT_7ff7c7d0c068)

void DmResidualQuery(longlong param_1,float param_2,float *param_3)

{
  undefined8 uVar1;
  longlong lVar2;
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined4 uVar5;
  int iVar6;
  float *pfVar7;
  int iVar8;
  longlong lVar9;
  longlong lVar10;
  float extraout_XMM0_Da;
  undefined8 uVar11;
  float extraout_XMM0_Db;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dc_00;
  float fVar12;
  float fVar13;
  
  iVar8 = 0;
  lVar10 = (longlong)*(int *)(param_1 + 0x24);
  if (0 < lVar10) {
    lVar9 = 0;
    do {
      uVar1 = *(undefined8 *)(lVar9 + 0x34 + *(longlong *)(param_1 + 0x18));
      uVar11 = func_0x000142cb4140(uVar1);
      fVar13 = (float)((ulonglong)uVar11 >> 0x20);
      uVar5 = func_0x000142cb3d00(uVar1);
      fVar12 = extraout_XMM0_Da * extraout_XMM0_Da + extraout_XMM0_Db * extraout_XMM0_Db +
               extraout_XMM0_Dc_00 * extraout_XMM0_Dc_00;
      auVar3._4_4_ = -(uint)(0.007615436 < fVar12);
      auVar3._0_4_ = -(uint)(0.007615436 < fVar12);
      auVar3._8_4_ = -(uint)(0.007615436 < fVar12);
      auVar3._12_4_ = -(uint)(0.007615436 < fVar12);
      iVar6 = movmskps(uVar5,auVar3);
      if (iVar6 == 0xf) {
LAB_142cdf82e:
        fVar13 = 0.0;
        *(undefined4 *)(lVar9 + 0x20 + *(longlong *)(param_1 + 0x18)) = 0;
      }
      else {
        fVar13 = (float)uVar11 * (float)uVar11 + fVar13 * fVar13 +
                 extraout_XMM0_Dc * extraout_XMM0_Dc;
        auVar4._4_4_ = -(uint)(0.0025000002 < fVar13);
        auVar4._0_4_ = -(uint)(0.0025000002 < fVar13);
        auVar4._8_4_ = -(uint)(0.0025000002 < fVar13);
        auVar4._12_4_ = -(uint)(0.0025000002 < fVar13);
        iVar6 = movmskps(iVar6,auVar4);
        if (iVar6 == 0xf) goto LAB_142cdf82e;
        lVar2 = *(longlong *)(param_1 + 0x18);
        fVar13 = param_2 + *(float *)(lVar9 + 0x20 + lVar2);
        *(float *)(lVar9 + 0x20 + lVar2) = fVar13;
        pfVar7 = param_3;
        if (fVar13 < *param_3) {
          pfVar7 = (float *)(lVar2 + 0x20 + (longlong)iVar8 * 0x40);
        }
        fVar13 = *pfVar7;
      }
      iVar8 = iVar8 + 1;
      *param_3 = fVar13;
      lVar9 = lVar9 + 0x40;
      lVar10 = lVar10 + -1;
    } while (lVar10 != 0);
  }
  for (lVar10 = *(longlong *)(param_1 + 0x140); lVar10 != 0; lVar10 = *(longlong *)(lVar10 + 0x150))
  {
    DmResidualQuery(lVar10,param_2,param_3);
  }
  return;
}

