
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142032690(longlong param_1,undefined8 *param_2)

{
  ulonglong uVar1;
  longlong lVar2;
  undefined8 *puVar3;
  undefined1 auStack_108 [32];
  undefined8 local_e8;
  undefined8 *local_e0;
  undefined8 *local_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  undefined8 local_c0;
  undefined8 local_b8;
  undefined2 local_b0;
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined4 local_88;
  undefined8 local_80;
  undefined4 local_78;
  undefined8 local_68;
  undefined8 uStack_60;
  undefined4 local_58;
  undefined4 local_54;
  undefined8 local_50;
  undefined8 *local_48;
  undefined1 local_38;
  undefined1 local_37;
  ulonglong local_28;
  
  local_28 = _DAT_143ac5f40 ^ (ulonglong)auStack_108;
  uVar1 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar1 = (uVar1 >> 0x22 | uVar1 * 0x40000000) ^ 0xe1379e3cb308170d;
  if ((*(longlong *)(param_1 + 0x728) ==
       *(longlong *)
        ((*(longlong *)((uVar1 >> 0x2b | uVar1 << 0x15) + 0x28) + 0x8de7b99822d387dfU ^
         0x8ef3269b22f53799) + 0xb9e8ebfc25914471)) &&
     (lVar2 = FUN_14054ce70(0xb9e8ebfc25914401), *(longlong *)(lVar2 + 0x20) != param_1)) {
    FUN_142040bd0(param_1);
  }
  lVar2 = *(longlong *)(param_1 + 0x620);
  if ((lVar2 != 0) && (*(short *)(lVar2 + 0x31f8) != -1)) {
    if (*(short *)((longlong)param_2 + 2) != 0) {
      local_50 = *param_2;
      local_a8 = param_2[0x8a];
      uStack_a0 = param_2[0x8b];
      local_48 = &local_e8;
      local_38 = *(undefined1 *)((longlong)param_2 + 0x4a4);
      local_68 = 0;
      uStack_60 = 0x3f80000000000000;
      local_98 = param_2[0x8c];
      uStack_90 = param_2[0x8d];
      local_80 = param_2[0x92];
      local_58 = *(undefined4 *)(param_2 + 0x90);
      local_88 = *(undefined4 *)((longlong)param_2 + 0x49c);
      local_78 = *(undefined4 *)(param_2 + 0x93);
      local_e8 = 0;
      local_d8 = (undefined8 *)0x0;
      local_d0 = 0;
      local_c8 = 0;
      local_c0 = 0;
      local_b8 = 0x3f800000;
      local_b0 = 0;
      local_54 = 0x3ba3d70a;
      local_37 = 0;
      local_e0 = param_2;
      FUN_142cc45a0(*(undefined2 *)(lVar2 + 0x31f8),&LAB_14202c580,&local_a8);
      if (local_b0._1_1_ != '\0') goto LAB_14203289c;
    }
    puVar3 = (undefined8 *)
             ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
             0x6c3aa16338573e6a);
    if (((puVar3 != (undefined8 *)0x0) && (*(char *)(param_2 + 3) != '\0')) &&
       (*(char *)((longlong)param_2 + 0x1c) != '\0')) {
      local_e8 = 0;
      local_e0 = (undefined8 *)0x0;
      local_b0 = local_b0 & 0xff00;
      local_d0 = 0;
      local_c8 = 0;
      local_c0 = 0;
      local_b8 = CONCAT44(*(undefined4 *)((longlong)param_2 + 0x49c),1);
      local_d8 = param_2;
      FUN_14212db80(*puVar3,&local_e8);
    }
  }
LAB_14203289c:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_28 ^ (ulonglong)auStack_108);
}

