
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cbc610(longlong *param_1,ulonglong param_2)

{
  char cVar1;
  longlong lVar2;
  byte bVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  undefined1 auStack_b8 [32];
  undefined4 uStack_98;
  undefined8 uStack_90;
  undefined4 uStack_88;
  float fStack_84;
  undefined8 uStack_80;
  undefined4 uStack_78;
  float fStack_74;
  undefined4 uStack_70;
  undefined4 uStack_6c;
  float fStack_68;
  undefined4 uStack_64;
  ulonglong local_58;
  
  local_58 = _DAT_143ac5f40 ^ (ulonglong)auStack_b8;
  bVar3 = (byte)param_2;
  if (((byte)(*(uint *)(param_1 + 0x21a) >> 1) & 1) != bVar3) {
    fVar4 = (float)func_0x000140ca71c0(param_1,param_2,1);
    fVar8 = 0.02;
    if (0.02 <= fVar4) {
      fVar8 = fVar4;
    }
    fVar5 = (float)func_0x000140ca70f0(param_1,param_2 & 0xff,1);
    uStack_98 = 0;
    uStack_90 = 0;
    uStack_64 = 0xffffffff;
    fVar4 = fVar8 * 0.1;
    if (fVar8 * 0.1 <= fVar5) {
      fVar4 = fVar5;
    }
    uStack_88 = 0;
    uStack_80 = 0;
    fStack_74 = fVar4 + fVar8;
    uStack_78 = 0;
    uStack_70 = 0;
    uStack_6c = 0;
    fStack_84 = fVar8;
    fStack_68 = fVar8;
    cVar1 = func_0x000142cbd170(param_1[0x35b],&uStack_88);
    if (cVar1 != '\0') {
      func_0x000140ca9100(param_1,param_2 & 0xff);
      fVar5 = *(float *)((longlong)param_1 + 0x5b4);
      fVar6 = *(float *)(param_1 + 0xb5);
      if (fVar5 < fVar6) {
        if (bVar3 == 0) {
          fVar7 = *(float *)((longlong)param_1 + 0x10fc) + (fVar5 - fVar6);
        }
        else {
          fVar7 = *(float *)((longlong)param_1 + 0x10fc) - (fVar5 - fVar6);
          fVar6 = fVar5;
        }
        fVar5 = -fVar6;
        if (-fVar6 <= fVar7) {
          fVar5 = fVar7;
        }
        *(float *)((longlong)param_1 + 0x10fc) = fVar5;
        *(float *)(param_1 + 0x220) = fVar5;
      }
      (**(code **)(*param_1 + 0x98))(param_1);
      if ((*(char *)((longlong)param_1 + 0x1a74) == '\0') &&
         (((lVar2 = param_1[0x34d], (short)((ulonglong)lVar2 >> 0x30) != -1 || ((int)lVar2 != -1))
          || ((short)((ulonglong)lVar2 >> 0x20) != 0)))) {
        lVar2 = 0x5b4;
        if (bVar3 == 0) {
          lVar2 = 0x5a8;
        }
        fVar5 = *(float *)(lVar2 + (longlong)param_1);
        fVar4 = fVar5 + fVar4;
        FUN_140ca4eb0(param_1,fVar8,fVar4);
        *(float *)(param_1 + 0x34e) = (fVar4 * 0.5 + fVar8) - fVar5;
      }
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_58 ^ (ulonglong)auStack_b8);
}

