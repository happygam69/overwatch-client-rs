
longlong * FUN_142ec6000(longlong *param_1,undefined8 *param_2)

{
  char cVar1;
  undefined8 *puVar2;
  undefined8 uVar3;
  undefined8 *puVar4;
  undefined1 local_res8;
  undefined1 auStack_2c8 [704];
  
  puVar2 = (undefined8 *)func_0x000141b1ab00(0xc98,local_res8,local_res8);
  puVar4 = (undefined8 *)0x0;
  if (puVar2 != (undefined8 *)0x0) {
    puVar2[1] = 0;
    *puVar2 = &PTR_FUN_143615d70;
    puVar2[2] = 0;
    puVar2[3] = 0;
    puVar2[4] = 0;
    puVar2[5] = 0;
    puVar2[6] = 0;
    puVar2[7] = *param_2;
    FUN_14053b270(puVar2 + 8,param_2[1],param_2[2],0x10);
    FUN_14053b270(puVar2 + 0xd,param_2[6],param_2[7],0x10);
    FUN_142ec4260(puVar2 + 0x12,param_2 + 0xb);
    FUN_142ec4920(puVar2 + 0x8f,param_2 + 0x88);
    uVar3 = FUN_142ec6580(puVar2,auStack_2c8);
    FUN_142ecf110(puVar2 + 0xb1,uVar3);
    puVar4 = puVar2 + 0x185;
    puVar2[0x189] = 0;
    *puVar4 = 0;
    puVar2[0x186] = puVar4;
    puVar2[0x187] = puVar4;
    puVar2[0x188] = 0;
    puVar2[0x18a] = 0;
    puVar2[0x18b] = 0;
    puVar2[0x18c] = 0;
    puVar2[0x18d] = 0;
    puVar2[0x18e] = 0;
    puVar2[399] = 0;
    puVar2[400] = 0;
    *(undefined1 *)(puVar2 + 0x191) = 2;
    *(undefined4 *)((longlong)puVar2 + 0xc8c) = 0;
    puVar2[0x192] = 0;
    puVar4 = puVar2;
  }
  *param_1 = (longlong)puVar4;
  cVar1 = FUN_142ec84f0(puVar4);
  if (cVar1 == '\0') {
    puVar4 = (undefined8 *)*param_1;
    *param_1 = 0;
    if (puVar4 != (undefined8 *)0x0) {
      (**(code **)*puVar4)(puVar4,5);
    }
  }
  return param_1;
}

