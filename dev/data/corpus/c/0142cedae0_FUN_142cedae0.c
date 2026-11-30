
void FUN_142cedae0(ulonglong *param_1,ulonglong *param_2,ulonglong *param_3,ulonglong *param_4,
                  ulonglong *param_5)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  ulonglong uVar9;
  ulonglong uVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  ulonglong uVar13;
  ulonglong uVar14;
  ulonglong uVar15;
  ulonglong uVar16;
  ulonglong uVar17;
  bool bVar18;
  
  uVar11 = *param_2;
  uVar16 = *param_3;
  uVar15 = *param_4;
  uVar10 = *param_5;
  bVar18 = (longlong)uVar11 < 0;
  if (bVar18) {
    uVar9 = (ulonglong)~(uint)uVar16 + 1;
    uVar16 = (uVar16 >> 0x20 ^ 0xffffffff) + (uVar9 >> 0x20);
    uVar13 = (ulonglong)~(uint)uVar11 + (uVar16 >> 0x20);
    uVar16 = uVar16 << 0x20 | uVar9 & 0xffffffff;
    uVar11 = (~uVar11 & 0xffffffff00000000) + (uVar13 & 0xffffffff00000000) | uVar13 & 0xffffffff;
  }
  if ((longlong)uVar15 < 0) {
    uVar9 = (ulonglong)~(uint)uVar10 + 1;
    uVar10 = (uVar10 >> 0x20 ^ 0xffffffff) + (uVar9 >> 0x20);
    uVar13 = (ulonglong)~(uint)uVar15 + (uVar10 >> 0x20);
    uVar10 = uVar10 << 0x20 | uVar9 & 0xffffffff;
    uVar15 = (~uVar15 & 0xffffffff00000000) + (uVar13 & 0xffffffff00000000) | uVar13 & 0xffffffff;
    bVar18 = !bVar18;
  }
  auVar1._8_8_ = 0;
  auVar1._0_8_ = uVar10;
  auVar5._8_8_ = 0;
  auVar5._0_8_ = uVar16;
  auVar1 = auVar1 * auVar5;
  auVar2._8_8_ = 0;
  auVar2._0_8_ = uVar15;
  auVar6._8_8_ = 0;
  auVar6._0_8_ = uVar16;
  uVar9 = SUB168(auVar2 * auVar6,8);
  uVar16 = SUB168(auVar2 * auVar6,0);
  auVar3._8_8_ = 0;
  auVar3._0_8_ = uVar10;
  auVar7._8_8_ = 0;
  auVar7._0_8_ = uVar11;
  uVar13 = SUB168(auVar3 * auVar7,8);
  uVar10 = SUB168(auVar3 * auVar7,0);
  uVar12 = uVar10 >> 0x20;
  auVar4._8_8_ = 0;
  auVar4._0_8_ = uVar15;
  auVar8._8_8_ = 0;
  auVar8._0_8_ = uVar11;
  uVar10 = (uVar16 & 0xffffffff) + (uVar10 & 0xffffffff) + (auVar1._8_8_ & 0xffffffff);
  uVar14 = uVar12 + (uVar16 >> 0x20) + (uVar10 >> 0x20) + (auVar1._8_8_ >> 0x20);
  uVar15 = (uVar13 & 0xffffffff) + (uVar14 >> 0x20) + (SUB168(auVar4 * auVar8,0) & 0xffffffff) +
           (uVar9 & 0xffffffff);
  uVar16 = (uVar15 >> 0x20) + uVar12 + (uVar13 >> 0x20) + (uVar9 >> 0x20);
  uVar11 = (uVar16 >> 0x20) + SUB168(auVar4 * auVar8,8);
  if (bVar18) {
    uVar13 = (ulonglong)~auVar1._0_4_ + 1;
    uVar9 = (uVar13 >> 0x20) + (auVar1._0_8_ >> 0x20 ^ 0xffffffff);
    uVar17 = (ulonglong)~(uint)uVar10 + (uVar9 >> 0x20);
    uVar12 = (uVar14 & 0xffffffff ^ 0xffffffff) + (uVar17 >> 0x20);
    uVar15 = (ulonglong)~(uint)uVar15 + (uVar12 >> 0x20);
    uVar16 = (uVar16 & 0xffffffff ^ 0xffffffff) + (uVar15 >> 0x20);
    uVar10 = (ulonglong)~(uint)uVar11 + (uVar16 >> 0x20);
    *param_1 = uVar9 << 0x20 | uVar13 & 0xffffffff;
    param_1[1] = uVar12 << 0x20 | uVar17 & 0xffffffff;
    param_1[2] = uVar16 << 0x20 | uVar15 & 0xffffffff;
    uVar11 = (~uVar11 & 0xffffffff00000000) + (uVar10 & 0xffffffff00000000) | uVar10 & 0xffffffff;
  }
  else {
    *param_1 = auVar1._0_8_;
    param_1[1] = uVar10 & 0xffffffff | uVar14 << 0x20;
    param_1[2] = uVar16 << 0x20 | uVar15 & 0xffffffff;
  }
  param_1[3] = uVar11;
  return;
}

