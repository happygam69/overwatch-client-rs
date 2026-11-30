
// WARNING: Instruction at (ram,0x00014068b4f4) overlaps instruction at (ram,0x00014068b4f3)
// 
// WARNING: Removing unreachable block (ram,0x00014068b4d4)
// WARNING: Removing unreachable block (ram,0x00014068ea8b)
// WARNING: Removing unreachable block (ram,0x00014068b4da)
// WARNING: Removing unreachable block (ram,0x00014069f11c)
// WARNING: Removing unreachable block (ram,0x00014068b4f3)
// WARNING: Removing unreachable block (ram,0x00014068b4fc)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_14068b340(longlong param_1,longlong param_2,longlong param_3)

{
  int iVar1;
  char cVar2;
  ulonglong uVar3;
  longlong lVar4;
  undefined8 uVar5;
  ulonglong uVar6;
  ulonglong uVar7;
  longlong *plVar8;
  uint uVar9;
  uint uVar10;
  uint local_res8 [2];
  byte local_res10 [8];
  ulonglong local_res18;
  ulonglong local_res20;
  ulonglong local_58 [3];
  
  *(undefined4 *)(param_2 + 0x960) = *(undefined4 *)(param_2 + 0x4e0);
  *(undefined4 *)(param_2 + 0x968) = 0;
  *(undefined4 *)(param_2 + 0x964) = *(undefined4 *)(param_2 + 0x4e0);
  *(undefined4 *)(param_2 + 0x4e0) = 0;
  FUN_140652e70(param_2 + 0x4f0,param_2 + 0x70);
  uVar9 = *(uint *)(param_2 + 0x960);
  uVar6 = *(longlong *)(param_3 + 8) + 0x1e2421a4798a328;
  uVar6 = (uVar6 >> 0x22 | uVar6 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar7 = uVar6 >> 0x2b | uVar6 << 0x15;
  func_0x000140c618a0(&local_res20,local_58,local_res10,local_res8);
  uVar6 = *(ulonglong *)(uVar7 + 0x110 + (ulonglong)local_res8[0] * 8);
  local_58[0] = uVar6 & local_58[0];
  local_58[0] = local_58[0] - (local_58[0] >> 1 & 0x5555555555555555);
  uVar3 = (local_58[0] >> 2 & 0x3333333333333333) + (local_58[0] & 0x3333333333333333);
  uVar3 = *(ulonglong *)
           (*(longlong *)(uVar7 + 0x80) +
           ((((uVar3 >> 4) + uVar3 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res8[0] + 0x130 + uVar7)) * 8);
  local_res18 = ((uVar3 >> 0x38 | uVar3 << 8) + 0x4d79452d486f9431 ^
                 *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
                (ulonglong)DAT_1438480f3;
  func_0x000140543440();
  uVar6 = (local_res18 << 0x2b | local_res18 >> 0x15) &
          (longlong)-(int)((uVar6 & local_res20) >> (local_res10[0] & 0x3f));
  if ((uVar6 != 0) && (uVar10 = *(uint *)(uVar6 + 0x1690), uVar10 != 0xffffffff)) {
    if ((int)uVar10 < (int)(uVar9 - _DAT_143854754)) {
      uVar10 = uVar9 - _DAT_143854754;
    }
    if (uVar10 < uVar9) {
      uVar9 = uVar10;
    }
  }
  ExpireMoverRecords(param_3,uVar9);
  if (*(longlong *)(param_1 + 8) != 0x7495174655b5d763) {
    plVar8 = (longlong *)(*(longlong *)(param_1 + 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481);
    cVar2 = (**(code **)(*plVar8 + 8))(plVar8,&DAT_143c01ea0);
    if ((cVar2 != '\0') && (lVar4 = (**(code **)(*plVar8 + 0x98))(plVar8), lVar4 != 0)) {
      plVar8 = (longlong *)(**(code **)(*plVar8 + 0x98))(plVar8);
      uVar5 = (**(code **)(*plVar8 + 0x58))(plVar8);
      FUN_140c65f90(uVar5,*(undefined4 *)(param_2 + 0x960));
    }
  }
  iVar1 = *(int *)(param_3 + 0x10dc);
  if (*(int *)(param_2 + 0x4fc) == iVar1) {
    *(undefined4 *)(param_2 + 0x60) = 2;
    uVar6 = CONCAT71((uint7)(uint3)((uint)iVar1 >> 8),1);
  }
  else {
    uVar6 = MoverStateMachine(param_3,param_2 + 0x4f0);
    uVar6 = uVar6 & 0xffffffffffffff00;
    *(undefined1 *)(param_2 + 0xde1) = 1;
    *(undefined4 *)(param_2 + 0x50) = 0;
    *(undefined4 *)(param_2 + 0x60) = 0;
  }
  return uVar6;
}

