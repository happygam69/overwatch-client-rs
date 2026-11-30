
// Handles a config line whose key starts with key-: creates an 8-byte id and 16-byte key entry

undefined8
ConfigKeyEntryParse(longlong param_1,int *param_2,int *param_3,char *param_4,char *param_5)

{
  uint uVar1;
  undefined8 *puVar2;
  undefined8 *puVar3;
  undefined8 uVar4;
  longlong lVar5;
  uint uVar6;
  int *piVar7;
  uint local_res10;
  uint local_res14;
  
  if ((char)*param_2 == 'k') {
    local_res10 = 0x2d79656b;
    local_res14 = local_res14 & 0xffffff00;
    if ((4 < (uint)((int)param_3 - (int)param_2)) && (*param_2 == 0x2d79656b)) {
      param_2 = param_2 + 1;
      for (piVar7 = param_2;
          ((piVar7 < param_3 && ((char)*piVar7 != ' ')) && (4 < (byte)((char)*piVar7 - 9U)));
          piVar7 = (int *)((longlong)piVar7 + 1)) {
      }
      puVar3 = *(undefined8 **)(param_1 + 8);
      uVar6 = *(uint *)((longlong)puVar3 + 0x14);
      if ((*(uint *)(puVar3 + 2) == uVar6) && (uVar1 = *(uint *)(puVar3 + 2) + 1, uVar6 < uVar1)) {
        uVar6 = (uVar6 >> 1) + uVar6;
        if (uVar6 < uVar1) {
          uVar6 = uVar1;
        }
        if (uVar6 < 8) {
          uVar6 = 8;
        }
        uVar4 = (**(code **)(*(longlong *)*puVar3 + 0x10))
                          ((longlong *)*puVar3,&local_res10,(ulonglong)uVar6 * 0x18,1);
        uVar4 = FUN_142efe2b0(uVar4,puVar3[1],(ulonglong)*(uint *)(puVar3 + 2) * 0x18);
        (**(code **)(*(longlong *)*puVar3 + 0x30))((longlong *)*puVar3,puVar3[1]);
        puVar3[1] = uVar4;
        *(int *)((longlong)puVar3 + 0x14) = (int)(CONCAT44(local_res14,local_res10) / 0x18);
      }
      puVar2 = (undefined8 *)(puVar3[1] + (ulonglong)*(uint *)(puVar3 + 2) * 0x18);
      *puVar2 = 0;
      puVar2[1] = 0;
      puVar2[2] = 0;
      *(int *)(puVar3 + 2) = *(int *)(puVar3 + 2) + 1;
      for (; param_2 < piVar7; param_2 = (int *)((longlong)param_2 + 1)) {
        if (((char)*param_2 != ' ') && (4 < (byte)((char)*param_2 - 9U))) {
          local_res10 = local_res10 & 0xffffff00;
          lVar5 = ParseHexKeyId(param_2,(longlong)piVar7 - (longlong)param_2,puVar2,&local_res10);
          if ((char)local_res10 != '\0') {
            return 1;
          }
          if (lVar5 == 0) {
            return 1;
          }
          if (param_5 <= param_4) {
            return 0;
          }
          while ((*param_4 == ' ' || ((byte)(*param_4 - 9U) < 5))) {
            param_4 = param_4 + 1;
            if (param_5 <= param_4) {
              return 0;
            }
          }
          local_res10 = local_res10 & 0xffffff00;
          lVar5 = ParseHexKey(param_4,(longlong)param_5 - (longlong)param_4,puVar2 + 1,&local_res10)
          ;
          if (((char)local_res10 == '\0') && (lVar5 != 0)) {
            return 1;
          }
          return 0;
        }
      }
    }
  }
  return 1;
}

