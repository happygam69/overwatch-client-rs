
void FUN_142cdb2c0(longlong *param_1,undefined8 param_2,int param_3)

{
  longlong lVar1;
  longlong lVar2;
  
  lVar2 = (longlong)param_3;
  lVar1 = func_0x000142cadee0(param_3 * 8,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *param_1 = lVar1;
  *(int *)(param_1 + 4) = param_3;
  param_1[1] = lVar2 * 2 + lVar1;
  param_1[2] = lVar1 + lVar2 * 4;
  param_1[3] = lVar1 + lVar2 * 6;
                    // WARNING: Subroutine does not return
  FUN_142efe2b0(lVar1,param_2,lVar2 * 2);
}

