; 0x140caa890..0x140caaae6 linear .pdata disassembly
0000000140caa890  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140caa895  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140caa89a  57                   push     rdi
0000000140caa89b  4881ecb0000000       sub      rsp, 0xb0
0000000140caa8a2  488b0597b6e102       mov      rax, qword ptr [rip + 0x2e1b697]
0000000140caa8a9  4833c4               xor      rax, rsp
0000000140caa8ac  48898424a0000000     mov      qword ptr [rsp + 0xa0], rax
0000000140caa8b4  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000140caa8b8  4c8d4c2420           lea      r9, [rsp + 0x20]
0000000140caa8bd  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140caa8c7  4c8d442424           lea      r8, [rsp + 0x24]
0000000140caa8cc  4803d8               add      rbx, rax
0000000140caa8cf  488d542438           lea      rdx, [rsp + 0x38]
0000000140caa8d4  48c1cb22             ror      rbx, 0x22
0000000140caa8d8  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140caa8e2  4833d8               xor      rbx, rax
0000000140caa8e5  488bf1               mov      rsi, rcx
0000000140caa8e8  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140caa8ed  48c1cb2b             ror      rbx, 0x2b
0000000140caa8f1  e89ae03601           call     0x142018990
0000000140caa8f6  448b442420           mov      r8d, dword ptr [rsp + 0x20]
0000000140caa8fb  8b4c2424             mov      ecx, dword ptr [rsp + 0x24]
0000000140caa8ff  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140caa907  488bfa               mov      rdi, rdx
0000000140caa90a  4823542438           and      rdx, qword ptr [rsp + 0x38]
0000000140caa90f  48237c2430           and      rdi, qword ptr [rsp + 0x30]
0000000140caa914  488bc2               mov      rax, rdx
0000000140caa917  48d1e8               shr      rax, 1
0000000140caa91a  48d3ef               shr      rdi, cl
0000000140caa91d  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140caa927  4823c1               and      rax, rcx
0000000140caa92a  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140caa934  482bd0               sub      rdx, rax
0000000140caa937  488bc2               mov      rax, rdx
0000000140caa93a  4823d1               and      rdx, rcx
0000000140caa93d  48c1e802             shr      rax, 2
0000000140caa941  4823c1               and      rax, rcx
0000000140caa944  4803c2               add      rax, rdx
0000000140caa947  488bc8               mov      rcx, rax
0000000140caa94a  48c1e904             shr      rcx, 4
0000000140caa94e  4803c8               add      rcx, rax
0000000140caa951  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140caa95b  4823c8               and      rcx, rax
0000000140caa95e  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140caa968  480fafc8             imul     rcx, rax
0000000140caa96c  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140caa975  48c1e938             shr      rcx, 0x38
0000000140caa979  4803c8               add      rcx, rax
0000000140caa97c  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140caa983  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140caa987  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140caa991  48c1ca38             ror      rdx, 0x38
0000000140caa995  488d4c2428           lea      rcx, [rsp + 0x28]
0000000140caa99a  4803d0               add      rdx, rax
0000000140caa99d  488b05f4ebec02       mov      rax, qword ptr [rip + 0x2ecebf4]
0000000140caa9a4  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140caa9ab  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140caa9b5  4833d0               xor      rdx, rax
0000000140caa9b8  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140caa9c2  482bd0               sub      rdx, rax
0000000140caa9c5  0fb60527d7b902       movzx    eax, byte ptr [rip + 0x2b9d727]
0000000140caa9cc  4833d0               xor      rdx, rax
0000000140caa9cf  4889542428           mov      qword ptr [rsp + 0x28], rdx
0000000140caa9d4  e8678a89ff           call     0x140543440
0000000140caa9d9  0f1f8000000000       nop      dword ptr [rax]
0000000140caa9e0  f9                   stc      
0000000140caa9e1  c0fb00               sar      bl, 0
0000000140caa9e4  7612                 jbe      0x140caa9f8
0000000140caa9e6  6690                 nop      
0000000140caa9e8  6690                 nop      
0000000140caa9ea  57                   push     rdi
0000000140caa9eb  80ebb2               sub      bl, 0xb2
0000000140caa9ee  80c577               add      ch, 0x77
0000000140caa9f1  6a50                 push     0x50
0000000140caa9f3  c6c2f1               mov      dl, 0xf1
0000000140caa9f6  0f8376070000         jae      0x140cab172
0000000140caa9fc  80c0f6               add      al, 0xf6
0000000140caa9ff  52                   push     rdx
0000000140caaa00  e876180000           call     0x140cac27b
0000000140caaa05  680a41321e           push     0x1e32410a
0000000140caaa0a  5a                   pop      rdx
0000000140caaa0b  80c740               add      bh, 0x40
0000000140caaa0e  81e98918e6f4         sub      ecx, 0xf4e61889
0000000140caaa14  80b73ae0be2974       xor      byte ptr [rdi + 0x29bee03a], 0x74
0000000140caaa1b  488b442428           mov      rax, qword ptr [rsp + 0x28]
0000000140caaa20  f7df                 neg      edi
0000000140caaa22  488bd8               mov      rbx, rax
0000000140caaa25  48c1e815             shr      rax, 0x15
0000000140caaa29  48c1e32b             shl      rbx, 0x2b
0000000140caaa2d  480bd8               or       rbx, rax
0000000140caaa30  4863c7               movsxd   rax, edi
0000000140caaa33  4823d8               and      rbx, rax
0000000140caaa36  0f8485000000         je       0x140caaac1
0000000140caaa3c  488b8ed81a0000       mov      rcx, qword ptr [rsi + 0x1ad8]
0000000140caaa43  4885c9               test     rcx, rcx
0000000140caaa46  7479                 je       0x140caaac1
0000000140caaa48  0f280db19f2d02       movaps   xmm1, xmmword ptr [rip + 0x22d9fb1]
0000000140caaa4f  488d542470           lea      rdx, [rsp + 0x70]
0000000140caaa54  0f57c0               xorps    xmm0, xmm0
0000000140caaa57  0f298c2480000000     movaps   xmmword ptr [rsp + 0x80], xmm1
0000000140caaa5f  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000140caaa64  c784249000000000000000 mov      dword ptr [rsp + 0x90], 0
0000000140caaa6f  c7842494000000ffffffff mov      dword ptr [rsp + 0x94], 0xffffffff
0000000140caaa7a  e821240102           call     0x142cbcea0
0000000140caaa7f  488b8ed81a0000       mov      rcx, qword ptr [rsi + 0x1ad8]
0000000140caaa86  e835240102           call     0x142cbcec0
0000000140caaa8b  0f28c8               movaps   xmm1, xmm0
0000000140caaa8e  488d542440           lea      rdx, [rsp + 0x40]
0000000140caaa93  0f58842480000000     addps    xmm0, xmmword ptr [rsp + 0x80]
0000000140caaa9b  0f584c2470           addps    xmm1, xmmword ptr [rsp + 0x70]
0000000140caaaa0  488bcb               mov      rcx, rbx
0000000140caaaa3  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000140caaaa8  f30f10842490000000   movss    xmm0, dword ptr [rsp + 0x90]
0000000140caaab1  f30f11442460         movss    dword ptr [rsp + 0x60], xmm0
0000000140caaab7  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000140caaabc  e82fc93601           call     0x1420173f0
0000000140caaac1  488b8c24a0000000     mov      rcx, qword ptr [rsp + 0xa0]
0000000140caaac9  4833cc               xor      rcx, rsp
0000000140caaacc  e86f92a101           call     0x1426c3d40
0000000140caaad1  4c8d9c24b0000000     lea      r11, [rsp + 0xb0]
0000000140caaad9  498b5b18             mov      rbx, qword ptr [r11 + 0x18]
0000000140caaadd  498b7320             mov      rsi, qword ptr [r11 + 0x20]
0000000140caaae1  498be3               mov      rsp, r11
0000000140caaae4  5f                   pop      rdi
0000000140caaae5  c3                   ret      
