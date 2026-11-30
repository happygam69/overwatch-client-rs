
// WARNING: Instruction at (ram,0x0001420425b0) overlaps instruction at (ram,0x0001420425af)
// 
// WARNING: Control flow encountered bad instruction data
// WARNING: Removing unreachable block (ram,0x000142033ebb)
// WARNING: Removing unreachable block (ram,0x00014203dc0a)
// WARNING: Removing unreachable block (ram,0x000142033ec3)
// WARNING: Removing unreachable block (ram,0x000142033ec9)
// WARNING: Removing unreachable block (ram,0x000142033ecf)
// WARNING: Removing unreachable block (ram,0x000142042c60)
// WARNING: Removing unreachable block (ram,0x000142042c6b)
// WARNING: Removing unreachable block (ram,0x000142042c74)
// WARNING: Removing unreachable block (ram,0x000142042c6f)
// WARNING: Removing unreachable block (ram,0x000142042c77)
// WARNING: Removing unreachable block (ram,0x000142042c89)
// WARNING: Removing unreachable block (ram,0x000142042c9e)
// WARNING: Removing unreachable block (ram,0x000142042ca3)
// WARNING: Removing unreachable block (ram,0x000142042ca8)
// WARNING: Removing unreachable block (ram,0x000142042cad)
// WARNING: Removing unreachable block (ram,0x000142033ed5)
// WARNING: Removing unreachable block (ram,0x0001420425a7)
// WARNING: Removing unreachable block (ram,0x0001420425b5)
// WARNING: Removing unreachable block (ram,0x0001420425d2)
// WARNING: Removing unreachable block (ram,0x0001420425f4)
// WARNING: Removing unreachable block (ram,0x000142042600)
// WARNING: Removing unreachable block (ram,0x0001420427aa)
// WARNING: Removing unreachable block (ram,0x000142042608)
// WARNING: Removing unreachable block (ram,0x000142042614)
// WARNING: Removing unreachable block (ram,0x000142042642)
// WARNING: Removing unreachable block (ram,0x000142042651)
// WARNING: Removing unreachable block (ram,0x00014204265b)
// WARNING: Removing unreachable block (ram,0x00014204267c)
// WARNING: Removing unreachable block (ram,0x00014204268a)
// WARNING: Removing unreachable block (ram,0x000142042690)
// WARNING: Removing unreachable block (ram,0x0001420426ad)
// WARNING: Removing unreachable block (ram,0x0001420426ca)
// WARNING: Removing unreachable block (ram,0x0001420426d4)
// WARNING: Removing unreachable block (ram,0x0001420427bf)
// WARNING: Removing unreachable block (ram,0x0001420426dc)
// WARNING: Removing unreachable block (ram,0x0001420426e8)
// WARNING: Removing unreachable block (ram,0x000142042716)
// WARNING: Removing unreachable block (ram,0x000142042725)
// WARNING: Removing unreachable block (ram,0x00014204272f)
// WARNING: Removing unreachable block (ram,0x000142042754)
// WARNING: Removing unreachable block (ram,0x00014204275c)
// WARNING: Removing unreachable block (ram,0x0001420425b0)
// WARNING: Removing unreachable block (ram,0x000142033ee8)
// WARNING: Removing unreachable block (ram,0x00014204bf70)
// WARNING: Removing unreachable block (ram,0x00014204bf99)
// WARNING: Removing unreachable block (ram,0x00014204bf77)
// WARNING: Removing unreachable block (ram,0x00014204bf94)
// WARNING: Removing unreachable block (ram,0x00014204bfb0)
// WARNING: Removing unreachable block (ram,0x00014204d55d)
// WARNING: Removing unreachable block (ram,0x00014204d7f4)
// WARNING: Removing unreachable block (ram,0x00014204d7e3)
// WARNING: Removing unreachable block (ram,0x00014204d808)
// WARNING: Removing unreachable block (ram,0x00014204d81c)
// WARNING: Removing unreachable block (ram,0x00014204d80a)
// WARNING: Removing unreachable block (ram,0x00014204d7e7)
// WARNING: Removing unreachable block (ram,0x00014204d7f6)
// WARNING: Removing unreachable block (ram,0x00014204d7f8)
// WARNING: Removing unreachable block (ram,0x00014205c8a2)
// WARNING: Removing unreachable block (ram,0x00014205c8dc)
// WARNING: Removing unreachable block (ram,0x00014205c8e4)
// WARNING: Removing unreachable block (ram,0x00014205c8f2)
// WARNING: Removing unreachable block (ram,0x00014205c8fa)
// WARNING: Removing unreachable block (ram,0x00014204d7fe)
// WARNING: Removing unreachable block (ram,0x00014204d80c)
// WARNING: Removing unreachable block (ram,0x000142063021)
// WARNING: Removing unreachable block (ram,0x00014204d814)
// WARNING: Removing unreachable block (ram,0x00014204d821)
// WARNING: Removing unreachable block (ram,0x00014204d84c)
// WARNING: Removing unreachable block (ram,0x00014204d888)
// WARNING: Removing unreachable block (ram,0x00014204d8a9)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_142033d90(longlong param_1,longlong param_2,undefined1 param_3,undefined4 param_4)

{
  ulonglong uVar1;
  ulonglong uVar2;
  undefined8 *puVar3;
  uint local_res10 [2];
  byte local_38 [8];
  ulonglong local_30;
  ulonglong local_28;
  ulonglong local_20;
  
  func_0x000142001f80(&local_28,&local_20,local_38,local_res10);
  uVar2 = *(ulonglong *)(param_2 + 0x110 + (ulonglong)local_res10[0] * 8);
  local_20 = uVar2 & local_20;
  local_20 = local_20 - (local_20 >> 1 & 0x5555555555555555);
  uVar1 = (local_20 >> 2 & 0x3333333333333333) + (local_20 & 0x3333333333333333);
  uVar1 = *(ulonglong *)
           (*(longlong *)(param_2 + 0x80) +
           ((((uVar1 >> 4) + uVar1 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)local_res10[0] + 0x130 + param_2)) * 8);
  local_30 = ((uVar1 >> 0x38 | uVar1 << 8) + 0x4d79452d486f9431 ^
              *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
             (ulonglong)DAT_1438480f3;
  func_0x000140543440();
  uVar2 = (ulonglong)-(int)((uVar2 & local_28) >> (local_38[0] & 0x3f));
  uVar1 = (local_30 << 0x2b | local_30 >> 0x15) & uVar2;
  if (uVar1 != 0) {
    puVar3 = (undefined8 *)func_0x000141c4b270(param_1 + 0x100);
    puVar3[1] = 0;
    *puVar3 = &PTR_tls_callback_0_142f83808;
    puVar3[2] = uVar1;
    LOCK();
    *(int *)(uVar1 + 0x2e0) = *(int *)(uVar1 + 0x2e0) + 1;
    UNLOCK();
    *(undefined4 *)((longlong)puVar3 + 0x1c) = 0;
    *puVar3 = &PTR_tls_callback_0_1433675a8;
    *(undefined4 *)(puVar3 + 3) = param_4;
    *(undefined1 *)(puVar3 + 4) = param_3;
    uVar2 = FUN_1420284d0(param_1,puVar3);
  }
  return uVar2;
}

