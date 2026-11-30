; 0x142cf33b0..0x142cf358b linear .pdata disassembly
0000000142cf33b0  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142cf33b5  57                   push     rdi
0000000142cf33b6  4154                 push     r12
0000000142cf33b8  4156                 push     r14
0000000142cf33ba  4883ec30             sub      rsp, 0x30
0000000142cf33be  4533f6               xor      r14d, r14d
0000000142cf33c1  48896c2450           mov      qword ptr [rsp + 0x50], rbp
0000000142cf33c6  4c8d2533762800       lea      r12, [rip + 0x287633]
0000000142cf33cd  488bd9               mov      rbx, rcx
0000000142cf33d0  4489711c             mov      dword ptr [rcx + 0x1c], r14d
0000000142cf33d4  44397118             cmp      dword ptr [rcx + 0x18], r14d
0000000142cf33d8  7d2c                 jge      0x142cf3406
0000000142cf33da  44897118             mov      dword ptr [rcx + 0x18], r14d
0000000142cf33de  488b4910             mov      rcx, qword ptr [rcx + 0x10]
0000000142cf33e2  e819abfbff           call     0x142cadf00
0000000142cf33e7  8b4b18               mov      ecx, dword ptr [rbx + 0x18]
0000000142cf33ea  4533c9               xor      r9d, r9d
0000000142cf33ed  c1e103               shl      ecx, 3
0000000142cf33f0  4d8bc4               mov      r8, r12
0000000142cf33f3  ba10000000           mov      edx, 0x10
0000000142cf33f8  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cf33fd  e8deaafbff           call     0x142cadee0
0000000142cf3402  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142cf3406  ff0558ea5a01         inc      dword ptr [rip + 0x15aea58]
0000000142cf340c  8b4b0c               mov      ecx, dword ptr [rbx + 0xc]
0000000142cf340f  390d53ea5a01         cmp      dword ptr [rip + 0x15aea53], ecx
0000000142cf3415  0f4f0d4cea5a01       cmovg    ecx, dword ptr [rip + 0x15aea4c]
0000000142cf341c  890d46ea5a01         mov      dword ptr [rip + 0x15aea46], ecx
0000000142cf3422  8b430c               mov      eax, dword ptr [rbx + 0xc]
0000000142cf3425  010541ea5a01         add      dword ptr [rip + 0x15aea41], eax
0000000142cf342b  4863530c             movsxd   rdx, dword ptr [rbx + 0xc]
0000000142cf342f  395324               cmp      dword ptr [rbx + 0x24], edx
0000000142cf3432  8bc2                 mov      eax, edx
0000000142cf3434  488bea               mov      rbp, rdx
0000000142cf3437  0f4f4324             cmovg    eax, dword ptr [rbx + 0x24]
0000000142cf343b  894324               mov      dword ptr [rbx + 0x24], eax
0000000142cf343e  85d2                 test     edx, edx
0000000142cf3440  0f8ed8000000         jle      0x142cf351e
0000000142cf3446  4889742458           mov      qword ptr [rsp + 0x58], rsi
0000000142cf344b  498bf6               mov      rsi, r14
0000000142cf344e  4c897c2460           mov      qword ptr [rsp + 0x60], r15
0000000142cf3453  4c8d3de6d55a01       lea      r15, [rip + 0x15ad5e6]
0000000142cf345a  660f1f440000         nop      word ptr [rax + rax]
0000000142cf3460  488b03               mov      rax, qword ptr [rbx]
0000000142cf3463  8b0cb0               mov      ecx, dword ptr [rax + rsi*4]
0000000142cf3466  894b20               mov      dword ptr [rbx + 0x20], ecx
0000000142cf3469  83f9ff               cmp      ecx, -1
0000000142cf346c  0f8496000000         je       0x142cf3508
0000000142cf3472  8bd1                 mov      edx, ecx
0000000142cf3474  83e103               and      ecx, 3
0000000142cf3477  c1fa02               sar      edx, 2
0000000142cf347a  488d0489             lea      rax, [rcx + rcx*4]
0000000142cf347e  85d2                 test     edx, edx
0000000142cf3480  7814                 js       0x142cf3496
0000000142cf3482  3954c338             cmp      dword ptr [rbx + rax*8 + 0x38], edx
0000000142cf3486  7e0e                 jle      0x142cf3496
0000000142cf3488  4863fa               movsxd   rdi, edx
0000000142cf348b  48c1e706             shl      rdi, 6
0000000142cf348f  48037cc330           add      rdi, qword ptr [rbx + rax*8 + 0x30]
0000000142cf3494  eb18                 jmp      0x142cf34ae
0000000142cf3496  0f280563152900       movaps   xmm0, xmmword ptr [rip + 0x291563]
0000000142cf349d  498bff               mov      rdi, r15
0000000142cf34a0  0f290599d55a01       movaps   xmmword ptr [rip + 0x15ad599], xmm0
0000000142cf34a7  0f2905a2d55a01       movaps   xmmword ptr [rip + 0x15ad5a2], xmm0
0000000142cf34ae  83e901               sub      ecx, 1
0000000142cf34b1  7431                 je       0x142cf34e4
0000000142cf34b3  83e901               sub      ecx, 1
0000000142cf34b6  7405                 je       0x142cf34bd
0000000142cf34b8  83f901               cmp      ecx, 1
0000000142cf34bb  754b                 jne      0x142cf3508
0000000142cf34bd  488d8b80000000       lea      rcx, [rbx + 0x80]
0000000142cf34c4  4c8bc7               mov      r8, rdi
0000000142cf34c7  488bd3               mov      rdx, rbx
0000000142cf34ca  e831f6ffff           call     0x142cf2b00
0000000142cf34cf  488d4b58             lea      rcx, [rbx + 0x58]
0000000142cf34d3  4c8bc7               mov      r8, rdi
0000000142cf34d6  488bd3               mov      rdx, rbx
0000000142cf34d9  e822f6ffff           call     0x142cf2b00
0000000142cf34de  488d4b30             lea      rcx, [rbx + 0x30]
0000000142cf34e2  eb07                 jmp      0x142cf34eb
0000000142cf34e4  488d8b80000000       lea      rcx, [rbx + 0x80]
0000000142cf34eb  4c8bc7               mov      r8, rdi
0000000142cf34ee  488bd3               mov      rdx, rbx
0000000142cf34f1  e80af6ffff           call     0x142cf2b00
0000000142cf34f6  4c8bc7               mov      r8, rdi
0000000142cf34f9  488d8ba8000000       lea      rcx, [rbx + 0xa8]
0000000142cf3500  488bd3               mov      rdx, rbx
0000000142cf3503  e8f8f5ffff           call     0x142cf2b00
0000000142cf3508  48ffc6               inc      rsi
0000000142cf350b  483bf5               cmp      rsi, rbp
0000000142cf350e  0f8c4cffffff         jl       0x142cf3460
0000000142cf3514  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
0000000142cf3519  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000142cf351e  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000142cf3523  4489730c             mov      dword ptr [rbx + 0xc], r14d
0000000142cf3527  44397308             cmp      dword ptr [rbx + 8], r14d
0000000142cf352b  7d2a                 jge      0x142cf3557
0000000142cf352d  488b0b               mov      rcx, qword ptr [rbx]
0000000142cf3530  44897308             mov      dword ptr [rbx + 8], r14d
0000000142cf3534  e8c7a9fbff           call     0x142cadf00
0000000142cf3539  8b4b08               mov      ecx, dword ptr [rbx + 8]
0000000142cf353c  4533c9               xor      r9d, r9d
0000000142cf353f  c1e102               shl      ecx, 2
0000000142cf3542  4d8bc4               mov      r8, r12
0000000142cf3545  ba10000000           mov      edx, 0x10
0000000142cf354a  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cf354f  e88ca9fbff           call     0x142cadee0
0000000142cf3554  488903               mov      qword ptr [rbx], rax
0000000142cf3557  48637b1c             movsxd   rdi, dword ptr [rbx + 0x1c]
0000000142cf355b  4c8d0d2e000000       lea      r9, [rip + 0x2e]
0000000142cf3562  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cf3566  4c8bc7               mov      r8, rdi
0000000142cf3569  488d14f9             lea      rdx, [rcx + rdi*8]
0000000142cf356d  e81eb87bff           call     0x1424aed90
0000000142cf3572  397b28               cmp      dword ptr [rbx + 0x28], edi
0000000142cf3575  0f4f7b28             cmovg    edi, dword ptr [rbx + 0x28]
0000000142cf3579  897b28               mov      dword ptr [rbx + 0x28], edi
0000000142cf357c  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000142cf3581  4883c430             add      rsp, 0x30
0000000142cf3585  415e                 pop      r14
0000000142cf3587  415c                 pop      r12
0000000142cf3589  5f                   pop      rdi
0000000142cf358a  c3                   ret      
