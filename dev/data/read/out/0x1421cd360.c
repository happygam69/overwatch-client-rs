// RegisterComponentTypeDescriptor undefined RegisterComponentTypeDescriptor(void)
// size 64
// callers: [{"name": "FUN_1400fbcb0", "address": "1400fbcb0"}, {"name": "FUN_1400fbdb0", "address": "1400fbdb0"}, {"name": "FUN_1400fc180", "address": "1400fc180"}, {"name": "FUN_1400fc290", "address": "1400fc290"}, {"name": "FUN_1400fc3a0", "address": "1400fc3a0"}, {"name": "FUN_1400fc4b0", "address": "1400fc4b0"}, {"name": "FUN_1400fce50", "address": "1400fce50"}, {"name": "FUN_1400fcf50", "address": "1400fcf50"}, {"name": "FUN_1400fd050", "address": "1400fd050"}, {"name": "FUN_1400fd160", "address": "1400fd160"}, {"name": "FUN_1400fd260", "address": "1400fd260"}, {"name": "FUN_1400fd370", "address": "1400fd370"}, {"name": "FUN_1400fd480", "address": "1400fd480"}, {"name": "FUN_1400fd590", "address": "1400fd590"}, {"name": "FUN_1400fd690", "address": "1400fd690"}, {"name": "FUN_1400fd7a0", "address": "1400fd7a0"}, {"name": "FUN_1400fd8a0", "address": "1400fd8a0"}, {"name": "FUN_1400fd9a0", "address": "1400fd9a0"}, {"name": "FUN_1400fdaa0", "address": "1400fdaa0"}, {"name": "FUN_1400fdbb0", "address": "1400fdbb0"}, {"name": "FUN_1400fddc0", "address": "1400fddc0"}, {"name": "FUN_1400fded0", "address": "1400fded0"}, {"name": "FUN_1400fdfe0", "address": "1400fdfe0"}, {"name": "FUN_1400fe0f0", "address": "1400fe0f0"}, {"name": "FUN_1400fe1f0", "address": "1400fe1f0"}, {"name": "FUN_1400fe2f0", "address": "1400fe2f0"}, {"name": "FUN_1400fe3f0", "address": "1400fe3f0"}, {"name": "FUN_1400fe4f0", "address": "1400fe4f0"}, {"name": "FUN_1400fe5f0", "address": "1400fe5f0"}, {"name": "FUN_1400fe700", "address": "1400fe700"}, {"name": "FUN_1400fe810", "address": "1400fe810"}, {"name": "FUN_1400fe920", "address": "1400fe920"}, {"name": "FUN_1400fea20", "address": "1400fea20"}, {"name": "FUN_1400feb20", "address": "1400feb20"}, {"name": "FUN_1400fec20", "address": "1400fec20"}, {"name": "FUN_1400fed20", "address": "1400fed20"}, {"name": "FUN_140101140", "address": "140101140"}, {"name": "FUN_140101250", "address": "140101250"}, {"name": "FUN_140101360", "address": "140101360"}, {"name": "FUN_140101470", "address": "140101470"}, {"name": "FUN_140101580", "address": "140101580"}, {"name": "FUN_140101690", "address": "140101690"}, {"name": "FUN_1401017a0", "address": "1401017a0"}, {"name": "FUN_1401018b0", "address": "1401018b0"}, {"name": "FUN_1401019c0", "address": "1401019c0"}, {"name": "FUN_140101ad0", "address": "140101ad0"}, {"name": "FUN_140101be0", "address": "140101be0"}, {"name": "FUN_140101ce0", "address": "140101ce0"}, {"name": "FUN_140101df0", "address": "140101df0"}, {"name": "FUN_140101ef0", "address": "140101ef0"}]
// callees: []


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

