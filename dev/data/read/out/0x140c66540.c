// FUN_140c66520 undefined FUN_140c66520(void)
// size 77
// callers: [{"name": "FUN_140768600", "address": "140768600"}, {"name": "FUN_1407dfdd0", "address": "1407dfdd0"}, {"name": "FUN_1407f4c70", "address": "1407f4c70"}]
// callees: [{"name": "FUN_142076ab0", "address": "142076ab0"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140c66520(undefined8 param_1,longlong *param_2,longlong param_3)

{
  char cVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  longlong lVar5;
  undefined4 *puVar6;
  undefined1 auStack_58 [32];
  undefined1 auStack_38 [16];
  ulonglong local_28;
  
  local_28 = _DAT_143ac5f40 ^ (ulonglong)auStack_58;
  cVar1 = *(char *)(*(longlong *)(param_3 + 0x18) + 0x13);
  if (cVar1 == '\b') {
    (**(code **)(*param_2 + 0x78))(param_2,param_3);
    FUN_142076ab0(param_3);
  }
  else if (cVar1 == '\x1a') {
    lVar5 = (**(code **)(*param_2 + 0x88))(param_2);
    puVar6 = (undefined4 *)FUN_141c5b950(auStack_38);
    uVar2 = puVar6[1];
    uVar3 = puVar6[2];
    uVar4 = puVar6[3];
    *(undefined4 *)(lVar5 + 0x2040) = *puVar6;
    *(undefined4 *)(lVar5 + 0x2044) = uVar2;
    *(undefined4 *)(lVar5 + 0x2048) = uVar3;
    *(undefined4 *)(lVar5 + 0x204c) = uVar4;
    FUN_142075d00(param_3,param_1,lVar5);
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_28 ^ (ulonglong)auStack_58);
}

