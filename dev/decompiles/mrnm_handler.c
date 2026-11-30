
// The MRNM chunk handler and its deserializer are one function: copies the header and copies the
// material values (materials.md) while building the runtime parent-indexed tables (0xA0/0xF8/0x18
// strides, used-bone mask, roots at -1) (animation.md)

void MrnmHandler(longlong *param_1,undefined8 *param_2,ulonglong *param_3)

{
  longlong lVar1;
  ulonglong uVar2;
  char cVar3;
  undefined8 *puVar4;
  ulonglong uVar5;
  longlong lVar6;
  longlong lVar7;
  ulonglong uVar8;
  uint uVar9;
  
  *param_2 = param_3;
  *param_3 = 0;
  *(int *)(param_3 + 1) = (int)param_1[3];
  *(undefined4 *)((longlong)param_3 + 0xc) = *(undefined4 *)((longlong)param_1 + 0x1c);
  *(short *)(param_3 + 2) = (short)param_1[4];
  *(undefined1 *)((longlong)param_3 + 0x12) = *(undefined1 *)((longlong)param_1 + 0x22);
  *(undefined1 *)((longlong)param_3 + 0x13) = *(undefined1 *)((longlong)param_1 + 0x23);
  *(undefined4 *)((longlong)param_3 + 0x14) = *(undefined4 *)((longlong)param_1 + 0x24);
  func_0x000141c232f0(param_3 + 3,param_1 + 5,0x1c);
  func_0x000141c232f0((longlong)param_3 + 0x34,(longlong)param_1 + 0x44,0x1c);
  func_0x000141c232f0(param_3 + 10,param_1 + 0xc,0x1c);
  func_0x000141c232f0((longlong)param_3 + 0x6c,(longlong)param_1 + 0x7c,0x1c);
  func_0x000141c232f0(param_3 + 0x11,param_1 + 0x13,0x1c);
  uVar5 = (longlong)param_3 + 0xcfU & 0xfffffffffffffff0;
  uVar8 = 0;
  param_3[0x15] = uVar5;
  uVar5 = (uint)(*(int *)((longlong)param_3 + 0xc) * 0xa0) + uVar5;
  if (*(int *)((longlong)param_3 + 0xc) != 0) {
    do {
      lVar1 = param_1[2];
      uVar2 = param_3[0x15];
      lVar7 = uVar8 * 0x80;
      lVar6 = uVar8 * 0xa0;
      *(undefined4 *)(lVar6 + uVar2) = *(undefined4 *)(lVar7 + lVar1);
      *(undefined4 *)(lVar6 + 4 + uVar2) = *(undefined4 *)(lVar7 + 4 + lVar1);
      *(undefined4 *)(lVar6 + 8 + uVar2) = *(undefined4 *)(lVar7 + 8 + lVar1);
      *(undefined4 *)(lVar6 + 0xc + uVar2) = 0;
      *(undefined4 *)(lVar6 + 0x10 + uVar2) = *(undefined4 *)(lVar7 + 0xc + lVar1);
      *(undefined4 *)(lVar6 + 0x20 + uVar2) = *(undefined4 *)(lVar7 + 0x10 + lVar1);
      *(undefined4 *)(lVar6 + 0x24 + uVar2) = *(undefined4 *)(lVar7 + 0x14 + lVar1);
      *(undefined4 *)(lVar6 + 0x28 + uVar2) = *(undefined4 *)(lVar7 + 0x18 + lVar1);
      *(undefined4 *)(lVar6 + 0x2c + uVar2) = 0;
      *(undefined4 *)(lVar6 + 0x30 + uVar2) = *(undefined4 *)(lVar7 + 0x1c + lVar1);
      *(undefined4 *)(lVar6 + 0x34 + uVar2) = *(undefined4 *)(lVar7 + 0x20 + lVar1);
      *(undefined4 *)(lVar6 + 0x38 + uVar2) = *(undefined4 *)(lVar7 + 0x24 + lVar1);
      *(undefined4 *)(lVar6 + 0x3c + uVar2) = 0;
      *(undefined8 *)(lVar6 + 0x40 + uVar2) = *(undefined8 *)(lVar7 + 0x28 + lVar1);
      *(undefined8 *)(lVar6 + 0x48 + uVar2) = *(undefined8 *)(lVar7 + 0x30 + lVar1);
      *(undefined4 *)(lVar6 + 0x50 + uVar2) = *(undefined4 *)(lVar7 + 0x38 + lVar1);
      *(undefined4 *)(lVar6 + 0x54 + uVar2) = *(undefined4 *)(lVar7 + 0x3c + lVar1);
      func_0x000141c232f0(uVar2 + 0x58 + lVar6,lVar1 + 0x40 + lVar7,0x20);
      *(undefined4 *)(lVar6 + 0x78 + uVar2) = *(undefined4 *)(lVar7 + 0x60 + lVar1);
      *(undefined4 *)(lVar6 + 0x7c + uVar2) = *(undefined4 *)(lVar7 + 100 + lVar1);
      *(undefined2 *)(lVar6 + 0x80 + uVar2) = *(undefined2 *)(lVar7 + 0x68 + lVar1);
      *(undefined2 *)(lVar6 + 0x82 + uVar2) = *(undefined2 *)(lVar7 + 0x6a + lVar1);
      *(undefined1 *)(lVar6 + 0x90 + uVar2) = *(undefined1 *)(lVar7 + 0x76 + lVar1);
      func_0x000141c232f0(uVar2 + 0x88 + lVar6,lVar1 + 0x6e + lVar7,8);
      *(undefined2 *)(lVar6 + 0x86 + uVar2) = *(undefined2 *)(lVar7 + 0x6c + lVar1);
      *(undefined1 *)(lVar6 + 0x91 + uVar2) = *(undefined1 *)(lVar7 + 0x77 + lVar1);
      *(undefined1 *)(lVar6 + 0x92 + uVar2) = *(undefined1 *)(lVar7 + 0x78 + lVar1);
      *(undefined1 *)(lVar6 + 0x93 + uVar2) = *(undefined1 *)(lVar7 + 0x79 + lVar1);
      *(undefined1 *)(lVar6 + 0x94 + uVar2) = *(undefined1 *)(lVar7 + 0x7a + lVar1);
      cVar3 = *(char *)(lVar7 + 0x7b + lVar1);
      if (cVar3 == '\0') {
        cVar3 = *(char *)((longlong)param_2 + 0xaa);
      }
      *(char *)(lVar6 + 0x95 + uVar2) = cVar3;
      *(undefined2 *)(lVar6 + 0x84 + uVar2) = *(undefined2 *)(lVar7 + 0x7c + lVar1);
      uVar2 = *(ulonglong *)(lVar6 + 0x40 + uVar2);
      if (uVar2 != 0xffffffffffffffff) {
        *param_3 = *param_3 | uVar2;
      }
      uVar9 = (int)uVar8 + 1;
      uVar8 = (ulonglong)uVar9;
    } while (uVar9 < *(uint *)((longlong)param_3 + 0xc));
  }
  uVar8 = 0;
  param_3[0x16] = uVar5;
  param_3[0x17] = (ulonglong)*(byte *)((longlong)param_3 + 0x12) * 0xf8 + uVar5;
  if (*(byte *)((longlong)param_3 + 0x12) != 0) {
    do {
      lVar1 = *param_1;
      uVar5 = param_3[0x16];
      lVar6 = uVar8 * 0xf8;
      lVar7 = uVar8 * 0x60;
      *(undefined8 *)(lVar6 + uVar5) = 0xffffffffffffffff;
      *(undefined8 *)(lVar6 + 8 + uVar5) = 0xffffffffffffffff;
      *(undefined1 *)(lVar6 + 0x18 + uVar5) = *(undefined1 *)(lVar7 + 8 + lVar1);
      *(undefined1 *)(lVar6 + 0x19 + uVar5) = *(undefined1 *)(lVar7 + 9 + lVar1);
      *(undefined4 *)(lVar6 + 0x10 + uVar5) = *(undefined4 *)(lVar7 + lVar1);
      *(undefined4 *)(lVar6 + 0x14 + uVar5) = *(undefined4 *)(lVar7 + 4 + lVar1);
      *(undefined1 *)(lVar6 + 0x1a + uVar5) = *(undefined1 *)(lVar7 + 10 + lVar1);
      *(undefined1 *)(lVar6 + 0x1b + uVar5) = *(undefined1 *)(lVar7 + 0xb + lVar1);
      func_0x000141c232f0(uVar5 + 0x1c + lVar6,*(undefined8 *)(lVar7 + 0x10 + lVar1),
                          (ulonglong)*(byte *)(lVar7 + 10 + lVar1) << 3);
      puVar4 = (undefined8 *)(uVar5 + 0xa0 + lVar6);
      *(undefined8 *)(lVar6 + 0xe8 + uVar5) = 0;
      *(undefined8 *)(lVar6 + 0xf0 + uVar5) = 0;
      if ((*(byte *)(lVar6 + 0x1b + uVar5) & 0x10) == 0) {
        FUN_141c23430(puVar4,0x10);
      }
      else {
        *puVar4 = *(undefined8 *)(lVar7 + 0x50 + lVar1);
        *(undefined8 *)(lVar6 + 0xa8 + uVar5) = *(undefined8 *)(lVar7 + 0x58 + lVar1);
      }
      uVar9 = (int)uVar8 + 1;
      uVar8 = (ulonglong)uVar9;
      *(undefined8 *)(lVar6 + 0xb0 + uVar5) = *(undefined8 *)(lVar7 + 0x18 + lVar1);
      *(undefined8 *)(lVar6 + 0xb8 + uVar5) = *(undefined8 *)(lVar7 + 0x20 + lVar1);
      *(undefined8 *)(lVar6 + 0xc0 + uVar5) = *(undefined8 *)(lVar7 + 0x28 + lVar1);
      *(undefined8 *)(lVar6 + 200 + uVar5) = *(undefined8 *)(lVar7 + 0x30 + lVar1);
      *(undefined8 *)(lVar6 + 0xd0 + uVar5) = *(undefined8 *)(lVar7 + 0x38 + lVar1);
      *(undefined8 *)(lVar6 + 0xd8 + uVar5) = *(undefined8 *)(lVar7 + 0x40 + lVar1);
      *(undefined8 *)(lVar6 + 0xe0 + uVar5) = *(undefined8 *)(lVar7 + 0x48 + lVar1);
    } while (uVar9 < *(byte *)((longlong)param_3 + 0x12));
  }
  uVar5 = 0;
  if (*(char *)((longlong)param_3 + 0x13) != '\0') {
    do {
      lVar1 = param_1[1];
      uVar8 = param_3[0x17];
      uVar9 = (int)uVar5 + 1;
      *(undefined8 *)(uVar8 + uVar5 * 0x18) = 0xffffffffffffffff;
      *(undefined4 *)(uVar8 + 8 + uVar5 * 0x18) = *(undefined4 *)(lVar1 + uVar5 * 0x10);
      *(undefined8 *)(uVar8 + 0x10 + uVar5 * 0x18) = 0;
      uVar5 = (ulonglong)uVar9;
    } while (uVar9 < *(byte *)((longlong)param_3 + 0x13));
  }
  return;
}

