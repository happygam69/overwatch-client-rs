
void FUN_142cdb5c0(undefined8 *param_1,undefined8 *param_2,undefined8 *param_3,code *param_4)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined8 *puVar13;
  char cVar14;
  undefined8 *puVar15;
  undefined8 *puVar16;
  undefined8 *puVar17;
  undefined8 *puVar18;
  longlong lVar19;
  undefined8 *puVar20;
  undefined8 *puVar21;
  
  puVar20 = param_2 + ((longlong)param_3 - (longlong)param_2 >> 7) * 8;
  lVar19 = (longlong)param_3 + (-0x40 - (longlong)param_2) >> 6;
  if (lVar19 < 0x29) {
    puVar21 = param_3 + -8;
    puVar15 = param_2;
  }
  else {
    lVar19 = lVar19 + 1 >> 3;
    FUN_142cdb4a0(param_2,param_2 + lVar19 * 8,param_2 + lVar19 * 0x10);
    FUN_142cdb4a0(puVar20 + lVar19 * -8,puVar20,puVar20 + lVar19 * 8,param_4);
    puVar21 = param_3 + lVar19 * -8 + -8;
    FUN_142cdb4a0(param_3 + lVar19 * -0x10 + -8,puVar21,param_3 + -8,param_4);
    puVar15 = param_2 + lVar19 * 8;
  }
  FUN_142cdb4a0(puVar15,puVar20,puVar21,param_4);
  puVar15 = puVar20;
  for (puVar21 = puVar20; param_2 < puVar21; puVar21 = puVar21 + -8) {
    puVar15 = puVar15 + -8;
    cVar14 = (*param_4)(puVar15,puVar21);
    if ((cVar14 != '\0') || (cVar14 = (*param_4)(puVar21,puVar15), cVar14 != '\0')) break;
  }
  do {
    puVar20 = puVar20 + 8;
    puVar15 = puVar20;
    puVar16 = puVar21;
    if ((param_3 <= puVar20) || (cVar14 = (*param_4)(puVar20,puVar21), cVar14 != '\0')) break;
    cVar14 = (*param_4)(puVar21,puVar20);
  } while (cVar14 == '\0');
joined_r0x000142cdb6e3:
  do {
    puVar13 = puVar21;
    if (param_3 <= puVar15) {
joined_r0x000142cdb750:
      for (; param_2 < puVar13; puVar13 = puVar13 + -8) {
        puVar18 = puVar21 + -8;
        cVar14 = (*param_4)(puVar18,puVar16);
        puVar17 = puVar16;
        if (cVar14 == '\0') {
          cVar14 = (*param_4)(puVar16,puVar18);
          if (cVar14 != '\0') break;
          puVar17 = puVar16 + -8;
          if (puVar17 != puVar18) {
            uVar4 = puVar21[-7];
            uVar5 = *puVar17;
            uVar6 = puVar16[-7];
            uVar7 = puVar16[-6];
            uVar8 = puVar16[-5];
            uVar9 = puVar16[-4];
            uVar10 = puVar16[-3];
            uVar11 = puVar16[-2];
            uVar12 = puVar16[-1];
            *puVar17 = *puVar18;
            puVar16[-7] = uVar4;
            uVar4 = puVar21[-5];
            puVar16[-6] = puVar21[-6];
            puVar16[-5] = uVar4;
            uVar1 = *(undefined4 *)((longlong)puVar21 + -0x1c);
            uVar2 = *(undefined4 *)(puVar21 + -3);
            uVar3 = *(undefined4 *)((longlong)puVar21 + -0x14);
            *(undefined4 *)(puVar16 + -4) = *(undefined4 *)(puVar21 + -4);
            *(undefined4 *)((longlong)puVar16 + -0x1c) = uVar1;
            *(undefined4 *)(puVar16 + -3) = uVar2;
            *(undefined4 *)((longlong)puVar16 + -0x14) = uVar3;
            uVar4 = puVar21[-1];
            puVar16[-2] = puVar21[-2];
            puVar16[-1] = uVar4;
            *puVar18 = uVar5;
            puVar21[-7] = uVar6;
            puVar21[-6] = uVar7;
            puVar21[-5] = uVar8;
            puVar21[-4] = uVar9;
            puVar21[-3] = uVar10;
            puVar21[-2] = uVar11;
            puVar21[-1] = uVar12;
          }
        }
        puVar21 = puVar18;
        puVar16 = puVar17;
      }
      if (puVar13 == param_2) {
        if (puVar15 == param_3) {
          *param_1 = puVar16;
          param_1[1] = puVar20;
          return;
        }
        if (puVar20 != puVar15) {
          uVar4 = puVar20[1];
          uVar5 = *puVar16;
          uVar6 = puVar16[1];
          uVar7 = puVar16[2];
          uVar8 = puVar16[3];
          uVar9 = puVar16[4];
          uVar10 = puVar16[5];
          uVar11 = puVar16[6];
          uVar12 = puVar16[7];
          *puVar16 = *puVar20;
          puVar16[1] = uVar4;
          uVar4 = puVar20[3];
          puVar16[2] = puVar20[2];
          puVar16[3] = uVar4;
          uVar4 = puVar20[5];
          puVar16[4] = puVar20[4];
          puVar16[5] = uVar4;
          uVar4 = puVar20[7];
          puVar16[6] = puVar20[6];
          puVar16[7] = uVar4;
          *puVar20 = uVar5;
          puVar20[1] = uVar6;
          puVar20[2] = uVar7;
          puVar20[3] = uVar8;
          puVar20[4] = uVar9;
          puVar20[5] = uVar10;
          puVar20[6] = uVar11;
          puVar20[7] = uVar12;
        }
        uVar4 = puVar15[1];
        uVar5 = *puVar16;
        uVar6 = puVar16[1];
        uVar7 = puVar16[2];
        uVar8 = puVar16[3];
        uVar9 = puVar16[4];
        uVar10 = puVar16[5];
        uVar11 = puVar16[6];
        uVar12 = puVar16[7];
        *puVar16 = *puVar15;
        puVar16[1] = uVar4;
        uVar4 = puVar15[3];
        puVar16[2] = puVar15[2];
        puVar16[3] = uVar4;
        uVar1 = *(undefined4 *)((longlong)puVar15 + 0x24);
        uVar2 = *(undefined4 *)(puVar15 + 5);
        uVar3 = *(undefined4 *)((longlong)puVar15 + 0x2c);
        *(undefined4 *)(puVar16 + 4) = *(undefined4 *)(puVar15 + 4);
        *(undefined4 *)((longlong)puVar16 + 0x24) = uVar1;
        *(undefined4 *)(puVar16 + 5) = uVar2;
        *(undefined4 *)((longlong)puVar16 + 0x2c) = uVar3;
        uVar4 = puVar15[7];
        puVar16[6] = puVar15[6];
        puVar16[7] = uVar4;
        *puVar15 = uVar5;
        puVar15[1] = uVar6;
        puVar15[2] = uVar7;
        puVar15[3] = uVar8;
        puVar15[4] = uVar9;
        puVar15[5] = uVar10;
        puVar15[6] = uVar11;
        puVar15[7] = uVar12;
        puVar20 = puVar20 + 8;
        puVar15 = puVar15 + 8;
        puVar21 = puVar13;
        puVar16 = puVar16 + 8;
      }
      else {
        puVar21 = puVar13 + -8;
        if (puVar15 == param_3) {
          puVar17 = puVar16 + -8;
          if (puVar21 != puVar17) {
            uVar4 = puVar16[-7];
            uVar5 = *puVar21;
            uVar6 = puVar13[-7];
            uVar7 = puVar13[-6];
            uVar8 = puVar13[-5];
            uVar9 = puVar13[-4];
            uVar10 = puVar13[-3];
            uVar11 = puVar13[-2];
            uVar12 = puVar13[-1];
            *puVar21 = *puVar17;
            puVar13[-7] = uVar4;
            uVar4 = puVar16[-5];
            puVar13[-6] = puVar16[-6];
            puVar13[-5] = uVar4;
            uVar4 = puVar16[-3];
            puVar13[-4] = puVar16[-4];
            puVar13[-3] = uVar4;
            uVar4 = puVar16[-1];
            puVar13[-2] = puVar16[-2];
            puVar13[-1] = uVar4;
            *puVar17 = uVar5;
            puVar16[-7] = uVar6;
            puVar16[-6] = uVar7;
            puVar16[-5] = uVar8;
            puVar16[-4] = uVar9;
            puVar16[-3] = uVar10;
            puVar16[-2] = uVar11;
            puVar16[-1] = uVar12;
          }
          uVar4 = puVar20[-7];
          uVar5 = *puVar17;
          uVar6 = puVar16[-7];
          uVar7 = puVar16[-6];
          uVar8 = puVar16[-5];
          uVar9 = puVar16[-4];
          uVar10 = puVar16[-3];
          uVar11 = puVar16[-2];
          uVar12 = puVar16[-1];
          *puVar17 = puVar20[-8];
          puVar16[-7] = uVar4;
          uVar4 = puVar20[-5];
          puVar16[-6] = puVar20[-6];
          puVar16[-5] = uVar4;
          uVar1 = *(undefined4 *)((longlong)puVar20 + -0x1c);
          uVar2 = *(undefined4 *)(puVar20 + -3);
          uVar3 = *(undefined4 *)((longlong)puVar20 + -0x14);
          *(undefined4 *)(puVar16 + -4) = *(undefined4 *)(puVar20 + -4);
          *(undefined4 *)((longlong)puVar16 + -0x1c) = uVar1;
          *(undefined4 *)(puVar16 + -3) = uVar2;
          *(undefined4 *)((longlong)puVar16 + -0x14) = uVar3;
          uVar4 = puVar20[-1];
          puVar16[-2] = puVar20[-2];
          puVar16[-1] = uVar4;
          puVar20[-8] = uVar5;
          puVar20[-7] = uVar6;
          puVar20[-6] = uVar7;
          puVar20[-5] = uVar8;
          puVar20[-4] = uVar9;
          puVar20[-3] = uVar10;
          puVar20[-2] = uVar11;
          puVar20[-1] = uVar12;
          puVar20 = puVar20 + -8;
          puVar16 = puVar17;
        }
        else {
          uVar4 = puVar13[-7];
          uVar5 = *puVar15;
          uVar6 = puVar15[1];
          uVar7 = puVar15[2];
          uVar8 = puVar15[3];
          uVar9 = puVar15[4];
          uVar10 = puVar15[5];
          uVar11 = puVar15[6];
          uVar12 = puVar15[7];
          *puVar15 = *puVar21;
          puVar15[1] = uVar4;
          uVar4 = puVar13[-5];
          puVar15[2] = puVar13[-6];
          puVar15[3] = uVar4;
          uVar1 = *(undefined4 *)((longlong)puVar13 + -0x1c);
          uVar2 = *(undefined4 *)(puVar13 + -3);
          uVar3 = *(undefined4 *)((longlong)puVar13 + -0x14);
          *(undefined4 *)(puVar15 + 4) = *(undefined4 *)(puVar13 + -4);
          *(undefined4 *)((longlong)puVar15 + 0x24) = uVar1;
          *(undefined4 *)(puVar15 + 5) = uVar2;
          *(undefined4 *)((longlong)puVar15 + 0x2c) = uVar3;
          uVar4 = puVar13[-1];
          puVar15[6] = puVar13[-2];
          puVar15[7] = uVar4;
          *puVar21 = uVar5;
          puVar13[-7] = uVar6;
          puVar13[-6] = uVar7;
          puVar13[-5] = uVar8;
          puVar13[-4] = uVar9;
          puVar13[-3] = uVar10;
          puVar13[-2] = uVar11;
          puVar13[-1] = uVar12;
          puVar15 = puVar15 + 8;
        }
      }
      goto joined_r0x000142cdb6e3;
    }
    cVar14 = (*param_4)(puVar16,puVar15);
    if (cVar14 == '\0') {
      cVar14 = (*param_4)(puVar15,puVar16);
      if (cVar14 != '\0') goto joined_r0x000142cdb750;
      if (puVar20 != puVar15) {
        uVar4 = puVar15[1];
        uVar5 = *puVar20;
        uVar6 = puVar20[1];
        uVar7 = puVar20[2];
        uVar8 = puVar20[3];
        uVar9 = puVar20[4];
        uVar10 = puVar20[5];
        uVar11 = puVar20[6];
        uVar12 = puVar20[7];
        *puVar20 = *puVar15;
        puVar20[1] = uVar4;
        uVar4 = puVar15[3];
        puVar20[2] = puVar15[2];
        puVar20[3] = uVar4;
        uVar1 = *(undefined4 *)((longlong)puVar15 + 0x24);
        uVar2 = *(undefined4 *)(puVar15 + 5);
        uVar3 = *(undefined4 *)((longlong)puVar15 + 0x2c);
        *(undefined4 *)(puVar20 + 4) = *(undefined4 *)(puVar15 + 4);
        *(undefined4 *)((longlong)puVar20 + 0x24) = uVar1;
        *(undefined4 *)(puVar20 + 5) = uVar2;
        *(undefined4 *)((longlong)puVar20 + 0x2c) = uVar3;
        uVar4 = puVar15[7];
        puVar20[6] = puVar15[6];
        puVar20[7] = uVar4;
        *puVar15 = uVar5;
        puVar15[1] = uVar6;
        puVar15[2] = uVar7;
        puVar15[3] = uVar8;
        puVar15[4] = uVar9;
        puVar15[5] = uVar10;
        puVar15[6] = uVar11;
        puVar15[7] = uVar12;
      }
      puVar20 = puVar20 + 8;
    }
    puVar15 = puVar15 + 8;
  } while( true );
}

