
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140ca7020(longlong param_1,float *param_2)

{
  undefined8 uVar1;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dd;
  undefined1 auStack_68 [32];
  undefined8 local_48;
  undefined8 uStack_40;
  float local_38;
  float fStack_34;
  float fStack_30;
  float fStack_2c;
  float local_28;
  undefined4 local_24;
  ulonglong local_18;
  float fVar2;
  
  local_18 = _DAT_143ac5f40 ^ (ulonglong)auStack_68;
  if (*(longlong *)(param_1 + 0x1ad8) != 0) {
    local_38 = 0.0;
    fStack_34 = 0.0;
    fStack_30 = 0.0;
    fStack_2c = 0.0;
    local_48 = 0;
    uStack_40 = 0;
    local_28 = 0.0;
    local_24 = 0xffffffff;
    func_0x000142cbcea0(*(longlong *)(param_1 + 0x1ad8),&local_48);
    uVar1 = func_0x000142cbcec0(*(undefined8 *)(param_1 + 0x1ad8));
    fVar2 = (float)((ulonglong)uVar1 >> 0x20);
    *param_2 = (float)uVar1 + (float)local_48;
    param_2[1] = fVar2 + local_48._4_4_;
    param_2[2] = extraout_XMM0_Dc + (float)uStack_40;
    param_2[3] = extraout_XMM0_Dd + uStack_40._4_4_;
    param_2[4] = (float)uVar1 + local_38;
    param_2[5] = fVar2 + fStack_34;
    param_2[6] = extraout_XMM0_Dc + fStack_30;
    param_2[7] = extraout_XMM0_Dd + fStack_2c;
    param_2[8] = local_28;
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_18 ^ (ulonglong)auStack_68);
}

