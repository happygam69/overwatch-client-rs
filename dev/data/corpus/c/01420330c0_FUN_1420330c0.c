
// WARNING: Control flow encountered bad instruction data
// WARNING: Instruction at (ram,0x000142033234) overlaps instruction at (ram,0x000142033230)
// 
// WARNING: Removing unreachable block (ram,0x00014203320c)
// WARNING: Removing unreachable block (ram,0x000142038a97)
// WARNING: Removing unreachable block (ram,0x000142033212)
// WARNING: Removing unreachable block (ram,0x000142033236)
// WARNING: Removing unreachable block (ram,0x00014203323b)
// WARNING: Removing unreachable block (ram,0x000142033244)
// WARNING: Removing unreachable block (ram,0x000142033247)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1420330c0(longlong param_1,longlong param_2)

{
  char unaff_00084f00;
  undefined8 unaff_0008ae00;
  longlong *plVar1;
  longlong lVar2;
  int iVar3;
  ulonglong uVar4;
  ulonglong uVar5;
  uint local_res8 [2];
  longlong local_res10;
  undefined1 local_res18 [8];
  ulonglong local_res20;
  undefined8 auStack_c9b8 [271];
  undefined1 auStack_c140 [47320];
  undefined8 auStack_868 [262];
  undefined1 local_38 [8];
  ulonglong local_30;
  
  auStack_868[0x101] = 0x1420330e1;
  local_res10 = param_2;
  FUN_141b24330(param_1 + 0x90);
  uVar4 = *(longlong *)(param_2 + 8) + 0x1e2421a4798a328;
  uVar4 = (uVar4 >> 0x22 | uVar4 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar5 = uVar4 >> 0x2b | uVar4 << 0x15;
  auStack_868[0x101] = 0x142033120;
  func_0x000142018990(local_38,&local_30,local_res18,local_res8);
  local_30 = *(ulonglong *)(uVar5 + 0x110 + (ulonglong)local_res8[0] * 8) & local_30;
  local_30 = local_30 - (local_30 >> 1 & 0x5555555555555555);
  uVar4 = (local_30 >> 2 & 0x3333333333333333) + (local_30 & 0x3333333333333333);
  uVar4 = *(ulonglong *)
           (*(longlong *)(uVar5 + 0x80) +
           ((((uVar4 >> 4) + uVar4 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + uVar5)) * 8);
  local_res20 = ((uVar4 >> 0x38 | uVar4 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
  auStack_868[0x101] = 0x142033203;
  func_0x000140543440();
  uVar4 = (ulonglong)(byte)(unaff_00084f00 - 1);
  auStack_868[0x101 - uVar4] = unaff_0008ae00;
  uVar5 = (local_res20 << 0x2b |
          (ulonglong)
          ((int)(local_res20 >> 0x15) + 0x2be1c148 + (uint)((longlong)(local_res20 << 0x2a) < 0))) &
          (longlong)(int)unaff_0008ae00;
  if ((uVar5 == 0) || ((*(uint *)(uVar5 + 0x420) >> 0x12 & 1) == 0)) {
    iVar3 = 0;
    if (0 < *(int *)(param_1 + 0xa0)) {
      lVar2 = 0;
      plVar1 = *(longlong **)(param_1 + 0x98);
      do {
        if (*plVar1 == param_2) {
          if (iVar3 != -1) goto LAB_1420332f3;
          break;
        }
        iVar3 = iVar3 + 1;
        lVar2 = lVar2 + 1;
        plVar1 = plVar1 + 1;
      } while (lVar2 < *(int *)(param_1 + 0xa0));
    }
    param_1 = param_1 + 0x98;
  }
  else {
    iVar3 = 0;
    if (*(int *)(param_1 + 0xb0) < 1) {
LAB_1420332a4:
      param_1 = param_1 + 0xa8;
    }
    else {
      lVar2 = 0;
      plVar1 = *(longlong **)(param_1 + 0xa8);
      do {
        if (*plVar1 == param_2) {
          if (iVar3 != -1) {
LAB_1420332f3:
            LOCK();
            *(undefined4 *)(param_1 + 0x90) = 0;
            UNLOCK();
            return;
          }
          goto LAB_1420332a4;
        }
        iVar3 = iVar3 + 1;
        lVar2 = lVar2 + 1;
        plVar1 = plVar1 + 1;
      } while (lVar2 < *(int *)(param_1 + 0xb0));
      param_1 = param_1 + 0xa8;
    }
  }
                    // WARNING: Subroutine does not return
  auStack_c9b8[0x101 - uVar4] = 0x1420332f3;
  FUN_140565db0(param_1,auStack_c140 + uVar4 * -8);
}

