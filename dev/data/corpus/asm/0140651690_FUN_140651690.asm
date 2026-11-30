; 0x140651690..0x1406516e7 linear .pdata disassembly
0000000140651690  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140651695  57                   push     rdi
0000000140651696  4883ec20             sub      rsp, 0x20
000000014065169a  488d056f619302       lea      rax, [rip + 0x293616f]
00000001406516a1  8bda                 mov      ebx, edx
00000001406516a3  488901               mov      qword ptr [rcx], rax
00000001406516a6  488bf9               mov      rdi, rcx
00000001406516a9  488d0598629302       lea      rax, [rip + 0x2936298]
00000001406516b0  48894110             mov      qword ptr [rcx + 0x10], rax
00000001406516b4  488d059d629302       lea      rax, [rip + 0x293629d]
00000001406516bb  488981e0020000       mov      qword ptr [rcx + 0x2e0], rax
00000001406516c2  e839b15b00           call     0x140c0c800
00000001406516c7  f6c301               test     bl, 1
00000001406516ca  740d                 je       0x1406516d9
00000001406516cc  baf8020000           mov      edx, 0x2f8
00000001406516d1  488bcf               mov      rcx, rdi
00000001406516d4  e8b7e85501           call     0x141baff90
00000001406516d9  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001406516de  488bc7               mov      rax, rdi
00000001406516e1  4883c420             add      rsp, 0x20
00000001406516e5  5f                   pop      rdi
00000001406516e6  c3                   ret      
