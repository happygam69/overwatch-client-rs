
void FUN_142cf0cc0(longlong *param_1,longlong *param_2)

{
  longlong *plVar1;
  longlong *plVar2;
  undefined8 *puVar3;
  longlong lVar4;
  
  plVar2 = (longlong *)*param_1;
  if (param_2 == plVar2) {
    if (plVar2[1] == 0) {
      lVar4 = plVar2[2];
      *param_1 = lVar4;
      if (lVar4 == 0) {
        *param_2 = 0;
        param_2[1] = 0;
        param_2[2] = 0;
        *(undefined4 *)(param_2 + 3) = 0;
        return;
      }
    }
    else {
      *param_1 = plVar2[1];
    }
  }
  plVar2 = (longlong *)param_2[1];
  if (plVar2 == (longlong *)0x0) {
    if (param_2[2] != 0) {
      lVar4 = *param_2;
      plVar2 = (longlong *)param_2[2];
      if (lVar4 != 0) {
        if (*(longlong **)(lVar4 + 8) == param_2) {
          *(longlong **)(lVar4 + 8) = plVar2;
        }
        else {
          *(longlong **)(lVar4 + 0x10) = plVar2;
        }
      }
      *plVar2 = *param_2;
      *param_2 = 0;
      param_2[2] = 0;
      *(undefined4 *)(plVar2 + 3) = 1;
      plVar2 = *(longlong **)*param_1;
      if (plVar2 != (longlong *)0x0) {
        do {
          *param_1 = (longlong)plVar2;
          plVar2 = (longlong *)*plVar2;
        } while (plVar2 != (longlong *)0x0);
        *param_2 = 0;
        param_2[1] = 0;
        param_2[2] = 0;
        *(undefined4 *)(param_2 + 3) = 0;
        return;
      }
LAB_142cf0d5f:
      *param_2 = 0;
      param_2[1] = 0;
      param_2[2] = 0;
      *(undefined4 *)(param_2 + 3) = 0;
      return;
    }
    plVar2 = (longlong *)*param_2;
    puVar3 = (undefined8 *)0x0;
    if ((longlong *)plVar2[1] == param_2) {
      plVar2[1] = 0;
    }
    else {
      plVar2[2] = 0;
    }
    *param_2 = 0;
    if ((int)param_2[3] == 2) {
      for (puVar3 = *(undefined8 **)*param_1; puVar3 != (undefined8 *)0x0;
          puVar3 = (undefined8 *)*puVar3) {
        *param_1 = (longlong)puVar3;
      }
      goto LAB_142cf0d5f;
    }
    lVar4 = plVar2[1];
    if (lVar4 == 0) {
      lVar4 = plVar2[2];
    }
  }
  else {
    plVar1 = (longlong *)param_2[2];
    if (plVar1 == (longlong *)0x0) {
      lVar4 = *param_2;
      if (lVar4 != 0) {
        if (*(longlong **)(lVar4 + 8) == param_2) {
          *(longlong **)(lVar4 + 8) = plVar2;
        }
        else {
          *(longlong **)(lVar4 + 0x10) = plVar2;
        }
      }
      *plVar2 = *param_2;
      *param_2 = 0;
      param_2[1] = 0;
      *(undefined4 *)(plVar2 + 3) = 1;
      plVar2 = *(longlong **)*param_1;
      if (plVar2 != (longlong *)0x0) {
        do {
          *param_1 = (longlong)plVar2;
          plVar2 = (longlong *)*plVar2;
        } while (plVar2 != (longlong *)0x0);
        *param_2 = 0;
        param_2[1] = 0;
        param_2[2] = 0;
        *(undefined4 *)(param_2 + 3) = 0;
        return;
      }
      goto LAB_142cf0d5f;
    }
    for (plVar2 = (longlong *)plVar1[1]; plVar2 != (longlong *)0x0; plVar2 = (longlong *)plVar2[1])
    {
      plVar1 = plVar2;
    }
    plVar2 = (longlong *)*plVar1;
    lVar4 = *param_2;
    puVar3 = (undefined8 *)plVar1[2];
    if (plVar2 == param_2) {
      if (lVar4 != 0) {
        if (*(longlong **)(lVar4 + 8) == param_2) {
          *(longlong **)(lVar4 + 8) = plVar1;
        }
        else {
          *(longlong **)(lVar4 + 0x10) = plVar1;
        }
      }
      *plVar1 = lVar4;
      plVar1[1] = param_2[1];
      *(longlong **)param_2[1] = plVar1;
      *param_2 = 0;
      param_2[1] = 0;
      param_2[2] = 0;
      if ((int)plVar1[3] == 2) {
        *(int *)(plVar1 + 3) = (int)param_2[3];
        for (puVar3 = *(undefined8 **)*param_1; puVar3 != (undefined8 *)0x0;
            puVar3 = (undefined8 *)*puVar3) {
          *param_1 = (longlong)puVar3;
        }
        goto LAB_142cf103f;
      }
      if (puVar3 != (undefined8 *)0x0) {
        *(undefined4 *)(puVar3 + 3) = 1;
        *(int *)(plVar1 + 3) = (int)param_2[3];
        for (puVar3 = *(undefined8 **)*param_1; puVar3 != (undefined8 *)0x0;
            puVar3 = (undefined8 *)*puVar3) {
          *param_1 = (longlong)puVar3;
        }
        goto LAB_142cf103f;
      }
      lVar4 = plVar1[1];
      *(int *)(plVar1 + 3) = (int)param_2[3];
      plVar2 = plVar1;
    }
    else {
      if (puVar3 != (undefined8 *)0x0) {
        *puVar3 = plVar2;
      }
      plVar2[1] = (longlong)puVar3;
      if (lVar4 != 0) {
        if (*(longlong **)(lVar4 + 8) == param_2) {
          *(longlong **)(lVar4 + 8) = plVar1;
        }
        else {
          *(longlong **)(lVar4 + 0x10) = plVar1;
        }
      }
      *plVar1 = lVar4;
      plVar1[1] = param_2[1];
      plVar1[2] = param_2[2];
      *(longlong **)param_2[1] = plVar1;
      *(longlong **)param_2[2] = plVar1;
      *param_2 = 0;
      param_2[1] = 0;
      param_2[2] = 0;
      if ((int)plVar1[3] == 2) {
        *(int *)(plVar1 + 3) = (int)param_2[3];
        for (puVar3 = *(undefined8 **)*param_1; puVar3 != (undefined8 *)0x0;
            puVar3 = (undefined8 *)*puVar3) {
          *param_1 = (longlong)puVar3;
        }
        goto LAB_142cf103f;
      }
      if (puVar3 != (undefined8 *)0x0) {
        *(undefined4 *)(puVar3 + 3) = 1;
        *(int *)(plVar1 + 3) = (int)param_2[3];
        for (puVar3 = *(undefined8 **)*param_1; puVar3 != (undefined8 *)0x0;
            puVar3 = (undefined8 *)*puVar3) {
          *param_1 = (longlong)puVar3;
        }
        goto LAB_142cf103f;
      }
      *(int *)(plVar1 + 3) = (int)param_2[3];
      lVar4 = plVar2[2];
    }
  }
  FUN_142cefe30(param_1,puVar3,lVar4,plVar2);
  for (puVar3 = *(undefined8 **)*param_1; puVar3 != (undefined8 *)0x0;
      puVar3 = (undefined8 *)*puVar3) {
    *param_1 = (longlong)puVar3;
  }
LAB_142cf103f:
  *param_2 = 0;
  param_2[1] = 0;
  param_2[2] = 0;
  *(undefined4 *)(param_2 + 3) = 0;
  return;
}

