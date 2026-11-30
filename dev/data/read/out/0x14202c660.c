// FUN_14202c660 undefined FUN_14202c660(void)
// size 4118
// callers: []
// callees: [{"name": "Alloc", "address": "141baff30"}, {"name": "FUN_140558120", "address": "140558120"}, {"name": "FUN_141943ef0", "address": "141943ef0"}, {"name": "FUN_141944120", "address": "141944120"}, {"name": "FUN_141b25070", "address": "141b25070"}, {"name": "FUN_141b25490", "address": "141b25490"}, {"name": "FUN_141b4a160", "address": "141b4a160"}, {"name": "FUN_141bb69f0", "address": "141bb69f0"}, {"name": "FUN_141bb9610", "address": "141bb9610"}, {"name": "FUN_141bb96d0", "address": "141bb96d0"}, {"name": "FUN_141bba6a0", "address": "141bba6a0"}, {"name": "FUN_141bbfc40", "address": "141bbfc40"}, {"name": "FUN_141c24900", "address": "141c24900"}, {"name": "FUN_141c4efa0", "address": "141c4efa0"}, {"name": "FUN_141fd3a90", "address": "141fd3a90"}, {"name": "FUN_142026e20", "address": "142026e20"}, {"name": "FUN_142030f30", "address": "142030f30"}, {"name": "FUN_142033fa0", "address": "142033fa0"}, {"name": "FUN_142037ff0", "address": "142037ff0"}, {"name": "FUN_1420381b0", "address": "1420381b0"}, {"name": "FUN_142066a20", "address": "142066a20"}, {"name": "FUN_142103fd0", "address": "142103fd0"}, {"name": "FUN_14212d730", "address": "14212d730"}, {"name": "FUN_1426c3d40", "address": "1426c3d40"}, {"name": "FUN_142cc3c80", "address": "142cc3c80"}, {"name": "FUN_142e3a920", "address": "142e3a920"}, {"name": "GeometryBaseCtor", "address": "14209a8f0"}, {"name": "GeometryRegister", "address": "14209ae30"}, {"name": "OwnerCreateBody", "address": "142cc3d90"}, {"name": "RegisterTypeWithSize", "address": "141c4b050"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_14202c660(longlong param_1,ulonglong *param_2)

{
  double dVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  char cVar4;
  undefined2 uVar5;
  undefined4 uVar6;
  int iVar7;
  ulonglong uVar8;
  void *pvVar9;
  longlong *plVar10;
  longlong *plVar11;
  ulonglong uVar12;
  undefined8 uVar13;
  longlong lVar14;
  undefined8 *puVar15;
  ulonglong uVar16;
  uint uVar17;
  longlong *plVar18;
  undefined8 *puVar19;
  undefined8 *puVar20;
  undefined1 auStack_f8 [32];
  undefined4 local_d8;
  undefined4 local_d0;
  ulonglong *local_c8;
  undefined8 *local_c0;
  longlong local_b8;
  ulonglong local_b0;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined4 local_88;
  undefined4 uStack_84;
  undefined4 uStack_80;
  undefined4 uStack_7c;
  undefined1 local_78;
  undefined8 uStack_74;
  undefined4 uStack_6c;
  undefined4 local_68;
  undefined4 local_64;
  undefined4 local_60;
  undefined2 local_5c;
  undefined1 local_5a;
  undefined8 local_58;
  undefined8 local_50;
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_f8;
  lVar14 = *(longlong *)((longlong)ThreadLocalStoragePointer + (ulonglong)__tls_index * 8);
  local_c8 = param_2;
  if (*(char *)(lVar14 + 0x54) == '\0') {
    func_0x0001426c4034();
  }
  if (*(int *)(lVar14 + 0x10) == 0) {
    uVar6 = FUN_141c24900();
  }
  else {
    if (*(char *)(lVar14 + 0x54) == '\0') {
      func_0x0001426c4034();
    }
    uVar6 = *(undefined4 *)(lVar14 + 0x10);
  }
  *(undefined4 *)(param_1 + 0x458) = uVar6;
  *(int *)(param_1 + 0x454) = (int)param_2[2];
  *(undefined4 *)(param_1 + 0x6fc) = _DAT_1441407d8;
  uVar8 = FUN_141c4efa0();
  plVar18 = (longlong *)0x0;
  dVar1 = (double)uVar8 * _DAT_14415f7f8 - _DAT_14415f7c0;
  *(undefined4 *)(param_1 + 0x450) = 0;
  *(undefined1 *)(param_1 + 0x715) = 0;
  *(undefined4 *)(param_1 + 0x608) = 0;
  *(double *)(param_1 + 0x700) = dVar1;
  LOCK();
  UNLOCK();
  iVar7 = _DAT_1441ba5ec + 1;
  *(int *)(param_1 + 0x750) = _DAT_1441ba5ec;
  _DAT_1441ba5ec = iVar7;
  if ((*(byte *)(param_1 + 0x454) & 0x20) != 0) {
    (**(code **)(*(longlong *)
                  ((_DAT_1439aef88 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0)
                + 0x8e8))();
    pvVar9 = Alloc(0x300,0);
    plVar10 = plVar18;
    if (pvVar9 != (void *)0x0) {
      plVar10 = (longlong *)FUN_142026e20(pvVar9);
    }
    *(ulonglong *)(param_1 + 0x6a8) =
         ((longlong)plVar10 + 0x93c55e9cc7a8c196U ^ 0x4d06fcd25c0c008e) + 0x4bbe56868c865c3c;
    plVar10[0x2e] = *param_2;
    func_0x000141c60250((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e)
                        + 0x6c3aa16338573fea,param_2 + 0x12);
    *(undefined8 *)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa16338574042) = 0;
    *(ulonglong *)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa1633857405a) = param_2[5];
    *(ulonglong *)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa1633857406a) = param_2[7];
    *(ulonglong *)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa16338574062) = param_2[6];
    *(ulonglong *)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa16338574072) = param_2[8];
    *(ulonglong *)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa1633857407a) = param_2[9];
    *(ulonglong *)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa16338574082) =
         (param_2[10] >> 0x31 | param_2[10] << 0xf) + 0x567717a397cf9636 ^ 0xc5102744c98c2a74;
    plVar11 = Alloc(8,0);
    plVar10 = plVar18;
    if (plVar11 != (longlong *)0x0) {
      *plVar11 = param_1;
      plVar10 = plVar11;
    }
    *(longlong **)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa163385740f2) = plVar10;
    *(undefined8 *)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa163385740fa) = 0;
    *(ulonglong *)
     ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
     0x6c3aa16338574032) = param_2[0xb];
    uVar8 = param_2[0xd];
    *(ulonglong *)(param_1 + 0x878) = param_2[0xc];
    *(ulonglong *)(param_1 + 0x880) = uVar8;
    uVar6 = *(undefined4 *)((longlong)param_2 + 0x74);
    uVar8 = param_2[0xf];
    uVar2 = *(undefined4 *)((longlong)param_2 + 0x7c);
    *(int *)(param_1 + 0x888) = (int)param_2[0xe];
    *(undefined4 *)(param_1 + 0x88c) = uVar6;
    *(int *)(param_1 + 0x890) = (int)uVar8;
    *(undefined4 *)(param_1 + 0x894) = uVar2;
    uVar6 = *(undefined4 *)((longlong)param_2 + 0x84);
    uVar8 = param_2[0x11];
    uVar2 = *(undefined4 *)((longlong)param_2 + 0x8c);
    *(int *)(param_1 + 0x898) = (int)param_2[0x10];
    *(undefined4 *)(param_1 + 0x89c) = uVar6;
    *(int *)(param_1 + 0x8a0) = (int)uVar8;
    *(undefined4 *)(param_1 + 0x8a4) = uVar2;
    uVar8 = *(ulonglong *)
             ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
             0x6c3aa16338573fda);
    if (uVar8 != 0) {
                    // WARNING: Subroutine does not return
      FUN_141fd3a90(uVar8 & 0xffffffff | 0x790000000000000);
    }
    uVar8 = *(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e;
    if (*(longlong *)(uVar8 + 0x6c3aa16338573fe2) == 0) {
      *(undefined4 *)(uVar8 + 0x6c3aa1633857404a) = 5;
    }
    else {
      uVar16 = (*param_2 & 0xfff000000000000) << 3;
      uVar16 = ((*param_2 & 0xffff000000000000) * 0x20 ^ uVar16) & 0xaaaaaaaaaaaaaaaa ^ uVar16;
      uVar12 = uVar16 >> 2;
      uVar12 = (uVar16 * 4 ^ uVar12) & 0xcccccccccccccccc ^ uVar12;
      uVar12 = (uVar12 & 0xf0f0f0f0f0f0f0f) << 4 ^ uVar12 >> 4;
      if ((((uint)(byte)(uVar12 >> 0x38) | ((uint)(uVar12 >> 0x20) & 0xff0000) >> 8) + 1 & 0xfff) !=
          2) {
        *(undefined4 *)(uVar8 + 0x6c3aa1633857404a) = 3;
        goto LAB_14202d64f;
      }
      *(undefined4 *)(uVar8 + 0x6c3aa1633857404a) = 1;
      pvVar9 = Alloc(0xa0,0);
      plVar10 = plVar18;
      if (pvVar9 != (void *)0x0) {
        plVar10 = (longlong *)func_0x000142066960(pvVar9);
      }
      *(longlong **)
       ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
       0x6c3aa16338574052) = plVar10;
      cVar4 = FUN_142066a20(*(undefined8 *)
                             ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^
                              0x4d06fcd25c0c008e) + 0x6c3aa16338574052),param_1);
      if (cVar4 == '\0') {
        *(undefined4 *)
         ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
         0x6c3aa1633857404a) = 0;
        goto LAB_14202d64f;
      }
      func_0x000141c24af0();
      FUN_141b25070(0x3ca3d70a,0x40000000);
      uVar13 = *(undefined8 *)
                ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
                0x6c3aa16338573fda);
      if (DAT_143aa055b != '\0') {
        plVar10 = plVar18;
        if ((_DAT_143aa0558 & 0xffffff) != 0) {
          do {
            uVar17 = (uint)plVar10 + 1;
            *(byte *)((longlong)plVar10 + 0x143aa055c) =
                 *(byte *)((longlong)plVar10 + 0x143aa055c) ^
                 *(byte *)((ulonglong)((uint)plVar10 & 7) + 0x143aa0550);
            plVar10 = (longlong *)(ulonglong)uVar17;
          } while (uVar17 < (_DAT_143aa0558 & 0xffffff));
        }
        _DAT_143aa0558 = _DAT_143aa0558 & 0xffffff;
      }
      FUN_141bbfc40(1,&DAT_143aa055c,uVar13,_DAT_1441407f8);
    }
    if ((*(byte *)(param_1 + 0x454) & 1) == 0) {
      uVar13 = FUN_141b25490(_DAT_1441bfe90,0);
      *(undefined8 *)
       ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
       0x6c3aa16338574112) = uVar13;
      pvVar9 = Alloc(0x18,0);
      plVar10 = plVar18;
      if (pvVar9 != (void *)0x0) {
        plVar10 = (longlong *)func_0x000142130590(pvVar9,param_1);
      }
      *(longlong **)
       ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
       0x6c3aa1633857411a) = plVar10;
      uVar13 = FUN_141b25490(_DAT_1441bfbb8,0);
      *(undefined8 *)
       ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
       0x6c3aa1633857410a) = uVar13;
      uVar13 = FUN_141b25490(_DAT_1441bfe60,0);
      *(undefined8 *)
       ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
       0x6c3aa16338573e6a) = uVar13;
      cVar4 = FUN_14212d730(*(undefined8 *)
                             ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^
                              0x4d06fcd25c0c008e) + 0x6c3aa16338573e6a),param_1);
      if (cVar4 == '\0') goto LAB_14202d64f;
    }
    *(double *)(param_1 + 0x6c0) = (double)_DAT_1441407f0 * 0.001;
    if ((*(byte *)(param_1 + 0x454) & 0x80) != 0) {
      plVar10 = (longlong *)
                ((_DAT_1439aef88 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0);
      uVar13 = (**(code **)(*plVar10 + 0x368))(plVar10,param_1);
      *(undefined8 *)
       ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
       0x6c3aa163385740c2) = uVar13;
      if ((*(longlong *)
            ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
            0x6c3aa163385740c2) == 0) && (cVar4 = FUN_142030f30(0x1d), cVar4 == '\0'))
      goto LAB_14202d64f;
      plVar10 = (longlong *)
                (**(code **)(*(longlong *)
                              ((_DAT_1439aef88 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) +
                              0x820b88e340ab6eb0) + 0x378))();
      if (plVar10 == (longlong *)0x0) {
        cVar4 = FUN_142030f30(0x1d);
        if (cVar4 == '\0') goto LAB_14202d64f;
      }
      else {
        *(longlong **)
         ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
         0x6c3aa163385740b2) = plVar10;
        (**(code **)(*plVar10 + 8))();
      }
      lVar14 = (**(code **)(*(longlong *)
                             ((_DAT_1439aef88 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) +
                             0x820b88e340ab6eb0) + 0x380))();
      if (lVar14 == 0) {
        cVar4 = FUN_142030f30(0x1d);
        if (cVar4 == '\0') goto LAB_14202d64f;
      }
      else {
        *(longlong *)
         ((*(longlong *)(param_1 + 0x6a8) + 0xb441a9797379a3c4U ^ 0x4d06fcd25c0c008e) +
         0x6c3aa163385740ba) = lVar14;
      }
    }
    FUN_142033fa0(param_1,0x688000000000b4b,0);
    if ((param_2[2] & 0x15) == 0) {
      *(undefined1 *)(param_1 + 0x715) = 1;
      FUN_1420381b0(param_1);
      FUN_142037ff0(param_1);
    }
  }
  if ((*(uint *)(param_1 + 0x454) & 0x200) != 0) {
    plVar11 = Alloc(0x3210,0);
    plVar10 = plVar18;
    if (plVar11 != (longlong *)0x0) {
      GeometryBaseCtor(plVar11);
      plVar11[0x62d] = 0;
      plVar11[0x62c] = (longlong)&PTR_FUN_143367678;
      plVar11[0x62e] = (longlong)(plVar11 + 0x630);
      *(undefined4 *)(plVar11 + 0x62f) = 0;
      *(undefined4 *)((longlong)plVar11 + 0x317c) = 0x8000000c;
      iVar7 = func_0x000141c249c0();
      *(int *)(plVar11 + 0x63c) = iVar7 * 3;
      plVar11[0x63d] = (longlong)&PTR_FUN_1433676b0;
      plVar11[0x63e] = 0;
      *(undefined4 *)(plVar11 + 0x63f) = 0xffffffff;
      *(undefined8 *)((longlong)plVar11 + 0x31fc) = 0xffff0000ffffffff;
      *(undefined2 *)((longlong)plVar11 + 0x3204) = 0;
      *(undefined1 *)((longlong)plVar11 + 0x3206) = 1;
      plVar10 = plVar11;
    }
    *(longlong **)(param_1 + 0x620) = plVar10;
    *(undefined2 *)(plVar10 + 0x63f) = 0xffff;
    *(longlong *)(*(longlong *)(param_1 + 0x620) + 0x31f0) = param_1;
    uVar8 = param_2[3];
    if (uVar8 != 0) {
      uVar6 = *(undefined4 *)(uVar8 + 0x14);
      uVar2 = *(undefined4 *)(uVar8 + 0x18);
      uVar3 = *(undefined4 *)(uVar8 + 0x1c);
      *(undefined4 *)(param_1 + 0x630) = *(undefined4 *)(uVar8 + 0x10);
      *(undefined4 *)(param_1 + 0x634) = uVar6;
      *(undefined4 *)(param_1 + 0x638) = uVar2;
      *(undefined4 *)(param_1 + 0x63c) = uVar3;
      uVar5 = FUN_142cc3c80(param_2[3]);
      *(undefined2 *)(*(longlong *)(param_1 + 0x620) + 0x31f8) = uVar5;
      uVar5 = FUN_142cc3c80(param_2[3]);
      *(undefined2 *)(*(longlong *)(param_1 + 0x620) + 0x31fa) = uVar5;
      lVar14 = *(longlong *)(param_1 + 0x620);
      if ((*(short *)(lVar14 + 0x31f8) == -1) || (*(short *)(lVar14 + 0x31fa) == -1))
      goto LAB_14202d64f;
      local_88 = 0;
      uStack_84 = 0;
      uStack_80 = 0;
      uStack_7c = 0x3f800000;
      local_98 = 0;
      uStack_90 = 0;
      local_50 = 0;
      uStack_74 = 0;
      uStack_6c = 0x3f800000;
      local_68 = 0x3f800000;
      local_64 = 0xffffffff;
      local_60 = 0x10101;
      local_5c = 0;
      local_58 = 0;
      local_5a = 1;
      local_78 = 2;
      uVar13 = OwnerCreateBody(*(undefined2 *)(lVar14 + 0x31f8),&local_98);
      *(undefined8 *)(*(longlong *)(param_1 + 0x620) + 0x31fc) = uVar13;
      func_0x000142cc4af0(*(undefined2 *)(*(longlong *)(param_1 + 0x620) + 0x31f8),
                          *(longlong *)(param_1 + 0x620) + 0x31e8);
      func_0x000142cc4b50(*(undefined2 *)(*(longlong *)(param_1 + 0x620) + 0x31f8),
                          &PTR_PTR_143aa0238);
    }
    *(undefined1 *)(*(longlong *)(param_1 + 0x620) + 0x3204) = 0;
    *(undefined1 *)(*(longlong *)(param_1 + 0x620) + 0x3205) = 0;
    *(byte *)(*(longlong *)(param_1 + 0x620) + 0x3206) = (byte)(*(uint *)(param_1 + 0x454) >> 6) & 1
    ;
    GeometryRegister(*(longlong *)(param_1 + 0x620),
                     *(undefined2 *)(*(longlong *)(param_1 + 0x620) + 0x31f8),param_1);
    *(undefined8 *)(*(longlong *)(param_1 + 0x620) + 0x3168) = 0;
  }
  *(undefined8 *)(param_1 + 0x640) = 0;
  if (param_2[1] == 0) {
    if (DAT_143aa059b != '\0') {
      plVar10 = plVar18;
      if ((_DAT_143aa0598 & 0xffffff) != 0) {
        do {
          uVar17 = (uint)plVar10 + 1;
          *(byte *)((longlong)plVar10 + 0x143aa059c) =
               *(byte *)((longlong)plVar10 + 0x143aa059c) ^
               *(byte *)((ulonglong)((uint)plVar10 & 7) + 0x143aa0590);
          plVar10 = (longlong *)(ulonglong)uVar17;
        } while (uVar17 < (_DAT_143aa0598 & 0xffffff));
      }
      _DAT_143aa0598 = _DAT_143aa0598 & 0xffffff;
    }
    FUN_141bb96d0(param_1 + 0x20,&DAT_143aa059c,param_1);
  }
  else {
    FUN_141bba6a0(param_1 + 0x20);
  }
  if (((*(uint *)(param_1 + 0x454) >> 0xe & 1) == 0) &&
     (plVar10 = (longlong *)
                ((_DAT_1439aeff0 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) + 0x820b88e340ab6eb0),
     plVar10 != (longlong *)0x0)) {
    uVar13 = (**(code **)(*plVar10 + 0x2d0))
                       (plVar10,param_1,*(uint *)(param_1 + 0x454) >> 2 & 0xffffff01);
    *(undefined8 *)(param_1 + 0x820) = uVar13;
  }
  puVar15 = (undefined8 *)(param_1 + 0x158);
  local_b8 = 2;
  do {
    puVar19 = puVar15 + 0x18;
    lVar14 = 0x10;
    puVar20 = puVar15 + 0x23;
    local_c0 = puVar15;
    do {
      pvVar9 = Alloc(0x800,0);
      *puVar15 = pvVar9;
      *(undefined4 *)(puVar19 + -8) = 0x100;
      *(undefined4 *)puVar19 = 0;
      puVar15 = puVar15 + 1;
      puVar19 = (undefined8 *)((longlong)puVar19 + 4);
      LOCK();
      *(undefined4 *)puVar20 = 0;
      UNLOCK();
      lVar14 = lVar14 + -1;
      puVar20 = (undefined8 *)((longlong)puVar20 + 4);
    } while (lVar14 != 0);
    puVar15 = local_c0 + 0x30;
    local_b8 = local_b8 + -1;
  } while (local_b8 != 0);
  *(undefined4 *)(param_1 + 0x708) = 1;
  if (DAT_143aa05b3 != '\0') {
    plVar10 = plVar18;
    if ((_DAT_143aa05b0 & 0xffffff) != 0) {
      do {
        uVar17 = (uint)plVar10 + 1;
        *(byte *)((longlong)plVar10 + 0x143aa05b4) =
             *(byte *)((longlong)plVar10 + 0x143aa05b4) ^
             *(byte *)((ulonglong)((uint)plVar10 & 7) + 0x143aa05a8);
        plVar10 = (longlong *)(ulonglong)uVar17;
      } while (uVar17 < (_DAT_143aa05b0 & 0xffffff));
    }
    _DAT_143aa05b0 = _DAT_143aa05b0 & 0xffffff;
  }
  local_d0 = 0x100;
  local_d8 = 0;
  local_c0 = puVar15;
  RegisterTypeWithSize(param_1 + 0xe0,&DAT_143aa05b4,0x21,0x88);
  if (DAT_143aa05cb != '\0') {
    if ((_DAT_143aa05c8 & 0xffffff) != 0) {
      do {
        uVar17 = (uint)plVar18 + 1;
        *(byte *)((longlong)plVar18 + 0x143aa05cc) =
             *(byte *)((longlong)plVar18 + 0x143aa05cc) ^
             *(byte *)((ulonglong)((uint)plVar18 & 7) + 0x143aa05c0);
        plVar18 = (longlong *)(ulonglong)uVar17;
      } while (uVar17 < (_DAT_143aa05c8 & 0xffffff));
    }
    _DAT_143aa05c8 = _DAT_143aa05c8 & 0xffffff;
  }
  local_d0 = 0x32;
  local_d8 = 0;
  RegisterTypeWithSize(param_1 + 0x100,&DAT_143aa05cc,0x34,0x28);
  local_b8 = 0;
  local_b0 = 0;
  cVar4 = FUN_140558120(&local_b8,1);
  lVar14 = local_b8;
  if (cVar4 != '\0') {
    *(undefined8 *)(local_b8 + (longlong)(int)local_b0 * 8) = 0x51000000000004d;
  }
  if (((local_c8[2] & 4) == 0) &&
     (cVar4 = (**(code **)(*(longlong *)
                            ((_DAT_1439aef88 + 0xb2485ad1cf871d2cU ^ 0x89d3e0b8c0994abf) +
                            0x820b88e340ab6eb0) + 0x98))(), cVar4 == '\x01')) {
    uVar13 = FUN_142e3a920(0x400,1,0,0);
    *(undefined8 *)(param_1 + 0x828) = uVar13;
  }
  if ((*(byte *)(param_1 + 0x454) & 2) != 0) {
    uVar13 = FUN_141b25490(_DAT_1441bfc70,0);
    *(undefined8 *)(param_1 + 0x808) = uVar13;
    FUN_142103fd0(uVar13,0x4000,0x8000);
    *(undefined1 *)(param_1 + 0x578) = 1;
  }
  uVar13 = FUN_141b25490(_DAT_1441ba5e8,0);
  *(undefined8 *)(param_1 + 0x758) = uVar13;
  FUN_141bb69f0(0x24,param_1);
  if ((lVar14 != 0) && ((local_b0 & 0x8000000000000000) == 0)) {
    func_0x000140578190(&PTR_PTR_143a01d18,lVar14);
  }
LAB_14202d64f:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_f8);
}

