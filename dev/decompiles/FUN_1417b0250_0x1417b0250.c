
undefined1 FUN_1417b0250(undefined8 *param_1,int param_2)

{
  char cVar1;
  longlong *plVar2;
  longlong *plVar3;
  
  if (param_2 == 0x176ed263) {
    plVar2 = (longlong *)FUN_1421cd960(&DAT_143d30da0,0x12);
    cVar1 = (**(code **)(*plVar2 + 0x10))(plVar2,&DAT_143d30d00);
    plVar3 = (longlong *)0x0;
    if (cVar1 != '\0') {
      plVar3 = plVar2;
    }
    *param_1 = plVar3;
    return 1;
  }
  if (param_2 == -0x5dd7888a) {
    *(undefined4 *)param_1 = 0;
    return 1;
  }
  return 0;
}

