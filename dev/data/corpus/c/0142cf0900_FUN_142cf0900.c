
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cf0900(undefined8 param_1,longlong param_2,longlong *param_3)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  longlong lVar3;
  char cVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  bool bVar8;
  undefined1 auStack_b8 [32];
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined8 uStack_78;
  undefined8 uStack_70;
  undefined8 uStack_68;
  undefined4 uStack_60;
  undefined4 uStack_5c;
  undefined4 uStack_58;
  undefined4 uStack_54;
  undefined8 uStack_50;
  undefined4 uStack_48;
  undefined4 uStack_44;
  undefined4 uStack_40;
  undefined4 uStack_3c;
  undefined8 uStack_38;
  ulonglong local_30;
  
  local_30 = _DAT_143ac5f40 ^ (ulonglong)auStack_b8;
  lVar3 = param_2;
  if (param_2 != 0) {
    do {
      while( true ) {
        param_2 = lVar3;
        puVar1 = *(undefined4 **)(param_2 + 0x38);
        puVar2 = (undefined4 *)param_3[7];
        puVar7 = *(undefined4 **)(*(longlong *)(param_2 + 0x30) + 0x38);
        puVar6 = *(undefined4 **)(param_3[6] + 0x38);
        cVar4 = func_0x000142ced450(puVar1,puVar7);
        if (cVar4 == '\0') {
          puVar7 = puVar1;
        }
        cVar4 = func_0x000142ced450(puVar2,puVar6);
        if (cVar4 == '\0') {
          puVar6 = puVar2;
        }
        cVar4 = FUN_142ceca20(puVar7,puVar6);
        if (cVar4 == '\0') {
          cVar4 = func_0x000142ced450(puVar6,puVar7);
          if (cVar4 == '\0') {
            uStack_68 = ((undefined8 *)param_3[9])[1];
            uStack_70 = *(undefined8 *)param_3[9];
            uStack_48 = *puVar7;
            uStack_44 = puVar7[1];
            uStack_40 = puVar7[2];
            uStack_3c = puVar7[3];
            uStack_38 = *(undefined8 *)(puVar7 + 4);
            iVar5 = FUN_142cecb60(&uStack_68,&uStack_70,&uStack_48);
            bVar8 = iVar5 == -1;
          }
          else {
            uStack_60 = *puVar6;
            uStack_5c = puVar6[1];
            uStack_58 = puVar6[2];
            uStack_54 = puVar6[3];
            uStack_50 = *(undefined8 *)(puVar6 + 4);
            uStack_78 = (*(undefined8 **)(param_2 + 0x48))[1];
            uStack_80 = **(undefined8 **)(param_2 + 0x48);
            iVar5 = FUN_142cecb60(&uStack_78,&uStack_80,&uStack_60);
            bVar8 = iVar5 == 1;
          }
        }
        else {
          uStack_88 = (*(undefined8 **)(param_2 + 0x48))[1];
          uStack_90 = **(undefined8 **)(param_2 + 0x48);
          uStack_98 = *(undefined8 *)(param_3[9] + 8);
          iVar5 = func_0x000142cecb10(&uStack_88,&uStack_90,&uStack_98);
          bVar8 = iVar5 == 1;
        }
        if (!bVar8) break;
        lVar3 = *(longlong *)(param_2 + 0x10);
        if (*(longlong *)(param_2 + 0x10) == 0) {
          *(longlong **)(param_2 + 0x10) = param_3;
          goto LAB_142cf0aa7;
        }
      }
      lVar3 = *(longlong *)(param_2 + 8);
    } while (*(longlong *)(param_2 + 8) != 0);
    *(longlong **)(param_2 + 8) = param_3;
  }
LAB_142cf0aa7:
  *param_3 = param_2;
  param_3[1] = 0;
  param_3[2] = 0;
  *(undefined4 *)(param_3 + 3) = 2;
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_30 ^ (ulonglong)auStack_b8);
}

