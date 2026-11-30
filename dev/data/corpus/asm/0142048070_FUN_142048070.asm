; 0x142048070..0x142048151 linear .pdata disassembly
0000000142048070  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142048075  55                   push     rbp
0000000142048076  4883ec30             sub      rsp, 0x30
000000014204807a  498be9               mov      rbp, r9
000000014204807d  488bc2               mov      rax, rdx
0000000142048080  488bd9               mov      rbx, rcx
0000000142048083  4885d2               test     rdx, rdx
0000000142048086  753d                 jne      0x1420480c5
0000000142048088  488b89e8000000       mov      rcx, qword ptr [rcx + 0xe8]
000000014204808f  4885c9               test     rcx, rcx
0000000142048092  7410                 je       0x1420480a4
0000000142048094  e837d1adff           call     0x141b251d0
0000000142048099  48c783e800000000000000 mov      qword ptr [rbx + 0xe8], 0
00000001420480a4  836370fe             and      dword ptr [rbx + 0x70], 0xfffffffe
00000001420480a8  488bcb               mov      rcx, rbx
00000001420480ab  e8f0280000           call     0x14204a9a0
00000001420480b0  488bcb               mov      rcx, rbx
00000001420480b3  e838200000           call     0x14204a0f0
00000001420480b8  b001                 mov      al, 1
00000001420480ba  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
00000001420480bf  4883c430             add      rsp, 0x30
00000001420480c3  5d                   pop      rbp
00000001420480c4  c3                   ret      
00000001420480c5  4533c9               xor      r9d, r9d
00000001420480c8  4889742440           mov      qword ptr [rsp + 0x40], rsi
00000001420480cd  4533c0               xor      r8d, r8d
00000001420480d0  48c744242000000000   mov      qword ptr [rsp + 0x20], 0
00000001420480d9  ba01000000           mov      edx, 1
00000001420480de  488bc8               mov      rcx, rax
00000001420480e1  e81a4bb1ff           call     0x141b5cc00
00000001420480e6  488bf0               mov      rsi, rax
00000001420480e9  4885c0               test     rax, rax
00000001420480ec  7510                 jne      0x1420480fe
00000001420480ee  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001420480f3  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
00000001420480f8  4883c430             add      rsp, 0x30
00000001420480fc  5d                   pop      rbp
00000001420480fd  c3                   ret      
00000001420480fe  488b8be8000000       mov      rcx, qword ptr [rbx + 0xe8]
0000000142048105  4885c9               test     rcx, rcx
0000000142048108  7410                 je       0x14204811a
000000014204810a  e8c1d0adff           call     0x141b251d0
000000014204810f  48c783e800000000000000 mov      qword ptr [rbx + 0xe8], 0
000000014204811a  488b442460           mov      rax, qword ptr [rsp + 0x60]
000000014204811f  4533c0               xor      r8d, r8d
0000000142048122  836370fe             and      dword ptr [rbx + 0x70], 0xfffffffe
0000000142048126  488bd6               mov      rdx, rsi
0000000142048129  488bcb               mov      rcx, rbx
000000014204812c  488983f8000000       mov      qword ptr [rbx + 0xf8], rax
0000000142048133  4889abf0000000       mov      qword ptr [rbx + 0xf0], rbp
000000014204813a  e8012c0000           call     0x14204ad40
000000014204813f  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142048144  b001                 mov      al, 1
0000000142048146  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
000000014204814b  4883c430             add      rsp, 0x30
000000014204814f  5d                   pop      rbp
0000000142048150  c3                   ret      
