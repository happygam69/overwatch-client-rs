
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_14210bac0(float *param_1,longlong param_2,longlong param_3,longlong param_4,float *param_5,
                  undefined1 (*param_6) [16])

{
  longlong lVar1;
  longlong lVar2;
  longlong lVar3;
  float fVar4;
  float fVar5;
  undefined1 auVar6 [16];
  char cVar7;
  short sVar8;
  int *piVar9;
  undefined8 *puVar10;
  undefined8 *puVar11;
  longlong *plVar12;
  short sVar13;
  float *pfVar14;
  longlong lVar15;
  undefined1 auVar16 [16];
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar23;
  float fVar24;
  undefined1 auVar22 [16];
  undefined1 auStack_208 [32];
  undefined2 local_1e8;
  undefined4 local_1d8 [4];
  undefined8 local_1c8;
  undefined8 uStack_1c0;
  undefined1 (*local_1b8) [16];
  float *local_1b0;
  float *local_1a8;
  longlong local_1a0;
  float local_198;
  float fStack_194;
  float fStack_190;
  float fStack_18c;
  float local_188;
  float fStack_184;
  float fStack_180;
  float fStack_17c;
  float local_178;
  float fStack_174;
  float fStack_170;
  float fStack_16c;
  undefined8 local_168;
  undefined8 uStack_160;
  undefined8 local_158;
  undefined8 local_150;
  undefined8 uStack_148;
  undefined4 local_140;
  float local_138;
  float fStack_134;
  float fStack_130;
  float fStack_12c;
  float local_128;
  undefined4 local_124;
  undefined1 local_118 [16];
  undefined8 local_108;
  undefined8 uStack_100;
  undefined8 local_f8;
  undefined8 uStack_f0;
  undefined8 local_e8;
  undefined8 local_e0;
  undefined8 local_d8;
  undefined4 local_d0;
  undefined4 local_cc;
  ulonglong local_c8;
  
  auVar6 = _DAT_142fa62f0;
  local_c8 = _DAT_143ac5f40 ^ (ulonglong)auStack_208;
  lVar1 = *(longlong *)(param_2 + 0xe8);
  local_1b0 = param_5;
  local_1b8 = param_6;
  local_1a8 = param_1;
  if ((lVar1 != 0) && (lVar2 = *(longlong *)(lVar1 + 0x28), lVar2 != 0)) {
    lVar15 = 0;
    sVar13 = 0;
    if (*(longlong *)(lVar1 + 8) != 0) {
      sVar13 = *(short *)(*(longlong *)(lVar1 + 8) + 0x66);
    }
    piVar9 = *(int **)(lVar2 + 0x140) + 2;
    if (*(longlong *)(lVar2 + 0x148) != 1) {
      piVar9 = *(int **)(lVar2 + 0x140);
    }
    lVar3 = (longlong)*piVar9;
    if (0 < *piVar9) {
      do {
        local_1a0 = lVar3;
        puVar11 = (undefined8 *)0x0;
        if (*(longlong *)(lVar2 + 0x148) == 0) {
          *(undefined8 *)(lVar2 + 0x148) = 1;
          puVar10 = Alloc(0x10,0);
          if (puVar10 != (undefined8 *)0x0) {
            *puVar10 = 0;
            puVar10[1] = 0;
            puVar11 = puVar10;
          }
          *(undefined8 **)(lVar2 + 0x140) = puVar11;
        }
        plVar12 = *(longlong **)(lVar2 + 0x140);
        if (*(longlong *)(lVar2 + 0x148) != 1) {
          plVar12 = *(longlong **)(lVar2 + 0x140) + 1;
        }
        lVar3 = *(longlong *)(*plVar12 + lVar15 * 8);
        if ((*(int *)(lVar3 + 0x20) == 0) && (*(longlong *)(lVar3 + 8) != 0)) {
          local_158 = 0;
          local_140 = 0;
          local_168 = 0;
          uStack_160 = 0;
          local_150 = 0;
          uStack_148 = 0;
          func_0x000141b53af0(&local_168);
          local_108 = 0x3f8000003f800000;
          uStack_100 = 0x3f8000003f800000;
          local_e8 = 0;
          local_f8 = 0;
          uStack_f0 = 0;
          local_e0 = 0;
          local_d8 = 0;
          local_d0 = 0;
          local_118 = auVar6;
          local_cc = 0xffffffff;
          MeshShapeFill(local_118,&local_168,0x3f800000);
          local_124 = 0xffffffff;
          auVar22 = divps(auVar6,*local_1b8);
          fVar21 = *local_1b0;
          fVar4 = local_1b0[1];
          fVar5 = local_1b0[2];
          local_128 = (float)(auVar22._0_4_ & -(uint)(1.17549435e-35 < ABS(*(float *)*local_1b8)));
          fVar23 = (float)(auVar22._4_4_ & -(uint)(1.17549435e-35 < ABS(*(float *)(*local_1b8 + 4)))
                          );
          fVar24 = (float)(auVar22._8_4_ & -(uint)(1.17549435e-35 < ABS(*(float *)(*local_1b8 + 8)))
                          );
          fVar17 = fVar21 * fVar21;
          auVar16._4_4_ = fVar17;
          auVar16._0_4_ = fVar17;
          auVar16._8_4_ = fVar17;
          auVar16._12_4_ = fVar17;
          fVar17 = fVar4 * fVar4 + fVar17 + fVar5 * fVar5;
          fVar18 = *local_1a8 - local_1b0[0xc];
          fVar19 = local_1a8[1] - local_1b0[0xd];
          fVar20 = local_1a8[2] - local_1b0[0xe];
          auVar16 = rcpss(auVar16,ZEXT416((uint)fVar17));
          fStack_190 = (2.0 - fVar17 * auVar16._0_4_) * auVar16._0_4_;
          local_198 = (fVar19 * fVar4 + fVar18 * fVar21 + fVar20 * fVar5) * fStack_190;
          fVar21 = (local_1b0[5] * fVar19 + local_1b0[4] * fVar18 + local_1b0[6] * fVar20) *
                   fStack_190;
          fStack_190 = (local_1b0[9] * fVar19 + local_1b0[8] * fVar18 + local_1b0[10] * fVar20) *
                       fStack_190;
          local_138 = local_198 * local_128;
          fStack_134 = fVar21 * fVar23;
          fStack_130 = fStack_190 * fVar24;
          fStack_12c = fStack_18c *
                       (float)(auVar22._12_4_ &
                              -(uint)(1.17549435e-35 < ABS(*(float *)(*local_1b8 + 0xc))));
          if (local_128 <= fVar23) {
            local_128 = fVar23;
          }
          if (local_128 <= fVar24) {
            local_128 = fVar24;
          }
          local_128 = local_128 * local_1a8[4];
          fStack_194 = fVar21;
          if ((*(int *)(lVar3 + 0x24) != 0) && (*(longlong *)(lVar1 + 8) != 0)) {
            pfVar14 = (float *)&DAT_143a19b50;
            sVar8 = FUN_141b3b000(*(longlong *)(lVar1 + 8),*(int *)(lVar3 + 0x24),fStack_190,fVar21)
            ;
            if (sVar8 != -1) {
              if (sVar8 < sVar13) {
                if (param_3 != 0) {
                  pfVar14 = (float *)((longlong)sVar8 * 0x40 + param_3);
                }
              }
              else if (param_4 != 0) {
                pfVar14 = (float *)((longlong)((int)sVar8 - (int)sVar13) * 0x40 + param_4);
              }
            }
            fVar21 = *pfVar14;
            fVar4 = pfVar14[1];
            fVar5 = pfVar14[2];
            local_1c8 = CONCAT44(fStack_134,local_138);
            uStack_1c0 = CONCAT44(fStack_12c,fStack_130);
            fVar17 = fVar21 * fVar21;
            auVar22._4_4_ = fVar17;
            auVar22._0_4_ = fVar17;
            auVar22._8_4_ = fVar17;
            auVar22._12_4_ = fVar17;
            fVar17 = fVar4 * fVar4 + fVar17 + fVar5 * fVar5;
            local_138 = local_138 - pfVar14[0xc];
            fStack_134 = fStack_134 - pfVar14[0xd];
            fStack_130 = fStack_130 - pfVar14[0xe];
            auVar16 = rcpss(auVar22,ZEXT416((uint)fVar17));
            fStack_180 = (2.0 - fVar17 * auVar16._0_4_) * auVar16._0_4_;
            local_188 = (fVar4 * fStack_134 + fVar21 * local_138 + fVar5 * fStack_130) * fStack_180;
            fVar21 = (pfVar14[5] * fStack_134 + pfVar14[4] * local_138 + pfVar14[6] * fStack_130) *
                     fStack_180;
            fStack_180 = (pfVar14[9] * fStack_134 + pfVar14[8] * local_138 +
                         pfVar14[10] * fStack_130) * fStack_180;
            fStack_12c = fStack_17c;
            fStack_184 = fVar21;
            local_138 = local_188;
            fStack_134 = fVar21;
            fStack_130 = fStack_180;
          }
          local_1e8 = 0x40;
          local_1d8[0] = 1;
          local_178 = local_128;
          fStack_174 = local_128;
          fStack_170 = local_128;
          fStack_16c = local_128;
          cVar7 = FUN_142caf6c0(local_118,&local_138,local_1d8,fVar21);
          if (cVar7 != '\0') break;
        }
        lVar15 = lVar15 + 1;
        lVar3 = local_1a0;
      } while (lVar15 < local_1a0);
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_c8 ^ (ulonglong)auStack_208);
}

