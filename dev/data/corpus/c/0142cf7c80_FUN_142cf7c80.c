
void FUN_142cf7c80(longlong *param_1)

{
  longlong lVar1;
  longlong lVar2;
  char cVar3;
  undefined8 uVar4;
  int iVar5;
  undefined4 *puVar6;
  int iVar7;
  longlong lVar8;
  undefined4 uStack_38;
  undefined4 uStack_34;
  undefined4 uStack_30;
  undefined4 uStack_2c;
  
  if ((char)param_1[0x1b] != '\0') {
    iVar7 = 0;
    lVar1 = *(longlong *)(*param_1 + 0x288);
    if (0 < (int)param_1[0x18]) {
      lVar8 = 0;
      do {
        puVar6 = (undefined4 *)((longlong)*(int *)(param_1[0x12] + lVar8) * 0x1c0 + lVar1);
        if (*(char *)(puVar6 + 0x6b) != '\x02') {
          *(undefined1 *)(puVar6 + 0x6d) = 0;
          FUN_142cb3330(puVar6,*param_1);
          puVar6[0x65] = *(undefined4 *)(*param_1 + 0x48c);
          lVar2 = *param_1;
          iVar5 = *(int *)(lVar2 + 0x488);
          if (*(int *)(lVar2 + 0x48c) == iVar5) {
            iVar5 = iVar5 + (iVar5 >> 1);
            if (iVar5 < 2) {
              iVar5 = 2;
            }
            *(int *)(lVar2 + 0x488) = iVar5;
            uVar4 = func_0x000142cadee0(iVar5 * 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
            FUN_142efe2b0(uVar4,*(undefined8 *)(lVar2 + 0x480),
                          (longlong)*(int *)(lVar2 + 0x48c) << 2);
          }
          *(undefined4 *)(*(longlong *)(lVar2 + 0x480) + (longlong)*(int *)(lVar2 + 0x48c) * 4) =
               *puVar6;
          *(int *)(lVar2 + 0x48c) = *(int *)(lVar2 + 0x48c) + 1;
          *(undefined1 *)((longlong)puVar6 + 0x1ae) = 1;
          if (*(char *)(puVar6 + 0x6b) == '\0') {
            uStack_38 = (undefined4)param_1[10];
            uStack_34 = *(undefined4 *)((longlong)param_1 + 0x54);
            uStack_30 = (undefined4)param_1[0xb];
            uStack_2c = *(undefined4 *)((longlong)param_1 + 0x5c);
            cVar3 = func_0x000142cb0eb0(puVar6,&uStack_38);
            if (cVar3 != '\0') {
              *(undefined1 *)(puVar6 + 0x6d) = 1;
              *(undefined1 *)((longlong)puVar6 + 0x19a) = 0;
              *(undefined4 *)
               (*(longlong *)(*param_1 + 0x180) + (longlong)*(int *)(*param_1 + 0x188) * 4) =
                   *puVar6;
              *(int *)(*param_1 + 0x188) = *(int *)(*param_1 + 0x188) + 1;
            }
          }
        }
        iVar7 = iVar7 + 1;
        lVar8 = lVar8 + 4;
      } while (iVar7 < (int)param_1[0x18]);
    }
  }
  return;
}

