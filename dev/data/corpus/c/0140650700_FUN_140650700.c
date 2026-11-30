
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140650700(longlong param_1,longlong param_2)

{
  longlong lVar1;
  longlong lVar2;
  undefined8 uVar3;
  undefined2 local_res10 [4];
  undefined2 local_res18 [4];
  undefined1 local_res20 [8];
  
  if ((*(int *)(param_2 + 0x18) != 0) &&
     (lVar2 = FUN_142397f50(*(undefined8 *)(param_2 + 0x28),*(int *)(param_2 + 0x18),local_res18,
                            local_res10,0,0,local_res20,4), lVar2 != 0)) {
    if (*(longlong *)(param_1 + 0x770) != 0) {
      FUN_14064f580();
      lVar1 = *(longlong *)(param_1 + 0x770);
      if (lVar1 != 0) {
        FUN_14064f580(lVar1);
        func_0x000141baff90(lVar1,0x10);
      }
      *(undefined8 *)(param_1 + 0x770) = 0;
    }
    uVar3 = FUN_141daa000(lVar2,local_res18[0],local_res10[0]);
    *(undefined8 *)(param_1 + 0x770) = uVar3;
    func_0x000141baff90(lVar2);
  }
                    // WARNING: Subroutine does not return
  FUN_140584450(_DAT_143b7f410,0x2400000000000ff);
}

