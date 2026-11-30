
// WARNING: Instruction at (ram,0x000140cc057a) overlaps instruction at (ram,0x000140cc0579)
// 
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Builds the mover physics command and dispatches it to the Domino character controller

void SubmitMoverPhysicsCommand(longlong *param_1)

{
  char *pcVar1;
  char cVar2;
  char *pcVar3;
  ulonglong uVar4;
  ulonglong *puVar5;
  undefined2 uVar6;
  uint uVar7;
  ulonglong uVar8;
  ulonglong uVar9;
  undefined8 *puVar10;
  undefined1 *puVar11;
  int iVar12;
  undefined8 unaff_RSI;
  undefined8 unaff_RDI;
  longlong unaff_R15;
  bool bVar13;
  byte bVar14;
  byte bVar15;
  undefined4 extraout_XMM0_Da;
  uint local_res8 [2];
  byte local_res10 [8];
  uint local_res18;
  undefined2 local_res1c;
  ulonglong local_res20;
  ulonglong in_stack_0000f030;
  undefined8 uStack_60;
  undefined1 auStack_58 [24];
  int iStack_40;
  int local_38;
  undefined4 uStack_34;
  float local_30;
  float fStack_2c;
  float fStack_28;
  float fStack_24;
  
  puVar10 = (undefined8 *)auStack_58;
  puVar11 = auStack_58;
  local_res18 = 0xffff0001;
  local_res1c = 0;
  uStack_60 = 0x140cc03f5;
  BuildMoverPhysicsCommand(param_1,&local_res18);
  local_res1c = *(undefined2 *)((longlong)param_1 + 0x23c);
  uVar4 = (param_1[1] + 0x1e2421a4798a328U >> 0x22 | (param_1[1] + 0x1e2421a4798a328U) * 0x40000000)
          ^ 0xe1379e3cb308170d;
  uStack_60 = 0x140cc042e;
  cVar2 = func_0x000141c5d780(uVar4 >> 0x2b | uVar4 << 0x15,0x5d);
  if (cVar2 != '\0') {
    local_res18 = local_res18 & 0xfffeffff;
  }
  uStack_60 = 0x140cc044d;
  func_0x000142cbd180(param_1[0x35b],&local_res18);
  uVar4 = (param_1[1] + 0x1e2421a4798a328U >> 0x22 | (param_1[1] + 0x1e2421a4798a328U) * 0x40000000)
          ^ 0xe1379e3cb308170d;
  uVar9 = uVar4 >> 0x2b | uVar4 << 0x15;
  uStack_60 = 0x140cc0478;
  func_0x000142018990(&local_38,&local_30,local_res10,local_res8);
  uVar4 = *(ulonglong *)(uVar9 + 0x110 + (ulonglong)local_res8[0] * 8);
  uVar8 = uVar4 & CONCAT44(fStack_2c,local_30);
  iVar12 = (int)((uVar4 & CONCAT44(uStack_34,local_38)) >> (local_res10[0] & 0x3f));
  uVar8 = uVar8 - (uVar8 >> 1 & 0x5555555555555555);
  uVar4 = (uVar8 >> 2 & 0x3333333333333333) + (uVar8 & 0x3333333333333333);
  uVar4 = *(ulonglong *)
           (*(longlong *)(uVar9 + 0x80) +
           ((((uVar4 >> 4) + uVar4 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + uVar9)) * 8);
  puVar5 = &local_res20;
  bVar15 = 0;
  uVar8 = ((uVar4 >> 0x38 | uVar4 << 8) + 0x4d79452d486f9431 ^
           *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
          (ulonglong)DAT_1438480f3;
  bVar14 = (longlong)uVar8 < 0;
  bVar13 = uVar8 == 0;
  uStack_60 = 0x140cc055b;
  local_res20 = uVar8;
  pcVar3 = (char *)func_0x000140543440();
  uVar7 = (uint)uVar8;
  uVar4 = local_res20;
  if (bVar13 || bVar15 != bVar14) {
    cVar2 = (char)(uVar8 >> 8);
    uVar6 = (undefined2)uVar8;
    if ((bool)(bVar13 & 1U) || cVar2 < '\0' != (bool)(bVar14 & 1)) {
      puVar11 = auStack_58;
      if ((bool)(bVar13 & 1U) || cVar2 < '\0' != (bool)(bVar14 & 1)) goto code_r0x000140cc05a0;
      *pcVar3 = *pcVar3 + (char)pcVar3;
    }
    else {
      iVar12 = iVar12 + 0x85bdebc;
      uVar6 = CONCAT11(-cVar2,(char)uVar8);
      if (!SBORROW1('\0',cVar2)) {
                    // WARNING: Subroutine does not return
        uStack_60 = 0x140cc952c;
        FUN_140567590(extraout_XMM0_Da,*(undefined1 *)(uVar9 + 8 + unaff_R15));
      }
    }
    uVar7 = (uint)CONCAT62((int6)(uVar8 >> 0x10),uVar6);
    uStack_60 = 0x140cc057e;
    func_0x000140cc24fc();
    iVar12 = iVar12 + 0xf7f90f8;
code_r0x000140cc0586:
    uStack_60 = 0x140cc058b;
    pcVar3 = (char *)func_0x000140cc180a();
    puVar10 = &uStack_60;
    uStack_60 = 6;
    if (0x3e < uVar7 || uVar7 - 0x3f == 0) {
      pcVar1 = pcVar3 + -0x47;
      *pcVar1 = *pcVar1;
      iRam0ff301e2421a4798 = (int)pcVar3;
      local_38 = local_38 + iRam0ff301e2421a4798 + (uint)(*pcVar1 < '\0');
      uVar4 = (ulonglong)(uVar7 - 0x3f) + (longlong)puVar5;
      uVar4 = (uVar4 >> 0x22 | uVar4 * 0x40000000) ^ 0xe1379e3cb308170d;
      uVar4 = uVar4 >> 0x2b | uVar4 << 0x15;
      iStack_40 = iRam0ff301e2421a4798;
      FUN_140ce97e0(&stack0xfffffffffffffff0,uVar4,
                    (*(longlong *)(uVar4 + 0x28) + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) +
                    0xb9e8ebfc25914309,param_1 + 0x21a);
      local_30 = *(float *)(param_1 + 0x228);
      fStack_2c = *(float *)((longlong)param_1 + 0x1144);
      fStack_28 = *(float *)(param_1 + 0x229);
      fStack_24 = *(float *)((longlong)param_1 + 0x114c);
      FUN_140ca5c50(param_1,&local_30);
      func_0x000140ca75b0(param_1,&stack0xffffffffffffffe0,param_1 + 0x21a);
      local_30 = local_30 + (float)unaff_RDI;
      fStack_2c = fStack_2c + (float)((ulonglong)unaff_RDI >> 0x20);
      fStack_28 = fStack_28 + (float)unaff_RSI;
      fStack_24 = fStack_24 + (float)((ulonglong)unaff_RSI >> 0x20);
      SetCharacterControllerVelocity(param_1[0x35b],&stack0xffffffffffffffe0);
      (**(code **)(*param_1 + 0x98))(param_1);
      FUN_140ce9c00(&stack0xfffffffffffffff0);
                    // WARNING: Subroutine does not return
      FUN_1426c3d40(in_stack_0000f030 ^ (ulonglong)&uStack_60);
    }
    iVar12 = iVar12 + 0x10806f3d;
  }
  else {
    if (bVar13 || bVar15 != bVar14) goto code_r0x000140cc0586;
    if (!bVar13 && bVar15 == bVar14) {
      if (!bVar13 && bVar15 == bVar14) goto code_r0x000140cc05a0;
      *pcVar3 = *pcVar3 + (char)pcVar3;
      goto code_r0x000140cc0586;
    }
  }
  *(int *)((longlong)puVar5 + 0x448b48ce) = *(int *)((longlong)puVar5 + 0x448b48ce) + 0x4cf7e8f3;
  uVar4 = (ulonglong)pcVar3 & 0xffffffffffffff78;
  puVar11 = (undefined1 *)puVar10;
code_r0x000140cc05a0:
  uVar4 = (uVar4 << 0x2b | uVar4 >> 0x15) & (longlong)-iVar12;
  if (uVar4 != 0) {
    uVar6 = *(undefined2 *)((longlong)param_1 + 0x23c);
    *(undefined8 *)(puVar11 + -8) = 0x140cc05c4;
    FUN_1420163b0(uVar4,uVar6);
  }
  return;
}

