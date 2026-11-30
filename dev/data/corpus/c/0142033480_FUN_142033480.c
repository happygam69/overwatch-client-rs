
// WARNING: Control flow encountered bad instruction data
// WARNING: Instruction at (ram,0x0001420334fb) overlaps instruction at (ram,0x0001420334f9)
// 
// WARNING: Removing unreachable block (ram,0x0001420334c9)
// WARNING: Removing unreachable block (ram,0x0001420465cd)
// WARNING: Removing unreachable block (ram,0x0001420334d8)
// WARNING: Removing unreachable block (ram,0x0001420334da)
// WARNING: Removing unreachable block (ram,0x00014203b0b3)
// WARNING: Removing unreachable block (ram,0x00014203b0b5)
// WARNING: Removing unreachable block (ram,0x00014203b0bb)
// WARNING: Removing unreachable block (ram,0x00014203b0ca)
// WARNING: Removing unreachable block (ram,0x00014203b0f3)
// WARNING: Removing unreachable block (ram,0x00014203b103)
// WARNING: Removing unreachable block (ram,0x00014203b123)
// WARNING: Removing unreachable block (ram,0x00014203b138)
// WARNING: Removing unreachable block (ram,0x00014203b13d)
// WARNING: Removing unreachable block (ram,0x00014203b14a)
// WARNING: Removing unreachable block (ram,0x00014203b162)
// WARNING: Removing unreachable block (ram,0x00014203b167)
// WARNING: Removing unreachable block (ram,0x00014203b174)
// WARNING: Removing unreachable block (ram,0x00014203b18b)
// WARNING: Removing unreachable block (ram,0x00014203b1b8)
// WARNING: Removing unreachable block (ram,0x00014203b1c2)
// WARNING: Removing unreachable block (ram,0x00014203b1ca)
// WARNING: Removing unreachable block (ram,0x00014203b1d2)
// WARNING: Removing unreachable block (ram,0x00014203b20c)
// WARNING: Removing unreachable block (ram,0x00014203ae22)
// WARNING: Removing unreachable block (ram,0x00014203ae43)
// WARNING: Removing unreachable block (ram,0x00014203ae4e)
// WARNING: Removing unreachable block (ram,0x00014203ae5c)
// WARNING: Removing unreachable block (ram,0x00014203ae69)
// WARNING: Removing unreachable block (ram,0x00014203ae78)
// WARNING: Removing unreachable block (ram,0x00014203aea1)
// WARNING: Removing unreachable block (ram,0x00014203aeb1)
// WARNING: Removing unreachable block (ram,0x00014203aebf)
// WARNING: Removing unreachable block (ram,0x00014203aecc)
// WARNING: Removing unreachable block (ram,0x00014203aedb)
// WARNING: Removing unreachable block (ram,0x00014203af04)
// WARNING: Removing unreachable block (ram,0x00014203af14)
// WARNING: Removing unreachable block (ram,0x00014203af22)
// WARNING: Removing unreachable block (ram,0x00014203af2f)
// WARNING: Removing unreachable block (ram,0x00014203af3e)
// WARNING: Removing unreachable block (ram,0x00014203af67)
// WARNING: Removing unreachable block (ram,0x00014203af77)
// WARNING: Removing unreachable block (ram,0x00014203af85)
// WARNING: Removing unreachable block (ram,0x00014203af95)
// WARNING: Removing unreachable block (ram,0x00014203afbf)
// WARNING: Removing unreachable block (ram,0x00014203afcd)
// WARNING: Removing unreachable block (ram,0x00014203afda)
// WARNING: Removing unreachable block (ram,0x00014203afe8)
// WARNING: Removing unreachable block (ram,0x00014203aff5)
// WARNING: Removing unreachable block (ram,0x00014203b004)
// WARNING: Removing unreachable block (ram,0x00014203b02d)
// WARNING: Removing unreachable block (ram,0x00014203b03d)
// WARNING: Removing unreachable block (ram,0x00014203b04b)
// WARNING: Removing unreachable block (ram,0x00014203b058)
// WARNING: Removing unreachable block (ram,0x00014203b067)
// WARNING: Removing unreachable block (ram,0x00014203b090)
// WARNING: Removing unreachable block (ram,0x00014203b0a0)
// WARNING: Removing unreachable block (ram,0x00014203b0ae)
// WARNING: Removing unreachable block (ram,0x0001420334e3)
// WARNING: Removing unreachable block (ram,0x0001420334f9)
// WARNING: Removing unreachable block (ram,0x0001420334fd)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_142033480(longlong param_1,longlong *param_2)

{
  int iVar1;
  longlong *plVar2;
  ulonglong uVar3;
  longlong lVar4;
  int iVar5;
  bool bVar6;
  ulonglong local_res8;
  
  LOCK();
  bVar6 = *(int *)(param_1 + 0x60c) == 0;
  if (bVar6) {
    *(int *)(param_1 + 0x60c) = 0x400;
  }
  UNLOCK();
  if (!bVar6) {
    FUN_141c5c3d0();
  }
  uVar3 = (*(ulonglong *)(param_1 + 0x840) >> 0x2d | *(ulonglong *)(param_1 + 0x840) << 0x13) +
          0xbb5ec8d8c77352cb;
  local_res8 = (uVar3 >> 0x22 | uVar3 * 0x40000000) ^ *(ulonglong *)(_DAT_143b79598 + 0x104) ^
               0xd6b5dc5b0813de25;
  func_0x0001405c0e10(&local_res8);
  plVar2 = (longlong *)(DAT_143848a46 ^ local_res8);
  if (param_2 == plVar2) {
    local_res8 = 0x6b;
    func_0x00014057d9c0(&local_res8);
    uVar3 = ((local_res8 ^ 0x6aded6082b3cb0be) >> 0x1e | (local_res8 ^ 0x6aded6082b3cb0be) << 0x22)
            + 0x44a13727388cad35;
    plVar2 = (longlong *)(uVar3 >> 0x13 | uVar3 << 0x2d);
    *(longlong **)(param_1 + 0x840) = plVar2;
  }
  iVar1 = *(int *)(param_1 + 0x618);
  iVar5 = 0;
  if (0 < iVar1) {
    lVar4 = 0;
    plVar2 = *(longlong **)(param_1 + 0x610);
    do {
      if ((longlong *)*plVar2 == param_2) {
        if (iVar5 != -1) {
          plVar2 = *(longlong **)(param_1 + 0x610) + iVar5;
                    // WARNING: Subroutine does not return
          FUN_142efe2b0(plVar2,plVar2 + 1,(longlong)((iVar1 - iVar5) + -1) << 3);
        }
        break;
      }
      iVar5 = iVar5 + 1;
      lVar4 = lVar4 + 1;
      plVar2 = plVar2 + 1;
    } while (lVar4 < iVar1);
  }
  LOCK();
  *(undefined4 *)(param_1 + 0x60c) = 0;
  UNLOCK();
  return (ulonglong)plVar2 & 0xffffffffffffff00;
}

