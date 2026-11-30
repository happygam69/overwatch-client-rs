
// The model asset's load pass in chunk order MDLC, MRNM, mskl, LCOM, MESD, HTLC, MSTU, each behind
// the same version gate; builds the model object at param_1[0xd]

longlong ModelChunkLoad(longlong *param_1,undefined8 param_2,undefined8 param_3,longlong param_4,
                       undefined8 param_5)

{
  int *piVar1;
  int iVar2;
  longlong *plVar3;
  longlong lVar4;
  
  *(undefined4 *)(param_1 + 1) = 0;
  iVar2 = (**(code **)(*param_1 + 8))();
  if ((iVar2 == 0) && (param_1[2] != 0)) {
    param_1[0xe] = param_4;
    if (param_4 == 0) {
      plVar3 = (longlong *)FUN_141bb00e0((int)param_1[1],0x10);
    }
    else {
      plVar3 = (longlong *)
               (**(code **)(*(longlong *)
                             (&DAT_1441b3cb0 + (ulonglong)(*(ushort *)(param_4 + 0x20) & 0x3f) * 8)
                           + 0x38))((int)param_1[1],param_4);
    }
    piVar1 = (int *)param_1[2];
    if ((*piVar1 == 0x4d444c43) && (*(short *)((longlong)piVar1 + 0xe) == 0x165)) {
      lVar4 = MdlcMaterialRead(piVar1 + 4,plVar3,(int)param_1[9]);
      param_1[0xd] = lVar4;
      *(int *)(lVar4 + 0x80) = (int)param_1[1];
      plVar3 = (longlong *)
               ((longlong)plVar3 + (ulonglong)*(uint *)(param_1 + 9) + 0xf & 0xfffffffffffffff0);
    }
    piVar1 = (int *)param_1[4];
    if (((piVar1 != (int *)0x0) && (*piVar1 == 0x4d524e4d)) &&
       (*(short *)((longlong)piVar1 + 0xe) == 0x1f)) {
      MrnmHandler(piVar1 + 4,param_1[0xd],plVar3,(int)param_1[10]);
      plVar3 = (longlong *)
               ((longlong)plVar3 + (ulonglong)*(uint *)(param_1 + 10) + 0xf & 0xfffffffffffffff0);
    }
    piVar1 = (int *)param_1[3];
    if (((piVar1 != (int *)0x0) && (*piVar1 == 0x6d736b6c)) &&
       (*(short *)((longlong)piVar1 + 0xe) == 0x20)) {
      MsklTableBuild(piVar1 + 4,param_1[0xd],plVar3,*(undefined4 *)((longlong)param_1 + 0x4c));
      plVar3 = (longlong *)
               ((longlong)plVar3 + (ulonglong)*(uint *)((longlong)param_1 + 0x4c) + 0xf &
               0xfffffffffffffff0);
    }
    piVar1 = (int *)param_1[5];
    if (((piVar1 != (int *)0x0) && (*piVar1 == 0x4d4f434c)) &&
       (*(short *)((longlong)piVar1 + 0xe) == 0x14)) {
      MoclRead(piVar1 + 4,param_1[0xd],plVar3,*(undefined4 *)((longlong)param_1 + 0x54));
      plVar3 = (longlong *)
               ((longlong)plVar3 + (ulonglong)*(uint *)((longlong)param_1 + 0x54) + 0xf &
               0xfffffffffffffff0);
    }
    piVar1 = (int *)param_1[6];
    if (((piVar1 != (int *)0x0) && (*piVar1 == 0x4d455344)) &&
       (*(short *)((longlong)piVar1 + 0xe) == 2)) {
      func_0x000141c232f0(plVar3,piVar1 + 4,piVar1[1]);
      lVar4 = *plVar3 + (longlong)plVar3;
      if (*plVar3 == 0) {
        lVar4 = 0;
      }
      *plVar3 = lVar4;
      lVar4 = plVar3[1] + (longlong)plVar3;
      if (plVar3[1] == 0) {
        lVar4 = 0;
      }
      plVar3[1] = lVar4;
      *(longlong **)(param_1[0xd] + 0x20) = plVar3;
      plVar3 = (longlong *)((longlong)plVar3 + (ulonglong)*(uint *)(param_1 + 0xb));
    }
    piVar1 = (int *)param_1[7];
    if (((piVar1 != (int *)0x0) && (*piVar1 == 0x434c5448)) &&
       (*(short *)((longlong)piVar1 + 0xe) == 0x18)) {
      func_0x000141c232f0(plVar3,piVar1 + 4,piVar1[1]);
      func_0x000141b88a00(plVar3);
      *(longlong **)(param_1[0xd] + 0x18) = plVar3;
      plVar3 = (longlong *)((longlong)plVar3 + (ulonglong)*(uint *)((longlong)param_1 + 0x5c));
    }
    *(undefined8 *)(param_1[0xd] + 0x28) = 0;
    piVar1 = (int *)param_1[8];
    if (((piVar1 != (int *)0x0) && (*piVar1 == 0x4d535455)) &&
       (*(short *)((longlong)piVar1 + 0xe) == 2)) {
      LoadMstuChunk(piVar1 + 4,param_1[0xd],plVar3,param_5);
      *(int *)(param_1[0xd] + 0x80) = *(int *)(param_1[0xd] + 0x80) + piVar1[6];
    }
    return param_1[0xd];
  }
  return 0;
}

