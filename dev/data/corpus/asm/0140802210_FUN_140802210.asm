; 0x140802210..0x1408022e9 linear .pdata disassembly
0000000140802210  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140802215  4889742410           mov      qword ptr [rsp + 0x10], rsi
000000014080221a  57                   push     rdi
000000014080221b  4883ec20             sub      rsp, 0x20
000000014080221f  48b8cad5453d1d1a3eca movabs   rax, 0xca3e1a1d3d45d5ca
0000000140802229  c7411401000000       mov      dword ptr [rcx + 0x14], 1
0000000140802230  48894108             mov      qword ptr [rcx + 8], rax
0000000140802234  488bf1               mov      rsi, rcx
0000000140802237  488d0542ff7d02       lea      rax, [rip + 0x27dff42]
000000014080223e  ba78000000           mov      edx, 0x78
0000000140802243  488901               mov      qword ptr [rcx], rax
0000000140802246  4883c120             add      rcx, 0x20
000000014080224a  e8e1114201           call     0x141c23430
000000014080224f  ba78000000           mov      edx, 0x78
0000000140802254  c786980000001e000000 mov      dword ptr [rsi + 0x98], 0x1e
000000014080225e  488d8ea0000000       lea      rcx, [rsi + 0xa0]
0000000140802265  e8c6114201           call     0x141c23430
000000014080226a  660f6f057eff7d02     movdqa   xmm0, xmmword ptr [rip + 0x27dff7e]
0000000140802272  33c0                 xor      eax, eax
0000000140802274  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140802279  c786180100001e000000 mov      dword ptr [rsi + 0x118], 0x1e
0000000140802283  0f118620010000       movups   xmmword ptr [rsi + 0x120], xmm0
000000014080228a  0f118630010000       movups   xmmword ptr [rsi + 0x130], xmm0
0000000140802291  0f118640010000       movups   xmmword ptr [rsi + 0x140], xmm0
0000000140802298  0f118650010000       movups   xmmword ptr [rsi + 0x150], xmm0
000000014080229f  888688010000         mov      byte ptr [rsi + 0x188], al
00000001408022a5  48898660010000       mov      qword ptr [rsi + 0x160], rax
00000001408022ac  48898668010000       mov      qword ptr [rsi + 0x168], rax
00000001408022b3  48898670010000       mov      qword ptr [rsi + 0x170], rax
00000001408022ba  48898678010000       mov      qword ptr [rsi + 0x178], rax
00000001408022c1  898684010000         mov      dword ptr [rsi + 0x184], eax
00000001408022c7  488d05b2fe7d02       lea      rax, [rip + 0x27dfeb2]
00000001408022ce  c78680010000ffffffff mov      dword ptr [rsi + 0x180], 0xffffffff
00000001408022d8  488906               mov      qword ptr [rsi], rax
00000001408022db  488bc6               mov      rax, rsi
00000001408022de  488b742438           mov      rsi, qword ptr [rsp + 0x38]
00000001408022e3  4883c420             add      rsp, 0x20
00000001408022e7  5f                   pop      rdi
00000001408022e8  c3                   ret      
