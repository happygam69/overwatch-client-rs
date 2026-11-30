
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cb86c0(longlong param_1,undefined8 param_2,undefined8 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined8 uVar2;
  float extraout_XMM0_Dc;
  float fVar3;
  float fVar4;
  undefined1 auStack_cd8 [192];
  undefined4 local_c18;
  undefined4 local_bd8;
  undefined1 local_bc8 [16];
  float local_bb8;
  float fStack_bb4;
  float fStack_bb0;
  float fStack_bac;
  undefined8 local_ba8;
  float local_b98;
  float fStack_b94;
  float fStack_b90;
  ulonglong local_e8;
  
  local_e8 = _DAT_143ac5f40 ^ (ulonglong)auStack_cd8;
  local_bd8 = param_4;
  local_ba8 = param_3;
  uVar1 = func_0x000140ca7400();
  local_c18 = FUN_1426cd3d0();
  uVar2 = func_0x000142cbcec0(*(undefined8 *)(param_1 + 0x1ad8));
  local_bb8 = *(float *)(param_1 + 0x1140);
  fStack_bb4 = *(float *)(param_1 + 0x1144);
  fStack_bb0 = *(float *)(param_1 + 0x1148);
  fStack_bac = *(float *)(param_1 + 0x114c);
  FUN_140ca7700(param_1,&local_b98,&local_bb8);
  fVar3 = ((float)uVar2 - local_b98) * *(float *)(param_1 + 0xc0);
  fVar4 = ((float)((ulonglong)uVar2 >> 0x20) - fStack_b94) * *(float *)(param_1 + 0xc4);
  fStack_bac = (extraout_XMM0_Dc - fStack_b90) * *(float *)(param_1 + 200);
  local_bb8 = fVar4 + fVar3 + fStack_bac;
  fStack_bb4 = fVar4 + fVar3 + fStack_bac;
  fStack_bb0 = fVar4 + fVar3 + fStack_bac;
  fStack_bac = fVar4 + fVar3 + fStack_bac;
  if ((*(uint *)(param_1 + 0x10d0) & 0x80000c) == 0) {
    func_0x000140ca7430(param_1);
    fVar3 = *(float *)(param_1 + 0x1154) * *(float *)(param_1 + 0x1154) +
            *(float *)(param_1 + 0x1150) * *(float *)(param_1 + 0x1150) +
            *(float *)(param_1 + 0x1158) * *(float *)(param_1 + 0x1158);
    if (1.17549435e-36 < fVar3) {
      rsqrtss(ZEXT416((uint)fVar3),ZEXT416((uint)fVar3));
    }
    func_0x000140ca72b0(param_1);
    FUN_1426de990(uVar1);
  }
                    // WARNING: Subroutine does not return
  FUN_140c9e670(param_1 + 0x10d0,local_bc8);
}

