; 0x142cf4d80..0x142cf501d linear .pdata disassembly
0000000142cf4d80  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142cf4d85  57                   push     rdi
0000000142cf4d86  4881ecc0000000       sub      rsp, 0xc0
0000000142cf4d8d  488b05ac11dd00       mov      rax, qword ptr [rip + 0xdd11ac]
0000000142cf4d94  4833c4               xor      rax, rsp
0000000142cf4d97  4889842480000000     mov      qword ptr [rsp + 0x80], rax
0000000142cf4d9f  0f280deae43800       movaps   xmm1, xmmword ptr [rip + 0x38e4ea]
0000000142cf4da6  488bda               mov      rbx, rdx
0000000142cf4da9  0f101a               movups   xmm3, xmmword ptr [rdx]
0000000142cf4dac  488bf9               mov      rdi, rcx
0000000142cf4daf  0f28c3               movaps   xmm0, xmm3
0000000142cf4db2  0f54c1               andps    xmm0, xmm1
0000000142cf4db5  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf4db9  0f50c0               movmskps eax, xmm0
0000000142cf4dbc  a807                 test     al, 7
0000000142cf4dbe  0f8536020000         jne      0x142cf4ffa
0000000142cf4dc4  0f105210             movups   xmm2, xmmword ptr [rdx + 0x10]
0000000142cf4dc8  0f28c2               movaps   xmm0, xmm2
0000000142cf4dcb  0f54c1               andps    xmm0, xmm1
0000000142cf4dce  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf4dd2  0f50c0               movmskps eax, xmm0
0000000142cf4dd5  a807                 test     al, 7
0000000142cf4dd7  0f851d020000         jne      0x142cf4ffa
0000000142cf4ddd  f30f104220           movss    xmm0, dword ptr [rdx + 0x20]
0000000142cf4de2  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000142cf4de8  8b442420             mov      eax, dword ptr [rsp + 0x20]
0000000142cf4dec  250000807f           and      eax, 0x7f800000
0000000142cf4df1  3d0000807f           cmp      eax, 0x7f800000
0000000142cf4df6  0f84fe010000         je       0x142cf4ffa
0000000142cf4dfc  0f2f0511032900       comiss   xmm0, dword ptr [rip + 0x290311]
0000000142cf4e03  0f82f1010000         jb       0x142cf4ffa
0000000142cf4e09  0f5cd3               subps    xmm2, xmm3
0000000142cf4e0c  0f59d2               mulps    xmm2, xmm2
0000000142cf4e0f  0f28ca               movaps   xmm1, xmm2
0000000142cf4e12  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf4e16  f30f58d1             addss    xmm2, xmm1
0000000142cf4e1a  0f28c1               movaps   xmm0, xmm1
0000000142cf4e1d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf4e21  f30f58d0             addss    xmm2, xmm0
0000000142cf4e25  0f2f15ecb94100       comiss   xmm2, dword ptr [rip + 0x41b9ec]
0000000142cf4e2c  0f86c8010000         jbe      0x142cf4ffa
0000000142cf4e32  833901               cmp      dword ptr [rcx], 1
0000000142cf4e35  0f84bb010000         je       0x142cf4ff6
0000000142cf4e3b  83793400             cmp      dword ptr [rcx + 0x34], 0
0000000142cf4e3f  0f84b5010000         je       0x142cf4ffa
0000000142cf4e45  488b4928             mov      rcx, qword ptr [rcx + 0x28]
0000000142cf4e49  488b09               mov      rcx, qword ptr [rcx]
0000000142cf4e4c  e8cf58fcff           call     0x142cba720
0000000142cf4e51  3c01                 cmp      al, 1
0000000142cf4e53  0f85a1010000         jne      0x142cf4ffa
0000000142cf4e59  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000142cf4e5d  0f29b424b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm6
0000000142cf4e65  0f29bc24a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm7
0000000142cf4e6d  440f29842490000000   movaps   xmmword ptr [rsp + 0x90], xmm8
0000000142cf4e76  f3440f104320         movss    xmm8, dword ptr [rbx + 0x20]
0000000142cf4e7c  f3440f5c059b452900   subss    xmm8, dword ptr [rip + 0x29459b]
0000000142cf4e85  e86601feff           call     0x142cd4ff0
0000000142cf4e8a  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000142cf4e8e  0f28f8               movaps   xmm7, xmm0
0000000142cf4e91  e85a02feff           call     0x142cd50f0
0000000142cf4e96  488b4f28             mov      rcx, qword ptr [rdi + 0x28]
0000000142cf4e9a  0f28f0               movaps   xmm6, xmm0
0000000142cf4e9d  488b01               mov      rax, qword ptr [rcx]
0000000142cf4ea0  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000142cf4ea5  c644245000           mov      byte ptr [rsp + 0x50], 0
0000000142cf4eaa  488b09               mov      rcx, qword ptr [rcx]
0000000142cf4ead  e81e4efcff           call     0x142cb9cd0
0000000142cf4eb2  0f1013               movups   xmm2, xmmword ptr [rbx]
0000000142cf4eb5  4c8d442428           lea      r8, [rsp + 0x28]
0000000142cf4eba  f3440f5f0501492900   maxss    xmm8, dword ptr [rip + 0x294901]
0000000142cf4ec3  488bc8               mov      rcx, rax
0000000142cf4ec6  c744243802000000     mov      dword ptr [rsp + 0x38], 2
0000000142cf4ece  33c0                 xor      eax, eax
0000000142cf4ed0  488d15f9040000       lea      rdx, [rip + 0x4f9]
0000000142cf4ed7  0f28ca               movaps   xmm1, xmm2
0000000142cf4eda  668944242c           mov      word ptr [rsp + 0x2c], ax
0000000142cf4edf  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf4ee3  0f28e6               movaps   xmm4, xmm6
0000000142cf4ee6  0f59ce               mulps    xmm1, xmm6
0000000142cf4ee9  0f28de               movaps   xmm3, xmm6
0000000142cf4eec  8844242f             mov      byte ptr [rsp + 0x2f], al
0000000142cf4ef0  488d442460           lea      rax, [rsp + 0x60]
0000000142cf4ef5  0fc6e6c9             shufps   xmm4, xmm6, 0xc9
0000000142cf4ef9  0fc6deff             shufps   xmm3, xmm6, 0xff
0000000142cf4efd  0f28c4               movaps   xmm0, xmm4
0000000142cf4f00  0f59c2               mulps    xmm0, xmm2
0000000142cf4f03  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cf4f08  f3440f1144243c       movss    dword ptr [rsp + 0x3c], xmm8
0000000142cf4f0f  0f5cc8               subps    xmm1, xmm0
0000000142cf4f12  0f28c3               movaps   xmm0, xmm3
0000000142cf4f15  0f59c2               mulps    xmm0, xmm2
0000000142cf4f18  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf4f1c  0f58c8               addps    xmm1, xmm0
0000000142cf4f1f  0f28c1               movaps   xmm0, xmm1
0000000142cf4f22  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cf4f26  0f59c6               mulps    xmm0, xmm6
0000000142cf4f29  0f59cc               mulps    xmm1, xmm4
0000000142cf4f2c  0f5cc1               subps    xmm0, xmm1
0000000142cf4f2f  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cf4f33  0f58c0               addps    xmm0, xmm0
0000000142cf4f36  0f58c2               addps    xmm0, xmm2
0000000142cf4f39  0f105310             movups   xmm2, xmmword ptr [rbx + 0x10]
0000000142cf4f3d  0f28ca               movaps   xmm1, xmm2
0000000142cf4f40  0f59da               mulps    xmm3, xmm2
0000000142cf4f43  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cf4f47  0f59ce               mulps    xmm1, xmm6
0000000142cf4f4a  0f58c7               addps    xmm0, xmm7
0000000142cf4f4d  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cf4f52  0f28c4               movaps   xmm0, xmm4
0000000142cf4f55  0f59c2               mulps    xmm0, xmm2
0000000142cf4f58  0f5cc8               subps    xmm1, xmm0
0000000142cf4f5b  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf4f5f  0f58cb               addps    xmm1, xmm3
0000000142cf4f62  0f28c1               movaps   xmm0, xmm1
0000000142cf4f65  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cf4f69  0f59c6               mulps    xmm0, xmm6
0000000142cf4f6c  0f59cc               mulps    xmm1, xmm4
0000000142cf4f6f  0f5cc1               subps    xmm0, xmm1
0000000142cf4f72  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cf4f76  0f58c0               addps    xmm0, xmm0
0000000142cf4f79  0f58c2               addps    xmm0, xmm2
0000000142cf4f7c  0f58c7               addps    xmm0, xmm7
0000000142cf4f7f  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cf4f84  0fb701               movzx    eax, word ptr [rcx]
0000000142cf4f87  6689442428           mov      word ptr [rsp + 0x28], ax
0000000142cf4f8c  0fb74102             movzx    eax, word ptr [rcx + 2]
0000000142cf4f90  0fb74f04             movzx    ecx, word ptr [rdi + 4]
0000000142cf4f94  668944242a           mov      word ptr [rsp + 0x2a], ax
0000000142cf4f99  488d442448           lea      rax, [rsp + 0x48]
0000000142cf4f9e  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cf4fa3  c644242e07           mov      byte ptr [rsp + 0x2e], 7
0000000142cf4fa8  e8c3fdfcff           call     0x142cc4d70
0000000142cf4fad  807c245001           cmp      byte ptr [rsp + 0x50], 1
0000000142cf4fb2  440f28842490000000   movaps   xmm8, xmmword ptr [rsp + 0x90]
0000000142cf4fbb  0f28bc24a0000000     movaps   xmm7, xmmword ptr [rsp + 0xa0]
0000000142cf4fc3  0f28b424b0000000     movaps   xmm6, xmmword ptr [rsp + 0xb0]
0000000142cf4fcb  742d                 je       0x142cf4ffa
0000000142cf4fcd  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142cf4fd0  488d9760050000       lea      rdx, [rdi + 0x560]
0000000142cf4fd7  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cf4fda  0f104b10             movups   xmm1, xmmword ptr [rbx + 0x10]
0000000142cf4fde  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cf4fe2  0f104320             movups   xmm0, xmmword ptr [rbx + 0x20]
0000000142cf4fe6  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cf4fea  488b4f28             mov      rcx, qword ptr [rdi + 0x28]
0000000142cf4fee  488b09               mov      rcx, qword ptr [rcx]
0000000142cf4ff1  e8ca63fcff           call     0x142cbb3c0
0000000142cf4ff6  b001                 mov      al, 1
0000000142cf4ff8  eb02                 jmp      0x142cf4ffc
0000000142cf4ffa  32c0                 xor      al, al
0000000142cf4ffc  488b8c2480000000     mov      rcx, qword ptr [rsp + 0x80]
0000000142cf5004  4833cc               xor      rcx, rsp
0000000142cf5007  e834ed9cff           call     0x1426c3d40
0000000142cf500c  488b9c24e0000000     mov      rbx, qword ptr [rsp + 0xe0]
0000000142cf5014  4881c4c0000000       add      rsp, 0xc0
0000000142cf501b  5f                   pop      rdi
0000000142cf501c  c3                   ret      
