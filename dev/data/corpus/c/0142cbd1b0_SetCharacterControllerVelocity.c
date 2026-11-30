
// Forwards a 4-float velocity to the character controller

void SetCharacterControllerVelocity(undefined8 *param_1,undefined4 *param_2)

{
  undefined4 local_18;
  undefined4 uStack_14;
  undefined4 uStack_10;
  undefined4 uStack_c;
  
  if (param_1 != (undefined8 *)0x0) {
    local_18 = *param_2;
    uStack_14 = param_2[1];
    uStack_10 = param_2[2];
    uStack_c = param_2[3];
    FUN_142cf5810(*param_1,&local_18);
  }
  return;
}

