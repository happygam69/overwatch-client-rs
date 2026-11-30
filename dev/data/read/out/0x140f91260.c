// FUN_140f91260 undefined FUN_140f91260(void)
// size 20
// callers: [{"name": "CollisionChunkComponentDtor", "address": "140f8f310"}, {"name": "FUN_140f8f400", "address": "140f8f400"}, {"name": "FUN_140fd8120", "address": "140fd8120"}, {"name": "FUN_1410e9870", "address": "1410e9870"}, {"name": "FUN_1410e98c0", "address": "1410e98c0"}, {"name": "FUN_1410e99e0", "address": "1410e99e0"}, {"name": "FUN_1410f31a0", "address": "1410f31a0"}, {"name": "FUN_141144620", "address": "141144620"}, {"name": "FUN_141144670", "address": "141144670"}, {"name": "FUN_1411446c0", "address": "1411446c0"}, {"name": "FUN_141215600", "address": "141215600"}, {"name": "FUN_141297700", "address": "141297700"}, {"name": "FUN_141298640", "address": "141298640"}, {"name": "FUN_1412c06d0", "address": "1412c06d0"}, {"name": "FUN_1412d9770", "address": "1412d9770"}, {"name": "FUN_14135df40", "address": "14135df40"}, {"name": "FUN_14135eb70", "address": "14135eb70"}, {"name": "FUN_1413f27f0", "address": "1413f27f0"}, {"name": "FUN_1413f28c0", "address": "1413f28c0"}, {"name": "FUN_1413f2910", "address": "1413f2910"}, {"name": "FUN_1413f2980", "address": "1413f2980"}, {"name": "FUN_1414066e0", "address": "1414066e0"}, {"name": "FUN_141457050", "address": "141457050"}, {"name": "FUN_1414e7780", "address": "1414e7780"}, {"name": "FUN_1414f13d0", "address": "1414f13d0"}, {"name": "FUN_1414fd480", "address": "1414fd480"}, {"name": "FUN_1415181c0", "address": "1415181c0"}, {"name": "FUN_141530300", "address": "141530300"}, {"name": "FUN_141669710", "address": "141669710"}, {"name": "FUN_1416b51c0", "address": "1416b51c0"}, {"name": "FUN_1416e6e30", "address": "1416e6e30"}, {"name": "FUN_1417ad000", "address": "1417ad000"}, {"name": "FUN_1417e06c0", "address": "1417e06c0"}, {"name": "FUN_14193a320", "address": "14193a320"}, {"name": "`scalar_deleting_destructor'", "address": "14111c800"}, {"name": "`scalar_deleting_destructor'", "address": "141121850"}, {"name": "`scalar_deleting_destructor'", "address": "1411445a0"}, {"name": "`scalar_deleting_destructor'", "address": "1411445e0"}, {"name": "`scalar_deleting_destructor'", "address": "141144710"}, {"name": "`scalar_deleting_destructor'", "address": "1413052a0"}, {"name": "`scalar_deleting_destructor'", "address": "1413daee0"}, {"name": "`scalar_deleting_destructor'", "address": "1413db7d0"}, {"name": "`scalar_deleting_destructor'", "address": "141400b40"}, {"name": "`scalar_deleting_destructor'", "address": "141649020"}, {"name": "`scalar_deleting_destructor'", "address": "14164f6b0"}, {"name": "`scalar_deleting_destructor'", "address": "1416661b0"}]
// callees: []


void FUN_140f91260(undefined8 *param_1)

{
  longlong *plVar1;
  longlong *plVar2;
  longlong *plVar3;
  
  if (param_1[1] == 1) {
    plVar1 = (longlong *)*param_1;
    if (plVar1 != (longlong *)0x0) {
      plVar2 = (longlong *)*plVar1;
      if (plVar2 != (longlong *)0x0) {
        plVar3 = plVar2 + (longlong)(int)plVar1[1] * 4;
        for (; plVar2 != plVar3; plVar2 = plVar2 + 4) {
          (**(code **)(*plVar2 + 0x20))(plVar2,0);
        }
        if (-1 < *(int *)((longlong)plVar1 + 0xc)) {
          func_0x000140578190(&PTR_PTR_143a01d18,*plVar1);
          *(uint *)((longlong)plVar1 + 0xc) = *(uint *)((longlong)plVar1 + 0xc) & 0x80000000;
          *plVar1 = 0;
        }
      }
      *(undefined4 *)(plVar1 + 1) = 0;
      func_0x000141baff90(plVar1,0x10);
    }
    param_1[1] = 0;
  }
  return;
}

