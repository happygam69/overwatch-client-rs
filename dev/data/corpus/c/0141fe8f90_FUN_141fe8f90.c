
longlong FUN_141fe8f90(longlong param_1,undefined8 param_2,longlong param_3)

{
  char cVar1;
  longlong lVar2;
  int iVar3;
  longlong *plVar4;
  undefined8 local_res8;
  
  local_res8 = param_2;
  lVar2 = func_0x000140608b80(param_1 + 0x160,&local_res8);
  if (lVar2 != 0) {
    plVar4 = (longlong *)(lVar2 + 0x28);
    iVar3 = 0;
    if (*(ushort *)(lVar2 + 0x24) != 0) {
      do {
        if (*plVar4 == param_3) {
          cVar1 = func_0x000141fcbf40(plVar4[2]);
          if (cVar1 == '\0') {
            return param_3;
          }
          return plVar4[1];
        }
        iVar3 = iVar3 + 1;
        plVar4 = plVar4 + 4;
      } while (iVar3 < (int)(uint)*(ushort *)(lVar2 + 0x24));
    }
  }
  return param_3;
}

