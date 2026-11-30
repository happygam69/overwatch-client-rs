
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cc1870(longlong param_1,undefined4 *param_2,longlong param_3)

{
  undefined8 *puVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined8 uVar5;
  undefined1 uVar6;
  undefined1 auStack_a68 [32];
  undefined8 uStack_a48;
  undefined8 uStack_a40;
  undefined8 uStack_a38;
  undefined8 uStack_a30;
  longlong lStack_a28;
  undefined8 uStack_a20;
  float fStack_a18;
  undefined8 uStack_a14;
  undefined4 uStack_a0c;
  undefined8 uStack_a08;
  undefined1 uStack_a00;
  undefined4 uStack_9f8;
  undefined4 uStack_9f4;
  undefined4 uStack_9f0;
  undefined4 uStack_9ec;
  undefined4 uStack_9e8;
  undefined4 uStack_9e4;
  undefined4 uStack_9e0;
  undefined4 uStack_9dc;
  undefined8 uStack_9d8;
  undefined8 uStack_9d0;
  float fStack_9c8;
  undefined8 uStack_9c4;
  undefined4 uStack_9bc;
  undefined8 uStack_9b8;
  undefined1 uStack_9b0;
  undefined1 auStack_9a8 [6];
  undefined1 uStack_9a2;
  undefined1 auStack_4f8 [6];
  undefined1 uStack_4f2;
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_a68;
  uStack_a38 = 0;
  uStack_a30 = 0;
  uStack_a48 = 0;
  uStack_a40 = 0;
  lStack_a28 = 0;
  uStack_a20 = 0xffff0000ffffffff;
  fStack_a18 = 1.0;
  uStack_a14 = 0xffffffffffffffff;
  uStack_a08 = 0;
  uStack_a0c = 1;
  uStack_a00 = 0;
  if (*(int *)(param_1 + 0x1a60) == *(int *)(param_1 + 0x1b00)) {
    if ((((ABS(*(float *)(param_1 + 0x1ae0) - *(float *)(param_3 + 0x450)) <= 0.004) &&
         (ABS(*(float *)(param_1 + 0x1ae4) - *(float *)(param_3 + 0x454)) <= 0.004)) &&
        (ABS(*(float *)(param_1 + 0x1ae8) - *(float *)(param_3 + 0x458)) <= 0.004)) &&
       (((ABS(*(float *)(param_1 + 0x1af0) - *(float *)(param_3 + 0x460)) <= 0.004 &&
         (ABS(*(float *)(param_1 + 0x1af4) - *(float *)(param_3 + 0x464)) <= 0.004)) &&
        (ABS(*(float *)(param_1 + 0x1af8) - *(float *)(param_3 + 0x468)) <= 0.004)))) {
      puVar1 = *(undefined8 **)(param_1 + 0x1b08);
      uStack_a48 = *puVar1;
      uStack_a40 = puVar1[1];
      uStack_a38 = puVar1[2];
      uStack_a30 = puVar1[3];
      lStack_a28 = puVar1[4];
      uStack_a20 = puVar1[5];
      fStack_a18 = *(float *)(puVar1 + 6);
      uStack_a14 = *(undefined8 *)((longlong)puVar1 + 0x34);
      uStack_a0c._0_2_ = *(undefined2 *)((longlong)puVar1 + 0x3c);
      uStack_a0c._2_2_ = *(undefined2 *)((longlong)puVar1 + 0x3e);
      uStack_a08 = puVar1[8];
      uStack_a00 = *(undefined1 *)(puVar1 + 9);
      *(char *)(param_1 + 0x1b12) = *(char *)(param_1 + 0x1b12) + '\x01';
      uStack_9e8 = 0;
      uStack_9e4 = 0;
      uStack_9e0 = 0;
      uStack_9dc = 0;
      uStack_9f8 = 0;
      uStack_9f4 = 0;
      uStack_9f0 = 0;
      uStack_9ec = 0;
      uStack_9d8 = 0;
      uStack_9d0 = 0xffff0000ffffffff;
      fStack_9c8 = 1.0;
      uStack_9c4 = 0xffffffffffffffff;
      uStack_9b8 = 0;
      uStack_9bc = 1;
      uStack_9b0 = 0;
      FUN_140a01560(auStack_4f8,param_3);
      uStack_4f2 = 0xe;
      FUN_1420328c0(*(undefined8 *)(param_1 + 0x240),&uStack_9f8,auStack_4f8);
      if (fStack_a18 <= fStack_9c8) {
        *(longlong *)(param_2 + 8) = lStack_a28;
        *param_2 = (undefined4)uStack_a48;
        param_2[1] = uStack_a48._4_4_;
        param_2[2] = (undefined4)uStack_a40;
        param_2[3] = uStack_a40._4_4_;
        *(undefined8 *)(param_2 + 4) = uStack_a38;
        *(undefined8 *)(param_2 + 6) = uStack_a30;
        *(undefined8 *)(param_2 + 10) = uStack_a20;
        param_2[0xd] = (undefined4)uStack_a14;
        *(undefined2 *)(param_2 + 0xe) = uStack_a14._4_2_;
        *(undefined2 *)((longlong)param_2 + 0x3a) = uStack_a14._6_2_;
        *(undefined2 *)(param_2 + 0xf) = (undefined2)uStack_a0c;
        *(undefined2 *)((longlong)param_2 + 0x3e) = uStack_a0c._2_2_;
        *(undefined8 *)(param_2 + 0x10) = uStack_a08;
        param_2[0xc] = fStack_a18;
        uVar6 = uStack_a00;
      }
      else {
        *param_2 = uStack_9f8;
        param_2[1] = uStack_9f4;
        param_2[2] = uStack_9f0;
        param_2[3] = uStack_9ec;
        *(ulonglong *)(param_2 + 4) = CONCAT44(uStack_9e4,uStack_9e8);
        *(ulonglong *)(param_2 + 6) = CONCAT44(uStack_9dc,uStack_9e0);
        *(undefined8 *)(param_2 + 8) = uStack_9d8;
        *(undefined8 *)(param_2 + 10) = uStack_9d0;
        param_2[0xd] = (undefined4)uStack_9c4;
        *(undefined2 *)(param_2 + 0xe) = uStack_9c4._4_2_;
        *(undefined2 *)((longlong)param_2 + 0x3a) = uStack_9c4._6_2_;
        *(undefined2 *)(param_2 + 0xf) = (undefined2)uStack_9bc;
        *(undefined2 *)((longlong)param_2 + 0x3e) = uStack_9bc._2_2_;
        *(undefined8 *)(param_2 + 0x10) = uStack_9b8;
        param_2[0xc] = fStack_9c8;
        uVar6 = uStack_9b0;
      }
      *(undefined1 *)(param_2 + 0x12) = uVar6;
                    // WARNING: Subroutine does not return
      FUN_140599670(auStack_4f8);
    }
  }
  FUN_140a01560(auStack_9a8,param_3);
  uStack_9a2 = 1;
  uVar6 = FUN_1420328c0(*(undefined8 *)(param_1 + 0x240),&uStack_a48,auStack_9a8);
  if (lStack_a28 == 0) {
    puVar1 = *(undefined8 **)(param_1 + 0x1b08);
    *(undefined1 *)(param_1 + 0x1b13) = uVar6;
    *puVar1 = uStack_a48;
    puVar1[1] = uStack_a40;
    puVar1[2] = uStack_a38;
    puVar1[3] = uStack_a30;
    puVar1[4] = 0;
    puVar1[5] = uStack_a20;
    *(float *)(puVar1 + 6) = fStack_a18;
    *(undefined4 *)((longlong)puVar1 + 0x34) = (undefined4)uStack_a14;
    *(undefined2 *)(puVar1 + 7) = uStack_a14._4_2_;
    *(undefined2 *)((longlong)puVar1 + 0x3a) = uStack_a14._6_2_;
    *(undefined2 *)((longlong)puVar1 + 0x3c) = (undefined2)uStack_a0c;
    *(undefined2 *)((longlong)puVar1 + 0x3e) = uStack_a0c._2_2_;
    puVar1[8] = uStack_a08;
    *(undefined1 *)(puVar1 + 9) = uStack_a00;
    *(undefined4 *)(param_1 + 0x1b00) = *(undefined4 *)(param_1 + 0x1a60);
    uVar2 = *(undefined4 *)(param_3 + 0x454);
    uVar3 = *(undefined4 *)(param_3 + 0x458);
    uVar4 = *(undefined4 *)(param_3 + 0x45c);
    *(undefined4 *)(param_1 + 0x1ae0) = *(undefined4 *)(param_3 + 0x450);
    *(undefined4 *)(param_1 + 0x1ae4) = uVar2;
    *(undefined4 *)(param_1 + 0x1ae8) = uVar3;
    *(undefined4 *)(param_1 + 0x1aec) = uVar4;
    uVar5 = *(undefined8 *)(param_3 + 0x468);
    *(undefined8 *)(param_1 + 0x1af0) = *(undefined8 *)(param_3 + 0x460);
    *(undefined8 *)(param_1 + 0x1af8) = uVar5;
  }
                    // WARNING: Subroutine does not return
  FUN_140599670(auStack_9a8);
}

