
void FUN_140b3d640(undefined8 param_1)

{
  char cVar1;
  longlong *plVar2;
  longlong lVar3;
  longlong lVar4;
  longlong lVar5;
  
  plVar2 = (longlong *)func_0x00014214dc70();
  plVar2 = (longlong *)(**(code **)(*plVar2 + 0x270))(plVar2);
  if (((plVar2 != (longlong *)0x0) &&
      (cVar1 = (**(code **)(*plVar2 + 8))(plVar2,&DAT_143b7ab70), cVar1 != '\0')) &&
     (lVar3 = FUN_14056ab00(plVar2), lVar3 != 0)) {
    lVar4 = FUN_140786360(lVar3);
    lVar5 = func_0x000140d12b90(param_1);
    if (lVar4 == lVar5) {
      plVar2 = (longlong *)FUN_14214d8d0(param_1);
      for (lVar4 = *plVar2; lVar4 != 0; lVar4 = *(longlong *)(lVar4 + 0x1c8)) {
        lVar5 = (**(code **)(**(longlong **)(lVar4 + 0x1a0) + 0x30))();
        if (*(longlong *)(lVar5 + 0x290) != 0) {
                    // WARNING: Subroutine does not return
          GetPlayerComponentByIndex(lVar4);
        }
      }
      *(undefined4 *)(lVar3 + 0x12e4) = 0x3f800000;
      *(undefined4 *)(lVar3 + 0x12e8) = 0x3f800000;
      *(undefined1 *)(lVar3 + 0x12e1) = 0;
      *(undefined8 *)(lVar3 + 0x12f0) = 0;
      *(undefined8 *)(lVar3 + 0x12f8) = 0;
    }
    else {
      *(undefined1 *)(lVar3 + 0x12e1) = 0;
      func_0x00014214f270(param_1,0);
    }
  }
  return;
}

