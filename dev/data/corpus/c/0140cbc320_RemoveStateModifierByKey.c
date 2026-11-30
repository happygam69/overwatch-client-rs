
// Removes the state-modifier record whose kind at +8 and 8-byte key at +0x10 match the supplied
// pair, then signals the body (+0x68 vtable call).

void RemoveStateModifierByKey(longlong *param_1,int *param_2)

{
  longlong *plVar1;
  longlong lVar2;
  int iVar3;
  
  if (param_1[0x35b] != 0) {
    iVar3 = (int)param_1[0x10f] + -1;
    if (-1 < iVar3) {
      lVar2 = (longlong)iVar3;
      plVar1 = (longlong *)(lVar2 * 0x38 + param_1[0x10e]);
      do {
        if (((int)plVar1[1] == *param_2) && (plVar1[2] == *(longlong *)(param_2 + 2))) {
          (**(code **)(*plVar1 + 8))();
          RemoveStateModifierRange(param_1 + 0x10e,iVar3,1);
          break;
        }
        iVar3 = iVar3 + -1;
        plVar1 = plVar1 + -7;
        lVar2 = lVar2 + -1;
      } while (-1 < lVar2);
    }
    (**(code **)(*param_1 + 0x68))(param_1,1);
  }
  return;
}

