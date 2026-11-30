
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cbeaa6(float param_1,undefined8 param_2,int param_3,uint param_4,undefined8 param_5,
                  float param_6,undefined8 param_7,float param_8,undefined8 param_9,float param_10,
                  undefined8 param_11,float param_12,undefined8 param_13,float param_14,
                  undefined8 param_15,float param_16,undefined8 param_17,float param_18,
                  undefined8 param_19,float param_20,undefined8 param_21,float param_22,
                  undefined8 param_23,float param_24,undefined8 param_25,float param_26,
                  undefined8 param_27,float param_28,undefined8 param_29,float param_30,
                  undefined8 param_31,float param_32,undefined8 param_33,float param_34,
                  undefined8 param_35,float param_36,undefined8 param_37,float param_38,
                  undefined8 param_39,float param_40,undefined8 param_41,float param_42,
                  undefined8 param_43,undefined4 param_44,undefined8 param_45,undefined4 param_46,
                  undefined8 param_47,float param_48,undefined8 param_49,float param_50,
                  undefined8 param_51,float param_52,undefined8 param_53,float param_54,
                  undefined8 param_55,float param_56,undefined8 param_57,float param_58)

{
  uint uVar1;
  char cVar2;
  uint *puVar3;
  longlong *plVar4;
  code *UNRECOVERED_JUMPTABLE;
  ulonglong uVar5;
  longlong lVar6;
  longlong *unaff_RBX;
  short unaff_BP;
  longlong unaff_RSI;
  int unaff_EDI;
  int in_R11D;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float in_XMM5_Da;
  float fVar15;
  float unaff_XMM6_Da;
  float fVar16;
  float fVar17;
  float unaff_XMM8_Da;
  float fVar18;
  float unaff_XMM9_Da;
  float fVar19;
  float unaff_XMM10_Da;
  float fVar20;
  float fVar21;
  float unaff_XMM12_Da;
  float unaff_XMM13_Da;
  float fVar22;
  float unaff_XMM15_Da;
  float fStackX_20;
  float in_stack_00000340;
  float in_stack_00000348;
  
  while (param_3 = param_3 + 1, param_3 < in_R11D) {
    while ((lVar6 = (longlong)param_3 * 0x38 + unaff_RBX[0x10e], param_4 < *(uint *)(lVar6 + 0x1c)
           || (*(uint *)(lVar6 + 0x20) <= param_4))) {
      param_3 = param_3 + 1;
      if (in_R11D <= param_3) goto LAB_140cbeda6;
    }
    if (lVar6 == 0) break;
    if (*(uint *)(lVar6 + 0x28) < 0x2f) {
      UNRECOVERED_JUMPTABLE =
           (code *)((ulonglong)
                    *(uint *)(unaff_RSI + 0xcbf510 + (longlong)(int)*(uint *)(lVar6 + 0x28) * 4) +
                   unaff_RSI);
                    // WARNING: Could not recover jumptable at 0x000140cbd025. Too many branches
                    // WARNING: Treating indirect jump as call
      (*UNRECOVERED_JUMPTABLE)(UNRECOVERED_JUMPTABLE,lVar6,param_8);
      return;
    }
  }
LAB_140cbeda6:
  uVar1 = *(uint *)((longlong)unaff_RBX + 0x10e4);
  fVar9 = 0.0;
  if (0.0 <= param_16) {
    fVar9 = param_16;
  }
  fVar11 = 0.0;
  if (0.0 <= param_20) {
    fVar11 = param_20;
  }
  fVar18 = 0.0;
  if (0.0 <= param_22) {
    fVar18 = param_22;
  }
  fVar19 = 0.0;
  if (0.0 <= param_24) {
    fVar19 = param_24;
  }
  fVar20 = 0.0;
  if (0.0 <= param_26) {
    fVar20 = param_26;
  }
  fVar16 = 0.0;
  if (0.0 <= param_28) {
    fVar16 = param_28;
  }
  fVar17 = 0.0;
  if (0.0 <= param_30) {
    fVar17 = param_30;
  }
  fVar15 = 0.0;
  if (0.0 <= param_32) {
    fVar15 = param_32;
  }
  fVar14 = 0.0;
  if (0.0 <= param_34) {
    fVar14 = param_34;
  }
  fVar22 = 0.0;
  if (0.0 <= param_36) {
    fVar22 = param_36;
  }
  fVar21 = 0.0;
  if (0.0 <= param_40) {
    fVar21 = param_40;
  }
  if ((float)_DAT_1439b1230 <= param_38) {
    param_38 = (float)_DAT_1439b1230;
  }
  if (param_38 <= (float)_DAT_1439b1270) {
    param_38 = (float)_DAT_1439b1270;
  }
  fVar7 = 0.0;
  if (0.0 <= param_18) {
    fVar7 = param_18;
  }
  fVar8 = 0.0;
  if (0.0 <= fStackX_20) {
    fVar8 = fStackX_20;
  }
  fVar13 = 0.0;
  if (0.0 <= param_14) {
    fVar13 = param_14;
  }
  if (uVar1 != 0xffffffff) {
    fVar12 = (1.0 / (float)_DAT_143871e08) * 320000.0;
    if (0.0 <= fVar12) {
      fVar12 = fVar12 + 0.5;
    }
    else {
      fVar12 = fVar12 - 0.5;
    }
    fVar10 = (1.0 / (float)_DAT_143871e08) * 1e+06;
    if (0.0 <= fVar10) {
      fVar10 = fVar10 + 0.5;
    }
    else {
      fVar10 = fVar10 - 0.5;
    }
    if (uVar1 <= param_4) {
      if (param_4 - uVar1 < (uint)(int)fVar12) {
        fVar16 = 0.01;
        *(undefined4 *)(unaff_RBX + 0xbd) = *(undefined4 *)((longlong)unaff_RBX + 0x5ec);
      }
      else if (((*(uint *)(unaff_RBX + 0x21a) & 0x80000c) == 0) ||
              ((uint)(int)fVar10 <= param_4 - uVar1)) goto LAB_140cbef9d;
      fVar15 = 1.0;
      fVar14 = 0.0;
    }
  }
LAB_140cbef9d:
  if (100.0 <= fVar13) {
    fVar13 = 100.0;
  }
  *(float *)((longlong)unaff_RBX + 0x5e4) = fVar11 * *(float *)((longlong)unaff_RBX + 0x5e4);
  if (fVar13 <= 0.0) {
    fVar13 = 0.0;
  }
  *(float *)(unaff_RBX + 0xba) = *(float *)(unaff_RBX + 0xba) * fVar11;
  *(float *)((longlong)unaff_RBX + 0x5d4) = *(float *)((longlong)unaff_RBX + 0x5d4) * fVar11;
  *(float *)(unaff_RBX + 0xbb) = *(float *)(unaff_RBX + 0xbb) * fVar11;
  *(float *)((longlong)unaff_RBX + 0x5dc) = *(float *)((longlong)unaff_RBX + 0x5dc) * fVar11;
  *(float *)((longlong)unaff_RBX + 0x5fc) = fVar16 * *(float *)((longlong)unaff_RBX + 0x5fc);
  *(float *)(unaff_RBX + 0xbd) = fVar18 * *(float *)(unaff_RBX + 0xbd);
  *(float *)(unaff_RBX + 0xbc) = fVar11 * *(float *)(unaff_RBX + 0xbc);
  *(float *)((longlong)unaff_RBX + 0x5ec) = fVar19 * *(float *)((longlong)unaff_RBX + 0x5ec);
  *(float *)(unaff_RBX + 0xbe) = fVar20 * *(float *)(unaff_RBX + 0xbe);
  *(float *)(unaff_RBX + 0xbf) = param_6 * fVar11 * *(float *)(unaff_RBX + 0xbf);
  *(float *)((longlong)unaff_RBX + 0x60c) = fVar22;
  *(float *)(unaff_RBX + 0xc2) = param_42 * *(float *)(unaff_RBX + 0xc2);
  *(float *)(unaff_RBX + 0xc3) = fVar7;
  *(undefined4 *)((longlong)unaff_RBX + 0x61c) = param_44;
  *(undefined4 *)(unaff_RBX + 0xc4) = param_46;
  *(float *)((longlong)unaff_RBX + 0x614) = fVar9;
  *(bool *)((longlong)unaff_RBX + 0x652) = 1.1920929e-05 < param_48;
  *(float *)((longlong)unaff_RBX + 0x5cc) = fVar21 * *(float *)((longlong)unaff_RBX + 0x5cc);
  *(bool *)(unaff_RBX + 0xcb) = 1.1920929e-05 < param_50;
  *(float *)((longlong)unaff_RBX + 0x664) = fVar8;
  *(float *)(unaff_RBX + 0xcd) = fVar13;
  *(bool *)((longlong)unaff_RBX + 0x659) = 1.1920929e-05 < param_52;
  *(float *)((longlong)unaff_RBX + 0x5f4) =
       fVar17 * fVar16 * *(float *)((longlong)unaff_RBX + 0x5f4);
  *(float *)(unaff_RBX + 0xc0) = fVar14 * fVar15 * *(float *)(unaff_RBX + 0xc0);
  *(float *)(unaff_RBX + 0xc1) = fVar15 * *(float *)(unaff_RBX + 0xc1);
  *(float *)((longlong)unaff_RBX + 0x65c) = param_38;
  *(float *)((longlong)unaff_RBX + 0x604) =
       param_8 * fVar11 * *(float *)((longlong)unaff_RBX + 0x604);
  *(float *)(unaff_RBX + 0xcc) = fVar11;
  *(float *)(unaff_RBX + 199) = *(float *)(unaff_RBX + 199) * fVar11;
  *(float *)((longlong)unaff_RBX + 0x63c) = *(float *)((longlong)unaff_RBX + 0x63c) * fVar11;
  *(float *)(unaff_RBX + 200) = *(float *)(unaff_RBX + 200) * fVar11;
  *(float *)((longlong)unaff_RBX + 0x644) = *(float *)((longlong)unaff_RBX + 0x644) * fVar11;
  fVar9 = param_56;
  if (unaff_XMM8_Da < param_56) {
    fVar9 = unaff_XMM8_Da;
    unaff_XMM8_Da = param_56;
  }
  fVar11 = unaff_XMM9_Da;
  if (unaff_XMM10_Da < unaff_XMM9_Da) {
    fVar11 = unaff_XMM10_Da;
    unaff_XMM10_Da = unaff_XMM9_Da;
  }
  *(float *)(unaff_RBX + 0xce) = fVar9 * 0.017453292;
  *(float *)(unaff_RBX + 0xcf) = unaff_XMM12_Da * 0.017453292;
  *(float *)((longlong)unaff_RBX + 0x66c) = param_58 * 0.017453292;
  *(float *)((longlong)unaff_RBX + 0x674) = unaff_XMM8_Da * 0.017453292;
  *(float *)((longlong)unaff_RBX + 0x67c) = fVar11 * 0.017453292;
  *(float *)(unaff_RBX + 0xd0) = unaff_XMM10_Da * 0.017453292;
  if (0.0 <= in_XMM5_Da) {
    fVar9 = in_XMM5_Da + 0.5;
  }
  else {
    fVar9 = in_XMM5_Da - 0.5;
  }
  uVar5 = (unaff_RBX[1] + 0x1e2421a4798a328U >> 0x22 |
          (unaff_RBX[1] + 0x1e2421a4798a328U) * 0x40000000) ^ 0xe1379e3cb308170d;
  *(short *)(unaff_RBX + 0xca) = (short)(int)fVar9;
  cVar2 = func_0x000141c5d780(uVar5 >> 0x2b | uVar5 << 0x15,
                              CONCAT71((uint7)(uint3)(uVar1 >> 8),0x5d));
  if ((cVar2 != '\0') && (*(char *)((longlong)unaff_RBX + 0x654) != (char)unaff_EDI)) {
    fVar9 = 0.5;
    if (*(float *)((longlong)unaff_RBX + 0x444) <= 0.5) {
      fVar9 = *(float *)((longlong)unaff_RBX + 0x444);
    }
    fVar11 = 0.5;
    if (*(float *)(unaff_RBX + 0x8a) <= 0.5) {
      fVar11 = *(float *)(unaff_RBX + 0x8a);
    }
    *(float *)((longlong)unaff_RBX + 0x5a4) = fVar9;
    *(float *)(unaff_RBX + 0xb6) = fVar11;
    fVar9 = 2.0;
    if (*(float *)((longlong)unaff_RBX + 0x44c) <= 2.0) {
      fVar9 = *(float *)((longlong)unaff_RBX + 0x44c);
    }
    fVar11 = 2.0;
    if (*(float *)(unaff_RBX + 0x88) <= 2.0) {
      fVar11 = *(float *)(unaff_RBX + 0x88);
    }
    *(float *)((longlong)unaff_RBX + 0x5ac) = fVar9;
    *(float *)(unaff_RBX + 0xb4) = fVar11;
  }
  *(float *)(unaff_RBX + 0xaf) = unaff_XMM13_Da * *(float *)(unaff_RBX + 0xaf);
  *(float *)((longlong)unaff_RBX + 0x57c) = param_1 * *(float *)((longlong)unaff_RBX + 0x57c);
  *(float *)(unaff_RBX + 0xb0) = unaff_XMM15_Da * *(float *)(unaff_RBX + 0xb0);
  *(float *)((longlong)unaff_RBX + 0x584) = param_10 * *(float *)((longlong)unaff_RBX + 0x584);
  *(float *)(unaff_RBX + 0xb1) = param_12 * *(float *)(unaff_RBX + 0xb1);
  fVar9 = unaff_XMM6_Da * *(float *)((longlong)unaff_RBX + 0x58c);
  *(float *)((longlong)unaff_RBX + 0x58c) = fVar9;
  if (0 < (int)unaff_RBX[0x10f]) {
    puVar3 = (uint *)(unaff_RBX[0x10e] + 0x1c);
    do {
      if (*(uint *)((longlong)unaff_RBX + 0xe4) < *puVar3) goto LAB_140cbf3de;
      unaff_EDI = unaff_EDI + 1;
      puVar3 = puVar3 + 0xe;
    } while (unaff_EDI < (int)unaff_RBX[0x10f]);
  }
  fVar9 = (float)(**(code **)(*unaff_RBX + 0x68))(fVar9,0);
LAB_140cbf3de:
  func_0x000140ca9180(fVar9,(int)unaff_RBX[0xc2]);
  *(bool *)((longlong)unaff_RBX + 0x1a7b) = 1.1920929e-05 < param_54;
  if ((in_stack_00000340 != *(float *)(unaff_RBX + 0xcc)) &&
     (uVar5 = (unaff_RBX[1] + 0x1e2421a4798a328U >> 0x22 |
              (unaff_RBX[1] + 0x1e2421a4798a328U) * 0x40000000) ^ 0xe1379e3cb308170d,
     plVar4 = (longlong *)
              func_0x000140c28eb0((*(longlong *)((uVar5 >> 0x2b | uVar5 << 0x15) + 0x28) +
                                   0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914309),
     plVar4 != (longlong *)0x0)) {
    (**(code **)(*plVar4 + 0x18))(plVar4,0x11);
  }
  if ((in_stack_00000348 != *(float *)((longlong)unaff_RBX + 0x664)) &&
     (uVar5 = (unaff_RBX[1] + 0x1e2421a4798a328U >> 0x22 |
              (unaff_RBX[1] + 0x1e2421a4798a328U) * 0x40000000) ^ 0xe1379e3cb308170d,
     plVar4 = (longlong *)
              func_0x000140c28eb0((*(longlong *)((uVar5 >> 0x2b | uVar5 << 0x15) + 0x28) +
                                   0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914309),
     plVar4 != (longlong *)0x0)) {
    (**(code **)(*plVar4 + 0x18))(plVar4,0x12);
  }
  if ((short)unaff_RBX[0xca] != unaff_BP) {
    func_0x000142cbd190(unaff_RBX[0x35b]);
  }
  return;
}

