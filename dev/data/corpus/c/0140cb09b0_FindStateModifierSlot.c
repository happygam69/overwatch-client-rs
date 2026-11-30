
// Binary search over the mover body's sorted 0x38-byte state-modifier records. Compares the
// record's float key at +0x18, then the int at +0x1c, then the 8-byte key at +0x10; returns the
// insertion index.

ulonglong FindStateModifierSlot(uint *param_1,longlong param_2,longlong param_3,longlong param_4)

{
  float fVar1;
  float fVar2;
  uint uVar3;
  uint uVar4;
  ulonglong in_RAX;
  longlong lVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  bool bVar10;
  
  if (param_2 == param_3) {
LAB_140cb0b96:
    *param_1 = 0;
  }
  else {
    uVar8 = 0;
    uVar4 = (uint)((param_3 - param_2) / 0x38);
    uVar9 = uVar4 - 1;
    if (0 < (int)uVar9) {
      uVar6 = uVar9;
      do {
        uVar7 = (int)(uVar6 + uVar8) >> 1;
        lVar5 = (longlong)(int)uVar7 * 0x38;
        fVar1 = *(float *)(lVar5 + 0x18 + param_2);
        if (0.004 < ABS(fVar1 - *(float *)(param_4 + 0x18))) {
          bVar10 = fVar1 < *(float *)(param_4 + 0x18);
        }
        else {
          uVar3 = *(uint *)(lVar5 + 0x1c + param_2);
          bVar10 = uVar3 < *(uint *)(param_4 + 0x1c);
          if (uVar3 == *(uint *)(param_4 + 0x1c)) {
            bVar10 = *(ulonglong *)(lVar5 + 0x10 + param_2) < *(ulonglong *)(param_4 + 0x10);
          }
        }
        uVar3 = uVar7 + 1;
        if (!bVar10) {
          uVar3 = uVar8;
        }
        uVar8 = uVar3;
        in_RAX = (ulonglong)uVar8;
        if (!bVar10) {
          uVar6 = uVar7;
        }
      } while ((int)uVar8 < (int)uVar6);
      if ((int)uVar8 < 0) goto LAB_140cb0b96;
    }
    fVar1 = *(float *)(param_4 + 0x18);
    lVar5 = (ulonglong)uVar8 * 0x38;
    fVar2 = *(float *)(lVar5 + 0x18 + param_2);
    if ((int)uVar8 < (int)uVar9) {
      if (0.004 < ABS(fVar2 - fVar1)) {
        bVar10 = fVar2 < fVar1;
      }
      else {
        uVar4 = *(uint *)(lVar5 + 0x1c + param_2);
        bVar10 = uVar4 < *(uint *)(param_4 + 0x1c);
        if (uVar4 == *(uint *)(param_4 + 0x1c)) {
          bVar10 = *(ulonglong *)(lVar5 + 0x10 + param_2) < *(ulonglong *)(param_4 + 0x10);
        }
      }
      in_RAX = 0;
      if (!bVar10) {
        if (0.004 < ABS(fVar1 - fVar2)) {
          in_RAX = (ulonglong)(fVar1 < fVar2);
        }
        else {
          uVar4 = *(uint *)(lVar5 + 0x1c + param_2);
          bVar10 = *(uint *)(param_4 + 0x1c) < uVar4;
          if (*(uint *)(param_4 + 0x1c) == uVar4) {
            in_RAX = *(ulonglong *)(lVar5 + 0x10 + param_2);
            bVar10 = *(ulonglong *)(param_4 + 0x10) < in_RAX;
          }
          in_RAX = CONCAT71((int7)(in_RAX >> 8),bVar10);
        }
        if ((char)in_RAX == '\0') {
          *param_1 = uVar8;
          return CONCAT71((int7)(in_RAX >> 8),1);
        }
      }
      *param_1 = uVar8;
    }
    else {
      if (0.004 < ABS(fVar2 - fVar1)) {
        bVar10 = fVar2 < fVar1;
      }
      else {
        uVar8 = *(uint *)(lVar5 + 0x1c + param_2);
        bVar10 = uVar8 < *(uint *)(param_4 + 0x1c);
        if (uVar8 == *(uint *)(param_4 + 0x1c)) {
          bVar10 = *(ulonglong *)(lVar5 + 0x10 + param_2) < *(ulonglong *)(param_4 + 0x10);
        }
      }
      in_RAX = 0;
      if (!bVar10) {
        *param_1 = uVar9;
        fVar1 = *(float *)(lVar5 + 0x18 + param_2);
        if (ABS(*(float *)(param_4 + 0x18) - fVar1) <= 0.004) {
          uVar4 = *(uint *)(lVar5 + 0x1c + param_2);
          bVar10 = *(uint *)(param_4 + 0x1c) < uVar4;
          if (*(uint *)(param_4 + 0x1c) == uVar4) {
            in_RAX = *(ulonglong *)(lVar5 + 0x10 + param_2);
            bVar10 = *(ulonglong *)(param_4 + 0x10) < in_RAX;
          }
          return CONCAT71((int7)(in_RAX >> 8),!bVar10);
        }
        return (ulonglong)(fVar1 <= *(float *)(param_4 + 0x18));
      }
      *param_1 = uVar4;
    }
  }
  return in_RAX & 0xffffffffffffff00;
}

