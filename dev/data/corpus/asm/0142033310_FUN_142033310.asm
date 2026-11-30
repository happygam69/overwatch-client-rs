; 0x142033310..0x1420333ba linear .pdata disassembly
0000000142033310  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142033315  57                   push     rdi
0000000142033316  4883ec20             sub      rsp, 0x20
000000014203331a  f6824802000080       test     byte ptr [rdx + 0x248], 0x80
0000000142033321  498bf0               mov      rsi, r8
0000000142033324  488bf9               mov      rdi, rcx
0000000142033327  0f8582000000         jne      0x1420333af
000000014203332d  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000142033332  ba00040000           mov      edx, 0x400
0000000142033337  33c0                 xor      eax, eax
0000000142033339  f00fb15140           lock cmpxchg dword ptr [rcx + 0x40], edx
000000014203333e  7409                 je       0x142033349
0000000142033340  4883c140             add      rcx, 0x40
0000000142033344  e88790c2ff           call     0x141c5c3d0
0000000142033349  80beb305000001       cmp      byte ptr [rsi + 0x5b3], 1
0000000142033350  7453                 je       0x1420333a5
0000000142033352  488b4608             mov      rax, qword ptr [rsi + 8]
0000000142033356  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000142033360  4803c1               add      rax, rcx
0000000142033363  c686b305000001       mov      byte ptr [rsi + 0x5b3], 1
000000014203336a  8b5750               mov      edx, dword ptr [rdi + 0x50]
000000014203336d  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000142033377  48c1c822             ror      rax, 0x22
000000014203337b  ffc2                 inc      edx
000000014203337d  4833c1               xor      rax, rcx
0000000142033380  488d4f48             lea      rcx, [rdi + 0x48]
0000000142033384  48c1c82b             ror      rax, 0x2b
0000000142033388  8bb034010000         mov      esi, dword ptr [rax + 0x134]
000000014203338e  e80d8850fe           call     0x14053bba0
0000000142033393  84c0                 test     al, al
0000000142033395  740e                 je       0x1420333a5
0000000142033397  48634f50             movsxd   rcx, dword ptr [rdi + 0x50]
000000014203339b  488b4748             mov      rax, qword ptr [rdi + 0x48]
000000014203339f  893488               mov      dword ptr [rax + rcx*4], esi
00000001420333a2  ff4750               inc      dword ptr [rdi + 0x50]
00000001420333a5  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420333aa  33c0                 xor      eax, eax
00000001420333ac  874740               xchg     dword ptr [rdi + 0x40], eax
00000001420333af  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001420333b4  4883c420             add      rsp, 0x20
00000001420333b8  5f                   pop      rdi
00000001420333b9  c3                   ret      
