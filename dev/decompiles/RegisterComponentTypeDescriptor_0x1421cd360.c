
// Registers a component type descriptor

undefined8 *
RegisterComponentTypeDescriptor
          (undefined8 *param_1,undefined8 param_2,undefined4 param_3,undefined4 param_4,
          undefined4 param_5,undefined4 param_6,undefined8 param_7,undefined4 param_8,
          undefined8 param_9,undefined8 param_10,undefined8 param_11,undefined8 param_12,
          undefined8 param_13,undefined8 param_14,undefined8 param_15,undefined8 param_16,
          undefined8 param_17,undefined8 param_18)

{
  *(undefined4 *)(param_1 + 0x17) = param_3;
  *(undefined4 *)((longlong)param_1 + 0xbc) = param_4;
  *param_1 = &DAT_142f7aa00;
  param_1[1] = param_18;
  param_1[0xb] = param_10;
  param_1[0xc] = param_17;
  param_1[0xd] = param_11;
  param_1[0xe] = param_12;
  param_1[0xf] = param_13;
  param_1[0x12] = param_14;
  param_1[0x10] = param_15;
  param_1[0x11] = param_16;
  *(undefined4 *)(param_1 + 0x14) = param_5;
  *(undefined4 *)((longlong)param_1 + 0xa4) = param_6;
  *(undefined4 *)(param_1 + 0x15) = param_8;
  param_1[10] = param_9;
  param_1[0x16] = param_7;
  param_1[4] = 0;
  param_1[5] = 0;
  param_1[6] = 0;
  param_1[0x13] = 0;
  param_1[7] = 0;
  param_1[8] = 0;
  param_1[9] = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  return param_1;
}

