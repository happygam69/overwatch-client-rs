; 0x142cfef20..0x142cff831 linear .pdata disassembly
0000000142cfef20  4055                 push     rbp
0000000142cfef22  53                   push     rbx
0000000142cfef23  488dac2448e6ffff     lea      rbp, [rsp - 0x19b8]
0000000142cfef2b  b8b81a0000           mov      eax, 0x1ab8
0000000142cfef30  e8ab4d9cff           call     0x1426c3ce0
0000000142cfef35  482be0               sub      rsp, rax
0000000142cfef38  488b050170dc00       mov      rax, qword ptr [rip + 0xdc7001]
0000000142cfef3f  4833c4               xor      rax, rsp
0000000142cfef42  48898540190000       mov      qword ptr [rbp + 0x1940], rax
0000000142cfef49  4889b424e01a0000     mov      qword ptr [rsp + 0x1ae0], rsi
0000000142cfef51  488bda               mov      rbx, rdx
0000000142cfef54  4889bc24b01a0000     mov      qword ptr [rsp + 0x1ab0], rdi
0000000142cfef5c  4c89a424a81a0000     mov      qword ptr [rsp + 0x1aa8], r12
0000000142cfef64  4c89ac24a01a0000     mov      qword ptr [rsp + 0x1aa0], r13
0000000142cfef6c  4c89b424981a0000     mov      qword ptr [rsp + 0x1a98], r14
0000000142cfef74  4533f6               xor      r14d, r14d
0000000142cfef77  4c89bc24901a0000     mov      qword ptr [rsp + 0x1a90], r15
0000000142cfef7f  0f29b424801a0000     movaps   xmmword ptr [rsp + 0x1a80], xmm6
0000000142cfef87  0f29bc24701a0000     movaps   xmmword ptr [rsp + 0x1a70], xmm7
0000000142cfef8f  48894c2438           mov      qword ptr [rsp + 0x38], rcx
0000000142cfef94  488d4da0             lea      rcx, [rbp - 0x60]
0000000142cfef98  440f298424601a0000   movaps   xmmword ptr [rsp + 0x1a60], xmm8
0000000142cfefa1  440f298c24501a0000   movaps   xmmword ptr [rsp + 0x1a50], xmm9
0000000142cfefaa  4889542460           mov      qword ptr [rsp + 0x60], rdx
0000000142cfefaf  4c8975a0             mov      qword ptr [rbp - 0x60], r14
0000000142cfefb3  4c89b5180c0000       mov      qword ptr [rbp + 0xc18], r14
0000000142cfefba  e8f10d0000           call     0x142cffdb0
0000000142cfefbf  488bd3               mov      rdx, rbx
0000000142cfefc2  488d4da0             lea      rcx, [rbp - 0x60]
0000000142cfefc6  e835fcffff           call     0x142cfec00
0000000142cfefcb  84c0                 test     al, al
0000000142cfefcd  7507                 jne      0x142cfefd6
0000000142cfefcf  32db                 xor      bl, bl
0000000142cfefd1  e9bf070000           jmp      0x142cff795
0000000142cfefd6  4c6365c4             movsxd   r12, dword ptr [rbp - 0x3c]
0000000142cfefda  4c8d051fba2700       lea      r8, [rip + 0x27ba1f]
0000000142cfefe1  4169ccb0000000       imul     ecx, r12d, 0xb0
0000000142cfefe8  4533c9               xor      r9d, r9d
0000000142cfefeb  ba10000000           mov      edx, 0x10
0000000142cfeff0  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cfeff5  e8e6eefaff           call     0x142cadee0
0000000142cfeffa  4c8b45e8             mov      r8, qword ptr [rbp - 0x18]
0000000142cfeffe  4c8bf8               mov      r15, rax
0000000142cff001  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cff006  4d85c0               test     r8, r8
0000000142cff009  7442                 je       0x142cff04d
0000000142cff00b  488d90ac000000       lea      rdx, [rax + 0xac]
0000000142cff012  c742fc10000000       mov      dword ptr [rdx - 4], 0x10
0000000142cff019  488d8a74ffffff       lea      rcx, [rdx - 0x8c]
0000000142cff020  48894af4             mov      qword ptr [rdx - 0xc], rcx
0000000142cff024  488d92b0000000       lea      rdx, [rdx + 0xb0]
0000000142cff02b  4c8901               mov      qword ptr [rcx], r8
0000000142cff02e  c78250ffffff01000000 mov      dword ptr [rdx - 0xb0], 1
0000000142cff038  410f104030           movups   xmm0, xmmword ptr [r8 + 0x30]
0000000142cff03d  0f1182a4feffff       movups   xmmword ptr [rdx - 0x15c], xmm0
0000000142cff044  4d8b4020             mov      r8, qword ptr [r8 + 0x20]
0000000142cff048  4d85c0               test     r8, r8
0000000142cff04b  75c5                 jne      0x142cff012
0000000142cff04d  660f6f357be28e00     movdqa   xmm6, xmmword ptr [rip + 0x8ee27b]
0000000142cff055  32c0                 xor      al, al
0000000142cff057  660f6f3d41272800     movdqa   xmm7, xmmword ptr [rip + 0x282741]
0000000142cff05f  4d8bec               mov      r13, r12
0000000142cff062  f3440f100dad174100   movss    xmm9, dword ptr [rip + 0x4117ad]
0000000142cff06b  f3440f100570ba2700   movss    xmm8, dword ptr [rip + 0x27ba70]
0000000142cff074  0f282d45e38e00       movaps   xmm5, xmmword ptr [rip + 0x8ee345]
0000000142cff07b  88442430             mov      byte ptr [rsp + 0x30], al
0000000142cff07f  4489742440           mov      dword ptr [rsp + 0x40], r14d
0000000142cff084  4c89642458           mov      qword ptr [rsp + 0x58], r12
0000000142cff089  0f1f8000000000       nop      dword ptr [rax]
0000000142cff090  0f28df               movaps   xmm3, xmm7
0000000142cff093  498bde               mov      rbx, r14
0000000142cff096  0f57dd               xorps    xmm3, xmm5
0000000142cff099  498bfe               mov      rdi, r14
0000000142cff09c  4d8bce               mov      r9, r14
0000000142cff09f  4585e4               test     r12d, r12d
0000000142cff0a2  0f8ea0000000         jle      0x142cff148
0000000142cff0a8  41bb01000000         mov      r11d, 1
0000000142cff0ae  418bf4               mov      esi, r12d
0000000142cff0b1  4d8d97b0000000       lea      r10, [r15 + 0xb0]
0000000142cff0b8  41837afc00           cmp      dword ptr [r10 - 4], 0
0000000142cff0bd  7472                 je       0x142cff131
0000000142cff0bf  410f10a250ffffff     movups   xmm4, xmmword ptr [r10 - 0xb0]
0000000142cff0c7  498d5101             lea      rdx, [r9 + 1]
0000000142cff0cb  453bdc               cmp      r11d, r12d
0000000142cff0ce  7d61                 jge      0x142cff131
0000000142cff0d0  458bc4               mov      r8d, r12d
0000000142cff0d3  498bca               mov      rcx, r10
0000000142cff0d6  452bc3               sub      r8d, r11d
0000000142cff0d9  0f1f8000000000       nop      dword ptr [rax]
0000000142cff0e0  83b9ac00000000       cmp      dword ptr [rcx + 0xac], 0
0000000142cff0e7  7438                 je       0x142cff121
0000000142cff0e9  0f28d4               movaps   xmm2, xmm4
0000000142cff0ec  0f5911               mulps    xmm2, xmmword ptr [rcx]
0000000142cff0ef  0f28ca               movaps   xmm1, xmm2
0000000142cff0f2  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cff0f6  f30f58d1             addss    xmm2, xmm1
0000000142cff0fa  0f28c1               movaps   xmm0, xmm1
0000000142cff0fd  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cff101  f30f58d0             addss    xmm2, xmm0
0000000142cff105  0f28c3               movaps   xmm0, xmm3
0000000142cff108  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cff10c  0fc2c201             cmpltps  xmm0, xmm2
0000000142cff110  0f50c0               movmskps eax, xmm0
0000000142cff113  83f80f               cmp      eax, 0xf
0000000142cff116  7509                 jne      0x142cff121
0000000142cff118  0f28da               movaps   xmm3, xmm2
0000000142cff11b  498bd9               mov      rbx, r9
0000000142cff11e  488bfa               mov      rdi, rdx
0000000142cff121  48ffc2               inc      rdx
0000000142cff124  4881c1b0000000       add      rcx, 0xb0
0000000142cff12b  4983e801             sub      r8, 1
0000000142cff12f  75af                 jne      0x142cff0e0
0000000142cff131  41ffc3               inc      r11d
0000000142cff134  49ffc1               inc      r9
0000000142cff137  4981c2b0000000       add      r10, 0xb0
0000000142cff13e  4883ee01             sub      rsi, 1
0000000142cff142  0f8570ffffff         jne      0x142cff0b8
0000000142cff148  0fc2de01             cmpltps  xmm3, xmm6
0000000142cff14c  0f50c3               movmskps eax, xmm3
0000000142cff14f  83f80f               cmp      eax, 0xf
0000000142cff152  0f8471020000         je       0x142cff3c9
0000000142cff158  4869f3b0000000       imul     rsi, rbx, 0xb0
0000000142cff15f  4869ffb0000000       imul     rdi, rdi, 0xb0
0000000142cff166  c644243001           mov      byte ptr [rsp + 0x30], 1
0000000142cff16b  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000142cff170  4283bc3fac00000000   cmp      dword ptr [rdi + r15 + 0xac], 0
0000000142cff179  0f8ec7000000         jle      0x142cff246
0000000142cff17f  488d5e20             lea      rbx, [rsi + 0x20]
0000000142cff183  4903df               add      rbx, r15
0000000142cff186  4c8d2d73b82700       lea      r13, [rip + 0x27b873]
0000000142cff18d  33f6                 xor      esi, esi
0000000142cff18f  90                   nop      
0000000142cff190  8b8b88000000         mov      ecx, dword ptr [rbx + 0x88]
0000000142cff196  4e8ba43fa0000000     mov      r12, qword ptr [rdi + r15 + 0xa0]
0000000142cff19e  398b8c000000         cmp      dword ptr [rbx + 0x8c], ecx
0000000142cff1a4  755b                 jne      0x142cff201
0000000142cff1a6  8d0409               lea      eax, [rcx + rcx]
0000000142cff1a9  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cff1ae  c1e104               shl      ecx, 4
0000000142cff1b1  4533c9               xor      r9d, r9d
0000000142cff1b4  4d8bc5               mov      r8, r13
0000000142cff1b7  898388000000         mov      dword ptr [rbx + 0x88], eax
0000000142cff1bd  ba10000000           mov      edx, 0x10
0000000142cff1c2  e819edfaff           call     0x142cadee0
0000000142cff1c7  4c63838c000000       movsxd   r8, dword ptr [rbx + 0x8c]
0000000142cff1ce  488bc8               mov      rcx, rax
0000000142cff1d1  488b9380000000       mov      rdx, qword ptr [rbx + 0x80]
0000000142cff1d8  4c8bf8               mov      r15, rax
0000000142cff1db  49c1e003             shl      r8, 3
0000000142cff1df  e8ccf01f00           call     0x142efe2b0
0000000142cff1e4  488b8b80000000       mov      rcx, qword ptr [rbx + 0x80]
0000000142cff1eb  483bcb               cmp      rcx, rbx
0000000142cff1ee  7405                 je       0x142cff1f5
0000000142cff1f0  e80bedfaff           call     0x142cadf00
0000000142cff1f5  4c89bb80000000       mov      qword ptr [rbx + 0x80], r15
0000000142cff1fc  4c8b7c2450           mov      r15, qword ptr [rsp + 0x50]
0000000142cff201  4a8b0426             mov      rax, qword ptr [rsi + r12]
0000000142cff205  41ffc6               inc      r14d
0000000142cff208  4863938c000000       movsxd   rdx, dword ptr [rbx + 0x8c]
0000000142cff20f  4883c608             add      rsi, 8
0000000142cff213  488b8b80000000       mov      rcx, qword ptr [rbx + 0x80]
0000000142cff21a  488904d1             mov      qword ptr [rcx + rdx*8], rax
0000000142cff21e  ff838c000000         inc      dword ptr [rbx + 0x8c]
0000000142cff224  463bb43fac000000     cmp      r14d, dword ptr [rdi + r15 + 0xac]
0000000142cff22c  0f8c5effffff         jl       0x142cff190
0000000142cff232  4c8b6c2458           mov      r13, qword ptr [rsp + 0x58]
0000000142cff237  0f282d82e18e00       movaps   xmm5, xmmword ptr [rip + 0x8ee182]
0000000142cff23e  458be5               mov      r12d, r13d
0000000142cff241  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142cff246  498d5f20             lea      rbx, [r15 + 0x20]
0000000142cff24a  4803df               add      rbx, rdi
0000000142cff24d  488b8b80000000       mov      rcx, qword ptr [rbx + 0x80]
0000000142cff254  483bcb               cmp      rcx, rbx
0000000142cff257  740c                 je       0x142cff265
0000000142cff259  e8a2ecfaff           call     0x142cadf00
0000000142cff25e  0f282d5be18e00       movaps   xmm5, xmmword ptr [rip + 0x8ee15b]
0000000142cff265  4533f6               xor      r14d, r14d
0000000142cff268  4c89b380000000       mov      qword ptr [rbx + 0x80], r14
0000000142cff26f  4e89b43fa8000000     mov      qword ptr [rdi + r15 + 0xa8], r14
0000000142cff277  428b843eac000000     mov      eax, dword ptr [rsi + r15 + 0xac]
0000000142cff27f  0f28157a572800       movaps   xmm2, xmmword ptr [rip + 0x28577a]
0000000142cff286  85c0                 test     eax, eax
0000000142cff288  7e2e                 jle      0x142cff2b8
0000000142cff28a  4a8b8c3ea0000000     mov      rcx, qword ptr [rsi + r15 + 0xa0]
0000000142cff292  8bd0                 mov      edx, eax
0000000142cff294  0f1f4000             nop      dword ptr [rax]
0000000142cff298  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cff2a0  488b01               mov      rax, qword ptr [rcx]
0000000142cff2a3  4883c108             add      rcx, 8
0000000142cff2a7  0f104050             movups   xmm0, xmmword ptr [rax + 0x50]
0000000142cff2ab  0f594030             mulps    xmm0, xmmword ptr [rax + 0x30]
0000000142cff2af  0f58d0               addps    xmm2, xmm0
0000000142cff2b2  4883ea01             sub      rdx, 1
0000000142cff2b6  75e8                 jne      0x142cff2a0
0000000142cff2b8  0f28da               movaps   xmm3, xmm2
0000000142cff2bb  0f59da               mulps    xmm3, xmm2
0000000142cff2be  0f28cb               movaps   xmm1, xmm3
0000000142cff2c1  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cff2c5  f30f58d9             addss    xmm3, xmm1
0000000142cff2c9  0f28c1               movaps   xmm0, xmm1
0000000142cff2cc  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cff2d0  f30f58d8             addss    xmm3, xmm0
0000000142cff2d4  410f2fd9             comiss   xmm3, xmm9
0000000142cff2d8  0f86a4000000         jbe      0x142cff382
0000000142cff2de  8b4c2440             mov      ecx, dword ptr [rsp + 0x40]
0000000142cff2e2  0f57c9               xorps    xmm1, xmm1
0000000142cff2e5  f30f51db             sqrtss   xmm3, xmm3
0000000142cff2e9  f3410f10c8           movss    xmm1, xmm8
0000000142cff2ee  ffc1                 inc      ecx
0000000142cff2f0  418bc4               mov      eax, r12d
0000000142cff2f3  894c2440             mov      dword ptr [rsp + 0x40], ecx
0000000142cff2f7  410fafc4             imul     eax, r12d
0000000142cff2fb  f30f5ecb             divss    xmm1, xmm3
0000000142cff2ff  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cff303  0f59ca               mulps    xmm1, xmm2
0000000142cff306  420f110c3e           movups   xmmword ptr [rsi + r15], xmm1
0000000142cff30b  3bc8                 cmp      ecx, eax
0000000142cff30d  0f857dfdffff         jne      0x142cff090
0000000142cff313  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142cff318  488d1539e28e00       lea      rdx, [rip + 0x8ee239]
0000000142cff31f  488bcf               mov      rcx, rdi
0000000142cff322  e819f7ffff           call     0x142cfea40
0000000142cff327  4d85ed               test     r13, r13
0000000142cff32a  7e2c                 jle      0x142cff358
0000000142cff32c  498d9fa0000000       lea      rbx, [r15 + 0xa0]
0000000142cff333  488b0b               mov      rcx, qword ptr [rbx]
0000000142cff336  488d4380             lea      rax, [rbx - 0x80]
0000000142cff33a  483bc8               cmp      rcx, rax
0000000142cff33d  7405                 je       0x142cff344
0000000142cff33f  e8bcebfaff           call     0x142cadf00
0000000142cff344  4c8933               mov      qword ptr [rbx], r14
0000000142cff347  4c897308             mov      qword ptr [rbx + 8], r14
0000000142cff34b  4881c3b0000000       add      rbx, 0xb0
0000000142cff352  4983ed01             sub      r13, 1
0000000142cff356  75db                 jne      0x142cff333
0000000142cff358  498bcf               mov      rcx, r15
0000000142cff35b  e8a0ebfaff           call     0x142cadf00
0000000142cff360  488bcf               mov      rcx, rdi
0000000142cff363  488d55a0             lea      rdx, [rbp - 0x60]
0000000142cff367  41b8d00c0000         mov      r8d, 0xcd0
0000000142cff36d  e83eef1f00           call     0x142efe2b0
0000000142cff372  4c8975a0             mov      qword ptr [rbp - 0x60], r14
0000000142cff376  4c89b5180c0000       mov      qword ptr [rbp + 0xc18], r14
0000000142cff37d  e908040000           jmp      0x142cff78a
0000000142cff382  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142cff387  488d1582e18e00       lea      rdx, [rip + 0x8ee182]
0000000142cff38e  488bcf               mov      rcx, rdi
0000000142cff391  e8aaf6ffff           call     0x142cfea40
0000000142cff396  4d85ed               test     r13, r13
0000000142cff399  7ebd                 jle      0x142cff358
0000000142cff39b  498d9fa0000000       lea      rbx, [r15 + 0xa0]
0000000142cff3a2  488b0b               mov      rcx, qword ptr [rbx]
0000000142cff3a5  488d4380             lea      rax, [rbx - 0x80]
0000000142cff3a9  483bc8               cmp      rcx, rax
0000000142cff3ac  7405                 je       0x142cff3b3
0000000142cff3ae  e84debfaff           call     0x142cadf00
0000000142cff3b3  4c8933               mov      qword ptr [rbx], r14
0000000142cff3b6  4c897308             mov      qword ptr [rbx + 8], r14
0000000142cff3ba  4881c3b0000000       add      rbx, 0xb0
0000000142cff3c1  4983ed01             sub      r13, 1
0000000142cff3c5  75db                 jne      0x142cff3a2
0000000142cff3c7  eb8f                 jmp      0x142cff358
0000000142cff3c9  807c243000           cmp      byte ptr [rsp + 0x30], 0
0000000142cff3ce  754b                 jne      0x142cff41b
0000000142cff3d0  4d85ed               test     r13, r13
0000000142cff3d3  7e34                 jle      0x142cff409
0000000142cff3d5  498d9fa0000000       lea      rbx, [r15 + 0xa0]
0000000142cff3dc  0f1f4000             nop      dword ptr [rax]
0000000142cff3e0  488b0b               mov      rcx, qword ptr [rbx]
0000000142cff3e3  488d4380             lea      rax, [rbx - 0x80]
0000000142cff3e7  483bc8               cmp      rcx, rax
0000000142cff3ea  7405                 je       0x142cff3f1
0000000142cff3ec  e80febfaff           call     0x142cadf00
0000000142cff3f1  4c8933               mov      qword ptr [rbx], r14
0000000142cff3f4  48c7430800000000     mov      qword ptr [rbx + 8], 0
0000000142cff3fc  4881c3b0000000       add      rbx, 0xb0
0000000142cff403  4983ed01             sub      r13, 1
0000000142cff407  75d7                 jne      0x142cff3e0
0000000142cff409  498bcf               mov      rcx, r15
0000000142cff40c  e8efeafaff           call     0x142cadf00
0000000142cff411  488b4c2438           mov      rcx, qword ptr [rsp + 0x38]
0000000142cff416  e948ffffff           jmp      0x142cff363
0000000142cff41b  0f28b5200c0000       movaps   xmm6, xmmword ptr [rbp + 0xc20]
0000000142cff422  418bfe               mov      edi, r14d
0000000142cff425  4585e4               test     r12d, r12d
0000000142cff428  0f8ee9020000         jle      0x142cff717
0000000142cff42e  660f6f256a232800     movdqa   xmm4, xmmword ptr [rip + 0x28236a]
0000000142cff436  498d4f10             lea      rcx, [r15 + 0x10]
0000000142cff43a  0f283d8fdf8e00       movaps   xmm7, xmmword ptr [rip + 0x8edf8f]
0000000142cff441  0f57e5               xorps    xmm4, xmm5
0000000142cff444  4d8bce               mov      r9, r14
0000000142cff447  83b99c00000000       cmp      dword ptr [rcx + 0x9c], 0
0000000142cff44e  746b                 je       0x142cff4bb
0000000142cff450  486345b0             movsxd   rax, dword ptr [rbp - 0x50]
0000000142cff454  0f28dc               movaps   xmm3, xmm4
0000000142cff457  0f1121               movups   xmmword ptr [rcx], xmm4
0000000142cff45a  4c8bc0               mov      r8, rax
0000000142cff45d  85c0                 test     eax, eax
0000000142cff45f  7e48                 jle      0x142cff4a9
0000000142cff461  0f1069f0             movups   xmm5, xmmword ptr [rcx - 0x10]
0000000142cff465  498bd6               mov      rdx, r14
0000000142cff468  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cff470  488b45a8             mov      rax, qword ptr [rbp - 0x58]
0000000142cff474  0f10540230           movups   xmm2, xmmword ptr [rdx + rax + 0x30]
0000000142cff479  4883c250             add      rdx, 0x50
0000000142cff47d  0f5cd6               subps    xmm2, xmm6
0000000142cff480  0f59d5               mulps    xmm2, xmm5
0000000142cff483  0f28ca               movaps   xmm1, xmm2
0000000142cff486  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cff48a  f30f58d1             addss    xmm2, xmm1
0000000142cff48e  0f28c1               movaps   xmm0, xmm1
0000000142cff491  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cff495  f30f58d0             addss    xmm2, xmm0
0000000142cff499  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cff49d  0f5fda               maxps    xmm3, xmm2
0000000142cff4a0  0f1119               movups   xmmword ptr [rcx], xmm3
0000000142cff4a3  4983e801             sub      r8, 1
0000000142cff4a7  75c7                 jne      0x142cff470
0000000142cff4a9  0fc2df01             cmpltps  xmm3, xmm7
0000000142cff4ad  0f50c3               movmskps eax, xmm3
0000000142cff4b0  83f80f               cmp      eax, 0xf
0000000142cff4b3  0f8406020000         je       0x142cff6bf
0000000142cff4b9  ffc7                 inc      edi
0000000142cff4bb  49ffc1               inc      r9
0000000142cff4be  4881c1b0000000       add      rcx, 0xb0
0000000142cff4c5  4d3bcd               cmp      r9, r13
0000000142cff4c8  0f8c79ffffff         jl       0x142cff447
0000000142cff4ce  83ff04               cmp      edi, 4
0000000142cff4d1  0f8c40020000         jl       0x142cff717
0000000142cff4d7  8bcf                 mov      ecx, edi
0000000142cff4d9  4c8d0520b52700       lea      r8, [rip + 0x27b520]
0000000142cff4e0  c1e104               shl      ecx, 4
0000000142cff4e3  4533c9               xor      r9d, r9d
0000000142cff4e6  ba10000000           mov      edx, 0x10
0000000142cff4eb  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cff4f0  e8ebe9faff           call     0x142cadee0
0000000142cff4f5  488bf0               mov      rsi, rax
0000000142cff4f8  4d85ed               test     r13, r13
0000000142cff4fb  7e5e                 jle      0x142cff55b
0000000142cff4fd  488bd0               mov      rdx, rax
0000000142cff500  498d4f10             lea      rcx, [r15 + 0x10]
0000000142cff504  4d8bc5               mov      r8, r13
0000000142cff507  83b99c00000000       cmp      dword ptr [rcx + 0x9c], 0
0000000142cff50e  740e                 je       0x142cff51e
0000000142cff510  0f1041f0             movups   xmm0, xmmword ptr [rcx - 0x10]
0000000142cff514  0f5e01               divps    xmm0, xmmword ptr [rcx]
0000000142cff517  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cff51a  4883c210             add      rdx, 0x10
0000000142cff51e  4881c1b0000000       add      rcx, 0xb0
0000000142cff525  4983e801             sub      r8, 1
0000000142cff529  75dc                 jne      0x142cff507
0000000142cff52b  498d9fa0000000       lea      rbx, [r15 + 0xa0]
0000000142cff532  488b0b               mov      rcx, qword ptr [rbx]
0000000142cff535  488d4380             lea      rax, [rbx - 0x80]
0000000142cff539  483bc8               cmp      rcx, rax
0000000142cff53c  7405                 je       0x142cff543
0000000142cff53e  e8bde9faff           call     0x142cadf00
0000000142cff543  4c8933               mov      qword ptr [rbx], r14
0000000142cff546  48c7430800000000     mov      qword ptr [rbx + 8], 0
0000000142cff54e  4881c3b0000000       add      rbx, 0xb0
0000000142cff555  4983ed01             sub      r13, 1
0000000142cff559  75d7                 jne      0x142cff532
0000000142cff55b  498bcf               mov      rcx, r15
0000000142cff55e  e89de9faff           call     0x142cadf00
0000000142cff563  488d8d700c0000       lea      rcx, [rbp + 0xc70]
0000000142cff56a  4c89b5700c0000       mov      qword ptr [rbp + 0xc70], r14
0000000142cff571  4c89b5e8180000       mov      qword ptr [rbp + 0x18e8], r14
0000000142cff578  e833080000           call     0x142cffdb0
0000000142cff57d  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
0000000142cff582  488d542470           lea      rdx, [rsp + 0x70]
0000000142cff587  488d8d700c0000       lea      rcx, [rbp + 0xc70]
0000000142cff58e  410f1006             movups   xmm0, xmmword ptr [r14]
0000000142cff592  410f104e10           movups   xmm1, xmmword ptr [r14 + 0x10]
0000000142cff597  0f11442470           movups   xmmword ptr [rsp + 0x70], xmm0
0000000142cff59c  4889742470           mov      qword ptr [rsp + 0x70], rsi
0000000142cff5a1  410f104620           movups   xmm0, xmmword ptr [r14 + 0x20]
0000000142cff5a6  897c2478             mov      dword ptr [rsp + 0x78], edi
0000000142cff5aa  0f114d80             movups   xmmword ptr [rbp - 0x80], xmm1
0000000142cff5ae  897c247c             mov      dword ptr [rsp + 0x7c], edi
0000000142cff5b2  0f114590             movups   xmmword ptr [rbp - 0x70], xmm0
0000000142cff5b6  e845f6ffff           call     0x142cfec00
0000000142cff5bb  488bce               mov      rcx, rsi
0000000142cff5be  0fb6d8               movzx    ebx, al
0000000142cff5c1  e83ae9faff           call     0x142cadf00
0000000142cff5c6  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
0000000142cff5cb  84db                 test     bl, bl
0000000142cff5cd  0f8488000000         je       0x142cff65b
0000000142cff5d3  4c8d442460           lea      r8, [rsp + 0x60]
0000000142cff5d8  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000142cff5dd  488d95700c0000       lea      rdx, [rbp + 0xc70]
0000000142cff5e4  498bce               mov      rcx, r14
0000000142cff5e7  e854020000           call     0x142cff840
0000000142cff5ec  84c0                 test     al, al
0000000142cff5ee  746b                 je       0x142cff65b
0000000142cff5f0  f30f108d440c0000     movss    xmm1, dword ptr [rbp + 0xc44]
0000000142cff5f8  f30f1025a0164100     movss    xmm4, dword ptr [rip + 0x4116a0]
0000000142cff600  0f28c1               movaps   xmm0, xmm1
0000000142cff603  f3410f1096a40c0000   movss    xmm2, dword ptr [r14 + 0xca4]
0000000142cff60c  f30f59c4             mulss    xmm0, xmm4
0000000142cff610  0f2fd0               comiss   xmm2, xmm0
0000000142cff613  7237                 jb       0x142cff64c
0000000142cff615  f30f101da3a93400     movss    xmm3, dword ptr [rip + 0x34a9a3]
0000000142cff61d  f30f59cb             mulss    xmm1, xmm3
0000000142cff621  0f2fca               comiss   xmm1, xmm2
0000000142cff624  7226                 jb       0x142cff64c
0000000142cff626  f30f108d480c0000     movss    xmm1, dword ptr [rbp + 0xc48]
0000000142cff62e  f3410f1096a80c0000   movss    xmm2, dword ptr [r14 + 0xca8]
0000000142cff637  0f28c1               movaps   xmm0, xmm1
0000000142cff63a  f30f59c4             mulss    xmm0, xmm4
0000000142cff63e  0f2fd0               comiss   xmm2, xmm0
0000000142cff641  7209                 jb       0x142cff64c
0000000142cff643  f30f59cb             mulss    xmm1, xmm3
0000000142cff647  0f2fca               comiss   xmm1, xmm2
0000000142cff64a  7337                 jae      0x142cff683
0000000142cff64c  488d15d5df8e00       lea      rdx, [rip + 0x8edfd5]
0000000142cff653  498bce               mov      rcx, r14
0000000142cff656  e8e5f3ffff           call     0x142cfea40
0000000142cff65b  41b8d00c0000         mov      r8d, 0xcd0
0000000142cff661  488d55a0             lea      rdx, [rbp - 0x60]
0000000142cff665  498bce               mov      rcx, r14
0000000142cff668  e843ec1f00           call     0x142efe2b0
0000000142cff66d  33f6                 xor      esi, esi
0000000142cff66f  488d4da0             lea      rcx, [rbp - 0x60]
0000000142cff673  4889b5180c0000       mov      qword ptr [rbp + 0xc18], rsi
0000000142cff67a  488975a0             mov      qword ptr [rbp - 0x60], rsi
0000000142cff67e  e82d070000           call     0x142cffdb0
0000000142cff683  488b8d700c0000       mov      rcx, qword ptr [rbp + 0xc70]
0000000142cff68a  b301                 mov      bl, 1
0000000142cff68c  4885c9               test     rcx, rcx
0000000142cff68f  7405                 je       0x142cff696
0000000142cff691  e86ae8faff           call     0x142cadf00
0000000142cff696  488b8de8180000       mov      rcx, qword ptr [rbp + 0x18e8]
0000000142cff69d  4885c9               test     rcx, rcx
0000000142cff6a0  0f84ef000000         je       0x142cff795
0000000142cff6a6  488b09               mov      rcx, qword ptr [rcx]
0000000142cff6a9  e852e8faff           call     0x142cadf00
0000000142cff6ae  488b8de8180000       mov      rcx, qword ptr [rbp + 0x18e8]
0000000142cff6b5  e846e8faff           call     0x142cadf00
0000000142cff6ba  e9d6000000           jmp      0x142cff795
0000000142cff6bf  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
0000000142cff6c4  488d15d5de8e00       lea      rdx, [rip + 0x8eded5]
0000000142cff6cb  498bce               mov      rcx, r14
0000000142cff6ce  e86df3ffff           call     0x142cfea40
0000000142cff6d3  33f6                 xor      esi, esi
0000000142cff6d5  4d85ed               test     r13, r13
0000000142cff6d8  0f8e87000000         jle      0x142cff765
0000000142cff6de  498d9fa0000000       lea      rbx, [r15 + 0xa0]
0000000142cff6e5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cff6f0  488b0b               mov      rcx, qword ptr [rbx]
0000000142cff6f3  488d4380             lea      rax, [rbx - 0x80]
0000000142cff6f7  483bc8               cmp      rcx, rax
0000000142cff6fa  7405                 je       0x142cff701
0000000142cff6fc  e8ffe7faff           call     0x142cadf00
0000000142cff701  488933               mov      qword ptr [rbx], rsi
0000000142cff704  48897308             mov      qword ptr [rbx + 8], rsi
0000000142cff708  4881c3b0000000       add      rbx, 0xb0
0000000142cff70f  4983ed01             sub      r13, 1
0000000142cff713  75db                 jne      0x142cff6f0
0000000142cff715  eb4e                 jmp      0x142cff765
0000000142cff717  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
0000000142cff71c  488d15c5de8e00       lea      rdx, [rip + 0x8edec5]
0000000142cff723  498bce               mov      rcx, r14
0000000142cff726  e815f3ffff           call     0x142cfea40
0000000142cff72b  33f6                 xor      esi, esi
0000000142cff72d  4d85ed               test     r13, r13
0000000142cff730  7e33                 jle      0x142cff765
0000000142cff732  498d9fa0000000       lea      rbx, [r15 + 0xa0]
0000000142cff739  0f1f8000000000       nop      dword ptr [rax]
0000000142cff740  488b0b               mov      rcx, qword ptr [rbx]
0000000142cff743  488d4380             lea      rax, [rbx - 0x80]
0000000142cff747  483bc8               cmp      rcx, rax
0000000142cff74a  7405                 je       0x142cff751
0000000142cff74c  e8afe7faff           call     0x142cadf00
0000000142cff751  488933               mov      qword ptr [rbx], rsi
0000000142cff754  48897308             mov      qword ptr [rbx + 8], rsi
0000000142cff758  4881c3b0000000       add      rbx, 0xb0
0000000142cff75f  4983ed01             sub      r13, 1
0000000142cff763  75db                 jne      0x142cff740
0000000142cff765  498bcf               mov      rcx, r15
0000000142cff768  e893e7faff           call     0x142cadf00
0000000142cff76d  41b8d00c0000         mov      r8d, 0xcd0
0000000142cff773  488d55a0             lea      rdx, [rbp - 0x60]
0000000142cff777  498bce               mov      rcx, r14
0000000142cff77a  e831eb1f00           call     0x142efe2b0
0000000142cff77f  4889b5180c0000       mov      qword ptr [rbp + 0xc18], rsi
0000000142cff786  488975a0             mov      qword ptr [rbp - 0x60], rsi
0000000142cff78a  488d4da0             lea      rcx, [rbp - 0x60]
0000000142cff78e  e81d060000           call     0x142cffdb0
0000000142cff793  b301                 mov      bl, 1
0000000142cff795  488b4da0             mov      rcx, qword ptr [rbp - 0x60]
0000000142cff799  440f288c24501a0000   movaps   xmm9, xmmword ptr [rsp + 0x1a50]
0000000142cff7a2  440f288424601a0000   movaps   xmm8, xmmword ptr [rsp + 0x1a60]
0000000142cff7ab  0f28bc24701a0000     movaps   xmm7, xmmword ptr [rsp + 0x1a70]
0000000142cff7b3  0f28b424801a0000     movaps   xmm6, xmmword ptr [rsp + 0x1a80]
0000000142cff7bb  4c8bbc24901a0000     mov      r15, qword ptr [rsp + 0x1a90]
0000000142cff7c3  4c8bb424981a0000     mov      r14, qword ptr [rsp + 0x1a98]
0000000142cff7cb  4c8bac24a01a0000     mov      r13, qword ptr [rsp + 0x1aa0]
0000000142cff7d3  4c8ba424a81a0000     mov      r12, qword ptr [rsp + 0x1aa8]
0000000142cff7db  488bbc24b01a0000     mov      rdi, qword ptr [rsp + 0x1ab0]
0000000142cff7e3  488bb424e01a0000     mov      rsi, qword ptr [rsp + 0x1ae0]
0000000142cff7eb  4885c9               test     rcx, rcx
0000000142cff7ee  7405                 je       0x142cff7f5
0000000142cff7f0  e80be7faff           call     0x142cadf00
0000000142cff7f5  488b8d180c0000       mov      rcx, qword ptr [rbp + 0xc18]
0000000142cff7fc  4885c9               test     rcx, rcx
0000000142cff7ff  7414                 je       0x142cff815
0000000142cff801  488b09               mov      rcx, qword ptr [rcx]
0000000142cff804  e8f7e6faff           call     0x142cadf00
0000000142cff809  488b8d180c0000       mov      rcx, qword ptr [rbp + 0xc18]
0000000142cff810  e8ebe6faff           call     0x142cadf00
0000000142cff815  0fb6c3               movzx    eax, bl
0000000142cff818  488b8d40190000       mov      rcx, qword ptr [rbp + 0x1940]
0000000142cff81f  4833cc               xor      rcx, rsp
0000000142cff822  e819459cff           call     0x1426c3d40
0000000142cff827  4881c4b81a0000       add      rsp, 0x1ab8
0000000142cff82e  5b                   pop      rbx
0000000142cff82f  5d                   pop      rbp
0000000142cff830  c3                   ret      
