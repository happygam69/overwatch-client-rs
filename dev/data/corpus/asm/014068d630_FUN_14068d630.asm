; 0x14068d630..0x14068d89b linear .pdata disassembly
000000014068d630  48895c2418           mov      qword ptr [rsp + 0x18], rbx
000000014068d635  56                   push     rsi
000000014068d636  4883ec50             sub      rsp, 0x50
000000014068d63a  80bae00d000000       cmp      byte ptr [rdx + 0xde0], 0
000000014068d641  418bf0               mov      esi, r8d
000000014068d644  488bda               mov      rbx, rdx
000000014068d647  0f8443020000         je       0x14068d890
000000014068d64d  488bca               mov      rcx, rdx
000000014068d650  48897c2460           mov      qword ptr [rsp + 0x60], rdi
000000014068d655  e8869f0f00           call     0x1407875e0
000000014068d65a  4885c0               test     rax, rax
000000014068d65d  740a                 je       0x14068d669
000000014068d65f  83783000             cmp      dword ptr [rax + 0x30], 0
000000014068d663  400f9fc7             setg     dil
000000014068d667  eb03                 jmp      0x14068d66c
000000014068d669  4032ff               xor      dil, dil
000000014068d66c  488b5308             mov      rdx, qword ptr [rbx + 8]
000000014068d670  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068d67a  4803d0               add      rdx, rax
000000014068d67d  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
000000014068d687  48c1ca22             ror      rdx, 0x22
000000014068d68b  448bce               mov      r9d, esi
000000014068d68e  4833d1               xor      rdx, rcx
000000014068d691  400fb6c7             movzx    eax, dil
000000014068d695  83f001               xor      eax, 1
000000014068d698  48c1ca2b             ror      rdx, 0x2b
000000014068d69c  83c002               add      eax, 2
000000014068d69f  488d8bf00d0000       lea      rcx, [rbx + 0xdf0]
000000014068d6a6  448bc6               mov      r8d, esi
000000014068d6a9  89442420             mov      dword ptr [rsp + 0x20], eax
000000014068d6ad  e80ea96500           call     0x140ce7fc0
000000014068d6b2  488bcb               mov      rcx, rbx
000000014068d6b5  e8a68c0f00           call     0x140786360
000000014068d6ba  488bd8               mov      rbx, rax
000000014068d6bd  4885c0               test     rax, rax
000000014068d6c0  0f84c5010000         je       0x14068d88b
000000014068d6c6  4c8d4c2468           lea      r9, [rsp + 0x68]
000000014068d6cb  4c8d442478           lea      r8, [rsp + 0x78]
000000014068d6d0  488d542448           lea      rdx, [rsp + 0x48]
000000014068d6d5  488d4c2440           lea      rcx, [rsp + 0x40]
000000014068d6da  e8a1dc5e00           call     0x140c7b380
000000014068d6df  448b442468           mov      r8d, dword ptr [rsp + 0x68]
000000014068d6e4  8b4c2478             mov      ecx, dword ptr [rsp + 0x78]
000000014068d6e8  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068d6f0  488bf2               mov      rsi, rdx
000000014068d6f3  4823542448           and      rdx, qword ptr [rsp + 0x48]
000000014068d6f8  4823742440           and      rsi, qword ptr [rsp + 0x40]
000000014068d6fd  488bc2               mov      rax, rdx
000000014068d700  48d1e8               shr      rax, 1
000000014068d703  48d3ee               shr      rsi, cl
000000014068d706  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014068d710  4823c1               and      rax, rcx
000000014068d713  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014068d71d  482bd0               sub      rdx, rax
000000014068d720  488bc2               mov      rax, rdx
000000014068d723  4823d1               and      rdx, rcx
000000014068d726  48c1e802             shr      rax, 2
000000014068d72a  4823c1               and      rax, rcx
000000014068d72d  4803c2               add      rax, rdx
000000014068d730  488bc8               mov      rcx, rax
000000014068d733  48c1e904             shr      rcx, 4
000000014068d737  4803c8               add      rcx, rax
000000014068d73a  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068d744  4823c8               and      rcx, rax
000000014068d747  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068d751  480fafc8             imul     rcx, rax
000000014068d755  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014068d75e  48c1e938             shr      rcx, 0x38
000000014068d762  4803c8               add      rcx, rax
000000014068d765  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068d76c  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068d770  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068d77a  48c1ca38             ror      rdx, 0x38
000000014068d77e  488d4c2430           lea      rcx, [rsp + 0x30]
000000014068d783  4803d0               add      rdx, rax
000000014068d786  488b050bbe4e03       mov      rax, qword ptr [rip + 0x34ebe0b]
000000014068d78d  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068d794  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068d79e  4833d0               xor      rdx, rax
000000014068d7a1  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068d7ab  482bd0               sub      rdx, rax
000000014068d7ae  0fb6053ea91b03       movzx    eax, byte ptr [rip + 0x31ba93e]
000000014068d7b5  4833d0               xor      rdx, rax
000000014068d7b8  4889542430           mov      qword ptr [rsp + 0x30], rdx
000000014068d7bd  e87e5cebff           call     0x140543440
000000014068d7c2  7537                 jne      0x14068d7fb
000000014068d7c4  8adb                 mov      bl, bl
000000014068d7c6  c0ee00               shr      dh, 0
000000014068d7c9  7414                 je       0x14068d7df
000000014068d7cb  90                   nop      
000000014068d7cc  90                   nop      
000000014068d7cd  81e91f469abe         sub      ecx, 0xbe9a461f
000000014068d7d3  e8769a0100           call     0x1406a724e
000000014068d7d8  0f8deb970100         jge      0x1406a6fc9
000000014068d7de  e8741c0100           call     0x14069f457
000000014068d7e3  0f8442c10000         je       0x14069992b
000000014068d7e9  e82df40000           call     0x14069cc1b
000000014068d7ee  c6c14f               mov      cl, 0x4f
000000014068d7f1  57                   push     rdi
000000014068d7f2  5d                   pop      rbp
000000014068d7f3  c6c10e               mov      cl, 0xe
000000014068d7f6  4c6988703e7500488b4424 imul     r9, qword ptr [rax + 0x753e70], 0x24448b48
000000014068d801  30f7                 xor      bh, dh
000000014068d803  de488b               fimul    word ptr [rax - 0x75]
000000014068d806  d848c1               fmul     dword ptr [rax - 0x3f]
000000014068d809  e81548c1e3           call     0x1242a2023
000000014068d80e  2b480b               sub      ecx, dword ptr [rax + 0xb]
000000014068d811  d84863               fmul     dword ptr [rax + 0x63]
000000014068d814  c6                   .byte    0xc6
000000014068d815  4823d8               and      rbx, rax
000000014068d818  7471                 je       0x14068d88b
000000014068d81a  4084ff               test     dil, dil
000000014068d81d  7453                 je       0x14068d872
000000014068d81f  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
000000014068d823  83b93420010000       cmp      dword ptr [rcx + 0x12034], 0
000000014068d82a  745f                 je       0x14068d88b
000000014068d82c  48638130200100       movsxd   rax, dword ptr [rcx + 0x12030]
000000014068d833  4869f870040000       imul     rdi, rax, 0x470
000000014068d83a  4881c720040000       add      rdi, 0x420
000000014068d841  4803f9               add      rdi, rcx
000000014068d844  7445                 je       0x14068d88b
000000014068d846  8b4f08               mov      ecx, dword ptr [rdi + 8]
000000014068d849  e812405e00           call     0x140c71860
000000014068d84e  488b8bc0040000       mov      rcx, qword ptr [rbx + 0x4c0]
000000014068d855  4533c9               xor      r9d, r9d
000000014068d858  0f28d0               movaps   xmm2, xmm0
000000014068d85b  488bd7               mov      rdx, rdi
000000014068d85e  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
000000014068d863  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
000000014068d868  4883c450             add      rsp, 0x50
000000014068d86c  5e                   pop      rsi
000000014068d86d  e97edd6100           jmp      0x140cab5f0
000000014068d872  0f108390000000       movups   xmm0, xmmword ptr [rbx + 0x90]
000000014068d879  488d542430           lea      rdx, [rsp + 0x30]
000000014068d87e  488bcb               mov      rcx, rbx
000000014068d881  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
000000014068d886  e8e5151700           call     0x1407fee70
000000014068d88b  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
000000014068d890  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
000000014068d895  4883c450             add      rsp, 0x50
000000014068d899  5e                   pop      rsi
000000014068d89a  c3                   ret      
