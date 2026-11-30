
// Builds one 0x38-byte state-modifier record from the supplied key/values (expiry default
// 0xffffffff = permanent) and upserts it into the mover body's inline vector at +0x870.

void AddStateModifier(longlong *param_1,undefined4 *param_2,undefined4 param_3,undefined4 param_4,
                     undefined4 param_5,undefined4 param_6,undefined4 param_7)

{
  undefined **local_48;
  undefined4 local_40;
  undefined8 local_38;
  undefined4 local_30;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  
  if (param_1[0x35b] != 0) {
    local_48 = &PTR_ConstructStateModifierRecord_143110120;
    local_40 = *param_2;
    local_38 = *(undefined8 *)(param_2 + 2);
    local_2c = param_2[4];
    local_18 = param_5;
    local_14 = param_6;
    local_30 = param_7;
    local_28 = 0xffffffff;
    local_20 = param_3;
    local_1c = param_4;
    UpsertStateModifier(param_1 + 0x10e,&local_48);
                    // WARNING: Could not recover jumptable at 0x000140cb4da6. Too many branches
                    // WARNING: Treating indirect jump as call
    (**(code **)(*param_1 + 0x68))(param_1,1);
    return;
  }
  return;
}

