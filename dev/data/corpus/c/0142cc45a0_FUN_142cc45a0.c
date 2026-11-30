
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc45a0(ushort param_1,undefined8 param_2,undefined8 *param_3)

{
  int iVar1;
  longlong lVar2;
  undefined8 uVar3;
  undefined8 *puVar4;
  ulonglong uVar5;
  int iVar6;
  ulonglong uStack_b8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined8 *puStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined8 uStack_78;
  undefined8 uStack_70;
  undefined4 uStack_68;
  undefined4 uStack_64;
  undefined4 uStack_60;
  undefined4 uStack_5c;
  undefined8 uStack_58;
  undefined4 uStack_50;
  undefined8 uStack_48;
  undefined8 uStack_40;
  undefined4 uStack_38;
  undefined4 uStack_34;
  undefined4 uStack_30;
  undefined4 uStack_2c;
  undefined4 uStack_28;
  undefined4 uStack_24;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined2 uStack_18;
  undefined1 uStack_16;
  
  if ((param_1 < 0x3fff) &&
     (lVar2 = *(longlong *)(_DAT_1442a0bc0 + (ulonglong)param_1 * 8), lVar2 != -0x3bc68fe326813956))
  {
    uStack_90 = 0;
    puStack_98 = (undefined8 *)0x0;
    uVar5 = lVar2 + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c;
    uStack_b0 = param_3[0xb];
    uStack_a0 = param_3[0xc];
    uStack_b8 = uVar5;
    uStack_a8 = param_2;
    if ((*(char *)((longlong)param_3 + 0x71) != '\0') && (0 < *(int *)(uVar5 + 0x4a8))) {
      iVar6 = *(int *)(uVar5 + 0x4ac);
      if (iVar6 < *(int *)(uVar5 + 0x4a8)) {
        *(int *)(uVar5 + 0x4ac) = iVar6 + 1;
      }
      else {
        iVar1 = *(int *)(uVar5 + 0x4b0);
        *(int *)(uVar5 + 0x4b0) = (iVar1 + 1) % iVar6;
        iVar6 = (iVar1 + iVar6) % iVar6;
      }
      puVar4 = (undefined8 *)((longlong)iVar6 * 0xaa0 + *(longlong *)(uVar5 + 0x4a0));
      if ((undefined8 *)puVar4[0x150] != puVar4 + 0x10) {
        func_0x000142cadf00();
        puVar4[0x150] = puVar4 + 0x10;
      }
      puVar4[0x151] = 0x20;
      iVar6 = *(int *)(uVar5 + 0x4b4);
      *(int *)(uVar5 + 0x4b4) = iVar6 + 1;
      *(int *)(puVar4 + 0x152) = iVar6;
      uVar3 = param_3[1];
      *puVar4 = *param_3;
      puVar4[1] = uVar3;
      uVar3 = param_3[3];
      puVar4[2] = param_3[2];
      puVar4[3] = uVar3;
      uVar3 = param_3[5];
      puVar4[4] = param_3[4];
      puVar4[5] = uVar3;
      uVar3 = param_3[7];
      puVar4[6] = param_3[6];
      puVar4[7] = uVar3;
      uVar3 = param_3[9];
      puVar4[8] = param_3[8];
      puVar4[9] = uVar3;
      uVar3 = param_3[0xb];
      puVar4[10] = param_3[10];
      puVar4[0xb] = uVar3;
      uVar3 = param_3[0xd];
      puVar4[0xc] = param_3[0xc];
      puVar4[0xd] = uVar3;
      uVar3 = param_3[0xf];
      puVar4[0xe] = param_3[0xe];
      puVar4[0xf] = uVar3;
      puStack_98 = puVar4;
    }
    uStack_88 = *param_3;
    uStack_80 = param_3[1];
    uStack_58 = param_3[5];
    uStack_78 = param_3[2];
    uStack_70 = param_3[3];
    uStack_68 = *(undefined4 *)(param_3 + 4);
    uStack_48 = param_3[8];
    uStack_40 = param_3[9];
    uStack_50 = *(undefined4 *)(param_3 + 6);
    uStack_18 = *(undefined2 *)(param_3 + 0xb);
    uStack_38 = *(undefined4 *)(param_3 + 10);
    uStack_28 = *(undefined4 *)((longlong)param_3 + 0x54);
    uStack_16 = *(undefined1 *)(param_3 + 0xe);
    uStack_64 = uStack_68;
    uStack_60 = uStack_68;
    uStack_5c = uStack_68;
    uStack_34 = uStack_38;
    uStack_30 = uStack_38;
    uStack_2c = uStack_38;
    uStack_24 = uStack_28;
    uStack_20 = uStack_28;
    uStack_1c = uStack_28;
    FUN_142cbd510(uVar5 + 0x1b0,&uStack_b8,&uStack_88,*(undefined1 *)((longlong)param_3 + 0x5e));
  }
  return;
}

