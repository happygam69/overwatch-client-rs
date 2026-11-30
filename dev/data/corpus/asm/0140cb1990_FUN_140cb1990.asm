; 0x140cb1990..0x140cb1a2a linear .pdata disassembly
0000000140cb1990  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cb1995  57                   push     rdi
0000000140cb1996  4883ec50             sub      rsp, 0x50
0000000140cb199a  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000140cb199f  488bfa               mov      rdi, rdx
0000000140cb19a2  0f28f2               movaps   xmm6, xmm2
0000000140cb19a5  488bd9               mov      rbx, rcx
0000000140cb19a8  e863060000           call     0x140cb2010
0000000140cb19ad  f783d01000000c008000 test     dword ptr [rbx + 0x10d0], 0x80000c
0000000140cb19b7  7529                 jne      0x140cb19e2
0000000140cb19b9  f30f1083fc050000     movss    xmm0, dword ptr [rbx + 0x5fc]
0000000140cb19c1  488bd7               mov      rdx, rdi
0000000140cb19c4  f30f109bf8050000     movss    xmm3, dword ptr [rbx + 0x5f8]
0000000140cb19cc  488bcb               mov      rcx, rbx
0000000140cb19cf  f30f1093f4050000     movss    xmm2, dword ptr [rbx + 0x5f4]
0000000140cb19d7  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000140cb19dd  e80e230000           call     0x140cb3cf0
0000000140cb19e2  660f6f0506492f02     movdqa   xmm0, xmmword ptr [rip + 0x22f4906]
0000000140cb19ea  4c8d442430           lea      r8, [rsp + 0x30]
0000000140cb19ef  488bd7               mov      rdx, rdi
0000000140cb19f2  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cb19f7  488bcb               mov      rcx, rbx
0000000140cb19fa  e851270000           call     0x140cb4150
0000000140cb19ff  4533c0               xor      r8d, r8d
0000000140cb1a02  488bd7               mov      rdx, rdi
0000000140cb1a05  488bcb               mov      rcx, rbx
0000000140cb1a08  e833350000           call     0x140cb4f40
0000000140cb1a0d  0f28d6               movaps   xmm2, xmm6
0000000140cb1a10  488bd7               mov      rdx, rdi
0000000140cb1a13  488bcb               mov      rcx, rbx
0000000140cb1a16  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140cb1a1b  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000140cb1a20  4883c450             add      rsp, 0x50
0000000140cb1a24  5f                   pop      rdi
0000000140cb1a25  e9d6100000           jmp      0x140cb2b00
