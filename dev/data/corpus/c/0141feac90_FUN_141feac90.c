
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_141feac90(longlong *param_1,undefined8 param_2,uint *param_3,longlong *param_4,
                       byte param_5,char param_6,byte param_7,undefined1 *param_8)

{
  ulonglong *puVar1;
  int iVar2;
  longlong lVar3;
  uint uVar4;
  uint uVar5;
  ulonglong uVar6;
  uint uVar7;
  longlong *plVar8;
  ulonglong *puVar9;
  ulonglong *puVar10;
  char acStackX_8 [8];
  undefined1 auStackX_20 [8];
  int iStack_48;
  int iStack_44;
  int *piStack_40;
  uint uStack_38;
  undefined4 uStack_34;
  undefined1 uStack_30;
  byte bStack_2f;
  undefined6 uStack_2e;
  
  *param_8 = 0;
  iVar2 = (int)param_1[3];
  uVar6 = (longlong)iVar2;
  if (0 < iVar2) {
    plVar8 = (longlong *)param_1[2];
    uVar6 = 0;
    do {
      if (*plVar8 == *param_4) {
        puVar1 = (ulonglong *)(plVar8 + 3);
        *param_8 = 1;
        lVar3 = *param_1;
        puVar9 = puVar1;
        do {
          uVar4 = (uint)*puVar9 & 0x3ffffff;
          if (uVar4 < *(uint *)(lVar3 + 0x50)) {
            puVar9 = (ulonglong *)
                     ((ulonglong)((uint)*puVar9 & 0x3ffffff) + *(longlong *)(lVar3 + 0x58));
          }
          else {
            iStack_48 = uVar4 - *(uint *)(lVar3 + 0x50);
            puVar9 = (ulonglong *)func_0x000141fe7960(lVar3 + 0x10,&iStack_48);
          }
        } while ((puVar9[1] & 0x10) != 0);
        uVar4 = (uint)*puVar1;
        FUN_141fea690(param_1,puVar9,param_5,(uVar4 & 0xc000000) == 0,&param_8,acStackX_8);
        uVar7 = *(uint *)((longlong)plVar8 + 0x1c);
        uVar5 = uVar7 ^ (uint)*puVar1;
        uVar6 = (ulonglong)uVar5;
        puVar10 = puVar9;
        if ((uVar5 & 0x3ffffff) != 0) {
          lVar3 = *param_1;
          while( true ) {
            if ((uVar7 & 0x3ffffff) < *(uint *)(lVar3 + 0x50)) {
              puVar10 = (ulonglong *)((ulonglong)(uVar7 & 0x3ffffff) + *(longlong *)(lVar3 + 0x58));
            }
            else {
              iStack_44 = (uVar7 & 0x3ffffff) - *(uint *)(lVar3 + 0x50);
              puVar10 = (ulonglong *)func_0x000141fe7960(lVar3 + 0x10,&iStack_44);
            }
            if ((puVar10[1] & 0x10) == 0) break;
            uVar7 = (uint)*puVar10;
          }
          uVar4 = *(uint *)((longlong)plVar8 + 0x1c);
          uVar6 = FUN_141fea690(param_1,puVar10,param_5,0,&param_8,auStackX_20);
        }
        if (((char)param_8 != '\0') && ((puVar10[1] & 8) != 0)) {
          piStack_40 = (int *)((longlong)puVar10 + 10);
          if (*(int *)(*(longlong *)
                        ((longlong)ThreadLocalStoragePointer + (ulonglong)__tls_index * 8) + 0x50) <
              _DAT_1441b9768) {
                    // WARNING: Subroutine does not return
            FUN_1426c3bcc(&DAT_1441b9768);
          }
          if ((*puVar10 & 0xffff800000000000) == _DAT_1441b9760) {
            piStack_40 = (int *)((longlong)puVar10 + 0x12);
          }
          else if ((puVar10[1] & 0x100) != 0) {
            piStack_40 = piStack_40 + (longlong)*piStack_40 * 2 + 1;
          }
          bStack_2f = (param_6 << 2 | param_5) * '\x02' | bStack_2f & 0xe0 | param_7;
          uStack_34 = 0;
          uStack_30 = 0;
          uStack_38 = uVar4;
          uVar6 = FUN_140847e10(param_1 + 8,(int)param_1[9] + 1);
          if ((char)uVar6 != '\0') {
            lVar3 = param_1[9];
            uVar6 = param_1[8];
            plVar8 = (longlong *)(uVar6 + (longlong)(int)lVar3 * 0x18);
            *plVar8 = (longlong)piStack_40;
            plVar8[1] = CONCAT44(uStack_34,uStack_38);
            *(ulonglong *)(uVar6 + 0x10 + (longlong)(int)lVar3 * 0x18) =
                 CONCAT62(uStack_2e,CONCAT11(bStack_2f,uStack_30));
            *(int *)(param_1 + 9) = (int)param_1[9] + 1;
          }
        }
        if (acStackX_8[0] != '\0') {
          param_1[6] = *puVar9;
          *(short *)(param_1 + 7) = (short)puVar9[1];
          uVar6 = *puVar1;
          *(uint *)((longlong)param_1 + 0x3a) =
               *(uint *)((longlong)param_1 + 0x3a) ^
               (*(uint *)((longlong)param_1 + 0x3a) ^ (uint)uVar6) & 0x3ffffff;
          uVar4 = *param_3;
          *(uint *)((longlong)param_1 + 0x3a) = (uint)uVar6 & 0x3ffffff | uVar4 & 0x3c000000;
          return CONCAT71((uint7)(uint3)((uVar4 & 0x3c000000) >> 8),1);
        }
        break;
      }
      uVar6 = uVar6 + 1;
      plVar8 = plVar8 + 4;
    } while ((longlong)uVar6 < (longlong)iVar2);
  }
  return uVar6 & 0xffffffffffffff00;
}

