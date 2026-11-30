
// WARNING: Control flow encountered bad instruction data
// WARNING: Instruction at (ram,0x000140653ce7) overlaps instruction at (ram,0x000140653ce5)
// 
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140653bb0(longlong param_1,longlong *param_2)

{
  undefined8 uVar1;
  int iVar2;
  ulonglong uVar3;
  char *pcVar4;
  byte *pbVar5;
  longlong lVar6;
  undefined8 uVar7;
  undefined4 *puVar8;
  uint uVar9;
  undefined1 unaff_BL;
  longlong *plVar10;
  undefined8 *puVar11;
  undefined1 *puVar12;
  undefined4 *unaff_RBP;
  longlong unaff_RSI;
  longlong *plVar13;
  ulonglong uVar14;
  int iVar15;
  longlong unaff_R14;
  byte bVar16;
  char cVar17;
  char cVar18;
  undefined4 unaff_retaddr;
  undefined4 uStackX_8;
  ulonglong local_res10;
  uint local_res18 [2];
  byte local_res20 [8];
  undefined8 uStack_78;
  longlong lStack_70;
  longlong *plStack_68;
  undefined1 *puStack_60;
  undefined1 auStack_58 [32];
  ulonglong local_38;
  ulonglong local_30;
  
  puVar11 = (undefined8 *)auStack_58;
  puVar12 = auStack_58;
  puStack_60 = (undefined1 *)0x140653bd8;
  func_0x000140c7b380(&local_38,&local_30,local_res20,local_res18);
  local_30 = param_2[(ulonglong)local_res18[0] + 0x22] & local_30;
  plVar13 = (longlong *)
            ((param_2[(ulonglong)local_res18[0] + 0x22] & local_38) >> (local_res20[0] & 0x3f));
  local_30 = local_30 - (local_30 >> 1 & 0x5555555555555555);
  uVar3 = (local_30 >> 2 & 0x3333333333333333) + (local_30 & 0x3333333333333333);
  uVar3 = *(ulonglong *)
           (param_2[0x10] +
           ((((uVar3 >> 4) + uVar3 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res18[0] + 0x130 + (longlong)param_2)) * 8);
  bVar16 = false;
  cVar18 = '\0';
  local_res10 = ((uVar3 >> 0x38 | uVar3 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
  cVar17 = (longlong)local_res10 < 0;
  puStack_60 = (undefined1 *)0x140653cbb;
  pcVar4 = (char *)func_0x000140543440(&local_res10);
  if (cVar18 == cVar17) {
    if (cVar18 == cVar17) {
      if (cVar18 == cVar17) goto LAB_140653cf9_2;
      *pcVar4 = *pcVar4 + (char)pcVar4;
    }
    else {
      if (!(bool)bVar16) {
                    // WARNING: Subroutine does not return
        puStack_60 = (undefined1 *)0x140654f16;
        FUN_141baff30();
      }
      puStack_60 = (undefined1 *)0x4b;
      uVar3 = rdtsc();
      puVar11 = &uStack_78;
      uStack_78 = 0xffffffffad290ea0;
      lStack_70 = param_1;
      plStack_68 = plVar13;
      if (cVar18 != cVar17) {
        iVar15 = (int)unaff_R14;
        if ((char)uVar3 == '\0') {
          if (param_2 != (longlong *)0x0) {
            func_0x000141c6b330(param_2 + 0x1c,uVar3 >> 0x20);
            if ((*param_2 != 0) && (iVar15 <= *(int *)((longlong)param_2 + 0xc))) {
              func_0x000140578190(&PTR_PTR_143a01d18);
              *(uint *)((longlong)param_2 + 0xc) = *(uint *)((longlong)param_2 + 0xc) & 0x80000000;
              *param_2 = unaff_R14;
            }
            *(int *)(param_2 + 1) = iVar15;
            func_0x000141baff90(param_2,0x120);
          }
        }
        else {
          *(longlong **)(*(longlong *)(unaff_RSI + 8) + (longlong)*(int *)(unaff_RSI + 0x10) * 8) =
               param_2;
          *(int *)(unaff_RSI + 0x10) = *(int *)(unaff_RSI + 0x10) + 1;
        }
        if ((int)param_2[1] == iVar15) {
          FUN_140caaca0(param_2 + 0x1c,plVar13);
          *(int *)(param_2 + 0x21) = (int)unaff_RSI;
          *(int *)(param_2 + 0x1b) = (int)unaff_RSI;
          *(undefined4 *)((longlong)param_2 + 0x10c) = unaff_retaddr;
          *(undefined1 *)(param_2 + 0x23) = unaff_BL;
          *(undefined4 *)((longlong)param_2 + 0x114) = uStackX_8;
          *(int *)(param_2 + 0x22) = (int)param_1;
        }
        puVar8 = (undefined4 *)FUN_140653370(param_2);
        *puVar8 = *unaff_RBP;
        puVar8[1] = *(undefined4 *)((longlong)plVar13 + 0x1c);
        iVar2 = FUN_1406232f0(plVar13,0xc);
        iVar15 = puVar8[1];
        puVar8[2] = iVar2;
        *(int *)((longlong)plVar13 + 0x1c) = iVar15 + iVar2;
        uVar9 = (uint)(iVar15 + iVar2) >> 6;
        if (uVar9 < (int)plVar13[3] + 0x3fU >> 6) {
          plVar13[1] = *(longlong *)(*plVar13 + (ulonglong)uVar9 * 8);
          return;
        }
        plVar13[1] = unaff_R14;
        return;
      }
    }
    *(undefined8 *)((longlong)puVar11 + -8) = 0x140653cf0;
    pcVar4 = (char *)func_0x00014066e961();
    bVar16 = (uint)plVar13 < 0x27ce486;
    puVar12 = (undefined1 *)puVar11;
  }
  else if (cVar18 != cVar17) {
LAB_140653cf9_2:
    uVar3 = (local_res10 << 0x2b | local_res10 >> 0x15) & (longlong)(int)-(uint)plVar13;
    if (uVar3 != 0) {
      plVar10 = (longlong *)(*(longlong *)(param_1 + 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481);
      puStack_60 = (undefined1 *)0x140653d4f;
      cVar17 = (**(code **)(*plVar10 + 8))(plVar10,&DAT_143b7ab70);
      plVar13 = (longlong *)0x0;
      if (cVar17 != '\0') {
        plVar13 = plVar10;
      }
      puStack_60 = (undefined1 *)0x140653d65;
      pbVar5 = (byte *)func_0x0001407d66b0(&local_res10);
      uVar14 = (plVar13[0x2c] + 0x3fa981c8e7192fa6U >> 0x1f |
               plVar13[0x2c] + 0x3fa981c8e7192fa6U << 0x21) ^ 0x8784b4333a580288;
      lVar6 = *(longlong *)
               (*(longlong *)
                 ((uVar14 >> 0x29 | uVar14 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar5 * 8) +
               0x18);
      plVar10 = (longlong *)(lVar6 + 0x150);
      if (lVar6 == 0) {
        plVar10 = (longlong *)0x0;
      }
      puStack_60 = (undefined1 *)0x140653dbc;
      lVar6 = FUN_14054abf0(plVar13);
      if (plVar10 != (longlong *)0x0) {
        uVar1 = *(undefined8 *)(lVar6 + 0x28);
        puStack_60 = (undefined1 *)0x140653dd2;
        uVar7 = FUN_14054a780(uVar3);
        puStack_60 = &LAB_140653de1;
        FUN_1407d64e0(plVar10 + 3,uVar7,uVar1);
      }
    }
    return;
  }
  *(uint *)(pcVar4 + 0x24448b48) = (*(int *)(pcVar4 + 0x24448b48) - (int)puVar12) - (uint)bVar16;
  *(undefined8 *)(puVar12 + -8) = 0xffffffff8b48dff7;
                    // WARNING: Bad instruction - Truncating control flow here
  halt_baddata();
}

