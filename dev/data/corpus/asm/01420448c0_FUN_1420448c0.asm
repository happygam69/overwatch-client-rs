; 0x1420448c0..0x142044957 linear .pdata disassembly
00000001420448c0  4053                 push     rbx
00000001420448c2  4883ec30             sub      rsp, 0x30
00000001420448c6  486381b8000000       movsxd   rax, dword ptr [rcx + 0xb8]
00000001420448cd  4533d2               xor      r10d, r10d
00000001420448d0  488bd9               mov      rbx, rcx
00000001420448d3  85c0                 test     eax, eax
00000001420448d5  7e20                 jle      0x1420448f7
00000001420448d7  488bc8               mov      rcx, rax
00000001420448da  4533c9               xor      r9d, r9d
00000001420448dd  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
00000001420448e4  3910                 cmp      dword ptr [rax], edx
00000001420448e6  7451                 je       0x142044939
00000001420448e8  41ffc2               inc      r10d
00000001420448eb  49ffc1               inc      r9
00000001420448ee  4883c004             add      rax, 4
00000001420448f2  4c3bc9               cmp      r9, rcx
00000001420448f5  7ced                 jl       0x1420448e4
00000001420448f7  488d4b50             lea      rcx, [rbx + 0x50]
00000001420448fb  c644242800           mov      byte ptr [rsp + 0x28], 0
0000000142044900  41b902000000         mov      r9d, 2
0000000142044906  48c744242000000000   mov      qword ptr [rsp + 0x20], 0
000000014204490f  e8fccdffff           call     0x142041710
0000000142044914  488b5318             mov      rdx, qword ptr [rbx + 0x18]
0000000142044918  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
000000014204491f  4885c9               test     rcx, rcx
0000000142044922  740f                 je       0x142044933
0000000142044924  4c8bc3               mov      r8, rbx
0000000142044927  e8e4e9feff           call     0x142033310
000000014204492c  c683b205000001       mov      byte ptr [rbx + 0x5b2], 1
0000000142044933  4883c430             add      rsp, 0x30
0000000142044937  5b                   pop      rbx
0000000142044938  c3                   ret      
0000000142044939  4183faff             cmp      r10d, -1
000000014204493d  74b8                 je       0x1420448f7
000000014204493f  488b4360             mov      rax, qword ptr [rbx + 0x60]
0000000142044943  410f2800             movaps   xmm0, xmmword ptr [r8]
0000000142044947  4963ca               movsxd   rcx, r10d
000000014204494a  4803c9               add      rcx, rcx
000000014204494d  0f2904c8             movaps   xmmword ptr [rax + rcx*8], xmm0
0000000142044951  4883c430             add      rsp, 0x30
0000000142044955  5b                   pop      rbx
0000000142044956  c3                   ret      
