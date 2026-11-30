
void FUN_142cec360(undefined8 *param_1,undefined8 *param_2,undefined8 *param_3,code *param_4)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 *puVar7;
  char cVar8;
  undefined8 *puVar9;
  undefined8 *puVar10;
  undefined8 *puVar11;
  undefined8 *puVar12;
  longlong lVar13;
  undefined8 *puVar14;
  undefined8 *puVar15;
  
  puVar14 = param_2 + ((longlong)param_3 - (longlong)param_2 >> 5) * 2;
  lVar13 = (longlong)param_3 + (-0x10 - (longlong)param_2) >> 4;
  if (lVar13 < 0x29) {
    puVar15 = param_3 + -2;
    puVar9 = param_2;
  }
  else {
    lVar13 = lVar13 + 1 >> 3;
    FUN_142cec2e0(param_2,param_2 + lVar13 * 2,param_2 + lVar13 * 4);
    FUN_142cec2e0(puVar14 + lVar13 * -2,puVar14,puVar14 + lVar13 * 2,param_4);
    puVar15 = param_3 + lVar13 * -2 + -2;
    FUN_142cec2e0(param_3 + lVar13 * -4 + -2,puVar15,param_3 + -2,param_4);
    puVar9 = param_2 + lVar13 * 2;
  }
  FUN_142cec2e0(puVar9,puVar14,puVar15,param_4);
  puVar9 = puVar14;
  for (puVar15 = puVar14; param_2 < puVar15; puVar15 = puVar15 + -2) {
    puVar9 = puVar9 + -2;
    cVar8 = (*param_4)(puVar9,puVar15);
    if ((cVar8 != '\0') || (cVar8 = (*param_4)(puVar15,puVar9), cVar8 != '\0')) break;
  }
  do {
    puVar14 = puVar14 + 2;
    puVar9 = puVar14;
    puVar10 = puVar15;
    if ((param_3 <= puVar14) || (cVar8 = (*param_4)(puVar14,puVar15), cVar8 != '\0')) break;
    cVar8 = (*param_4)(puVar15,puVar14);
  } while (cVar8 == '\0');
joined_r0x000142cec483:
  do {
    puVar7 = puVar15;
    if (param_3 <= puVar9) {
joined_r0x000142cec4c0:
      for (; param_2 < puVar7; puVar7 = puVar7 + -2) {
        puVar12 = puVar15 + -2;
        cVar8 = (*param_4)(puVar12,puVar10);
        puVar11 = puVar10;
        if (cVar8 == '\0') {
          cVar8 = (*param_4)(puVar10,puVar12);
          if (cVar8 != '\0') break;
          puVar11 = puVar10 + -2;
          if (puVar11 != puVar12) {
            uVar1 = *(undefined4 *)((longlong)puVar15 + -0xc);
            uVar2 = *(undefined4 *)(puVar15 + -1);
            uVar3 = *(undefined4 *)((longlong)puVar15 + -4);
            uVar4 = *puVar11;
            uVar5 = puVar10[-1];
            *(undefined4 *)puVar11 = *(undefined4 *)puVar12;
            *(undefined4 *)((longlong)puVar10 + -0xc) = uVar1;
            *(undefined4 *)(puVar10 + -1) = uVar2;
            *(undefined4 *)((longlong)puVar10 + -4) = uVar3;
            *puVar12 = uVar4;
            puVar15[-1] = uVar5;
          }
        }
        puVar15 = puVar12;
        puVar10 = puVar11;
      }
      if (puVar7 == param_2) {
        if (puVar9 == param_3) {
          *param_1 = puVar10;
          param_1[1] = puVar14;
          return;
        }
        if (puVar14 != puVar9) {
          uVar4 = puVar14[1];
          uVar5 = *puVar10;
          uVar6 = puVar10[1];
          *puVar10 = *puVar14;
          puVar10[1] = uVar4;
          *puVar14 = uVar5;
          puVar14[1] = uVar6;
        }
        uVar1 = *(undefined4 *)((longlong)puVar9 + 4);
        uVar2 = *(undefined4 *)(puVar9 + 1);
        uVar3 = *(undefined4 *)((longlong)puVar9 + 0xc);
        uVar4 = *puVar10;
        uVar5 = puVar10[1];
        *(undefined4 *)puVar10 = *(undefined4 *)puVar9;
        *(undefined4 *)((longlong)puVar10 + 4) = uVar1;
        *(undefined4 *)(puVar10 + 1) = uVar2;
        *(undefined4 *)((longlong)puVar10 + 0xc) = uVar3;
        *puVar9 = uVar4;
        puVar9[1] = uVar5;
        puVar14 = puVar14 + 2;
        puVar9 = puVar9 + 2;
        puVar15 = puVar7;
        puVar10 = puVar10 + 2;
      }
      else {
        puVar15 = puVar7 + -2;
        if (puVar9 == param_3) {
          puVar11 = puVar10 + -2;
          if (puVar15 != puVar11) {
            uVar4 = puVar10[-1];
            uVar5 = *puVar15;
            uVar6 = puVar7[-1];
            *puVar15 = *puVar11;
            puVar7[-1] = uVar4;
            *puVar11 = uVar5;
            puVar10[-1] = uVar6;
          }
          uVar1 = *(undefined4 *)((longlong)puVar14 + -0xc);
          uVar2 = *(undefined4 *)(puVar14 + -1);
          uVar3 = *(undefined4 *)((longlong)puVar14 + -4);
          uVar4 = *puVar11;
          uVar5 = puVar10[-1];
          *(undefined4 *)puVar11 = *(undefined4 *)(puVar14 + -2);
          *(undefined4 *)((longlong)puVar10 + -0xc) = uVar1;
          *(undefined4 *)(puVar10 + -1) = uVar2;
          *(undefined4 *)((longlong)puVar10 + -4) = uVar3;
          puVar14[-2] = uVar4;
          puVar14[-1] = uVar5;
          puVar14 = puVar14 + -2;
          puVar10 = puVar11;
        }
        else {
          uVar4 = *puVar9;
          uVar5 = puVar9[1];
          uVar1 = *(undefined4 *)((longlong)puVar7 + -0xc);
          uVar2 = *(undefined4 *)(puVar7 + -1);
          uVar3 = *(undefined4 *)((longlong)puVar7 + -4);
          *(undefined4 *)puVar9 = *(undefined4 *)puVar15;
          *(undefined4 *)((longlong)puVar9 + 4) = uVar1;
          *(undefined4 *)(puVar9 + 1) = uVar2;
          *(undefined4 *)((longlong)puVar9 + 0xc) = uVar3;
          *puVar15 = uVar4;
          puVar7[-1] = uVar5;
          puVar9 = puVar9 + 2;
        }
      }
      goto joined_r0x000142cec483;
    }
    cVar8 = (*param_4)(puVar10,puVar9);
    if (cVar8 == '\0') {
      cVar8 = (*param_4)(puVar9,puVar10);
      if (cVar8 != '\0') goto joined_r0x000142cec4c0;
      if (puVar14 != puVar9) {
        uVar1 = *(undefined4 *)((longlong)puVar9 + 4);
        uVar2 = *(undefined4 *)(puVar9 + 1);
        uVar3 = *(undefined4 *)((longlong)puVar9 + 0xc);
        uVar4 = *puVar14;
        uVar5 = puVar14[1];
        *(undefined4 *)puVar14 = *(undefined4 *)puVar9;
        *(undefined4 *)((longlong)puVar14 + 4) = uVar1;
        *(undefined4 *)(puVar14 + 1) = uVar2;
        *(undefined4 *)((longlong)puVar14 + 0xc) = uVar3;
        *puVar9 = uVar4;
        puVar9[1] = uVar5;
      }
      puVar14 = puVar14 + 2;
    }
    puVar9 = puVar9 + 2;
  } while( true );
}

