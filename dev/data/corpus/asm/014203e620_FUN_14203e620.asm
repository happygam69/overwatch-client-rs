; 0x14203e620..0x14203ea0c linear .pdata disassembly
000000014203e620  4156                 push     r14
000000014203e622  4157                 push     r15
000000014203e624  4881ec98000000       sub      rsp, 0x98
000000014203e62b  80b91207000001       cmp      byte ptr [rcx + 0x712], 1
000000014203e632  4c8bf1               mov      r14, rcx
000000014203e635  7513                 jne      0x14203e64a
000000014203e637  4533ff               xor      r15d, r15d
000000014203e63a  44897978             mov      dword ptr [rcx + 0x78], r15d
000000014203e63e  4881c498000000       add      rsp, 0x98
000000014203e645  415f                 pop      r15
000000014203e647  415e                 pop      r14
000000014203e649  c3                   ret      
000000014203e64a  48899c2490000000     mov      qword ptr [rsp + 0x90], rbx
000000014203e652  ba00040000           mov      edx, 0x400
000000014203e657  4c89642470           mov      qword ptr [rsp + 0x70], r12
000000014203e65c  33c0                 xor      eax, eax
000000014203e65e  4c896c2468           mov      qword ptr [rsp + 0x68], r13
000000014203e663  f00fb15168           lock cmpxchg dword ptr [rcx + 0x68], edx
000000014203e668  7409                 je       0x14203e673
000000014203e66a  4883c168             add      rcx, 0x68
000000014203e66e  e85dddc1ff           call     0x141c5c3d0
000000014203e673  498d5670             lea      rdx, [r14 + 0x70]
000000014203e677  498d8e80000000       lea      rcx, [r14 + 0x80]
000000014203e67e  e80db7bdfe           call     0x140c19d90
000000014203e683  4533ff               xor      r15d, r15d
000000014203e686  418bc7               mov      eax, r15d
000000014203e689  45897e78             mov      dword ptr [r14 + 0x78], r15d
000000014203e68d  41874668             xchg     dword ptr [r14 + 0x68], eax
000000014203e691  4d63a688000000       movsxd   r12, dword ptr [r14 + 0x88]
000000014203e698  4d85e4               test     r12, r12
000000014203e69b  0f8e46030000         jle      0x14203e9e7
000000014203e6a1  4889ac2488000000     mov      qword ptr [rsp + 0x88], rbp
000000014203e6a9  48bb3333333333333333 movabs   rbx, 0x3333333333333333
000000014203e6b3  48897c2478           mov      qword ptr [rsp + 0x78], rdi
000000014203e6b8  418bff               mov      edi, r15d
000000014203e6bb  4889b42480000000     mov      qword ptr [rsp + 0x80], rsi
000000014203e6c3  49bf5555555555555555 movabs   r15, 0x5555555555555555
000000014203e6cd  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
000000014203e6d2  0f1f4000             nop      dword ptr [rax]
000000014203e6d6  66660f1f840000000000 nop      word ptr [rax + rax]
000000014203e6e0  498b8e80000000       mov      rcx, qword ptr [r14 + 0x80]
000000014203e6e7  8b0cb9               mov      ecx, dword ptr [rcx + rdi*4]
000000014203e6ea  e8d13dc1ff           call     0x141c524c0
000000014203e6ef  488be8               mov      rbp, rax
000000014203e6f2  4885c0               test     rax, rax
000000014203e6f5  0f84c3020000         je       0x14203e9be
000000014203e6fb  4c8d8c24b0000000     lea      r9, [rsp + 0xb0]
000000014203e703  4c8d8424b8000000     lea      r8, [rsp + 0xb8]
000000014203e70b  488d542430           lea      rdx, [rsp + 0x30]
000000014203e710  488d4c2428           lea      rcx, [rsp + 0x28]
000000014203e715  e876a2fdff           call     0x142018990
000000014203e71a  448b8424b0000000     mov      r8d, dword ptr [rsp + 0xb0]
000000014203e722  8b8c24b8000000       mov      ecx, dword ptr [rsp + 0xb8]
000000014203e729  4a8b94c510010000     mov      rdx, qword ptr [rbp + r8*8 + 0x110]
000000014203e731  488bf2               mov      rsi, rdx
000000014203e734  4823542430           and      rdx, qword ptr [rsp + 0x30]
000000014203e739  4823742428           and      rsi, qword ptr [rsp + 0x28]
000000014203e73e  488bc2               mov      rax, rdx
000000014203e741  48d1e8               shr      rax, 1
000000014203e744  4923c7               and      rax, r15
000000014203e747  48d3ee               shr      rsi, cl
000000014203e74a  482bd0               sub      rdx, rax
000000014203e74d  488bc2               mov      rax, rdx
000000014203e750  4823d3               and      rdx, rbx
000000014203e753  48c1e802             shr      rax, 2
000000014203e757  4823c3               and      rax, rbx
000000014203e75a  4803c2               add      rax, rdx
000000014203e75d  488bc8               mov      rcx, rax
000000014203e760  48c1e904             shr      rcx, 4
000000014203e764  4803c8               add      rcx, rax
000000014203e767  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014203e771  4823c8               and      rcx, rax
000000014203e774  48b80101010101010101 movabs   rax, 0x101010101010101
000000014203e77e  480fafc8             imul     rcx, rax
000000014203e782  410fb6842830010000   movzx    eax, byte ptr [r8 + rbp + 0x130]
000000014203e78b  48c1e938             shr      rcx, 0x38
000000014203e78f  4803c8               add      rcx, rax
000000014203e792  488b8580000000       mov      rax, qword ptr [rbp + 0x80]
000000014203e799  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014203e79d  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014203e7a7  48c1ca38             ror      rdx, 0x38
000000014203e7ab  488d4c2420           lea      rcx, [rsp + 0x20]
000000014203e7b0  4803d0               add      rdx, rax
000000014203e7b3  488b05deadb301       mov      rax, qword ptr [rip + 0x1b3adde]
000000014203e7ba  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014203e7c1  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014203e7cb  4833d0               xor      rdx, rax
000000014203e7ce  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014203e7d8  482bd0               sub      rdx, rax
000000014203e7db  0fb60511998001       movzx    eax, byte ptr [rip + 0x1809911]
000000014203e7e2  4833d0               xor      rdx, rax
000000014203e7e5  4889542420           mov      qword ptr [rsp + 0x20], rdx
000000014203e7ea  e8514c50fe           call     0x140543440
000000014203e7ef  90                   nop      
000000014203e7f0  7126                 jno      0x14203e818
000000014203e7f2  c0ec00               shr      ah, 0
000000014203e7f5  7002                 jo       0x14203e7f9
000000014203e7f7  81eb7030378a         sub      ebx, 0x8a373070
000000014203e7fd  c6c613               mov      dh, 0x13
000000014203e800  68675b19e7           push     -0x18e6a499
000000014203e805  6af1                 push     -0xf
000000014203e807  83c7ea               add      edi, -0x16
000000014203e80a  83c23a               add      edx, 0x3a
000000014203e80d  f6dd                 neg      ch
000000014203e80f  0f8d71180000         jge      0x142040086
000000014203e815  81c6da90710e         add      esi, 0xe7190da
000000014203e81b  80eeac               sub      dh, 0xac
000000014203e81e  83c01b               add      eax, 0x1b
000000014203e821  f6da                 neg      dl
000000014203e823  0f31                 rdtsc    
000000014203e825  4d69ac1c71e6488b442420f7 imul     r13, qword ptr [r12 + rbx - 0x74b7198f], -0x8dfdbbc
000000014203e831  de488b               fimul    word ptr [rax - 0x75]
000000014203e834  d848c1               fmul     dword ptr [rax - 0x3f]
000000014203e837  e81548c1e3           call     0x125c53051
000000014203e83c  2b480b               sub      ecx, dword ptr [rax + 0xb]
000000014203e83f  d84863               fmul     dword ptr [rax + 0x63]
000000014203e842  c6                   .byte    0xc6
000000014203e843  4823d8               and      rbx, rax
000000014203e846  0f8468010000         je       0x14203e9b4
000000014203e84c  f3410f10b6ec060000   movss    xmm6, dword ptr [r14 + 0x6ec]
000000014203e855  4c8d8c24c0000000     lea      r9, [rsp + 0xc0]
000000014203e85d  4c8d8424c8000000     lea      r8, [rsp + 0xc8]
000000014203e865  488d542440           lea      rdx, [rsp + 0x40]
000000014203e86a  488d4c2438           lea      rcx, [rsp + 0x38]
000000014203e86f  e80c37fcff           call     0x142001f80
000000014203e874  448b8424c0000000     mov      r8d, dword ptr [rsp + 0xc0]
000000014203e87c  8b8c24c8000000       mov      ecx, dword ptr [rsp + 0xc8]
000000014203e883  4a8b94c510010000     mov      rdx, qword ptr [rbp + r8*8 + 0x110]
000000014203e88b  488bf2               mov      rsi, rdx
000000014203e88e  4823542440           and      rdx, qword ptr [rsp + 0x40]
000000014203e893  4823742438           and      rsi, qword ptr [rsp + 0x38]
000000014203e898  488bc2               mov      rax, rdx
000000014203e89b  48d1e8               shr      rax, 1
000000014203e89e  4923c7               and      rax, r15
000000014203e8a1  48d3ee               shr      rsi, cl
000000014203e8a4  482bd0               sub      rdx, rax
000000014203e8a7  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014203e8b1  488bc2               mov      rax, rdx
000000014203e8b4  4823d1               and      rdx, rcx
000000014203e8b7  48c1e802             shr      rax, 2
000000014203e8bb  4823c1               and      rax, rcx
000000014203e8be  4803c2               add      rax, rdx
000000014203e8c1  488bc8               mov      rcx, rax
000000014203e8c4  48c1e904             shr      rcx, 4
000000014203e8c8  4803c8               add      rcx, rax
000000014203e8cb  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014203e8d5  4823c8               and      rcx, rax
000000014203e8d8  48b80101010101010101 movabs   rax, 0x101010101010101
000000014203e8e2  480fafc8             imul     rcx, rax
000000014203e8e6  410fb6842830010000   movzx    eax, byte ptr [r8 + rbp + 0x130]
000000014203e8ef  48c1e938             shr      rcx, 0x38
000000014203e8f3  4803c8               add      rcx, rax
000000014203e8f6  488b8580000000       mov      rax, qword ptr [rbp + 0x80]
000000014203e8fd  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014203e901  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014203e90b  48c1ca38             ror      rdx, 0x38
000000014203e90f  488d4c2420           lea      rcx, [rsp + 0x20]
000000014203e914  4803d0               add      rdx, rax
000000014203e917  488b057aacb301       mov      rax, qword ptr [rip + 0x1b3ac7a]
000000014203e91e  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014203e925  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014203e92f  4833d0               xor      rdx, rax
000000014203e932  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014203e93c  482bd0               sub      rdx, rax
000000014203e93f  0fb605ad978001       movzx    eax, byte ptr [rip + 0x18097ad]
000000014203e946  4833d0               xor      rdx, rax
000000014203e949  4889542420           mov      qword ptr [rsp + 0x20], rdx
000000014203e94e  e8ed4a50fe           call     0x140543440
000000014203e953  f8                   clc      
000000014203e954  8ac9                 mov      cl, cl
000000014203e956  732b                 jae      0x14203e983
000000014203e958  0f31                 rdtsc    
000000014203e95a  e8eb200100           call     0x142050a4a
000000014203e95f  81ef5324aafd         sub      edi, 0xfdaa2453
000000014203e965  81eefd509900         sub      esi, 0x9950fd
000000014203e96b  81c61c7e7430         add      esi, 0x30747e1c
000000014203e971  e80ed30000           call     0x14204bc84
000000014203e976  57                   push     rdi
000000014203e977  c6c1b4               mov      cl, 0xb4
000000014203e97a  c7c306730fba         mov      ebx, 0xba0f7306
000000014203e980  c7c0289073d5         mov      eax, 0xd5739028
000000014203e986  81ea6457b975         sub      edx, 0x75b95764
000000014203e98c  a19e488b442420f7de   movabs   eax, dword ptr [0xdef72024448b489e]
000000014203e995  488bd0               mov      rdx, rax
000000014203e998  0f28d6               movaps   xmm2, xmm6
000000014203e99b  48c1e22b             shl      rdx, 0x2b
000000014203e99f  488bcb               mov      rcx, rbx
000000014203e9a2  48c1e815             shr      rax, 0x15
000000014203e9a6  480bd0               or       rdx, rax
000000014203e9a9  4863c6               movsxd   rax, esi
000000014203e9ac  4823d0               and      rdx, rax
000000014203e9af  e85c99fdff           call     0x142018310
000000014203e9b4  48bb3333333333333333 movabs   rbx, 0x3333333333333333
000000014203e9be  48ffc7               inc      rdi
000000014203e9c1  493bfc               cmp      rdi, r12
000000014203e9c4  0f8c16fdffff         jl       0x14203e6e0
000000014203e9ca  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
000000014203e9cf  4533ff               xor      r15d, r15d
000000014203e9d2  488b7c2478           mov      rdi, qword ptr [rsp + 0x78]
000000014203e9d7  488bb42480000000     mov      rsi, qword ptr [rsp + 0x80]
000000014203e9df  488bac2488000000     mov      rbp, qword ptr [rsp + 0x88]
000000014203e9e7  4c8b6c2468           mov      r13, qword ptr [rsp + 0x68]
000000014203e9ec  4c8b642470           mov      r12, qword ptr [rsp + 0x70]
000000014203e9f1  488b9c2490000000     mov      rbx, qword ptr [rsp + 0x90]
000000014203e9f9  4589be88000000       mov      dword ptr [r14 + 0x88], r15d
000000014203ea00  4881c498000000       add      rsp, 0x98
000000014203ea07  415f                 pop      r15
000000014203ea09  415e                 pop      r14
000000014203ea0b  c3                   ret      
