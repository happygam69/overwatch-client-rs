; 0x1420413d0..0x1420414a7 linear .pdata disassembly
00000001420413d0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001420413d5  4889742410           mov      qword ptr [rsp + 0x10], rsi
00000001420413da  57                   push     rdi
00000001420413db  4883ec20             sub      rsp, 0x20
00000001420413df  488d0572833201       lea      rax, [rip + 0x1328372]
00000001420413e6  8bfa                 mov      edi, edx
00000001420413e8  488901               mov      qword ptr [rcx], rax
00000001420413eb  33f6                 xor      esi, esi
00000001420413ed  488b91f0020000       mov      rdx, qword ptr [rcx + 0x2f0]
00000001420413f4  488bd9               mov      rbx, rcx
00000001420413f7  4885d2               test     rdx, rdx
00000001420413fa  7425                 je       0x142041421
00000001420413fc  39b1fc020000         cmp      dword ptr [rcx + 0x2fc], esi
0000000142041402  7c1d                 jl       0x142041421
0000000142041404  488d0d0d099c01       lea      rcx, [rip + 0x19c090d]
000000014204140b  e8806d53fe           call     0x140578190
0000000142041410  81a3fc02000000000080 and      dword ptr [rbx + 0x2fc], 0x80000000
000000014204141a  4889b3f0020000       mov      qword ptr [rbx + 0x2f0], rsi
0000000142041421  488d8b10020000       lea      rcx, [rbx + 0x210]
0000000142041428  89b3f8020000         mov      dword ptr [rbx + 0x2f8], esi
000000014204142e  e88dfeffff           call     0x1420412c0
0000000142041433  488d8b30010000       lea      rcx, [rbx + 0x130]
000000014204143a  e881feffff           call     0x1420412c0
000000014204143f  488d4b50             lea      rcx, [rbx + 0x50]
0000000142041443  e878feffff           call     0x1420412c0
0000000142041448  488d4b38             lea      rcx, [rbx + 0x38]
000000014204144c  e85f43caff           call     0x141ce57b0
0000000142041451  488b5328             mov      rdx, qword ptr [rbx + 0x28]
0000000142041455  4885d2               test     rdx, rdx
0000000142041458  741c                 je       0x142041476
000000014204145a  397334               cmp      dword ptr [rbx + 0x34], esi
000000014204145d  7c17                 jl       0x142041476
000000014204145f  488d0db2089c01       lea      rcx, [rip + 0x19c08b2]
0000000142041466  e8256d53fe           call     0x140578190
000000014204146b  81633400000080       and      dword ptr [rbx + 0x34], 0x80000000
0000000142041472  48897328             mov      qword ptr [rbx + 0x28], rsi
0000000142041476  488bcb               mov      rcx, rbx
0000000142041479  897330               mov      dword ptr [rbx + 0x30], esi
000000014204147c  e8af6650fe           call     0x140547b30
0000000142041481  40f6c701             test     dil, 1
0000000142041485  740d                 je       0x142041494
0000000142041487  bac0050000           mov      edx, 0x5c0
000000014204148c  488bcb               mov      rcx, rbx
000000014204148f  e8fceab6ff           call     0x141baff90
0000000142041494  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142041499  488bc3               mov      rax, rbx
000000014204149c  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420414a1  4883c420             add      rsp, 0x20
00000001420414a5  5f                   pop      rdi
00000001420414a6  c3                   ret      
