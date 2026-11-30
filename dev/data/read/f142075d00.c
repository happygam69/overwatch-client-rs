
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142075d00(longlong param_1,longlong param_2,longlong param_3)

{
  longlong lVar1;
  undefined8 *puVar2;
  ulonglong uVar3;
  undefined1 auStack_288 [32];
  uint local_268 [12];
  undefined4 local_238;
  undefined4 local_234;
  undefined4 local_230;
  undefined4 local_22c;
  undefined4 local_228;
  undefined4 local_224;
  undefined4 local_220;
  undefined4 local_21c;
  undefined4 local_218;
  undefined4 local_214;
  undefined4 local_210;
  undefined4 local_20c;
  undefined1 local_208;
  undefined **local_1f8;
  undefined8 local_1f0;
  undefined8 local_1e8;
  undefined **local_1d8;
  undefined2 local_1d0;
  undefined2 local_1ce;
  undefined2 local_1cc;
  undefined **local_1c8 [2];
  undefined8 local_1b8;
  undefined **local_1a8;
  undefined **local_1a0;
  undefined8 local_188;
  undefined8 local_178;
  undefined8 local_168;
  undefined8 local_158;
  undefined8 local_148;
  undefined8 local_140;
  undefined8 local_138;
  undefined8 local_128;
  undefined8 local_118;
  undefined8 local_110;
  undefined **local_108;
  undefined8 local_f0;
  undefined8 local_e0;
  undefined8 uStack_d8;
  undefined1 local_94;
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_288;
  puVar2 = (undefined8 *)func_0x000141b32e50(*(undefined8 *)(param_1 + 0x18));
  uVar3 = *(longlong *)(param_2 + 8) + 0x1e2421a4798a328;
  uVar3 = (uVar3 >> 0x22 | uVar3 * 0x40000000) ^ 0xe1379e3cb308170d;
  lVar1 = *(longlong *)((uVar3 >> 0x2b | uVar3 << 0x15) + 0x28);
  local_208 = 0;
  local_238 = *(undefined4 *)(puVar2 + 5);
  local_234 = *(undefined4 *)((longlong)puVar2 + 0x2c);
  local_230 = *(undefined4 *)(puVar2 + 6);
  local_22c = 0;
  local_228 = *(undefined4 *)((longlong)puVar2 + 0x34);
  local_224 = *(undefined4 *)(puVar2 + 7);
  local_220 = *(undefined4 *)((longlong)puVar2 + 0x3c);
  local_21c = 0;
  local_218 = *(undefined4 *)(puVar2 + 8);
  local_214 = *(undefined4 *)((longlong)puVar2 + 0x44);
  local_210 = *(undefined4 *)(puVar2 + 9);
  local_20c = *(undefined4 *)((longlong)puVar2 + 0x4c);
  func_0x000141c61990(param_3,1,&local_238,0);
  local_1a8 = &PTR_tls_callback_0_143023420;
  local_188 = 0xffffffffffffffff;
  local_1a0 = &PTR_tls_callback_0_142f7d380;
  local_178 = 0xffffffffffffffff;
  local_108 = &PTR_tls_callback_0_142f7d458;
  local_168 = 0xffffffffffffffff;
  local_158 = 0xffffffffffffffff;
  local_148 = 0xffffffffffffffff;
  local_138 = 0xffffffffffffffff;
  local_128 = 0xffffffffffffffff;
  local_118 = 0xffffffffffffffff;
  local_f0 = 0;
  local_e0 = 0;
  uStack_d8 = 0xffffffffffffffff;
  FUN_1412dcda0(&local_1a8);
  local_140 = *puVar2;
  local_110 = puVar2[1];
  local_94 = 0;
  if (*(char *)(param_3 + 0x88) == DAT_1441881a0) {
    *(undefined1 *)(param_3 + 0x88) = 4;
    *(undefined ****)(param_3 + 0x90) = &local_1a8;
    FUN_141c61a80(param_3,4);
  }
  local_1f0 = 0xffffffffffffffff;
  local_1f8 = &PTR_tls_callback_0_1431d26b8;
  FUN_1412dcb60(&local_1f8);
  local_1e8 = puVar2[2];
  if (*(char *)(param_3 + 0x2a8) == DAT_1441881a0) {
    *(undefined1 *)(param_3 + 0x2a8) = 0x15;
    *(undefined ****)(param_3 + 0x2b0) = &local_1f8;
    FUN_141c61a80(param_3,0x15);
  }
  local_1b8 = 0;
  local_1c8[0] = &PTR_tls_callback_0_1431d6190;
  FUN_141314260(local_1c8);
  local_1d8 = &PTR_tls_callback_0_1431d60f8;
  local_1d0 = *(undefined2 *)((longlong)puVar2 + 0x52);
  local_1ce = *(undefined2 *)((longlong)puVar2 + 0x54);
  local_1cc = 0;
  func_0x000141c61990(param_3,0x40,&local_1d8,0);
  if (*(char *)(param_3 + 0x808) == DAT_1441881a0) {
    *(undefined1 *)(param_3 + 0x808) = 0x40;
    *(undefined ****)(param_3 + 0x810) = local_1c8;
    FUN_141c61a80(param_3,0x40);
  }
  local_268[0] = _DAT_1441880e8;
  if (*(ushort *)(puVar2 + 10) != 0) {
    local_268[0] = *(ushort *)(puVar2 + 10) | 0xc0000000;
  }
                    // WARNING: Subroutine does not return
  FUN_141c51cc0((lVar1 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914309,local_268,
                param_3);
}

