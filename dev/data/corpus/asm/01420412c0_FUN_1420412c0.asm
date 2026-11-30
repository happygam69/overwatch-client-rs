; 0x1420412c0..0x1420413cf linear .pdata disassembly
00000001420412c0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001420412c5  57                   push     rdi
00000001420412c6  4883ec20             sub      rsp, 0x20
00000001420412ca  488b91c8000000       mov      rdx, qword ptr [rcx + 0xc8]
00000001420412d1  33ff                 xor      edi, edi
00000001420412d3  488bd9               mov      rbx, rcx
00000001420412d6  4885d2               test     rdx, rdx
00000001420412d9  7425                 je       0x142041300
00000001420412db  39b9d4000000         cmp      dword ptr [rcx + 0xd4], edi
00000001420412e1  7c1d                 jl       0x142041300
00000001420412e3  488d0d2e0a9c01       lea      rcx, [rip + 0x19c0a2e]
00000001420412ea  e8a16e53fe           call     0x140578190
00000001420412ef  81a3d400000000000080 and      dword ptr [rbx + 0xd4], 0x80000000
00000001420412f9  4889bbc8000000       mov      qword ptr [rbx + 0xc8], rdi
0000000142041300  89bbd0000000         mov      dword ptr [rbx + 0xd0], edi
0000000142041306  488b9398000000       mov      rdx, qword ptr [rbx + 0x98]
000000014204130d  4885d2               test     rdx, rdx
0000000142041310  7425                 je       0x142041337
0000000142041312  39bba4000000         cmp      dword ptr [rbx + 0xa4], edi
0000000142041318  7c1d                 jl       0x142041337
000000014204131a  488d0df7099c01       lea      rcx, [rip + 0x19c09f7]
0000000142041321  e86a6e53fe           call     0x140578190
0000000142041326  81a3a400000000000080 and      dword ptr [rbx + 0xa4], 0x80000000
0000000142041330  4889bb98000000       mov      qword ptr [rbx + 0x98], rdi
0000000142041337  89bba0000000         mov      dword ptr [rbx + 0xa0], edi
000000014204133d  488b9380000000       mov      rdx, qword ptr [rbx + 0x80]
0000000142041344  4885d2               test     rdx, rdx
0000000142041347  7425                 je       0x14204136e
0000000142041349  39bb8c000000         cmp      dword ptr [rbx + 0x8c], edi
000000014204134f  7c1d                 jl       0x14204136e
0000000142041351  488d0dc0099c01       lea      rcx, [rip + 0x19c09c0]
0000000142041358  e8336e53fe           call     0x140578190
000000014204135d  81a38c00000000000080 and      dword ptr [rbx + 0x8c], 0x80000000
0000000142041367  4889bb80000000       mov      qword ptr [rbx + 0x80], rdi
000000014204136e  89bb88000000         mov      dword ptr [rbx + 0x88], edi
0000000142041374  488b5360             mov      rdx, qword ptr [rbx + 0x60]
0000000142041378  4885d2               test     rdx, rdx
000000014204137b  741c                 je       0x142041399
000000014204137d  397b6c               cmp      dword ptr [rbx + 0x6c], edi
0000000142041380  7c17                 jl       0x142041399
0000000142041382  488d0d8f099c01       lea      rcx, [rip + 0x19c098f]
0000000142041389  e8026e53fe           call     0x140578190
000000014204138e  81636c00000080       and      dword ptr [rbx + 0x6c], 0x80000000
0000000142041395  48897b60             mov      qword ptr [rbx + 0x60], rdi
0000000142041399  897b68               mov      dword ptr [rbx + 0x68], edi
000000014204139c  488b5310             mov      rdx, qword ptr [rbx + 0x10]
00000001420413a0  4885d2               test     rdx, rdx
00000001420413a3  741c                 je       0x1420413c1
00000001420413a5  397b1c               cmp      dword ptr [rbx + 0x1c], edi
00000001420413a8  7c17                 jl       0x1420413c1
00000001420413aa  488d0d67099c01       lea      rcx, [rip + 0x19c0967]
00000001420413b1  e8da6d53fe           call     0x140578190
00000001420413b6  81631c00000080       and      dword ptr [rbx + 0x1c], 0x80000000
00000001420413bd  48897b10             mov      qword ptr [rbx + 0x10], rdi
00000001420413c1  897b18               mov      dword ptr [rbx + 0x18], edi
00000001420413c4  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420413c9  4883c420             add      rsp, 0x20
00000001420413cd  5f                   pop      rdi
00000001420413ce  c3                   ret      
