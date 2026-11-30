
ulonglong FUN_142cc4f50(undefined8 *param_1,longlong param_2,int param_3,int param_4)

{
  longlong *plVar1;
  char cVar2;
  undefined1 uVar3;
  char cVar4;
  char cVar5;
  uint uVar6;
  undefined8 uVar7;
  ulonglong uVar8;
  int iVar9;
  int iVar10;
  longlong lVar11;
  longlong lVar12;
  longlong lVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  
  *(int *)((longlong)param_1 + 0x14) = param_3;
  *(int *)(param_1 + 4) = param_4;
  lVar13 = (longlong)param_3 * 0xc0 + *(longlong *)(param_2 + 0x2b8);
  cVar2 = *(char *)(lVar13 + 0x20);
  lVar12 = (longlong)param_4 * 0xc0 + *(longlong *)(param_2 + 0x2b8);
  uVar3 = *(undefined1 *)(lVar12 + 0x20);
  *(undefined1 *)((longlong)param_1 + 0x51) = 1;
  *(undefined1 *)((longlong)param_1 + 0x52) = 0;
  if ((*(char *)(lVar13 + 0xb1) != '\0') || (*(char *)(lVar12 + 0xb1) != '\0')) {
    *(undefined1 *)((longlong)param_1 + 0x51) = 0;
  }
  param_1[6] = 0;
  *(undefined4 *)(param_1 + 7) = 0;
  *(float *)(param_1 + 8) = SQRT(*(float *)(lVar12 + 100) * *(float *)(lVar13 + 100));
  fVar17 = *(float *)(lVar12 + 0x68) + *(float *)(lVar13 + 0x68);
  fVar14 = 0.0;
  if ((0.0 <= fVar17) && (fVar14 = fVar17, 1.0 <= fVar17)) {
    fVar14 = 1.0;
  }
  *(float *)((longlong)param_1 + 0x44) = fVar14;
  fVar14 = *(float *)(lVar12 + 0x6c);
  fVar17 = *(float *)(lVar13 + 0x6c);
  fVar15 = (float)func_0x000142cb8b30(lVar12);
  fVar16 = (float)func_0x000142cb8b30(lVar13,param_2);
  if (fVar16 <= fVar15) {
    fVar16 = fVar15;
  }
  *(float *)(param_1 + 9) = fVar16 * SQRT(fVar14 * fVar17);
  cVar4 = *(char *)(lVar13 + 0xb0);
  cVar5 = *(char *)(lVar12 + 0xb0);
  *(undefined4 *)((longlong)param_1 + 0x4c) = 0xffffffff;
  if ((cVar4 == '\x02') || (cVar5 == '\x02')) {
    *(undefined1 *)((longlong)param_1 + 0x51) = 0;
  }
  else if ((*(char *)((longlong)*(int *)(lVar12 + 0x50) * 0x1c0 + 0x1ae +
                     *(longlong *)(param_2 + 0x288)) != '\0') ||
          (*(char *)((longlong)*(int *)(lVar13 + 0x50) * 0x1c0 + 0x1ae +
                    *(longlong *)(param_2 + 0x288)) != '\0')) {
    *(undefined4 *)((longlong)param_1 + 0x4c) = *(undefined4 *)(param_2 + 0x49c);
    iVar9 = *(int *)(param_2 + 0x498);
    if (*(int *)(param_2 + 0x49c) == iVar9) {
      iVar9 = iVar9 + (iVar9 >> 1);
      if (iVar9 < 2) {
        iVar9 = 2;
      }
      *(int *)(param_2 + 0x498) = iVar9;
      uVar7 = func_0x000142cadee0(iVar9 * 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(uVar7,*(undefined8 *)(param_2 + 0x490),(longlong)*(int *)(param_2 + 0x49c) << 2)
      ;
    }
    *(undefined4 *)(*(longlong *)(param_2 + 0x490) + (longlong)*(int *)(param_2 + 0x49c) * 4) =
         *(undefined4 *)((longlong)param_1 + 0xc);
    *(int *)(param_2 + 0x49c) = *(int *)(param_2 + 0x49c) + 1;
  }
  *(undefined4 *)(param_1 + 1) = 0;
  *param_1 = 0xffffffffffffffff;
  if ((byte)(cVar2 - 3U) < 2) {
    plVar1 = (longlong *)(param_2 + 0x378);
    *(undefined1 *)(param_1 + 10) = 1;
    if (*(int *)(param_2 + 0x38c) == -1) {
      iVar9 = *(int *)(param_2 + 900) / 2 + *(int *)(param_2 + 900);
      if (iVar9 < 2) {
        iVar9 = 2;
      }
      uVar7 = func_0x000142cadee0(iVar9 << 6,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      FUN_142efe950(uVar7,0,(longlong)iVar9 << 6);
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(uVar7,*plVar1,(longlong)*(int *)(param_2 + 900) << 6);
    }
    iVar9 = *(int *)(param_2 + 0x38c);
    lVar11 = (longlong)iVar9 * 0x40;
    uVar6 = *(uint *)(*plVar1 + lVar11);
    uVar8 = (ulonglong)uVar6;
    *(uint *)(param_2 + 0x38c) = uVar6;
    *(int *)(*plVar1 + lVar11) = iVar9;
    *(int *)(param_2 + 0x380) = *(int *)(param_2 + 0x380) + 1;
    iVar10 = iVar9 + 1;
    if (iVar9 + 1 < *(int *)(param_2 + 0x388)) {
      iVar10 = *(int *)(param_2 + 0x388);
    }
    *(int *)(param_2 + 0x388) = iVar10;
    *(int *)((longlong)param_1 + 0x3c) = iVar9;
    if (iVar9 == -1) goto LAB_142cc52ca;
    func_0x000142cfa900(*plVar1 + lVar11);
  }
  else {
    *(undefined1 *)(param_1 + 10) = 0;
    uVar8 = FUN_142cc4dc0(param_2 + 0x360);
    iVar9 = (int)uVar8;
    *(int *)((longlong)param_1 + 0x3c) = iVar9;
    if (iVar9 == -1) {
LAB_142cc52ca:
      return uVar8 & 0xffffffffffffff00;
    }
    func_0x000142cfdc70(*(longlong *)(param_2 + 0x360) + (longlong)iVar9 * 0x18,cVar2,uVar3);
  }
  *(undefined4 *)(param_1 + 3) = 0xffffffff;
  iVar9 = *(int *)((longlong)param_1 + 0xc) * 2;
  *(undefined4 *)((longlong)param_1 + 0x1c) = *(undefined4 *)(lVar13 + 0x48);
  *(int *)(lVar13 + 0x48) = iVar9;
  uVar6 = *(uint *)((longlong)param_1 + 0x1c);
  if (uVar6 != 0xffffffff) {
    *(int *)(((longlong)(int)uVar6 >> 1) * 0x58 + ((ulonglong)(uVar6 & 1) + 2) * 0xc +
            *(longlong *)(param_2 + 0x348)) = iVar9;
  }
  *(int *)(lVar13 + 0x4c) = *(int *)(lVar13 + 0x4c) + 1;
  *(undefined4 *)((longlong)param_1 + 0x24) = 0xffffffff;
  iVar9 = *(int *)((longlong)param_1 + 0xc) * 2 + 1;
  *(undefined4 *)(param_1 + 5) = *(undefined4 *)(lVar12 + 0x48);
  *(int *)(lVar12 + 0x48) = iVar9;
  uVar6 = *(uint *)(param_1 + 5);
  lVar13 = (longlong)(int)uVar6;
  if (uVar6 != 0xffffffff) {
    lVar11 = lVar13 >> 1;
    lVar13 = *(longlong *)(param_2 + 0x348);
    *(int *)(lVar11 * 0x58 + ((ulonglong)(uVar6 & 1) + 2) * 0xc + lVar13) = iVar9;
  }
  *(int *)(lVar12 + 0x4c) = *(int *)(lVar12 + 0x4c) + 1;
  *(short *)(param_1 + 2) = *(short *)(param_1 + 2) + 1;
  return CONCAT71((int7)((ulonglong)lVar13 >> 8),1);
}

