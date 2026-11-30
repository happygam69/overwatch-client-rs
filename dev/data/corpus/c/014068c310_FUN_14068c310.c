
// WARNING: Control flow encountered bad instruction data
// WARNING: Instruction at (ram,0x00014068c475) overlaps instruction at (ram,0x00014068c473)
// 
// WARNING: Removing unreachable block (ram,0x00014068c479)
// WARNING: Removing unreachable block (ram,0x00014068c45b)
// WARNING: Removing unreachable block (ram,0x00014068c44d)
// WARNING: Removing unreachable block (ram,0x00014069e4d0)
// WARNING: Removing unreachable block (ram,0x00014068c45d)
// WARNING: Removing unreachable block (ram,0x0001406a8763)
// WARNING: Removing unreachable block (ram,0x0001406a8765)
// WARNING: Removing unreachable block (ram,0x0001406a8767)
// WARNING: Removing unreachable block (ram,0x0001406a8780)
// WARNING: Removing unreachable block (ram,0x0001406a8788)
// WARNING: Removing unreachable block (ram,0x0001406a879d)
// WARNING: Removing unreachable block (ram,0x0001406a87a6)
// WARNING: Removing unreachable block (ram,0x0001406a87ad)
// WARNING: Removing unreachable block (ram,0x0001406a87b7)
// WARNING: Removing unreachable block (ram,0x0001406a87c3)
// WARNING: Removing unreachable block (ram,0x0001406a89df)
// WARNING: Removing unreachable block (ram,0x0001406a89f6)
// WARNING: Removing unreachable block (ram,0x0001406a8a04)
// WARNING: Removing unreachable block (ram,0x0001406a8a46)
// WARNING: Removing unreachable block (ram,0x0001406a8a57)
// WARNING: Removing unreachable block (ram,0x0001406a8a60)
// WARNING: Removing unreachable block (ram,0x0001406a8a7e)
// WARNING: Removing unreachable block (ram,0x0001406a8a8d)
// WARNING: Removing unreachable block (ram,0x0001406a8a9f)
// WARNING: Removing unreachable block (ram,0x0001406a8aae)
// WARNING: Removing unreachable block (ram,0x0001406a8ab7)
// WARNING: Removing unreachable block (ram,0x0001406a8ac9)
// WARNING: Removing unreachable block (ram,0x0001406a8ae9)
// WARNING: Removing unreachable block (ram,0x0001406a8b10)
// WARNING: Removing unreachable block (ram,0x0001406a8b17)
// WARNING: Removing unreachable block (ram,0x0001406a8b28)
// WARNING: Removing unreachable block (ram,0x0001406a8b3a)
// WARNING: Removing unreachable block (ram,0x0001406a8640)
// WARNING: Removing unreachable block (ram,0x0001406a8658)
// WARNING: Removing unreachable block (ram,0x0001406a8667)
// WARNING: Removing unreachable block (ram,0x0001406a8686)
// WARNING: Removing unreachable block (ram,0x0001406a86c7)
// WARNING: Removing unreachable block (ram,0x0001406a86ea)
// WARNING: Removing unreachable block (ram,0x0001406a86ee)
// WARNING: Removing unreachable block (ram,0x0001406a869f)
// WARNING: Removing unreachable block (ram,0x0001406a87f1)
// WARNING: Removing unreachable block (ram,0x0001406a880c)
// WARNING: Removing unreachable block (ram,0x0001406a8812)
// WARNING: Removing unreachable block (ram,0x0001406a881b)
// WARNING: Removing unreachable block (ram,0x0001406a8822)
// WARNING: Removing unreachable block (ram,0x0001406a882b)
// WARNING: Removing unreachable block (ram,0x0001406a8840)
// WARNING: Removing unreachable block (ram,0x0001406a8865)
// WARNING: Removing unreachable block (ram,0x0001406a886c)
// WARNING: Removing unreachable block (ram,0x0001406a888c)
// WARNING: Removing unreachable block (ram,0x0001406a8892)
// WARNING: Removing unreachable block (ram,0x0001406a88b4)
// WARNING: Removing unreachable block (ram,0x0001406a88d4)
// WARNING: Removing unreachable block (ram,0x0001406a88e2)
// WARNING: Removing unreachable block (ram,0x0001406a890a)
// WARNING: Removing unreachable block (ram,0x0001406a8911)
// WARNING: Removing unreachable block (ram,0x0001406a893d)
// WARNING: Removing unreachable block (ram,0x0001406a8943)
// WARNING: Removing unreachable block (ram,0x0001406a894c)
// WARNING: Removing unreachable block (ram,0x0001406a8953)
// WARNING: Removing unreachable block (ram,0x0001406a895c)
// WARNING: Removing unreachable block (ram,0x0001406a896a)
// WARNING: Removing unreachable block (ram,0x0001406a8970)
// WARNING: Removing unreachable block (ram,0x0001406a8995)
// WARNING: Removing unreachable block (ram,0x0001406a899c)
// WARNING: Removing unreachable block (ram,0x0001406a89c6)
// WARNING: Removing unreachable block (ram,0x0001406a89cc)
// WARNING: Removing unreachable block (ram,0x0001406a8750)
// WARNING: Removing unreachable block (ram,0x00014068c473)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// WARNING: Restarted to delay deadcode elimination for space: stack

void FUN_14068c310(longlong param_1,longlong param_2)

{
  char cVar1;
  longlong lVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  int iVar5;
  ulonglong uVar6;
  uint local_res18;
  byte local_res20 [8];
  ulonglong local_50;
  ulonglong local_48 [2];
  
  lVar2 = FUN_140786360(param_2);
  if (lVar2 != 0) {
    func_0x000140ca9220(&local_50,local_48,local_res20);
    uVar6 = *(ulonglong *)(lVar2 + 0x110 + (ulonglong)local_res18 * 8);
    local_48[0] = uVar6 & local_48[0];
    local_48[0] = local_48[0] - (local_48[0] >> 1 & 0x5555555555555555);
    uVar3 = (local_48[0] >> 2 & 0x3333333333333333) + (local_48[0] & 0x3333333333333333);
    uVar3 = *(ulonglong *)
             (*(longlong *)(lVar2 + 0x80) +
             ((((uVar3 >> 4) + uVar3 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
             (ulonglong)*(byte *)((ulonglong)local_res18 + 0x130 + lVar2)) * 8);
    uVar4 = ((uVar3 >> 0x38 | uVar3 << 8) + 0x4d79452d486f9431 ^
             *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91;
    uVar3 = (ulonglong)DAT_1438480f3;
    func_0x000140543440();
    uVar6 = ((uVar4 ^ uVar3) << 0x2b | uVar4 >> 0x15) &
            (longlong)-(int)((uVar6 & local_50) >> (local_res20[0] & 0x3f));
    if (uVar6 != 0) {
      lVar2 = *(longlong *)((longlong)ThreadLocalStoragePointer + (ulonglong)__tls_index * 8);
      iVar5 = 0;
      do {
        if (*(int *)(lVar2 + 0x50) < _DAT_143b87f54) {
                    // WARNING: Subroutine does not return
          FUN_1426c3bcc(&DAT_143b87f54);
        }
        cVar1 = (*(code *)(&PTR_FUN_143854720)[(longlong)*(int *)(param_2 + 0x60) * 2])
                          (*(int *)(&DAT_143854728 + (longlong)*(int *)(param_2 + 0x60) * 0x10) +
                           param_1,param_2,uVar6);
        iVar5 = iVar5 + 1;
      } while ((iVar5 < 0x2711) && (cVar1 != '\0'));
      return;
    }
  }
  *(undefined4 *)(param_2 + 0x4e0) = 0;
  return;
}

