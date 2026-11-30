
void FUN_142cdfde0(longlong param_1,undefined4 param_2)

{
  char cVar1;
  
  if (*(longlong *)(param_1 + 0x148) == 0) {
    cVar1 = FUN_142cde1e0();
    if (cVar1 != '\0') {
      FUN_142cc4bb0(*(undefined2 *)(param_1 + 0x58),param_2,*(undefined4 *)(param_1 + 8),
                    *(undefined4 *)(param_1 + 0xc),1);
      FUN_142cde240(param_1);
    }
  }
  return;
}

