
undefined8 FUN_142cecca0(longlong *param_1,longlong *param_2,longlong *param_3)

{
  longlong lVar1;
  longlong lVar2;
  longlong lVar3;
  longlong lVar4;
  undefined8 uVar5;
  ulonglong uVar6;
  ulonglong uVar7;
  longlong lVar8;
  ulonglong uVar9;
  ulonglong uVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  ulonglong uVar13;
  ulonglong uVar14;
  ulonglong local_b8;
  ulonglong local_b0;
  ulonglong local_a8;
  ulonglong local_a0;
  ulonglong local_98;
  ulonglong local_90;
  ulonglong local_88;
  ulonglong local_80;
  ulonglong local_78;
  ulonglong local_70;
  ulonglong local_68;
  ulonglong local_60;
  ulonglong local_58;
  ulonglong local_50;
  ulonglong local_48;
  ulonglong local_40;
  
  lVar8 = param_3[2];
  lVar1 = param_1[2];
  lVar2 = *param_1;
  uVar6 = SUB168(SEXT816(lVar1) * SEXT816(*param_3),8);
  uVar12 = (lVar1 * *param_3 & 0xffffffffU) + 1 + (ulonglong)~(uint)(lVar8 * lVar2);
  uVar7 = ((ulonglong)(lVar8 * lVar2) >> 0x20 ^ 0xffffffff) + (uVar12 >> 0x20) +
          ((ulonglong)(lVar1 * *param_3) >> 0x20);
  uVar10 = (ulonglong)~SUB164(SEXT816(lVar8) * SEXT816(lVar2),8) + (uVar7 >> 0x20) +
           (uVar6 & 0xffffffff);
  local_a8 = uVar7 << 0x20 | uVar12 & 0xffffffff;
  local_a0 = (~SUB168(SEXT816(lVar8) * SEXT816(lVar2),8) & 0xffffffff00000000) +
             (uVar10 & 0xffffffff00000000) + (uVar6 & 0xffffffff00000000) | uVar10 & 0xffffffff;
  uVar6 = lVar1 * param_3[1];
  uVar7 = SUB168(SEXT816(lVar1) * SEXT816(param_3[1]),8);
  lVar3 = param_1[1];
  uVar12 = (uVar6 & 0xffffffff) + 1 + (ulonglong)~(uint)(lVar8 * lVar3);
  uVar6 = ((ulonglong)(lVar8 * lVar3) >> 0x20 ^ 0xffffffff) + (uVar12 >> 0x20) + (uVar6 >> 0x20);
  uVar10 = (ulonglong)~SUB164(SEXT816(lVar8) * SEXT816(lVar3),8) + (uVar6 >> 0x20) +
           (uVar7 & 0xffffffff);
  lVar4 = param_2[2];
  local_88 = uVar6 << 0x20 | uVar12 & 0xffffffff;
  local_80 = (~SUB168(SEXT816(lVar8) * SEXT816(lVar3),8) & 0xffffffff00000000) +
             (uVar10 & 0xffffffff00000000) + (uVar7 & 0xffffffff00000000) | uVar10 & 0xffffffff;
  uVar6 = SUB168(SEXT816(lVar1) * SEXT816(*param_2),8);
  uVar12 = (lVar1 * *param_2 & 0xffffffffU) + 1 + (ulonglong)~(uint)(lVar4 * lVar2);
  uVar7 = ((ulonglong)(lVar4 * lVar2) >> 0x20 ^ 0xffffffff) + (uVar12 >> 0x20) +
          ((ulonglong)(lVar1 * *param_2) >> 0x20);
  uVar10 = (ulonglong)~SUB164(SEXT816(lVar4) * SEXT816(lVar2),8) + (uVar7 >> 0x20) +
           (uVar6 & 0xffffffff);
  local_98 = uVar7 << 0x20 | uVar12 & 0xffffffff;
  local_90 = (~SUB168(SEXT816(lVar4) * SEXT816(lVar2),8) & 0xffffffff00000000) +
             (uVar10 & 0xffffffff00000000) + (uVar6 & 0xffffffff00000000) | uVar10 & 0xffffffff;
  uVar6 = lVar1 * param_2[1];
  uVar7 = SUB168(SEXT816(lVar1) * SEXT816(param_2[1]),8);
  uVar12 = (uVar6 & 0xffffffff) + 1 + (ulonglong)~(uint)(lVar4 * lVar3);
  uVar6 = (uVar12 >> 0x20) + ((ulonglong)(lVar4 * lVar3) >> 0x20 ^ 0xffffffff) + (uVar6 >> 0x20);
  uVar10 = (ulonglong)~SUB164(SEXT816(lVar4) * SEXT816(lVar3),8) + (uVar6 >> 0x20) +
           (uVar7 & 0xffffffff);
  local_b8 = uVar6 << 0x20 | uVar12 & 0xffffffff;
  local_b0 = (~SUB168(SEXT816(lVar4) * SEXT816(lVar3),8) & 0xffffffff00000000) +
             (uVar10 & 0xffffffff00000000) + (uVar7 & 0xffffffff00000000) | uVar10 & 0xffffffff;
  if (((-(int)(lVar1 >> 0x3f) - (int)(lVar8 >> 0x3f)) - (int)(lVar4 >> 0x3f) & 1U) == 0) {
    FUN_142cedae0(&local_58,&local_90,&local_98,&local_80,&local_88);
    FUN_142cedae0(&local_78,&local_b0,&local_b8,&local_a0,&local_a8);
    uVar13 = (local_58 & 0xffffffff) + 1 + (ulonglong)~(uint)local_78;
    uVar14 = (local_58 >> 0x20) + (local_78 >> 0x20 ^ 0xffffffff) + (uVar13 >> 0x20);
    uVar12 = (ulonglong)~(uint)local_70 + (local_50 & 0xffffffff) + (uVar14 >> 0x20);
    uVar7 = (local_50 >> 0x20) + (local_70 >> 0x20 ^ 0xffffffff) + (uVar12 >> 0x20);
    uVar10 = (ulonglong)~(uint)local_68 + (local_48 & 0xffffffff) + (uVar7 >> 0x20);
    lVar8 = (local_68 >> 0x20 ^ 0xffffffff) + (local_48 >> 0x20);
    uVar6 = local_40;
  }
  else {
    FUN_142cedae0(&local_78,&local_a0,&local_a8,&local_b0,&local_b8);
    FUN_142cedae0(&local_58,&local_80,&local_88,&local_90,&local_98);
    uVar13 = (local_78 & 0xffffffff) + 1 + (ulonglong)~(uint)local_58;
    uVar14 = (local_78 >> 0x20) + (local_58 >> 0x20 ^ 0xffffffff) + (uVar13 >> 0x20);
    uVar12 = (ulonglong)~(uint)local_50 + (local_70 & 0xffffffff) + (uVar14 >> 0x20);
    uVar7 = (local_70 >> 0x20) + (local_50 >> 0x20 ^ 0xffffffff) + (uVar12 >> 0x20);
    uVar10 = (ulonglong)~(uint)local_48 + (local_68 & 0xffffffff) + (uVar7 >> 0x20);
    lVar8 = (local_48 >> 0x20 ^ 0xffffffff) + (local_68 >> 0x20);
    uVar6 = local_60;
    local_60 = local_40;
  }
  uVar9 = lVar8 + (uVar10 >> 0x20);
  uVar11 = (ulonglong)~(uint)local_60 + (uVar6 & 0xffffffff) + (uVar9 >> 0x20);
  uVar6 = (~local_60 & 0xffffffff00000000) + (uVar6 & 0xffffffff00000000) +
          (uVar11 & 0xffffffff00000000) | uVar11 & 0xffffffff;
  if ((longlong)uVar6 < 0) {
    uVar5 = 1;
  }
  else if (((((uVar14 & 0xffffffff) == 0 && (uVar13 & 0xffffffff) == 0) &&
            ((uVar7 & 0xffffffff) == 0 && (uVar12 & 0xffffffff) == 0)) &&
           ((uVar9 & 0xffffffff) == 0 && (uVar10 & 0xffffffff) == 0)) && (uVar6 == 0)) {
    uVar5 = 0;
  }
  else {
    uVar5 = 0xffffffff;
  }
  return uVar5;
}

