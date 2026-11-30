
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Make one CDN index page current: whole-file pointer arithmetic, or an HTTP range read with a
// full-page requirement and a per-page MD5 reject

void CdnIndexPageResident(undefined8 *param_1,int param_2)

{
  byte bVar1;
  uint uVar2;
  undefined8 uVar3;
  char cVar4;
  int iVar5;
  longlong lVar6;
  undefined1 auStack_1e8 [32];
  int iStack_1c8;
  undefined8 uStack_1c0;
  undefined8 uStack_1b8;
  int aiStack_1a8 [2];
  undefined1 auStack_1a0 [24];
  undefined1 auStack_188 [96];
  undefined1 auStack_128 [256];
  ulonglong local_28;
  
  local_28 = _DAT_143ac5f40 ^ (ulonglong)auStack_1e8;
  if (*(char *)(param_1 + 7) == '\0') {
    *(int *)(param_1 + 0x14) = param_2;
    param_1[0x13] = (ulonglong)(uint)(param_2 * *(int *)((longlong)param_1 + 0x6c)) + param_1[10];
  }
  else if (*(int *)(param_1 + 0x14) != param_2) {
    *(undefined4 *)(param_1 + 0x14) = 0xffffffff;
    iStack_1c8 = *(int *)((longlong)param_1 + 0x6c);
    uStack_1b8 = 0;
    uStack_1c0 = 0;
    lVar6 = FUN_142522870(*param_1,param_1 + 8,param_1[0x13],iStack_1c8 * param_2);
    if (lVar6 != 0) {
      aiStack_1a8[0] = 0;
      cVar4 = FUN_142522380(*param_1,lVar6,aiStack_1a8);
      if ((cVar4 == '\0') && (iVar5 = *(int *)((longlong)param_1 + 0x6c), aiStack_1a8[0] == iVar5))
      {
        bVar1 = *(byte *)((longlong)param_1 + 0x5f);
        uVar3 = param_1[0x13];
        uVar2 = *(uint *)((longlong)param_1 + 0x7c);
        lVar6 = param_1[0x11];
        Md5Init(auStack_188);
        Md5Update(auStack_188,uVar3,iVar5);
        Md5Final(auStack_188,auStack_1a0);
        iVar5 = memcmp((void *)((longlong)(int)((uint)bVar1 * param_2) + (ulonglong)uVar2 + lVar6),
                       auStack_1a0,(ulonglong)*(byte *)((longlong)param_1 + 0x5f));
        if (iVar5 == 0) {
          *(int *)(param_1 + 0x14) = param_2;
        }
      }
      else {
        FUN_142523350(auStack_128,0x100,cVar4);
      }
    }
  }
  FUN_1426c3d40(local_28 ^ (ulonglong)auStack_1e8);
  return;
}

