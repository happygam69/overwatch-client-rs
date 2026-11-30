; 0x140650fa0..0x14065115f linear .pdata disassembly
0000000140650fa0  488bc4               mov      rax, rsp
0000000140650fa3  4881ec98000000       sub      rsp, 0x98
0000000140650faa  48895808             mov      qword ptr [rax + 8], rbx
0000000140650fae  488d48a8             lea      rcx, [rax - 0x58]
0000000140650fb2  488978f8             mov      qword ptr [rax - 8], rdi
0000000140650fb6  488bfa               mov      rdi, rdx
0000000140650fb9  e8c27e5601           call     0x141bb8e80
0000000140650fbe  33db                 xor      ebx, ebx
0000000140650fc0  85ff                 test     edi, edi
0000000140650fc2  7508                 jne      0x140650fcc
0000000140650fc4  448bc3               mov      r8d, ebx
0000000140650fc7  e992000000           jmp      0x14065105e
0000000140650fcc  0f29b42480000000     movaps   xmmword ptr [rsp + 0x80], xmm6
0000000140650fd4  0f57f6               xorps    xmm6, xmm6
0000000140650fd7  8bc7                 mov      eax, edi
0000000140650fd9  f3480f2af0           cvtsi2ss xmm6, rax
0000000140650fde  0f28c6               movaps   xmm0, xmm6
0000000140650fe1  e81ad60702           call     0x1426ce600
0000000140650fe6  f30f59050a689302     mulss    xmm0, dword ptr [rip + 0x293680a]
0000000140650fee  0f57c9               xorps    xmm1, xmm1
0000000140650ff1  f30f2cc8             cvttss2si ecx, xmm0
0000000140650ff5  f30f2ac9             cvtsi2ss xmm1, ecx
0000000140650ff9  8d4101               lea      eax, [rcx + 1]
0000000140650ffc  0f2fc1               comiss   xmm0, xmm1
0000000140650fff  0f57c0               xorps    xmm0, xmm0
0000000140651002  0f46c1               cmovbe   eax, ecx
0000000140651005  f30f2ac0             cvtsi2ss xmm0, eax
0000000140651009  f30f2cc0             cvttss2si eax, xmm0
000000014065100d  0f57c0               xorps    xmm0, xmm0
0000000140651010  ffc8                 dec      eax
0000000140651012  f3480f2ac0           cvtsi2ss xmm0, rax
0000000140651017  0f28c8               movaps   xmm1, xmm0
000000014065101a  0f57c0               xorps    xmm0, xmm0
000000014065101d  f30f5fc8             maxss    xmm1, xmm0
0000000140651021  f30f1005133b9302     movss    xmm0, dword ptr [rip + 0x2933b13]
0000000140651029  e8d2d90702           call     0x1426cea00
000000014065102e  f30f5ef0             divss    xmm6, xmm0
0000000140651032  0f57c9               xorps    xmm1, xmm1
0000000140651035  f30f2cce             cvttss2si ecx, xmm6
0000000140651039  f30f2ac9             cvtsi2ss xmm1, ecx
000000014065103d  8d4101               lea      eax, [rcx + 1]
0000000140651040  0f2ff1               comiss   xmm6, xmm1
0000000140651043  0f28b42480000000     movaps   xmm6, xmmword ptr [rsp + 0x80]
000000014065104b  0f57c9               xorps    xmm1, xmm1
000000014065104e  0f46c1               cmovbe   eax, ecx
0000000140651051  f30f2ac8             cvtsi2ss xmm1, eax
0000000140651055  f30f59c8             mulss    xmm1, xmm0
0000000140651059  f34c0f2cc1           cvttss2si r8, xmm1
000000014065105e  381d77182003         cmp      byte ptr [rip + 0x3201877], bl
0000000140651064  488bbc2490000000     mov      rdi, qword ptr [rsp + 0x90]
000000014065106c  743b                 je       0x1406510a9
000000014065106e  f70560182003ffffff00 test     dword ptr [rip + 0x3201860], 0xffffff
0000000140651078  7628                 jbe      0x1406510a2
000000014065107a  488d154f182003       lea      rdx, [rip + 0x320184f]
0000000140651081  8bc3                 mov      eax, ebx
0000000140651083  488d0c13             lea      rcx, [rbx + rdx]
0000000140651087  83e007               and      eax, 7
000000014065108a  ffc3                 inc      ebx
000000014065108c  0fb60410             movzx    eax, byte ptr [rax + rdx]
0000000140651090  30410c               xor      byte ptr [rcx + 0xc], al
0000000140651093  8b053f182003         mov      eax, dword ptr [rip + 0x320183f]
0000000140651099  25ffffff00           and      eax, 0xffffff
000000014065109e  3bd8                 cmp      ebx, eax
00000001406510a0  72df                 jb       0x140651081
00000001406510a2  c6053218200300       mov      byte ptr [rip + 0x3201832], 0
00000001406510a9  488d152c182003       lea      rdx, [rip + 0x320182c]
00000001406510b0  488d4c2440           lea      rcx, [rsp + 0x40]
00000001406510b5  e816865601           call     0x141bb96d0
00000001406510ba  488d4c2420           lea      rcx, [rsp + 0x20]
00000001406510bf  e8bc7d5601           call     0x141bb8e80
00000001406510c4  488b9c24a0000000     mov      rbx, qword ptr [rsp + 0xa0]
00000001406510cc  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
00000001406510d6  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
00000001406510e0  48030d91de3503       add      rcx, qword ptr [rip + 0x335de91]
00000001406510e7  4833c8               xor      rcx, rax
00000001406510ea  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
00000001406510f4  4803c8               add      rcx, rax
00000001406510f7  7440                 je       0x140651139
00000001406510f9  488b01               mov      rax, qword ptr [rcx]
00000001406510fc  ff5068               call     qword ptr [rax + 0x68]
00000001406510ff  84c0                 test     al, al
0000000140651101  7536                 jne      0x140651139
0000000140651103  41b901000000         mov      r9d, 1
0000000140651109  4c8d442440           lea      r8, [rsp + 0x40]
000000014065110e  48bacf4700000000e00d movabs   rdx, 0xde00000000047cf
0000000140651118  488d4c2460           lea      rcx, [rsp + 0x60]
000000014065111d  e85eb14c01           call     0x141b1c280
0000000140651122  488bd0               mov      rdx, rax
0000000140651125  488d4c2420           lea      rcx, [rsp + 0x20]
000000014065112a  e861965601           call     0x141bba790
000000014065112f  488d4c2460           lea      rcx, [rsp + 0x60]
0000000140651134  e8677d5601           call     0x141bb8ea0
0000000140651139  488d4c2420           lea      rcx, [rsp + 0x20]
000000014065113e  e80decffff           call     0x14064fd50
0000000140651143  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140651148  e8537d5601           call     0x141bb8ea0
000000014065114d  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140651152  e8497d5601           call     0x141bb8ea0
0000000140651157  4881c498000000       add      rsp, 0x98
000000014065115e  c3                   ret      
