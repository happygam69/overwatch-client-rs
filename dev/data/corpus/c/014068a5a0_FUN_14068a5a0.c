
// WARNING: Instruction at (ram,0x00014068a857) overlaps instruction at (ram,0x00014068a855)
// 
// WARNING: Control flow encountered bad instruction data
// WARNING: Removing unreachable block (ram,0x00014068a6d8)
// WARNING: Removing unreachable block (ram,0x00014068a67f)
// WARNING: Removing unreachable block (ram,0x000140694e9b)
// WARNING: Removing unreachable block (ram,0x00014068a79c)
// WARNING: Removing unreachable block (ram,0x00014068a7a3)
// WARNING: Type propagation algorithm not settling
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// WARNING: Restarted to delay deadcode elimination for space: stack

void FUN_14068a5a0(ulonglong param_1,undefined4 param_2)

{
  longlong *plVar1;
  int *piVar2;
  longlong *plVar3;
  longlong lVar4;
  bool bVar5;
  char cVar6;
  undefined8 uVar7;
  ulonglong uVar8;
  ulonglong uVar9;
  int iVar10;
  longlong **pplVar11;
  ulonglong uVar12;
  undefined2 uVar13;
  ulonglong uVar14;
  byte bVar16;
  ulonglong uVar15;
  int iVar17;
  undefined1 **ppuVar18;
  ulonglong *puVar19;
  undefined8 *puVar20;
  int iVar21;
  ulonglong uVar22;
  longlong *plVar23;
  longlong lVar24;
  bool bVar25;
  undefined1 *puStack_70;
  undefined8 uStack_68;
  undefined1 auStack_60 [24];
  longlong *local_48;
  longlong *local_40;
  
  ppuVar18 = (undefined1 **)&uStack_68;
  puVar19 = &uStack_68;
  pplVar11 = &local_48;
  puStack_70 = (undefined1 *)0x14068a5ea;
  FUN_140652b60(pplVar11,*(longlong *)(param_1 - 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481);
  uVar15 = 0;
  lVar24 = 0x1119a990fa47dd38;
  plVar23 = local_40;
  if ((int)local_48[1] == 0) {
    if ((int)local_40[1] == 0) {
FUN_140685590:
      uVar7 = puVar19[0xc];
      puVar19[0xc] = puVar19[0x10];
      puVar19[0xb] = uVar7;
      puVar19[6] = _DAT_143ac5f40 ^ (ulonglong)(puVar19 + -0x20);
                    // WARNING: Subroutine does not return
      puVar19[-0x21] = 0x1406855b9;
      FUN_14054a320(_DAT_143b796a8);
    }
    uVar12 = *(ulonglong *)*local_40;
    uVar14 = 1;
    puVar19 = &uStack_68;
    uVar22 = uVar15;
    goto joined_r0x00014068a725;
  }
  puVar19 = (ulonglong *)*local_48;
  uVar22 = 1;
  uVar14 = (*puVar19 ^ 0xba397115a070ffa9) + 0x4094aaa9c7911a89;
  bVar25 = (POPCOUNT(uVar14 & 0xff) & 1U) == 0;
  if (bVar25) {
    bVar5 = SCARRY8(*puVar19 ^ 0xba397115a070ffa9,0x4094aaa9c7911a89);
    if (bVar25) goto LAB_14068a68c;
code_r0x00014068a65e:
    do {
      bVar25 = bVar5;
      puStack_70 = (undefined1 *)0x14068a663;
      func_0x00014069d1de();
      bVar5 = true;
    } while (bVar25);
    iVar17 = (int)CONCAT71((int7)((ulonglong)pplVar11 >> 8),0x50);
    puStack_70 = (undefined1 *)0x14068a66d;
    uVar7 = func_0x00014068ee86();
    uVar15 = 0x4dfaf54e;
    ppuVar18 = &puStack_70;
    puStack_70 = (undefined1 *)0x28f37a6c;
    cVar6 = (char)uVar7 + -0x7d;
    uVar12 = CONCAT71((int7)((ulonglong)uVar7 >> 8),cVar6);
    if (cVar6 == '\0') {
      puStack_70 = (undefined1 *)0x28f37a6c;
      uVar15 = 0x4dfaf54e;
      ppuVar18 = &puStack_70;
      goto LAB_14068a68c;
    }
    uVar8 = 0;
    if (iVar17 == 0x177a90b8) goto code_r0x00014068a6c2;
    uVar15 = 0xefe20a75;
    bVar16 = (byte)(uVar14 >> 8);
    uVar12 = 0x28f37a6c;
    if (bVar16 < 0xa2) {
                    // WARNING: Bad instruction - Truncating control flow here
      halt_baddata();
    }
    if (bVar16 != 0xa2) {
      uRam00000000efe20ad5 = SUB84(local_40,0);
      plVar23 = local_48;
      lVar24 = (longlong)plRam00000000efe20aed;
      do {
        if (lVar24 == 0) {
          puStack_70 = (undefined1 *)0x1406a75b4;
          FUN_14058b640(lRam00000000efe20ae5,
                        (longlong)plRam00000000efe20aed * 0x10 + lRam00000000efe20ae5);
          plRam00000000efe20aed = local_48;
          return;
        }
        LOCK();
        *(undefined1 *)(*(longlong *)((longlong)plVar23 + lRam00000000efe20ae5) + 0x129) = 1;
        lVar4 = lRam00000000efe20ae5;
        UNLOCK();
        plVar3 = *(longlong **)((longlong)plVar23 + lRam00000000efe20ae5 + 8);
        *(longlong **)((longlong)plVar23 + lRam00000000efe20ae5) = local_48;
        *(longlong **)((longlong)plVar23 + lVar4 + 8) = local_48;
        if (plVar3 != (longlong *)0x0) {
          LOCK();
          plVar1 = plVar3 + 1;
          lVar4 = *plVar1;
          *(int *)plVar1 = (int)*plVar1 + -1;
          UNLOCK();
          if ((int)lVar4 == 1) {
            puStack_70 = (undefined1 *)0x1406a7575;
            (**(code **)(*plVar3 + 8))(plVar3);
            if (*(int *)((longlong)plVar3 + 0xc) != 1) {
              LOCK();
              piVar2 = (int *)((longlong)plVar3 + 0xc);
              iVar17 = *piVar2;
              *piVar2 = *piVar2 + -1;
              UNLOCK();
              if (iVar17 != 1) goto LAB_1406a7596;
            }
            puStack_70 = &LAB_1406a7596;
            (**(code **)(*plVar3 + 0x10))(plVar3);
          }
        }
LAB_1406a7596:
        plVar23 = plVar23 + 2;
        lVar24 = lVar24 + -1;
      } while( true );
    }
    uVar22 = 0x6a010c39;
    ppuVar18 = (undefined1 **)auStack_60;
    uRam00000000c251d5f8 = 0;
  }
  else {
    uVar15 = 0;
    ppuVar18 = (undefined1 **)&uStack_68;
    if (bVar25) {
      uVar15 = *puVar19;
      *(int *)puVar19 = (int)*puVar19 + (int)puVar19;
      bVar5 = SCARRY4((int)uVar15,(int)puVar19);
      goto code_r0x00014068a65e;
    }
LAB_14068a68c:
    *(ulonglong *)((longlong)ppuVar18 + 0x70) =
         (uVar14 << 0x38 | uVar14 >> 8) + lVar24 ^ (ulonglong)DAT_1438486cb;
    *(undefined8 *)((longlong)ppuVar18 + -8) = 0x14068a6b6;
    func_0x0001405434b0((undefined1 *)((longlong)ppuVar18 + 0x70));
    uVar8 = *(ulonglong *)((longlong)ppuVar18 + 0x70);
    uVar12 = uVar8 << 0x21;
code_r0x00014068a6c2:
    uVar12 = uVar8 >> 0x1f | uVar12;
  }
  uVar12 = uVar12 ^ *(ulonglong *)(_DAT_143b79598 + 0xac);
  uVar14 = uVar15;
  puVar19 = (ulonglong *)ppuVar18;
joined_r0x00014068a725:
  do {
    if (uVar12 == 0) goto FUN_140685590;
    puVar19[-1] = 0x14068a73f;
    FUN_14068d630(param_1 - 0x10,uVar12,param_2);
    iVar21 = (int)uVar22;
    iVar17 = (int)uVar14;
    if (iVar21 == (int)local_48[1]) {
      if (iVar17 == (int)plVar23[1]) goto FUN_140685590;
      uVar14 = (ulonglong)(iVar17 + 1);
      uVar12 = *(ulonglong *)(*plVar23 + (longlong)iVar17 * 8);
      goto joined_r0x00014068a725;
    }
    uVar8 = (ulonglong)iVar21;
    uVar15 = *(ulonglong *)(*local_48 + uVar8 * 8) ^ 0xba397115a070ffa9;
    bVar25 = SCARRY8(uVar15,0x4094aaa9c7911a89);
    uVar15 = uVar15 + 0x4094aaa9c7911a89;
    uVar12 = uVar15;
    if (bVar25) {
      uVar8 = CONCAT62((int6)(short)(uVar22 >> 0x10),(short)uVar22);
      if (!bVar25) {
        plVar23 = (longlong *)*puVar19;
        puVar20 = puVar19 + 1;
        if ((char)*local_48 != 's') {
          param_1 = (ulonglong)((int)param_1 + 0x21);
          plVar23 = (longlong *)(ulonglong)((int)plVar23 + 0x18719057);
          puVar20 = puVar19 + 1;
          goto code_r0x00014068a799;
        }
LAB_14068a80d:
        uVar13 = (undefined2)uVar12;
        iVar10 = (int)CONCAT62((int6)(uVar8 >> 0x10),CONCAT11(-(char)(uVar8 >> 8),(char)uVar8));
        param_1 = (ulonglong)((int)param_1 + 0xece5a2c9);
        *(undefined8 *)((longlong)puVar20 + -8) = 0x14068a823;
        func_0x00014068cf0e();
        *(undefined8 *)((longlong)puVar20 + -8) = 0x14068a834;
        func_0x00014069cbc4();
        uVar12 = (ulonglong)(iVar10 + 0xb0fecefdU);
        uVar14 = (ulonglong)
                 CONCAT31((int3)((uint)(iVar17 + -0x6b9172f3) >> 8),-(char)(iVar17 + -0x6b9172f3));
        lVar24 = in(uVar13);
        *(char *)(lVar24 * 2 + -0x7ab80000) = (char)(iVar10 + 0xb0fecefdU >> 8);
        puVar19 = (ulonglong *)(ulonglong)(iVar21 - 0x32) + 1;
        uVar22 = *(ulonglong *)(ulonglong)(iVar21 - 0x32);
        goto joined_r0x00014068a725;
      }
code_r0x00014068a7b0:
      puVar19[-1] = 0x14068a7b5;
      func_0x0001406a95a0();
      *(uint *)((longlong)plVar23 + 0x33e51a) = *(uint *)((longlong)plVar23 + 0x33e51a) ^ 0xca8b4881
      ;
      uVar9 = 0x1119a990fa47dd38;
      uVar8 = uVar15 << 0x38;
      puVar20 = puVar19;
    }
    else {
      puVar20 = puVar19;
      if (!bVar25) goto code_r0x00014068a7b0;
code_r0x00014068a799:
      puVar20[-1] = 0x14068a79e;
      func_0x00014068c80e();
      uVar22 = rdtsc();
      uVar12 = CONCAT44((int)(uVar15 >> 0x20),(int)(uVar22 >> 0x20));
      uVar9 = uVar22 & 0xffffffff;
      if ((char)(uVar15 >> 8) == -0x40) {
        puVar19 = puVar20 + -1;
        puVar20[-1] = 0xffffffffea7090cb;
        uVar15 = uVar8;
        goto code_r0x00014068a7b0;
      }
      uVar8 = uVar8 - 1;
      if (uVar8 != 0 && (uVar22 & 0xc1481119) == 0) {
        puVar20[-1] = 0x14068a80a;
        func_0xd07f1e0a();
        goto LAB_14068a80d;
      }
    }
    puVar20[0xe] = (uVar8 | uVar12 >> 8) + uVar9 ^ (ulonglong)DAT_1438486cb;
    puVar20[-1] = 0x14068a7f0;
    func_0x0001405434b0(puVar20 + 0xe);
    uVar12 = ((ulonglong)puVar20[0xe] >> 0x1f | puVar20[0xe] << 0x21) ^
             *(ulonglong *)(_DAT_143b79598 + 0xac);
    puVar19 = puVar20;
    uVar22 = (ulonglong)(iVar21 + 1);
  } while( true );
}

