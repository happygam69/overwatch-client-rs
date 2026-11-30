
float FUN_140caa100(longlong param_1,undefined8 param_2,byte *param_3)

{
  char cVar1;
  longlong *plVar2;
  longlong *plVar3;
  int iVar4;
  longlong *plVar5;
  float fVar6;
  float fVar7;
  
  fVar7 = 1.0;
  plVar2 = (longlong *)func_0x000140b91e70(param_1 + 0x1b18);
  if (plVar2 == (longlong *)0x0) {
    return 1.0;
  }
  iVar4 = 0;
  if (0 < (int)plVar2[1]) {
    do {
      plVar3 = (longlong *)FUN_140d73d50(*plVar2 + (longlong)iVar4 * 0x28);
      if (plVar3 != (longlong *)0x0) {
        cVar1 = (**(code **)(*plVar3 + 0x10))(plVar3,&DAT_143c32650);
        plVar5 = (longlong *)0x0;
        if (cVar1 != '\0') {
          plVar5 = plVar3;
        }
        if (plVar5 != (longlong *)0x0) {
          fVar6 = (float)FUN_140eb0270(plVar5);
          fVar7 = fVar7 * fVar6;
          *param_3 = *param_3 | 0.0 < *(float *)((longlong)plVar5 + 0x1c4);
        }
      }
      iVar4 = iVar4 + 1;
    } while (iVar4 < (int)plVar2[1]);
  }
  return fVar7;
}

