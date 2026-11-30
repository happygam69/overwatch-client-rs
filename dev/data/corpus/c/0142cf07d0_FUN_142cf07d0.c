
void FUN_142cf07d0(undefined8 *param_1,undefined8 *param_2)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  undefined8 *puVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  
  FUN_142cf0900(param_1,*param_1,param_2);
  puVar5 = (undefined8 *)*param_2;
  puVar3 = param_2;
  do {
    if (puVar5 == (undefined8 *)0x0) {
      *(undefined4 *)(puVar3 + 3) = 1;
LAB_142cf0853:
      puVar5 = (undefined8 *)*param_1;
      if ((undefined8 *)*param_1 == (undefined8 *)0x0) {
        *param_1 = param_2;
        puVar5 = param_2;
      }
      for (puVar5 = (undefined8 *)*puVar5; puVar5 != (undefined8 *)0x0;
          puVar5 = (undefined8 *)*puVar5) {
        *param_1 = puVar5;
      }
      return;
    }
    if (*(int *)(puVar5 + 3) == 1) goto LAB_142cf0853;
    puVar1 = (undefined8 *)*puVar5;
    puVar2 = (undefined8 *)puVar1[1];
    puVar4 = puVar2;
    if (puVar2 == puVar5) {
      puVar4 = (undefined8 *)puVar1[2];
    }
    if ((puVar4 == (undefined8 *)0x0) || (*(int *)(puVar4 + 3) != 2)) {
      if (puVar2 == puVar5) {
        if ((undefined8 *)puVar5[1] != puVar3) {
          func_0x000142cf1060(param_1,puVar5);
          puVar5 = puVar3;
        }
        func_0x000142cf10a0(param_1,puVar1);
        *(undefined4 *)(puVar5 + 3) = 1;
        *(undefined4 *)(puVar1 + 3) = 2;
      }
      else {
        if ((undefined8 *)puVar5[1] == puVar3) {
          func_0x000142cf10a0(param_1,puVar5);
          puVar5 = puVar3;
        }
        func_0x000142cf1060(param_1,puVar1);
        *(undefined4 *)(puVar5 + 3) = 1;
        *(undefined4 *)(puVar1 + 3) = 2;
      }
      goto LAB_142cf0853;
    }
    *(undefined4 *)(puVar5 + 3) = 1;
    *(undefined4 *)(puVar4 + 3) = 1;
    *(undefined4 *)(puVar1 + 3) = 2;
    puVar5 = (undefined8 *)*puVar1;
    puVar3 = puVar1;
  } while( true );
}

