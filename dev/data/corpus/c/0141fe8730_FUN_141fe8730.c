
void FUN_141fe8730(longlong param_1)

{
  longlong lVar1;
  uint uVar2;
  ulonglong uVar4;
  ulonglong uVar3;
  
  uVar3 = 0;
  if (*(longlong *)(param_1 + 0x58) != 0) {
    func_0x000141baff90();
    *(undefined8 *)(param_1 + 0x58) = 0;
  }
  if (*(longlong *)(param_1 + 0x60) != 0) {
    func_0x000141baff90();
    *(undefined8 *)(param_1 + 0x60) = 0;
  }
  if (*(longlong *)(param_1 + 0x68) != 0) {
    func_0x000141baff90();
    *(undefined8 *)(param_1 + 0x68) = 0;
  }
  if (*(longlong *)(param_1 + 0x70) != 0) {
    func_0x000141baff90();
    *(undefined8 *)(param_1 + 0x70) = 0;
  }
  uVar4 = uVar3;
  if (0 < *(int *)(param_1 + 600)) {
    do {
      lVar1 = *(longlong *)(uVar4 + *(longlong *)(param_1 + 0x250));
      if (lVar1 != 0) {
        if (*(longlong *)(lVar1 + 0x78) != 0) {
          (**(code **)(*(longlong *)(lVar1 + 0x60) + 8))(lVar1 + 0x60);
          *(undefined8 *)(lVar1 + 0x78) = 0;
        }
        *(undefined4 *)(lVar1 + 0x70) = 0;
        if ((*(longlong *)(lVar1 + 0x40) != 0) && (-1 < *(int *)(lVar1 + 0x4c))) {
          func_0x000140578190(&PTR_PTR_143a01d18);
          *(uint *)(lVar1 + 0x4c) = *(uint *)(lVar1 + 0x4c) & 0x80000000;
          *(undefined8 *)(lVar1 + 0x40) = 0;
        }
        *(undefined4 *)(lVar1 + 0x48) = 0;
        (**(code **)(*(longlong *)(lVar1 + 0x90) + 0x10))(lVar1 + 0x90);
        FUN_141c7f3a0(lVar1 + 0x90);
        *(undefined ***)(lVar1 + 0x60) = &PTR_FUN_142f7d720;
        if ((*(longlong *)(lVar1 + 0x50) != 0) && (-1 < *(int *)(lVar1 + 0x5c))) {
          func_0x000140578190(&PTR_PTR_143a01d18);
          *(uint *)(lVar1 + 0x5c) = *(uint *)(lVar1 + 0x5c) & 0x80000000;
          *(undefined8 *)(lVar1 + 0x50) = 0;
        }
        *(undefined4 *)(lVar1 + 0x58) = 0;
        if ((*(longlong *)(lVar1 + 0x40) != 0) && (-1 < *(int *)(lVar1 + 0x4c))) {
          func_0x000140578190(&PTR_PTR_143a01d18);
          *(uint *)(lVar1 + 0x4c) = *(uint *)(lVar1 + 0x4c) & 0x80000000;
          *(undefined8 *)(lVar1 + 0x40) = 0;
        }
        *(undefined4 *)(lVar1 + 0x48) = 0;
        if ((*(longlong *)(lVar1 + 0x10) != 0) && (-1 < *(int *)(lVar1 + 0x1c))) {
          func_0x000140578190(&PTR_PTR_143a01d18);
          *(uint *)(lVar1 + 0x1c) = *(uint *)(lVar1 + 0x1c) & 0x80000000;
          *(undefined8 *)(lVar1 + 0x10) = 0;
        }
        *(undefined4 *)(lVar1 + 0x18) = 0;
        func_0x000141baff90(lVar1,0x270);
      }
      uVar2 = (int)uVar3 + 1;
      uVar3 = (ulonglong)uVar2;
      uVar4 = uVar4 + 8;
    } while ((int)uVar2 < *(int *)(param_1 + 600));
  }
  if ((*(longlong *)(param_1 + 0x250) != 0) && (-1 < *(int *)(param_1 + 0x25c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)(param_1 + 0x25c) = *(uint *)(param_1 + 0x25c) & 0x80000000;
    *(undefined8 *)(param_1 + 0x250) = 0;
  }
  *(undefined4 *)(param_1 + 600) = 0;
  if (*(longlong *)(param_1 + 0x90) != 0) {
    (**(code **)(*(longlong *)(param_1 + 0x78) + 8))(param_1 + 0x78);
    (**(code **)(*(longlong *)(param_1 + 0x98) + 0x40))
              ((longlong *)(param_1 + 0x98),*(undefined8 *)(param_1 + 0x90));
    *(undefined8 *)(param_1 + 0x90) = 0;
  }
  *(undefined4 *)(param_1 + 0x88) = 0;
  if (*(longlong *)(param_1 + 0x178) != 0) {
    (**(code **)(*(longlong *)(param_1 + 0x160) + 8))((longlong *)(param_1 + 0x160));
    (**(code **)(*(longlong *)(param_1 + 0x180) + 0x40))
              (param_1 + 0x180,*(undefined8 *)(param_1 + 0x178));
    *(undefined8 *)(param_1 + 0x178) = 0;
  }
  *(undefined4 *)(param_1 + 0x170) = 0;
  if ((*(int *)(param_1 + 0x38) == 1) && (*(longlong *)(param_1 + 0x18) != 0)) {
    func_0x000141baff90();
  }
  *(undefined8 *)(param_1 + 0x34) = 0;
  *(undefined8 *)(param_1 + 0x18) = 0;
  *(undefined8 *)(param_1 + 0x20) = 0;
  *(undefined8 *)(param_1 + 0x28) = 0;
  *(undefined4 *)(param_1 + 0x30) = 0;
  *(undefined4 *)(param_1 + 0x10) = 0;
  if ((*(longlong *)(param_1 + 0x40) != 0) && (-1 < *(int *)(param_1 + 0x4c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)(param_1 + 0x4c) = *(uint *)(param_1 + 0x4c) & 0x80000000;
    *(undefined8 *)(param_1 + 0x40) = 0;
  }
  *(undefined4 *)(param_1 + 0x48) = 0;
  return;
}

