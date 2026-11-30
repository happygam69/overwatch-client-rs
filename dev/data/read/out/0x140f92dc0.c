// FUN_140f92dc0 undefined FUN_140f92dc0(void)
// size 99
// callers: []
// callees: [{"name": "TypeDescriptorVisitFields", "address": "1421cdfd0"}]


void FUN_140f92dc0(longlong param_1)

{
  TypeDescriptorVisitFields(&DAT_143c3f060,param_1);
  TypeDescriptorVisitFields(&DAT_143c3eae0,param_1 + 8);
  *(undefined8 *)(param_1 + 0x20) = 0;
  *(undefined8 *)(param_1 + 0x28) = 0;
  TypeDescriptorVisitFields(&DAT_143c3eae0,param_1 + 0x30);
  *(undefined8 *)(param_1 + 0x48) = 0;
  *(undefined8 *)(param_1 + 0x50) = 0;
  return;
}

