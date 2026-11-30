; 0x142044960..0x1420449fa linear .pdata disassembly
0000000142044960  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142044965  48896c2418           mov      qword ptr [rsp + 0x18], rbp
000000014204496a  56                   push     rsi
000000014204496b  57                   push     rdi
000000014204496c  4156                 push     r14
000000014204496e  4883ec20             sub      rsp, 0x20
0000000142044972  498bf0               mov      rsi, r8
0000000142044975  8bea                 mov      ebp, edx
0000000142044977  488bf9               mov      rdi, rcx
000000014204497a  bb01000000           mov      ebx, 1
000000014204497f  41be00040000         mov      r14d, 0x400
0000000142044985  8b4750               mov      eax, dword ptr [rdi + 0x50]
0000000142044988  90                   nop      
0000000142044989  a900f4ffff           test     eax, 0xfffff400
000000014204498e  7545                 jne      0x1420449d5
0000000142044990  f0440fb17750         lock cmpxchg dword ptr [rdi + 0x50], r14d
0000000142044996  754b                 jne      0x1420449e3
0000000142044998  4c8bc6               mov      r8, rsi
000000014204499b  8bd5                 mov      edx, ebp
000000014204499d  488bcf               mov      rcx, rdi
00000001420449a0  e81bffffff           call     0x1420448c0
00000001420449a5  488b5718             mov      rdx, qword ptr [rdi + 0x18]
00000001420449a9  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
00000001420449b0  4885c9               test     rcx, rcx
00000001420449b3  7408                 je       0x1420449bd
00000001420449b5  4c8bc7               mov      r8, rdi
00000001420449b8  e853e9feff           call     0x142033310
00000001420449bd  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
00000001420449c2  33c0                 xor      eax, eax
00000001420449c4  874750               xchg     dword ptr [rdi + 0x50], eax
00000001420449c7  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
00000001420449cc  4883c420             add      rsp, 0x20
00000001420449d0  415e                 pop      r14
00000001420449d2  5f                   pop      rdi
00000001420449d3  5e                   pop      rsi
00000001420449d4  c3                   ret      
00000001420449d5  0fbae00b             bt       eax, 0xb
00000001420449d9  7208                 jb       0x1420449e3
00000001420449db  f0814f5000080000     lock or  dword ptr [rdi + 0x50], 0x800
00000001420449e3  83fb10               cmp      ebx, 0x10
00000001420449e6  7704                 ja       0x1420449ec
00000001420449e8  03db                 add      ebx, ebx
00000001420449ea  eb99                 jmp      0x142044985
00000001420449ec  33c9                 xor      ecx, ecx
00000001420449ee  bb01000000           mov      ebx, 1
00000001420449f3  e8483fc0ff           call     0x141c48940
00000001420449f8  eb8b                 jmp      0x142044985
