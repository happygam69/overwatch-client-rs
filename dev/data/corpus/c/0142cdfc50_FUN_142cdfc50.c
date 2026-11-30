
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cdfc50(longlong param_1,undefined4 param_2,int param_3,undefined4 param_4)

{
  longlong lVar1;
  bool bVar2;
  char cVar3;
  int iVar4;
  undefined1 auStack_1a8 [32];
  undefined4 uStack_188;
  undefined1 *puStack_180;
  float afStack_178 [4];
  undefined1 auStack_168 [256];
  undefined1 *puStack_68;
  undefined8 uStack_60;
  ulonglong local_58;
  
  local_58 = _DAT_143ac5f40 ^ (ulonglong)auStack_1a8;
  iVar4 = 0;
  if (*(char *)(param_1 + 0x88) == '\0') goto LAB_142cdfdaf;
  puStack_68 = auStack_168;
  bVar2 = false;
  uStack_60 = 0x20;
  if (*(longlong *)(param_1 + 0x148) == 0) {
    for (lVar1 = *(longlong *)(param_1 + 0x140); lVar1 != 0; lVar1 = *(longlong *)(lVar1 + 0x150)) {
      cVar3 = FUN_142cdf1c0(lVar1);
      if (cVar3 == '\0') goto LAB_142cdfdaf;
    }
LAB_142cdfcfc:
    FUN_142cdf220(param_1,param_4);
    if (0 < param_3) {
      do {
        if (bVar2) {
          puStack_180 = auStack_168;
          uStack_188 = 1;
          FUN_142cc4cd0(*(undefined2 *)(param_1 + 0x58),param_2,*(undefined4 *)(param_1 + 8),
                        *(undefined4 *)(param_1 + 0xc));
        }
        else {
          uStack_188 = CONCAT31(uStack_188._1_3_,1);
          FUN_142cc4bb0();
        }
        afStack_178[0] = 3.4028235e+38;
        iVar4 = iVar4 + 1;
        DmResidualQuery(param_1,param_2,afStack_178);
      } while ((afStack_178[0] < 0.5) && (iVar4 < param_3));
    }
    FUN_142cdf350(param_1);
  }
  else {
    bVar2 = true;
    cVar3 = FUN_142cdf080(param_1,auStack_168);
    if (cVar3 != '\0') goto LAB_142cdfcfc;
  }
  if (puStack_68 != auStack_168) {
    func_0x000142cadf00();
  }
LAB_142cdfdaf:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_58 ^ (ulonglong)auStack_1a8);
}

