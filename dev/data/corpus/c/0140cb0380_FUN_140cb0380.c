
undefined1 * FUN_140cb0380(undefined1 *param_1,longlong param_2,longlong param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  
  if (param_1 != param_1 + param_3 * 0x188) {
    puVar2 = (undefined1 *)(param_2 + 0x159);
    puVar3 = param_1 + 0x159;
    do {
      *(undefined ***)(puVar3 + -0x159) = &PTR_FUN_143110100;
      *(undefined4 *)(puVar3 + -0x151) = *(undefined4 *)(puVar2 + -0x151);
      *(undefined8 *)(puVar3 + -0x149) = *(undefined8 *)(puVar2 + -0x149);
      *(undefined4 *)(puVar3 + -0x141) = *(undefined4 *)(puVar2 + -0x141);
      *(undefined4 *)(puVar3 + -0x13d) = *(undefined4 *)(puVar2 + -0x13d);
      *(undefined4 *)(puVar3 + -0x139) = *(undefined4 *)(puVar2 + -0x139);
      *(undefined ***)(puVar3 + -0x159) = &PTR_FUN_1431101d8;
      func_0x000140cb0ec0(puVar3 + -0x131,puVar2 + -0x131);
      *(undefined ***)(puVar3 + -0x131) = &PTR_tls_callback_0_143110140;
      puVar3[-1] = puVar2[-1];
      *puVar3 = *puVar2;
      *(undefined4 *)(puVar3 + 3) = *(undefined4 *)(puVar2 + 3);
      *(undefined4 *)(puVar3 + 7) = *(undefined4 *)(puVar2 + 7);
      *(undefined4 *)(puVar3 + 0xb) = *(undefined4 *)(puVar2 + 0xb);
      *(undefined4 *)(puVar3 + 0xf) = *(undefined4 *)(puVar2 + 0xf);
      *(undefined4 *)(puVar3 + 0x13) = *(undefined4 *)(puVar2 + 0x13);
      *(undefined4 *)(puVar3 + 0x17) = *(undefined4 *)(puVar2 + 0x17);
      *(undefined4 *)(puVar3 + 0x1b) = *(undefined4 *)(puVar2 + 0x1b);
      *(undefined4 *)(puVar3 + 0x1f) = *(undefined4 *)(puVar2 + 0x1f);
      *(undefined4 *)(puVar3 + 0x23) = *(undefined4 *)(puVar2 + 0x23);
      *(undefined4 *)(puVar3 + 0x27) = *(undefined4 *)(puVar2 + 0x27);
      puVar1 = puVar3 + 0x2f;
      puVar2 = puVar2 + 0x188;
      puVar3 = puVar3 + 0x188;
    } while (puVar1 != param_1 + param_3 * 0x188);
  }
  return param_1;
}

