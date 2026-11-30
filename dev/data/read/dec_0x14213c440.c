
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* The node-type-2 build: copies collision params converts the model's brush tree to a mesh thickens
   it into a cell entry creates the body and finalises */

void GeometryBuild(longlong *param_1)

{
  longlong *plVar1;
  short sVar2;
  undefined4 uVar3;
  longlong lVar4;
  undefined8 *puVar5;
  longlong *plVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  char cVar11;
  short *psVar12;
  int *piVar13;
  undefined4 *puVar14;
  longlong lVar15;
  ulonglong uVar16;
  int iVar17;
  undefined8 *puVar18;
  undefined1 auVar19 [16];
  float fVar20;
  float fVar21;
  undefined1 auStack_228 [32];
  undefined8 *puStack_208;
  undefined4 uStack_200;
  longlong *plStack_1f8;
  longlong *plStack_1f0;
  longlong *plStack_1e8;
  undefined1 auStack_1d8 [16];
  undefined4 uStack_1c8;
  undefined4 uStack_1c4;
  undefined4 uStack_1c0;
  undefined4 uStack_1bc;
  undefined4 uStack_1b8;
  undefined4 uStack_1b4;
  undefined4 uStack_1b0;
  undefined4 uStack_1ac;
  ushort auStack_198 [4];
  undefined8 uStack_190;
  undefined4 uStack_188;
  undefined4 *puStack_170;
  longlong *plStack_168;
  undefined4 uStack_160;
  undefined8 local_128;
  undefined8 uStack_120;
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined1 uStack_108;
  undefined8 uStack_104;
  undefined4 uStack_fc;
  undefined4 uStack_f8;
  undefined4 uStack_f4;
  undefined4 uStack_f0;
  undefined2 uStack_ec;
  undefined1 uStack_ea;
  undefined8 uStack_e8;
  longlong lStack_e0;
  float fStack_d8;
  float fStack_d4;
  undefined8 uStack_d0;
  ulonglong local_c8;
  
  local_c8 = _DAT_143ac5f40 ^ (ulonglong)auStack_228;
  (**(code **)(*param_1 + 0x28))();
  *(byte *)((longlong)param_1 + 0xac) = *(byte *)((longlong)param_1 + 0xac) | 2;
  if ((_DAT_14414e45c != 2) || ((char)param_1[0xf] == '\0')) {
    lVar15 = *(longlong *)(param_1[0x10] + 0x38);
    uVar16 = *(longlong *)(param_1[0x10] + 8) + 0x1e2421a4798a328;
    uVar16 = (uVar16 >> 0x22 | uVar16 * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar16 = uVar16 >> 0x2b | uVar16 << 0x15;
    if (lVar15 != 0) {
      func_0x000141b5cfb0(lVar15,auStack_198,(longlong)param_1 + 0xaa);
      *(ushort *)(param_1 + 0x15) = auStack_198[0] & 0x7fff;
      if ((*(longlong *)(lVar15 + 0x40) != 0) &&
         (lVar15 = *(longlong *)(*(longlong *)(lVar15 + 0x40) + 0x48), lVar15 != 0)) {
        param_1[0x12] = *(longlong *)(lVar15 + 0xf0);
        psVar12 = (short *)func_0x00014202f800(*(undefined8 *)(param_1[0x11] + 0x250),auStack_1d8);
        sVar2 = *psVar12;
        *(short *)((longlong)param_1 + 0x9c) = sVar2;
        if (sVar2 != -1) {
          piVar13 = *(int **)(lVar15 + 0x98) + 2;
          if (*(longlong *)(lVar15 + 0xa0) != 1) {
            piVar13 = *(int **)(lVar15 + 0x98);
          }
          if (*piVar13 != 0) {
            lVar4 = param_1[0x11];
            uVar7 = *(undefined8 *)(lVar4 + 0xd0);
            uVar8 = *(undefined8 *)(lVar4 + 0xd8);
            fVar20 = *(float *)(lVar4 + 0xe0);
            uVar9 = *(undefined8 *)(lVar4 + 0xf0);
            uVar10 = *(undefined8 *)(lVar4 + 0xf8);
            if (*(longlong *)(lVar4 + 0x298) != 0) {
                    /* WARNING: Subroutine does not return */
              FUN_141ffab90(lVar4,&uStack_1c8);
            }
            if (fVar20 < 1.0) {
              fStack_d8 = *(float *)(uVar16 + 0x18);
              fStack_d4 = *(float *)(uVar16 + 0x1c);
              uStack_d0 = *(undefined8 *)(uVar16 + 0x20);
              cVar11 = func_0x0001407ba840(&fStack_d8,&DAT_144188128);
              if (cVar11 == '\0') {
                func_0x000141bb8e80(&uStack_1c8);
                FUN_141c5bc40(&fStack_d8,&uStack_1c8);
                func_0x000141bb8ea0(&uStack_1c8);
              }
              fVar20 = 1.0;
            }
            GeometryCopyParams(param_1 + 1,lVar15,fVar20);
            if ((char)param_1[0xf] == '\0') {
              *(undefined1 *)((longlong)param_1 + 0x34) = 0;
              *(undefined4 *)(param_1 + 7) = 0;
            }
            puVar14 = (undefined4 *)FUN_142136010(param_1 + 0x21);
            func_0x000142cec9e0(&uStack_1c8);
            puVar5 = *(undefined8 **)(lVar15 + 0x98);
            puVar18 = puVar5 + 1;
            if (*(longlong *)(lVar15 + 0xa0) != 1) {
              puVar18 = puVar5;
              puVar5 = puVar5 + 1;
            }
            fVar21 = 0.0;
            uStack_d0 = 0;
            fStack_d8 = fVar20;
            fStack_d4 = fVar20;
            FUN_142ced620(&uStack_1c8,*puVar5,*(undefined4 *)puVar18,&fStack_d8);
            FUN_142ced990(&uStack_1c8);
            *puVar14 = uStack_1c8;
            puVar14[1] = uStack_1c4;
            puVar14[2] = uStack_1c0;
            puVar14[3] = uStack_1bc;
            puVar14[4] = uStack_1b8;
            puVar14[5] = uStack_1b4;
            puVar14[6] = uStack_1b0;
            puVar14[7] = uStack_1ac;
            func_0x000142ceca00(&uStack_190);
            plVar6 = param_1 + 0x3a;
            uStack_160 = 1;
            puStack_170 = puVar14;
            plStack_168 = plVar6;
            BrushTreeToMesh(&uStack_190,&puStack_170);
            MeshToColliderFaces(puVar14 + 8,&uStack_190,(int)param_1[4],
                                *(undefined2 *)((longlong)param_1 + 10));
            iVar17 = 0;
            if (0 < (int)puVar14[0x10]) {
              lVar15 = 0;
              do {
                iVar17 = iVar17 + 1;
                *(short *)(lVar15 + 0x18 + *(longlong *)(puVar14 + 0xc)) = (short)param_1[0x15];
                *(undefined2 *)(lVar15 + 0x1a + *(longlong *)(puVar14 + 0xc)) =
                     *(undefined2 *)((longlong)param_1 + 0xaa);
                lVar15 = lVar15 + 0x20;
              } while (iVar17 < (int)puVar14[0x10]);
            }
            uStack_200 = (undefined4)param_1[4];
            plStack_1f0 = param_1 + 0x29;
            plStack_1f8 = param_1 + 0xc;
            puStack_208 = &uStack_190;
            plStack_1e8 = plVar6;
            FUN_142139080(param_1 + 0x1f,puVar14 + 0x14,puVar14 + 0x16,puVar14 + 0x17);
            FUN_141c66b30(param_1 + 0x40,uStack_190,uStack_188);
            fVar20 = *(float *)(param_1 + 0x42) * *(float *)(param_1 + 0x42) +
                     *(float *)(param_1 + 4) * *(float *)(param_1 + 4);
            if (1.17549435e-36 < fVar20) {
              auVar19 = rsqrtss(ZEXT416((uint)fVar20),ZEXT416((uint)fVar20));
              fVar21 = auVar19._0_4_;
              fVar21 = fVar20 * (3.0 - fVar20 * fVar21 * fVar21) * fVar21 * 0.5;
            }
            *(float *)(param_1 + 0x42) = fVar21;
            FUN_142ced930(&uStack_190,plVar6);
            lStack_e0 = param_1[0x11];
            uStack_108 = 2;
            uStack_104 = 0;
            uStack_fc = 0x3f800000;
            uStack_f8 = 0x3f800000;
            uStack_f4 = 0xffffffff;
            uStack_f0 = 0x10101;
            uStack_ec = 0;
            uStack_e8 = 0;
            uStack_ea = 1;
            local_128 = uVar9;
            uStack_120 = uVar10;
            uStack_118 = uVar7;
            uStack_110 = uVar8;
            lVar15 = OwnerCreateBody(*(undefined2 *)((longlong)param_1 + 0x9c),&local_128);
            param_1[0x14] = lVar15;
            GeometryFinalize(param_1);
            *(undefined4 *)(param_1 + 0x44) = 1;
            *(undefined4 *)((longlong)param_1 + 0x224) = 1;
            FUN_142000120(param_1[0x11],1);
            func_0x000141fffe20(param_1[0x11]);
            lVar15 = param_1[0x11];
            plVar6 = *(longlong **)(lVar15 + 600);
            *(int *)(lVar15 + 0x1e4) = *(int *)(lVar15 + 0x1e4) + 1;
            if ((((char)plVar6[6] != '\0') && ((*(byte *)(lVar15 + 0x248) & 1) == 0)) &&
               ((*(ulonglong *)(lVar15 + 0x230) & 0x800000000000000) != 0)) {
              if (*(int *)(lVar15 + 0x214) != *(int *)((longlong)plVar6 + 0x24)) {
                LOCK();
                plVar1 = plVar6 + 3;
                lVar4 = *plVar1;
                *(int *)plVar1 = (int)*plVar1 + 1;
                UNLOCK();
                uVar3 = *(undefined4 *)((longlong)plVar6 + 0x24);
                *(int *)(lVar15 + 0x210) = (int)lVar4;
                *(undefined4 *)(lVar15 + 0x214) = uVar3;
                *(longlong *)(*plVar6 + (longlong)(int)lVar4 * 8) = lVar15;
              }
              if (*(int *)(lVar15 + 0x21c) != (int)plVar6[5]) {
                LOCK();
                piVar13 = (int *)((longlong)plVar6 + 0x1c);
                iVar17 = *piVar13;
                *piVar13 = *piVar13 + 1;
                UNLOCK();
                lVar4 = plVar6[5];
                *(int *)(lVar15 + 0x218) = iVar17;
                *(int *)(lVar15 + 0x21c) = (int)lVar4;
                *(longlong *)(plVar6[1] + (longlong)iVar17 * 8) = lVar15;
              }
              if (*(int *)(lVar15 + 0x224) != *(int *)((longlong)plVar6 + 0x2c)) {
                LOCK();
                plVar1 = plVar6 + 4;
                lVar4 = *plVar1;
                *(int *)plVar1 = (int)*plVar1 + 1;
                UNLOCK();
                *(undefined4 *)(lVar15 + 0x224) = *(undefined4 *)((longlong)plVar6 + 0x2c);
                *(int *)(lVar15 + 0x220) = (int)lVar4;
                *(longlong *)(plVar6[2] + (longlong)(int)lVar4 * 8) = lVar15;
              }
            }
          }
        }
      }
    }
  }
                    /* WARNING: Subroutine does not return */
  FUN_1426c3d40(local_c8 ^ (ulonglong)auStack_228);
}

