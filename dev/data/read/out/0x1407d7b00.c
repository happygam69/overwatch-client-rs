// FUN_1407d7b00 undefined FUN_1407d7b00(void)
// size 98
// callers: []
// callees: [{"name": "FUN_140829240", "address": "140829240"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1407d7b00(longlong param_1,longlong param_2)

{
  longlong *plVar1;
  undefined8 uVar2;
  longlong lVar3;
  int iVar4;
  byte *pbVar5;
  undefined1 *puVar6;
  ulonglong uVar7;
  longlong *plVar8;
  undefined1 auStack_158 [32];
  undefined1 auStack_138 [8];
  undefined1 auStack_130 [32];
  undefined1 auStack_110 [40];
  undefined4 uStack_e8;
  undefined4 uStack_e4;
  undefined4 uStack_e0;
  undefined4 uStack_dc;
  undefined4 uStack_d8;
  undefined4 uStack_d4;
  undefined4 uStack_d0;
  undefined4 uStack_cc;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined8 uStack_78;
  undefined4 uStack_70;
  undefined1 *puStack_68;
  undefined8 uStack_60;
  longlong local_58;
  undefined1 auStack_50 [24];
  ulonglong local_38;
  
  local_38 = _DAT_143ac5f40 ^ (ulonglong)auStack_158;
  if (*(uint *)(param_1 + 0x3ac) < 0x11) {
    puVar6 = (undefined1 *)(param_1 + 0x398);
  }
  else {
    puVar6 = *(undefined1 **)(param_1 + 0x398);
  }
  *puVar6 = 0;
  *(undefined4 *)(param_1 + 0x3a8) = 0;
  FUN_140829240(param_2);
  if (*(char *)(param_1 + 0x29c) == '\0') goto LAB_1407d7e29;
  FUN_141bb8c50(auStack_110,param_2 + 400);
  for (plVar1 = *(longlong **)(param_1 + 1000); plVar8 = (longlong *)0x0, plVar1 != (longlong *)0x0;
      plVar1 = (longlong *)plVar1[1]) {
    FUN_141bb8c50(auStack_130,plVar1 + 0x38);
    iVar4 = func_0x000141bb91d0(auStack_110,auStack_130);
    FUN_141bb8ea0(auStack_130);
    plVar8 = plVar1;
    if (iVar4 == 0) break;
  }
  FUN_141bb8ea0(auStack_110);
  lVar3 = _DAT_143b7f410;
  pbVar5 = (byte *)func_0x0001407b50f0(auStack_138);
  uVar7 = *(longlong *)(lVar3 + 0x160) + 0x3fa981c8e7192fa6;
  uVar7 = (uVar7 >> 0x1f | uVar7 << 0x21) ^ 0x8784b4333a580288;
  uVar2 = *(undefined8 *)
           ((uVar7 >> 0x29 | uVar7 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar5 * 8);
  puStack_68 = auStack_50;
  uStack_e8 = _DAT_144188150;
  uStack_e4 = uRam0000000144188154;
  uStack_e0 = _DAT_144188158;
  uStack_dc = uRam000000014418815c;
  local_58 = -0x7ffffffffffffff1;
  uStack_d8 = _DAT_144188150;
  uStack_d4 = uRam0000000144188154;
  uStack_d0 = _DAT_144188158;
  uStack_cc = uRam000000014418815c;
  uStack_60 = 0;
  auStack_50[0] = 0;
  uStack_c8 = 0;
  uStack_c0 = 0;
  uStack_b8 = 0;
  uStack_b0 = 0;
  uStack_a8 = 0;
  uStack_a0 = 0;
  uStack_98 = 0;
  uStack_90 = 0;
  uStack_88 = 0;
  uStack_80 = 0;
  uStack_78 = 0;
  uStack_70 = 0;
  func_0x000142c926b0(&uStack_e8);
  if (plVar8 == (longlong *)0x0) {
    if (*(uint *)(param_1 + 0x3f8) < 0x14) {
      plVar8 = Alloc(0x300,0);
      if (plVar8 == (longlong *)0x0) goto LAB_1407d7d0a;
      *plVar8 = 0;
      plVar8[1] = 0;
      func_0x000141bb8e80(plVar8 + 2);
      func_0x0001407b6830(plVar8 + 6);
      *(undefined1 *)(plVar8 + 0x5f) = 0;
    }
    else {
      plVar8 = *(longlong **)(param_1 + 0x3f0);
      if (plVar8 == (longlong *)0x0) {
LAB_1407d7d0a:
        plVar8 = (longlong *)0x0;
      }
      else {
        lVar3 = *plVar8;
        *(longlong *)(param_1 + 0x3f0) = lVar3;
        if (lVar3 == 0) {
          *(int *)(param_1 + 0x3f8) = *(int *)(param_1 + 0x3f8) + -1;
          *(undefined8 *)(param_1 + 1000) = 0;
        }
        else {
          *(undefined8 *)(lVar3 + 8) = 0;
          *(int *)(param_1 + 0x3f8) = *(int *)(param_1 + 0x3f8) + -1;
        }
      }
    }
    if (*(undefined8 **)(param_1 + 1000) == (undefined8 *)0x0) {
      *(longlong **)(param_1 + 0x3f0) = plVar8;
    }
    else {
      **(undefined8 **)(param_1 + 1000) = plVar8;
    }
    plVar8[1] = *(longlong *)(param_1 + 1000);
    *plVar8 = 0;
    *(int *)(param_1 + 0x3f8) = *(int *)(param_1 + 0x3f8) + 1;
    *(longlong **)(param_1 + 1000) = plVar8;
    uStack_c8 = *(undefined8 *)(param_2 + 0x118);
    uStack_e8 = *(undefined4 *)(param_2 + 0xd8);
    uStack_e4 = *(undefined4 *)(param_2 + 0xdc);
    uStack_e0 = *(undefined4 *)(param_2 + 0xe0);
    uStack_dc = *(undefined4 *)(param_2 + 0xe4);
    uStack_c0 = *(undefined8 *)(param_2 + 0x120);
    uStack_d8 = *(undefined4 *)(param_2 + 0xe8);
    uStack_d4 = *(undefined4 *)(param_2 + 0xec);
    uStack_d0 = *(undefined4 *)(param_2 + 0xf0);
    uStack_cc = *(undefined4 *)(param_2 + 0xf4);
    uStack_b8 = *(undefined8 *)(param_2 + 0x128);
    uStack_b0 = *(undefined8 *)(param_2 + 0x130);
    uStack_a8 = *(undefined8 *)(param_2 + 0x138);
    uStack_98 = *(undefined8 *)(param_2 + 0x148);
    uStack_90 = *(undefined8 *)(param_2 + 0x150);
    uStack_88 = CONCAT44(*(undefined4 *)(param_2 + 0x15c),*(undefined4 *)(param_2 + 0x160));
    uStack_80 = CONCAT44(uStack_80._4_4_,*(undefined4 *)(param_2 + 0x158));
    func_0x0001407b4b50(uVar2,&uStack_e8);
  }
  FUN_141bba6d0(plVar8 + 2,*(undefined8 *)(param_2 + 0x2a0),*(undefined4 *)(param_2 + 0x2a8));
  FUN_142c872a0(plVar8 + 6,param_2);
  if (*(longlong *)(param_2 + 8) != 0) {
    *(undefined1 *)(plVar8 + 0x5f) = 1;
  }
  FUN_14213f6c0(param_1 + 0x18);
  if (-1 < local_58) {
    thunk_FUN_141baff90(puStack_68);
  }
LAB_1407d7e29:
  FUN_1426c3d40(local_38 ^ (ulonglong)auStack_158);
  return;
}

