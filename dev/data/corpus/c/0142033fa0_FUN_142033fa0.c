
void FUN_142033fa0(longlong param_1,undefined8 param_2,longlong param_3)

{
  ulonglong uVar1;
  
  uVar1 = *(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e;
  if (uVar1 != 0x93c55e9cc7a8c196) {
    FUN_142034400(param_1,uVar1 + 0x6c3aa16338574122,0,0);
    *(undefined8 *)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa16338574122) = param_2;
    FUN_142034400(param_1,(*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e
                          ) + 0x6c3aa16338574122,0,0x3f800000);
    FUN_142034400(param_1,(*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e
                          ) + 0x6c3aa1633857412a,0,0);
    *(longlong *)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa1633857412a) = param_3;
    if (param_3 != 0) {
      FUN_142034400(param_1,(*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^
                            0x4d06fcd25c0c008e) + 0x6c3aa1633857412a,0,0x3f800000);
    }
    FUN_1420398e0(param_1);
  }
  return;
}

