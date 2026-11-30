// ShapeNarrowphase undefined ShapeNarrowphase(void)
// size 516
// callers: [{"name": "CollisionQueryDriver", "address": "142cbd510"}]
// callees: [{"name": "FUN_1426c3d40", "address": "1426c3d40"}, {"name": "FUN_142cc1450", "address": "142cc1450"}, {"name": "ShapeQueryFilter", "address": "142cbb350"}, {"name": "ShapeWorldTransform", "address": "142cb8b80"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Transforms and filters one shape entry then runs its narrowphase

void ShapeNarrowphase(longlong *param_1,undefined4 *param_2,undefined8 param_3,int param_4)

{
  char cVar1;
  undefined4 uVar2;
  longlong lVar3;
  longlong lVar4;
  undefined1 auStack_148 [32];
  undefined8 local_128;
  undefined4 local_118;
  undefined2 uStack_114;
  undefined2 uStack_112;
  undefined8 local_108;
  undefined8 uStack_100;
  undefined4 local_e8;
  undefined4 uStack_e4;
  undefined4 uStack_e0;
  undefined4 uStack_dc;
  undefined4 local_d8;
  undefined4 uStack_d4;
  undefined4 uStack_d0;
  undefined4 uStack_cc;
  undefined4 local_c8;
  undefined2 local_c4;
  undefined8 local_c0;
  undefined8 local_b8;
  undefined8 uStack_b0;
  undefined4 local_98;
  undefined4 uStack_94;
  undefined4 uStack_90;
  undefined4 uStack_8c;
  undefined4 local_88;
  undefined4 uStack_84;
  undefined4 uStack_80;
  undefined4 uStack_7c;
  undefined4 local_78;
  undefined4 uStack_74;
  undefined4 uStack_70;
  undefined4 uStack_6c;
  undefined4 local_68;
  undefined4 local_64;
  undefined2 local_60;
  undefined8 local_5c;
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_148;
  lVar4 = (longlong)param_4 * 0xc0 + *(longlong *)(*param_1 + 0x2b8);
  ShapeWorldTransform(lVar4,&local_b8);
  cVar1 = ShapeQueryFilter(param_1 + 1,lVar4 + 0x98);
  if (cVar1 == '\0') {
    lVar3 = param_1[4];
    if (lVar3 == 0) goto LAB_142cc17f8;
    local_c0 = 0;
  }
  else {
    local_98 = 0;
    uStack_94 = 0;
    uStack_90 = 0;
    uStack_8c = 0;
    local_88 = 0;
    uStack_84 = 0;
    uStack_80 = 0;
    uStack_7c = 0;
    local_78 = 0;
    uStack_74 = 0;
    uStack_70 = 0;
    uStack_6c = 0;
    local_64 = 0;
    local_60 = 0xffff;
    local_5c = 0;
    local_68 = 0xffffffff;
    local_128 = param_3;
    cVar1 = func_0x000142cb8d60(lVar4,*param_1,&local_b8,&local_98);
    if (cVar1 != '\0') {
      uStack_112 = *(undefined2 *)(*param_1 + 0x194);
      local_118 = *(undefined4 *)(lVar4 + 0xa0);
      uStack_114 = *(undefined2 *)(lVar4 + 0xa8);
      if ((*(char *)(lVar4 + 0x20) != '\x03') && (*(char *)(lVar4 + 0x20) != '\x04')) {
        local_64 = *(undefined4 *)(lVar4 + 0xaa);
      }
      local_60 = *(undefined2 *)(lVar4 + 0xae);
      uVar2 = (*(code *)param_1[2])
                        (&local_98,CONCAT26(uStack_112,CONCAT24(uStack_114,local_118)),param_1[3]);
      *param_2 = local_78;
      param_2[1] = uStack_74;
      param_2[2] = uStack_70;
      param_2[3] = uStack_6c;
      if (param_1[4] != 0) {
        local_c8 = *(undefined4 *)(lVar4 + 0xa0);
        local_108 = local_b8;
        uStack_100 = uStack_b0;
        local_c4 = *(undefined2 *)(lVar4 + 0xa8);
        local_e8 = local_88;
        uStack_e4 = uStack_84;
        uStack_e0 = uStack_80;
        uStack_dc = uStack_7c;
        local_d8 = local_98;
        uStack_d4 = uStack_94;
        uStack_d0 = uStack_90;
        uStack_cc = uStack_8c;
        local_c0 = CONCAT44(uVar2,1);
        FUN_142cc1450(param_1[4] + 0x80,&local_108);
      }
      goto LAB_142cc17f8;
    }
    lVar3 = param_1[4];
    if (lVar3 == 0) goto LAB_142cc17f8;
    local_c0 = 2;
  }
  local_c8 = *(undefined4 *)(lVar4 + 0xa0);
  local_108 = local_b8;
  uStack_100 = uStack_b0;
  local_c4 = *(undefined2 *)(lVar4 + 0xa8);
  local_e8 = 0;
  uStack_e4 = 0;
  uStack_e0 = 0;
  uStack_dc = 0;
  local_d8 = 0;
  uStack_d4 = 0;
  uStack_d0 = 0;
  uStack_cc = 0;
  FUN_142cc1450(lVar3 + 0x80,&local_108);
LAB_142cc17f8:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_148);
}

