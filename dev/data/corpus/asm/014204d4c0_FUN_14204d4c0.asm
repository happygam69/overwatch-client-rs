; 0x14204d4c0..0x14204d936 linear .pdata disassembly
000000014204d4c0  488bc4               mov      rax, rsp
000000014204d4c3  48895810             mov      qword ptr [rax + 0x10], rbx
000000014204d4c7  48897018             mov      qword ptr [rax + 0x18], rsi
000000014204d4cb  48897820             mov      qword ptr [rax + 0x20], rdi
000000014204d4cf  55                   push     rbp
000000014204d4d0  488d68d8             lea      rbp, [rax - 0x28]
000000014204d4d4  4881ec20010000       sub      rsp, 0x120
000000014204d4db  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
000000014204d4df  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
000000014204d4e3  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
000000014204d4e8  488b05518aa701       mov      rax, qword ptr [rip + 0x1a78a51]
000000014204d4ef  4833c4               xor      rax, rsp
000000014204d4f2  488945e0             mov      qword ptr [rbp - 0x20], rax
000000014204d4f6  488b5d58             mov      rbx, qword ptr [rbp + 0x58]
000000014204d4fa  440f28c3             movaps   xmm8, xmm3
000000014204d4fe  0f28fa               movaps   xmm7, xmm2
000000014204d501  0f28f1               movaps   xmm6, xmm1
000000014204d504  488bf9               mov      rdi, rcx
000000014204d507  e8e45e0000           call     0x1420533f0
000000014204d50c  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204d510  488bd3               mov      rdx, rbx
000000014204d513  488bcf               mov      rcx, rdi
000000014204d516  c680c800000001       mov      byte ptr [rax + 0xc8], 1
000000014204d51d  e82e140000           call     0x14204e950
000000014204d522  488b5720             mov      rdx, qword ptr [rdi + 0x20]
000000014204d526  488b4d60             mov      rcx, qword ptr [rbp + 0x60]
000000014204d52a  f30f104550           movss    xmm0, dword ptr [rbp + 0x50]
000000014204d52f  f30f5f05d17bf300     maxss    xmm0, dword ptr [rip + 0xf37bd1]
000000014204d537  8b01                 mov      eax, dword ptr [rcx]
000000014204d539  898280000000         mov      dword ptr [rdx + 0x80], eax
000000014204d53f  8b4104               mov      eax, dword ptr [rcx + 4]
000000014204d542  898284000000         mov      dword ptr [rdx + 0x84], eax
000000014204d548  8b4108               mov      eax, dword ptr [rcx + 8]
000000014204d54b  898288000000         mov      dword ptr [rdx + 0x88], eax
000000014204d551  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204d555  f30f11b08c000000     movss    dword ptr [rax + 0x8c], xmm6
000000014204d55d  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204d561  f30f11b890000000     movss    dword ptr [rax + 0x90], xmm7
000000014204d569  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204d56d  f3440f118094000000   movss    dword ptr [rax + 0x94], xmm8
000000014204d576  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204d57a  f30f1180a0000000     movss    dword ptr [rax + 0xa0], xmm0
000000014204d582  488b5f20             mov      rbx, qword ptr [rdi + 0x20]
000000014204d586  0f2805b3f72301       movaps   xmm0, xmmword ptr [rip + 0x123f7b3]
000000014204d58d  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
000000014204d592  c744244000000000     mov      dword ptr [rsp + 0x40], 0
000000014204d59a  f30f10838c000000     movss    xmm0, dword ptr [rbx + 0x8c]
000000014204d5a2  f3440f108394000000   movss    xmm8, dword ptr [rbx + 0x94]
000000014204d5ab  f30f10bba0000000     movss    xmm7, dword ptr [rbx + 0xa0]
000000014204d5b3  e8d8136900           call     0x1426de990
000000014204d5b8  0f28f0               movaps   xmm6, xmm0
000000014204d5bb  f30f108390000000     movss    xmm0, dword ptr [rbx + 0x90]
000000014204d5c3  e8c8136900           call     0x1426de990
000000014204d5c8  f30f1025d041f300     movss    xmm4, dword ptr [rip + 0xf341d0]
000000014204d5d0  0f28d8               movaps   xmm3, xmm0
000000014204d5d3  f30f59df             mulss    xmm3, xmm7
000000014204d5d7  0f28d6               movaps   xmm2, xmm6
000000014204d5da  48c744246800000000   mov      qword ptr [rsp + 0x68], 0
000000014204d5e3  f30f59d7             mulss    xmm2, xmm7
000000014204d5e7  f3410f58f8           addss    xmm7, xmm8
000000014204d5ec  48c744247800000000   mov      qword ptr [rsp + 0x78], 0
000000014204d5f5  f30f115c2464         movss    dword ptr [rsp + 0x64], xmm3
000000014204d5fb  f30f115c2474         movss    dword ptr [rsp + 0x74], xmm3
000000014204d601  0f57dc               xorps    xmm3, xmm4
000000014204d604  0f28ca               movaps   xmm1, xmm2
000000014204d607  f30f11542470         movss    dword ptr [rsp + 0x70], xmm2
000000014204d60d  0f28ef               movaps   xmm5, xmm7
000000014204d610  f30f115580           movss    dword ptr [rbp - 0x80], xmm2
000000014204d615  f30f59f8             mulss    xmm7, xmm0
000000014204d619  0f57cc               xorps    xmm1, xmm4
000000014204d61c  48c7458800000000     mov      qword ptr [rbp - 0x78], 0
000000014204d624  f30f59ee             mulss    xmm5, xmm6
000000014204d628  48c7459800000000     mov      qword ptr [rbp - 0x68], 0
000000014204d630  f30f117da4           movss    dword ptr [rbp - 0x5c], xmm7
000000014204d635  f30f117db4           movss    dword ptr [rbp - 0x4c], xmm7
000000014204d63a  0f57fc               xorps    xmm7, xmm4
000000014204d63d  0f28c5               movaps   xmm0, xmm5
000000014204d640  f30f114c2460         movss    dword ptr [rsp + 0x60], xmm1
000000014204d646  0f57c4               xorps    xmm0, xmm4
000000014204d649  f30f115d84           movss    dword ptr [rbp - 0x7c], xmm3
000000014204d64e  f30f1145b0           movss    dword ptr [rbp - 0x50], xmm0
000000014204d653  f30f1145c0           movss    dword ptr [rbp - 0x40], xmm0
000000014204d658  f30f114d90           movss    dword ptr [rbp - 0x70], xmm1
000000014204d65d  f30f115d94           movss    dword ptr [rbp - 0x6c], xmm3
000000014204d662  f30f116da0           movss    dword ptr [rbp - 0x60], xmm5
000000014204d667  f3440f1145a8         movss    dword ptr [rbp - 0x58], xmm8
000000014204d66d  f3440f1145b8         movss    dword ptr [rbp - 0x48], xmm8
000000014204d673  f30f117dc4           movss    dword ptr [rbp - 0x3c], xmm7
000000014204d678  f3440f1145c8         movss    dword ptr [rbp - 0x38], xmm8
000000014204d67e  f30f116dd0           movss    dword ptr [rbp - 0x30], xmm5
000000014204d683  f30f117dd4           movss    dword ptr [rbp - 0x2c], xmm7
000000014204d688  c745ac00000000       mov      dword ptr [rbp - 0x54], 0
000000014204d68f  c745bc00000000       mov      dword ptr [rbp - 0x44], 0
000000014204d696  c745cc00000000       mov      dword ptr [rbp - 0x34], 0
000000014204d69d  41b808000000         mov      r8d, 8
000000014204d6a3  f3440f1145d8         movss    dword ptr [rbp - 0x28], xmm8
000000014204d6a9  488d542460           lea      rdx, [rsp + 0x60]
000000014204d6ae  c745dc00000000       mov      dword ptr [rbp - 0x24], 0
000000014204d6b5  488d4c2430           lea      rcx, [rsp + 0x30]
000000014204d6ba  e87198c1ff           call     0x141c66f30
000000014204d6bf  488b5f08             mov      rbx, qword ptr [rdi + 8]
000000014204d6c3  4c8d4c2420           lea      r9, [rsp + 0x20]
000000014204d6c8  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204d6d2  4c8d442424           lea      r8, [rsp + 0x24]
000000014204d6d7  4803d8               add      rbx, rax
000000014204d6da  488d542458           lea      rdx, [rsp + 0x58]
000000014204d6df  48c1cb22             ror      rbx, 0x22
000000014204d6e3  488d4c2450           lea      rcx, [rsp + 0x50]
000000014204d6e8  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204d6f2  4833d8               xor      rbx, rax
000000014204d6f5  48c1cb2b             ror      rbx, 0x2b
000000014204d6f9  e88248fbff           call     0x142001f80
000000014204d6fe  448b442420           mov      r8d, dword ptr [rsp + 0x20]
000000014204d703  8b4c2424             mov      ecx, dword ptr [rsp + 0x24]
000000014204d707  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204d70f  488bf2               mov      rsi, rdx
000000014204d712  4823542458           and      rdx, qword ptr [rsp + 0x58]
000000014204d717  4823742450           and      rsi, qword ptr [rsp + 0x50]
000000014204d71c  488bc2               mov      rax, rdx
000000014204d71f  48d1e8               shr      rax, 1
000000014204d722  48d3ee               shr      rsi, cl
000000014204d725  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204d72f  4823c1               and      rax, rcx
000000014204d732  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204d73c  482bd0               sub      rdx, rax
000000014204d73f  488bc2               mov      rax, rdx
000000014204d742  4823d1               and      rdx, rcx
000000014204d745  48c1e802             shr      rax, 2
000000014204d749  4823c1               and      rax, rcx
000000014204d74c  4803c2               add      rax, rdx
000000014204d74f  488bc8               mov      rcx, rax
000000014204d752  48c1e904             shr      rcx, 4
000000014204d756  4803c8               add      rcx, rax
000000014204d759  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204d763  4823c8               and      rcx, rax
000000014204d766  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204d770  480fafc8             imul     rcx, rax
000000014204d774  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204d77d  48c1e938             shr      rcx, 0x38
000000014204d781  4803c8               add      rcx, rax
000000014204d784  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204d78b  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204d78f  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204d799  48c1ca38             ror      rdx, 0x38
000000014204d79d  488d4c2428           lea      rcx, [rsp + 0x28]
000000014204d7a2  4803d0               add      rdx, rax
000000014204d7a5  488b05ecbdb201       mov      rax, qword ptr [rip + 0x1b2bdec]
000000014204d7ac  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204d7b3  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204d7bd  4833d0               xor      rdx, rax
000000014204d7c0  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204d7ca  482bd0               sub      rdx, rax
000000014204d7cd  0fb6051fa97f01       movzx    eax, byte ptr [rip + 0x17fa91f]
000000014204d7d4  4833d0               xor      rdx, rax
000000014204d7d7  4889542428           mov      qword ptr [rsp + 0x28], rdx
000000014204d7dc  e85f5c4ffe           call     0x140543440
000000014204d7e1  7811                 js       0x14204d7f4
000000014204d7e3  86ff                 xchg     bh, bh
000000014204d7e5  7921                 jns      0x14204d808
000000014204d7e7  f6da                 neg      dl
000000014204d7e9  83c28c               add      edx, -0x74
000000014204d7ec  83c29a               add      edx, -0x66
000000014204d7ef  53                   push     rbx
000000014204d7f0  c7c297c47826         mov      edx, 0x2678c497
000000014204d7f6  7454                 je       0x14204d84c
000000014204d7f8  0f8ea4f00000         jle      0x14205c8a2
000000014204d7fe  80eb8c               sub      bl, 0x8c
000000014204d801  83c142               add      ecx, 0x42
000000014204d804  52                   push     rdx
000000014204d805  c7c01b791234         mov      eax, 0x3412791b
000000014204d80b  5b                   pop      rbx
000000014204d80c  f6da                 neg      dl
000000014204d80e  0f800d580100         jo       0x142063021
000000014204d814  55                   push     rbp
000000014204d815  0f31                 rdtsc    
000000014204d817  c0894ac441488b       ror      byte ptr [rcx + 0x4841c44a], 0x8b
000000014204d81e  442428               and      al, 0x28
000000014204d821  f7de                 neg      esi
000000014204d823  f30f104c2430         movss    xmm1, dword ptr [rsp + 0x30]
000000014204d829  488bd8               mov      rbx, rax
000000014204d82c  f30f105c2434         movss    xmm3, dword ptr [rsp + 0x34]
000000014204d832  f30f10542438         movss    xmm2, dword ptr [rsp + 0x38]
000000014204d838  f30f10442440         movss    xmm0, dword ptr [rsp + 0x40]
000000014204d83e  48c1e32b             shl      rbx, 0x2b
000000014204d842  48c1e815             shr      rax, 0x15
000000014204d846  480bd8               or       rbx, rax
000000014204d849  4863c6               movsxd   rax, esi
000000014204d84c  4823d8               and      rbx, rax
000000014204d84f  f30f5c5b44           subss    xmm3, dword ptr [rbx + 0x44]
000000014204d854  f30f5c5348           subss    xmm2, dword ptr [rbx + 0x48]
000000014204d859  f30f5c4b40           subss    xmm1, dword ptr [rbx + 0x40]
000000014204d85e  f30f5c4350           subss    xmm0, dword ptr [rbx + 0x50]
000000014204d863  f30f59db             mulss    xmm3, xmm3
000000014204d867  f30f59c9             mulss    xmm1, xmm1
000000014204d86b  f30f59d2             mulss    xmm2, xmm2
000000014204d86f  f30f59c0             mulss    xmm0, xmm0
000000014204d873  f30f58d9             addss    xmm3, xmm1
000000014204d877  f30f58d0             addss    xmm2, xmm0
000000014204d87b  f30f58da             addss    xmm3, xmm2
000000014204d87f  0f2f1d4ed2f200       comiss   xmm3, dword ptr [rip + 0xf2d24e]
000000014204d886  7621                 jbe      0x14204d8a9
000000014204d888  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
000000014204d88d  ba10000000           mov      edx, 0x10
000000014204d892  0f114340             movups   xmmword ptr [rbx + 0x40], xmm0
000000014204d896  488bcb               mov      rcx, rbx
000000014204d899  f30f104c2440         movss    xmm1, dword ptr [rsp + 0x40]
000000014204d89f  f30f114b50           movss    dword ptr [rbx + 0x50], xmm1
000000014204d8a4  e82790fbff           call     0x1420068d0
000000014204d8a9  488bd3               mov      rdx, rbx
000000014204d8ac  488bcf               mov      rcx, rdi
000000014204d8af  e8cc5d0000           call     0x142053680
000000014204d8b4  8b4728               mov      eax, dword ptr [rdi + 0x28]
000000014204d8b7  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
000000014204d8bb  894744               mov      dword ptr [rdi + 0x44], eax
000000014204d8be  8b472c               mov      eax, dword ptr [rdi + 0x2c]
000000014204d8c1  894748               mov      dword ptr [rdi + 0x48], eax
000000014204d8c4  8b4730               mov      eax, dword ptr [rdi + 0x30]
000000014204d8c7  89474c               mov      dword ptr [rdi + 0x4c], eax
000000014204d8ca  8b8180000000         mov      eax, dword ptr [rcx + 0x80]
000000014204d8d0  894750               mov      dword ptr [rdi + 0x50], eax
000000014204d8d3  8b8184000000         mov      eax, dword ptr [rcx + 0x84]
000000014204d8d9  894754               mov      dword ptr [rdi + 0x54], eax
000000014204d8dc  8b8188000000         mov      eax, dword ptr [rcx + 0x88]
000000014204d8e2  894758               mov      dword ptr [rdi + 0x58], eax
000000014204d8e5  8b81ac000000         mov      eax, dword ptr [rcx + 0xac]
000000014204d8eb  894764               mov      dword ptr [rdi + 0x64], eax
000000014204d8ee  8b81a4000000         mov      eax, dword ptr [rcx + 0xa4]
000000014204d8f4  89475c               mov      dword ptr [rdi + 0x5c], eax
000000014204d8f7  8b81a8000000         mov      eax, dword ptr [rcx + 0xa8]
000000014204d8fd  894760               mov      dword ptr [rdi + 0x60], eax
000000014204d900  b001                 mov      al, 1
000000014204d902  488b4de0             mov      rcx, qword ptr [rbp - 0x20]
000000014204d906  4833cc               xor      rcx, rsp
000000014204d909  e832646700           call     0x1426c3d40
000000014204d90e  4c8d9c2420010000     lea      r11, [rsp + 0x120]
000000014204d916  498b5b18             mov      rbx, qword ptr [r11 + 0x18]
000000014204d91a  498b7320             mov      rsi, qword ptr [r11 + 0x20]
000000014204d91e  498b7b28             mov      rdi, qword ptr [r11 + 0x28]
000000014204d922  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
000000014204d927  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
000000014204d92c  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
000000014204d931  498be3               mov      rsp, r11
000000014204d934  5d                   pop      rbp
000000014204d935  c3                   ret      
