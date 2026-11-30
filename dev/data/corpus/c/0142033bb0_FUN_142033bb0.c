
// WARNING: Instruction at (ram,0x000142033cf0) overlaps instruction at (ram,0x000142033cef)
// 
// WARNING: Removing unreachable block (ram,0x000142033cd8)
// WARNING: Removing unreachable block (ram,0x000142033cde)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_142033bb0(longlong param_1,longlong param_2,undefined1 param_3,undefined4 param_4)

{
  int *piVar1;
  longlong lVar2;
  undefined8 uVar3;
  ulonglong uVar4;
  longlong *plVar5;
  ulonglong uVar6;
  bool bVar7;
  ulonglong local_res8;
  ulonglong local_res10;
  ulonglong local_res18;
  byte local_res20 [8];
  ulonglong local_48 [3];
  undefined8 uStack_30;
  
  func_0x000142001f80(&local_res10,local_48,local_res20,&local_res18);
  uVar6 = *(ulonglong *)(param_2 + 0x110 + (local_res18 & 0xffffffff) * 8);
  local_48[0] = uVar6 & local_48[0];
  local_48[0] = local_48[0] - (local_48[0] >> 1 & 0x5555555555555555);
  uVar4 = (local_48[0] >> 2 & 0x3333333333333333) + (local_48[0] & 0x3333333333333333);
  uVar4 = *(ulonglong *)
           (*(longlong *)(param_2 + 0x80) +
           ((((uVar4 >> 4) + uVar4 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((local_res18 & 0xffffffff) + 0x130 + param_2)) * 8);
  local_res8 = ((uVar4 >> 0x38 | uVar4 << 8) + 0x4d79452d486f9431 ^
                *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
               (ulonglong)DAT_1438480f3;
  func_0x000140543440(&local_res8);
  plVar5 = (longlong *)func_0x000141c4b270(param_1 + 0x100);
  *plVar5 = (longlong)&PTR_tls_callback_0_142f83808;
  plVar5[1] = 0;
  uVar6 = (local_res8 << 0x2b | local_res8 >> 0x15) &
          (longlong)-(int)((uVar6 & local_res10) >> (local_res20[0] & 0x3f));
  plVar5[2] = uVar6;
  LOCK();
  piVar1 = (int *)(uVar6 + 0x2e0);
  *piVar1 = *piVar1 + 1;
  UNLOCK();
  *(undefined4 *)((longlong)plVar5 + 0x1c) = param_4;
  *plVar5 = (longlong)&PTR_tls_callback_0_1433675a8;
  *(undefined4 *)(plVar5 + 3) = 3;
  *(undefined1 *)(plVar5 + 4) = param_3;
  LOCK();
  bVar7 = *(int *)(param_1 + 0x7e8) == 0;
  if (bVar7) {
    *(int *)(param_1 + 0x7e8) = 0x400;
  }
  UNLOCK();
  if (!bVar7) {
    uStack_30 = 0x142028502;
    FUN_141c5c3d0(param_1 + 0x7e8);
  }
  uStack_30 = 0x14202850b;
  lVar2 = (**(code **)(*plVar5 + 0x28))(plVar5);
  if ((lVar2 == 0) || ((*(ushort *)(lVar2 + 0x248) & 0x180) == 0)) {
    uStack_30 = 0x142028536;
    (**(code **)*plVar5)(plVar5,param_1);
    *(int *)(param_1 + 0x800) = *(int *)(param_1 + 0x800) + 1;
    if (*(longlong *)(param_1 + 0x7f0) == 0) {
      *(longlong **)(param_1 + 0x7f0) = plVar5;
    }
    else {
      *(longlong **)(*(longlong *)(param_1 + 0x7f8) + 8) = plVar5;
    }
    *(longlong **)(param_1 + 0x7f8) = plVar5;
    uVar3 = 1;
  }
  else {
    uStack_30 = 0x142028527;
    (**(code **)(*plVar5 + 0x20))();
    uVar3 = 0;
  }
  LOCK();
  *(undefined4 *)(param_1 + 0x7e8) = 0;
  UNLOCK();
  return uVar3;
}

