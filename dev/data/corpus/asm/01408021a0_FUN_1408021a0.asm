; 0x1408021a0..0x14080220b linear .pdata disassembly
00000001408021a0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001408021a5  57                   push     rdi
00000001408021a6  4883ec20             sub      rsp, 0x20
00000001408021aa  ba78000000           mov      edx, 0x78
00000001408021af  488bf9               mov      rdi, rcx
00000001408021b2  e879124201           call     0x141c23430
00000001408021b7  ba78000000           mov      edx, 0x78
00000001408021bc  c747781e000000       mov      dword ptr [rdi + 0x78], 0x1e
00000001408021c3  488d8f80000000       lea      rcx, [rdi + 0x80]
00000001408021ca  e861124201           call     0x141c23430
00000001408021cf  660f6f0519007e02     movdqa   xmm0, xmmword ptr [rip + 0x27e0019]
00000001408021d7  488bc7               mov      rax, rdi
00000001408021da  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001408021df  c787f80000001e000000 mov      dword ptr [rdi + 0xf8], 0x1e
00000001408021e9  0f118700010000       movups   xmmword ptr [rdi + 0x100], xmm0
00000001408021f0  0f118710010000       movups   xmmword ptr [rdi + 0x110], xmm0
00000001408021f7  0f118720010000       movups   xmmword ptr [rdi + 0x120], xmm0
00000001408021fe  0f118730010000       movups   xmmword ptr [rdi + 0x130], xmm0
0000000140802205  4883c420             add      rsp, 0x20
0000000140802209  5f                   pop      rdi
000000014080220a  c3                   ret      
