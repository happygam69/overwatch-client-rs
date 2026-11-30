// GeometryBaseCtor undefined GeometryBaseCtor(void)
// size 228
// callers: [{"name": "FUN_14202c660", "address": "14202c660"}]
// callees: [{"name": "FUN_141c23430", "address": "141c23430"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Initialises the 0x3160-byte geometry base: 128 slots at +0x60 and four 0x100 pools

void GeometryBaseCtor(undefined8 *param_1)

{
  undefined8 *puVar1;
  longlong lVar2;
  
  *(undefined2 *)((longlong)param_1 + 0xc) = 0x101;
  *(undefined4 *)(param_1 + 1) = 0;
  *param_1 = &PTR_FUN_1433910b0;
  param_1[2] = 0;
  lVar2 = 0x80;
  param_1[3] = 0;
  param_1[4] = 0;
  param_1[5] = 0;
  param_1[6] = 0;
  param_1[7] = 0;
  param_1[8] = 0;
  param_1[9] = 0;
  *(undefined1 *)((longlong)param_1 + 0xe) = 1;
  puVar1 = param_1;
  do {
    *(undefined4 *)(puVar1 + 0xe) = _DAT_1441880e8;
    *(undefined4 *)((longlong)puVar1 + 0x74) = _DAT_1441880e8;
    *(undefined4 *)(puVar1 + 0xc) = 0xffffffff;
    *(undefined4 *)((longlong)puVar1 + 100) = 0;
    puVar1[0xd] = 0;
    *(undefined4 *)(puVar1 + 0xe) = _DAT_1441880e8;
    *(undefined4 *)((longlong)puVar1 + 0x74) = _DAT_1441880e8;
    *(undefined4 *)(puVar1 + 0x10) = 0;
    *(undefined4 *)((longlong)puVar1 + 0x84) = 0;
    *(undefined4 *)(puVar1 + 0x11) = 0;
    *(undefined4 *)((longlong)puVar1 + 0x8c) = 0;
    *(undefined4 *)(puVar1 + 0x12) = 0;
    *(undefined4 *)((longlong)puVar1 + 0x94) = 0;
    *(undefined4 *)(puVar1 + 0x13) = 0;
    *(undefined4 *)((longlong)puVar1 + 0x9c) = 0;
    puVar1[0x14] = 0;
    puVar1[0x15] = 0;
    *(undefined4 *)(puVar1 + 0x16) = 0;
    *(undefined2 *)((longlong)puVar1 + 0xb4) = 1;
    lVar2 = lVar2 + -1;
    puVar1 = puVar1 + 0xc;
  } while (lVar2 != 0);
  param_1[10] = 0;
                    // WARNING: Subroutine does not return
  FUN_141c23430(param_1 + 0x60d,0xf0);
}

