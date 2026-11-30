
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140650840(longlong param_1,uint param_2,undefined4 param_3,undefined8 param_4)

{
  char cVar1;
  uint uVar2;
  uint uVar3;
  undefined8 uVar4;
  ulonglong uVar5;
  longlong lVar6;
  longlong *plVar7;
  ulonglong uVar8;
  uint *puVar9;
  undefined1 auStack_1e8 [56];
  undefined1 local_1b0 [32];
  undefined4 local_190;
  undefined4 uStack_18c;
  undefined4 uStack_188;
  undefined4 uStack_184;
  undefined1 local_170 [32];
  undefined1 local_150 [32];
  undefined8 local_130;
  undefined8 uStack_128;
  undefined1 local_110 [200];
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_1e8;
  func_0x000141bb8e80(local_150);
  func_0x000141bb8e80(local_170);
  lVar6 = *(longlong *)(param_1 + 0x720);
  if ((((param_2 == 0x300ca) || (param_2 == 0x300cc)) || (param_2 == 0x300cd)) &&
     ((lVar6 != 0 && (lVar6 != 0xde00000000045a9)))) {
    uVar4 = FUN_14064f410(local_1b0,param_2);
    FUN_141bba790(local_150,uVar4);
    func_0x000141bb8ea0(local_1b0);
    FUN_140cacaf0(&local_130,param_2,0);
    func_0x000141bb8e80(&local_190);
    plVar7 = (longlong *)
             ((_DAT_1439aef78 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0);
    if ((plVar7 != (longlong *)0x0) && (cVar1 = (**(code **)(*plVar7 + 0x68))(), cVar1 == '\0')) {
                    // WARNING: Subroutine does not return
      FUN_141b1c820(local_1b0,lVar6,1);
    }
    if (DAT_1438528b3 != '\0') {
      uVar2 = 0;
      if ((_DAT_1438528b0 & 0xffffff) != 0) {
        do {
          uVar3 = uVar2 + 1;
          (&DAT_1438528b4)[uVar2] = (&DAT_1438528b4)[uVar2] ^ (&DAT_1438528a8)[uVar2 & 7];
          uVar2 = uVar3;
        } while (uVar3 < (_DAT_1438528b0 & 0xffffff));
      }
      _DAT_1438528b0 = _DAT_1438528b0 & 0xffffff;
    }
                    // WARNING: Subroutine does not return
    FUN_141bb8d40(local_1b0,&DAT_1438528b4);
  }
  uVar4 = FUN_14064f410(local_1b0,param_2);
  FUN_141bba790(local_150,uVar4);
  func_0x000141bb8ea0(local_1b0);
  plVar7 = (longlong *)
           ((_DAT_1439aef78 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0);
  if ((plVar7 != (longlong *)0x0) && (cVar1 = (**(code **)(*plVar7 + 0x68))(), cVar1 == '\0')) {
    uVar5 = 0;
    puVar9 = (uint *)&DAT_143851c90;
    uVar8 = uVar5;
    do {
      if (*puVar9 == param_2) {
        lVar6 = uVar8 * 0x20;
        local_130 = *(undefined8 *)(&DAT_143851c90 + lVar6);
        uStack_128 = *(undefined8 *)(lVar6 + 0x143851c98);
        local_190 = *(undefined4 *)(lVar6 + 0x143851ca0);
        uStack_18c = *(undefined4 *)(lVar6 + 0x143851ca4);
        uStack_188 = *(undefined4 *)(lVar6 + 0x143851ca8);
        uStack_184 = *(undefined4 *)(lVar6 + 0x143851cac);
        goto LAB_140650c23;
      }
      uVar8 = uVar8 + 1;
      puVar9 = puVar9 + 8;
    } while (uVar8 < 0x44);
    puVar9 = (uint *)&DAT_143851c90;
    do {
      if (*puVar9 == (param_2 & 0xffff0000)) {
        lVar6 = uVar5 * 0x20;
        local_130 = *(undefined8 *)(&DAT_143851c90 + lVar6);
        uStack_128 = *(undefined8 *)(lVar6 + 0x143851c98);
        local_190 = *(undefined4 *)(lVar6 + 0x143851ca0);
        uStack_18c = *(undefined4 *)(lVar6 + 0x143851ca4);
        uStack_188 = *(undefined4 *)(lVar6 + 0x143851ca8);
        uStack_184 = *(undefined4 *)(lVar6 + 0x143851cac);
LAB_140650c23:
        FUN_140cacaf0(local_1b0,param_2,param_3);
                    // WARNING: Subroutine does not return
        FUN_141bb8d40(&local_130,param_4);
      }
      uVar5 = uVar5 + 1;
      puVar9 = puVar9 + 8;
    } while (uVar5 < 0x44);
  }
                    // WARNING: Subroutine does not return
  FUN_141bb8d40(local_110,param_4);
}

