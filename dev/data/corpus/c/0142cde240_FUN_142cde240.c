
void FUN_142cde240(longlong param_1)

{
  int iVar1;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  float fVar4;
  float fVar5;
  float fVar6;
  char cVar7;
  undefined4 uVar8;
  int iVar9;
  longlong lVar10;
  longlong lVar11;
  float extraout_XMM0_Da;
  float extraout_XMM0_Db;
  float extraout_XMM0_Dc;
  float fVar12;
  
  if (*(char *)(param_1 + 0x121) != '\0') {
    iVar1 = *(int *)(param_1 + 0x24);
    *(undefined1 *)(param_1 + 0x120) = 0;
    if (0 < iVar1) {
      lVar10 = 0;
      lVar11 = lVar10;
      do {
        uVar2 = *(undefined8 *)(lVar10 + 0x34 + *(longlong *)(param_1 + 0x18));
        cVar7 = func_0x000142cb4920(uVar2);
        if (cVar7 == '\0') {
          fVar12 = *(float *)(param_1 + 0x90);
          fVar4 = *(float *)(param_1 + 0x94);
          fVar5 = *(float *)(param_1 + 0x98);
          uVar8 = func_0x000142cb4770(uVar2);
          fVar6 = *(float *)(param_1 + 0x13c);
          fVar12 = *(float *)(param_1 + 0x130) * (extraout_XMM0_Da + fVar12) +
                   *(float *)(param_1 + 0x134) * (extraout_XMM0_Db + fVar4) +
                   *(float *)(param_1 + 0x138) * (extraout_XMM0_Dc + fVar5);
          auVar3._4_4_ = -(uint)(fVar6 < fVar12);
          auVar3._0_4_ = -(uint)(fVar6 < fVar12);
          auVar3._8_4_ = -(uint)(fVar6 < fVar12);
          auVar3._12_4_ = -(uint)(fVar6 < fVar12);
          iVar9 = movmskps(uVar8,auVar3);
          if (iVar9 == 0xf) {
            *(undefined1 *)(param_1 + 0x120) = 1;
            break;
          }
        }
        lVar11 = lVar11 + 1;
        lVar10 = lVar10 + 0x40;
      } while (lVar11 < iVar1);
    }
  }
  for (lVar11 = *(longlong *)(param_1 + 0x140); lVar11 != 0; lVar11 = *(longlong *)(lVar11 + 0x150))
  {
    FUN_142cde240(lVar11);
  }
  return;
}

