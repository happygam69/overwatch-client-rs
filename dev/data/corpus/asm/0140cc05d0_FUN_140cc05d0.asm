; 0x140cc05d0..0x140cc06f2 linear .pdata disassembly
0000000140cc05d0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140cc05d5  57                   push     rdi
0000000140cc05d6  b8a0f00000           mov      eax, 0xf0a0
0000000140cc05db  e80037a001           call     0x1426c3ce0
0000000140cc05e0  482be0               sub      rsp, rax
0000000140cc05e3  488b055659e002       mov      rax, qword ptr [rip + 0x2e05956]
0000000140cc05ea  4833c4               xor      rax, rsp
0000000140cc05ed  4889842490f00000     mov      qword ptr [rsp + 0xf090], rax
0000000140cc05f5  488bf9               mov      rdi, rcx
0000000140cc05f8  8bc2                 mov      eax, edx
0000000140cc05fa  488b5108             mov      rdx, qword ptr [rcx + 8]
0000000140cc05fe  0f57c0               xorps    xmm0, xmm0
0000000140cc0601  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000140cc060b  f30f11442428         movss    dword ptr [rsp + 0x28], xmm0
0000000140cc0611  4803d1               add      rdx, rcx
0000000140cc0614  89442420             mov      dword ptr [rsp + 0x20], eax
0000000140cc0618  48c1ca22             ror      rdx, 0x22
0000000140cc061c  4c8d8fd0100000       lea      r9, [rdi + 0x10d0]
0000000140cc0623  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000140cc062d  4833d1               xor      rdx, rcx
0000000140cc0630  48b921782cdd67461872 movabs   rcx, 0x72184667dd2c7821
0000000140cc063a  48c1ca2b             ror      rdx, 0x2b
0000000140cc063e  4c8b4228             mov      r8, qword ptr [rdx + 0x28]
0000000140cc0642  4c2bc1               sub      r8, rcx
0000000140cc0645  48b99937f5229b26f38e movabs   rcx, 0x8ef3269b22f53799
0000000140cc064f  4c33c1               xor      r8, rcx
0000000140cc0652  48b9f7bc6eda03141746 movabs   rcx, 0x46171403da6ebcf7
0000000140cc065c  4c2bc1               sub      r8, rcx
0000000140cc065f  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140cc0664  e877910200           call     0x140ce97e0
0000000140cc0669  0f108740110000       movups   xmm0, xmmword ptr [rdi + 0x1140]
0000000140cc0670  488d542430           lea      rdx, [rsp + 0x30]
0000000140cc0675  488bcf               mov      rcx, rdi
0000000140cc0678  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cc067d  e8ce55feff           call     0x140ca5c50
0000000140cc0682  4c8d87d0100000       lea      r8, [rdi + 0x10d0]
0000000140cc0689  488bcf               mov      rcx, rdi
0000000140cc068c  488d542440           lea      rdx, [rsp + 0x40]
0000000140cc0691  e81a6ffeff           call     0x140ca75b0
0000000140cc0696  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000140cc069b  488d542440           lea      rdx, [rsp + 0x40]
0000000140cc06a0  0f58442440           addps    xmm0, xmmword ptr [rsp + 0x40]
0000000140cc06a5  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140cc06ac  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cc06b1  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000140cc06b6  e8f5caff01           call     0x142cbd1b0
0000000140cc06bb  488b07               mov      rax, qword ptr [rdi]
0000000140cc06be  488bcf               mov      rcx, rdi
0000000140cc06c1  ff9098000000         call     qword ptr [rax + 0x98]
0000000140cc06c7  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140cc06cc  e82f950200           call     0x140ce9c00
0000000140cc06d1  488b8c2490f00000     mov      rcx, qword ptr [rsp + 0xf090]
0000000140cc06d9  4833cc               xor      rcx, rsp
0000000140cc06dc  e85f36a001           call     0x1426c3d40
0000000140cc06e1  488b9c24c0f00000     mov      rbx, qword ptr [rsp + 0xf0c0]
0000000140cc06e9  4881c4a0f00000       add      rsp, 0xf0a0
0000000140cc06f0  5f                   pop      rdi
0000000140cc06f1  c3                   ret      
