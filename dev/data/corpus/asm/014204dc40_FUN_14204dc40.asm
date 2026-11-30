; 0x14204dc40..0x14204dee6 linear .pdata disassembly
000000014204dc40  4053                 push     rbx
000000014204dc42  56                   push     rsi
000000014204dc43  57                   push     rdi
000000014204dc44  4883ec50             sub      rsp, 0x50
000000014204dc48  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
000000014204dc4d  498bf9               mov      rdi, r9
000000014204dc50  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
000000014204dc55  0f28f1               movaps   xmm6, xmm1
000000014204dc58  498bd8               mov      rbx, r8
000000014204dc5b  488bf1               mov      rsi, rcx
000000014204dc5e  e88d570000           call     0x1420533f0
000000014204dc63  488b4620             mov      rax, qword ptr [rsi + 0x20]
000000014204dc67  488bd3               mov      rdx, rbx
000000014204dc6a  488bce               mov      rcx, rsi
000000014204dc6d  c680c800000000       mov      byte ptr [rax + 0xc8], 0
000000014204dc74  488b4620             mov      rax, qword ptr [rsi + 0x20]
000000014204dc78  f30f11b08c000000     movss    dword ptr [rax + 0x8c], xmm6
000000014204dc80  e8cb0c0000           call     0x14204e950
000000014204dc85  8b07                 mov      eax, dword ptr [rdi]
000000014204dc87  4c8d4c2478           lea      r9, [rsp + 0x78]
000000014204dc8c  488b5620             mov      rdx, qword ptr [rsi + 0x20]
000000014204dc90  4c8d442470           lea      r8, [rsp + 0x70]
000000014204dc95  488d4c2420           lea      rcx, [rsp + 0x20]
000000014204dc9a  0f57ff               xorps    xmm7, xmm7
000000014204dc9d  898280000000         mov      dword ptr [rdx + 0x80], eax
000000014204dca3  8b4704               mov      eax, dword ptr [rdi + 4]
000000014204dca6  898284000000         mov      dword ptr [rdx + 0x84], eax
000000014204dcac  8b4708               mov      eax, dword ptr [rdi + 8]
000000014204dcaf  898288000000         mov      dword ptr [rdx + 0x88], eax
000000014204dcb5  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204dcbf  488b5e08             mov      rbx, qword ptr [rsi + 8]
000000014204dcc3  488d542428           lea      rdx, [rsp + 0x28]
000000014204dcc8  4803d8               add      rbx, rax
000000014204dccb  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204dcd5  48c1cb22             ror      rbx, 0x22
000000014204dcd9  4833d8               xor      rbx, rax
000000014204dcdc  48c1cb2b             ror      rbx, 0x2b
000000014204dce0  e89b42fbff           call     0x142001f80
000000014204dce5  448b442478           mov      r8d, dword ptr [rsp + 0x78]
000000014204dcea  8b4c2470             mov      ecx, dword ptr [rsp + 0x70]
000000014204dcee  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204dcf6  488bfa               mov      rdi, rdx
000000014204dcf9  4823542428           and      rdx, qword ptr [rsp + 0x28]
000000014204dcfe  48237c2420           and      rdi, qword ptr [rsp + 0x20]
000000014204dd03  488bc2               mov      rax, rdx
000000014204dd06  48d1e8               shr      rax, 1
000000014204dd09  48d3ef               shr      rdi, cl
000000014204dd0c  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204dd16  4823c1               and      rax, rcx
000000014204dd19  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204dd23  482bd0               sub      rdx, rax
000000014204dd26  488bc2               mov      rax, rdx
000000014204dd29  4823d1               and      rdx, rcx
000000014204dd2c  48c1e802             shr      rax, 2
000000014204dd30  4823c1               and      rax, rcx
000000014204dd33  4803c2               add      rax, rdx
000000014204dd36  488bc8               mov      rcx, rax
000000014204dd39  48c1e904             shr      rcx, 4
000000014204dd3d  4803c8               add      rcx, rax
000000014204dd40  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204dd4a  4823c8               and      rcx, rax
000000014204dd4d  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204dd57  480fafc8             imul     rcx, rax
000000014204dd5b  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204dd64  48c1e938             shr      rcx, 0x38
000000014204dd68  4803c8               add      rcx, rax
000000014204dd6b  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204dd72  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204dd76  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204dd80  48c1ca38             ror      rdx, 0x38
000000014204dd84  488d8c2488000000     lea      rcx, [rsp + 0x88]
000000014204dd8c  4803d0               add      rdx, rax
000000014204dd8f  488b0502b8b201       mov      rax, qword ptr [rip + 0x1b2b802]
000000014204dd96  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204dd9d  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204dda7  4833d0               xor      rdx, rax
000000014204ddaa  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204ddb4  482bd0               sub      rdx, rax
000000014204ddb7  0fb60535a37f01       movzx    eax, byte ptr [rip + 0x17fa335]
000000014204ddbe  4833d0               xor      rdx, rax
000000014204ddc1  4889942488000000     mov      qword ptr [rsp + 0x88], rdx
000000014204ddc9  e872564ffe           call     0x140543440
000000014204ddce  6690                 nop      
000000014204ddd0  f7c1b4fa672d         test     ecx, 0x2d67fab4
000000014204ddd6  711e                 jno      0x14204ddf6
000000014204ddd8  90                   nop      
000000014204ddd9  90                   nop      
000000014204ddda  6690                 nop      
000000014204dddc  80ee27               sub      dh, 0x27
000000014204dddf  81e8a6d67e24         sub      eax, 0x247ed6a6
000000014204dde5  57                   push     rdi
000000014204dde6  0f31                 rdtsc    
000000014204dde8  83c50b               add      ebp, 0xb
000000014204ddeb  c7c20b3b2fd2         mov      edx, 0xd22f3b0b
000000014204ddf1  c6c00e               mov      al, 0xe
000000014204ddf4  0f8771130000         ja       0x14204f16b
000000014204ddfa  c7c63310ad61         mov      esi, 0x61ad1033
000000014204de00  c7c3abf7feeb         mov      ebx, 0xebfef7ab
000000014204de06  f6939a159f48         not      byte ptr [rbx + 0x489f159a]
000000014204de0c  8b842488000000       mov      eax, dword ptr [rsp + 0x88]
000000014204de13  f7df                 neg      edi
000000014204de15  488bd8               mov      rbx, rax
000000014204de18  0f28de               movaps   xmm3, xmm6
000000014204de1b  48c1e32b             shl      rbx, 0x2b
000000014204de1f  48c1e815             shr      rax, 0x15
000000014204de23  480bd8               or       rbx, rax
000000014204de26  4863c7               movsxd   rax, edi
000000014204de29  4823d8               and      rbx, rax
000000014204de2c  f30f5c5b50           subss    xmm3, dword ptr [rbx + 0x50]
000000014204de31  f30f104b40           movss    xmm1, dword ptr [rbx + 0x40]
000000014204de36  f30f105344           movss    xmm2, dword ptr [rbx + 0x44]
000000014204de3b  f30f104348           movss    xmm0, dword ptr [rbx + 0x48]
000000014204de40  f30f59c0             mulss    xmm0, xmm0
000000014204de44  f30f59db             mulss    xmm3, xmm3
000000014204de48  f30f59d2             mulss    xmm2, xmm2
000000014204de4c  f30f59c9             mulss    xmm1, xmm1
000000014204de50  f30f58d8             addss    xmm3, xmm0
000000014204de54  f30f58d1             addss    xmm2, xmm1
000000014204de58  f30f58da             addss    xmm3, xmm2
000000014204de5c  0f2f1d71ccf200       comiss   xmm3, dword ptr [rip + 0xf2cc71]
000000014204de63  7616                 jbe      0x14204de7b
000000014204de65  ba10000000           mov      edx, 0x10
000000014204de6a  f30f117350           movss    dword ptr [rbx + 0x50], xmm6
000000014204de6f  488bcb               mov      rcx, rbx
000000014204de72  0f117b40             movups   xmmword ptr [rbx + 0x40], xmm7
000000014204de76  e8558afbff           call     0x1420068d0
000000014204de7b  488bd3               mov      rdx, rbx
000000014204de7e  488bce               mov      rcx, rsi
000000014204de81  e8fa570000           call     0x142053680
000000014204de86  8b4628               mov      eax, dword ptr [rsi + 0x28]
000000014204de89  488b4e20             mov      rcx, qword ptr [rsi + 0x20]
000000014204de8d  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
000000014204de92  0f287c2430           movaps   xmm7, xmmword ptr [rsp + 0x30]
000000014204de97  894644               mov      dword ptr [rsi + 0x44], eax
000000014204de9a  8b462c               mov      eax, dword ptr [rsi + 0x2c]
000000014204de9d  894648               mov      dword ptr [rsi + 0x48], eax
000000014204dea0  8b4630               mov      eax, dword ptr [rsi + 0x30]
000000014204dea3  89464c               mov      dword ptr [rsi + 0x4c], eax
000000014204dea6  8b8180000000         mov      eax, dword ptr [rcx + 0x80]
000000014204deac  894650               mov      dword ptr [rsi + 0x50], eax
000000014204deaf  8b8184000000         mov      eax, dword ptr [rcx + 0x84]
000000014204deb5  894654               mov      dword ptr [rsi + 0x54], eax
000000014204deb8  8b8188000000         mov      eax, dword ptr [rcx + 0x88]
000000014204debe  894658               mov      dword ptr [rsi + 0x58], eax
000000014204dec1  8b81ac000000         mov      eax, dword ptr [rcx + 0xac]
000000014204dec7  894664               mov      dword ptr [rsi + 0x64], eax
000000014204deca  8b81a4000000         mov      eax, dword ptr [rcx + 0xa4]
000000014204ded0  89465c               mov      dword ptr [rsi + 0x5c], eax
000000014204ded3  8b81a8000000         mov      eax, dword ptr [rcx + 0xa8]
000000014204ded9  894660               mov      dword ptr [rsi + 0x60], eax
000000014204dedc  b001                 mov      al, 1
000000014204dede  4883c450             add      rsp, 0x50
000000014204dee2  5f                   pop      rdi
000000014204dee3  5e                   pop      rsi
000000014204dee4  5b                   pop      rbx
000000014204dee5  c3                   ret      
