; 0x140ca7f30..0x140ca88fd linear .pdata disassembly
0000000140ca7f30  488bc4               mov      rax, rsp
0000000140ca7f33  48895820             mov      qword ptr [rax + 0x20], rbx
0000000140ca7f37  55                   push     rbp
0000000140ca7f38  56                   push     rsi
0000000140ca7f39  57                   push     rdi
0000000140ca7f3a  4154                 push     r12
0000000140ca7f3c  4155                 push     r13
0000000140ca7f3e  4156                 push     r14
0000000140ca7f40  4157                 push     r15
0000000140ca7f42  488d68b8             lea      rbp, [rax - 0x48]
0000000140ca7f46  4881ec10010000       sub      rsp, 0x110
0000000140ca7f4d  0f2970b8             movaps   xmmword ptr [rax - 0x48], xmm6
0000000140ca7f51  0f2978a8             movaps   xmmword ptr [rax - 0x58], xmm7
0000000140ca7f55  488b05e4dfe102       mov      rax, qword ptr [rip + 0x2e1dfe4]
0000000140ca7f5c  4833c4               xor      rax, rsp
0000000140ca7f5f  488945e0             mov      qword ptr [rbp - 0x20], rax
0000000140ca7f63  410f1000             movups   xmm0, xmmword ptr [r8]
0000000140ca7f67  4533f6               xor      r14d, r14d
0000000140ca7f6a  488b9d80000000       mov      rbx, qword ptr [rbp + 0x80]
0000000140ca7f71  498bf0               mov      rsi, r8
0000000140ca7f74  4c8bbd88000000       mov      r15, qword ptr [rbp + 0x88]
0000000140ca7f7b  4c8bea               mov      r13, rdx
0000000140ca7f7e  f30f107d78           movss    xmm7, dword ptr [rbp + 0x78]
0000000140ca7f83  488bf9               mov      rdi, rcx
0000000140ca7f86  0f1102               movups   xmmword ptr [rdx], xmm0
0000000140ca7f89  81a1d0100000fffffdff and      dword ptr [rcx + 0x10d0], 0xfffdffff
0000000140ca7f93  4c894c2440           mov      qword ptr [rsp + 0x40], r9
0000000140ca7f98  4c89442450           mov      qword ptr [rsp + 0x50], r8
0000000140ca7f9d  48895d90             mov      qword ptr [rbp - 0x70], rbx
0000000140ca7fa1  4438b1781a0000       cmp      byte ptr [rcx + 0x1a78], r14b
0000000140ca7fa8  0f84c5000000         je       0x140ca8073
0000000140ca7fae  4438b158060000       cmp      byte ptr [rcx + 0x658], r14b
0000000140ca7fb5  0f84b8000000         je       0x140ca8073
0000000140ca7fbb  8b9198060000         mov      edx, dword ptr [rcx + 0x698]
0000000140ca7fc1  41b401               mov      r12b, 1
0000000140ca7fc4  8bb1e4000000         mov      esi, dword ptr [rcx + 0xe4]
0000000140ca7fca  418bde               mov      ebx, r14d
0000000140ca7fcd  85d2                 test     edx, edx
0000000140ca7fcf  0f8e93000000         jle      0x140ca8068
0000000140ca7fd5  4c8b8190060000       mov      r8, qword ptr [rcx + 0x690]
0000000140ca7fdc  0f1f4000             nop      dword ptr [rax]
0000000140ca7fe0  4863c3               movsxd   rax, ebx
0000000140ca7fe3  488d0440             lea      rax, [rax + rax*2]
0000000140ca7fe7  48c1e004             shl      rax, 4
0000000140ca7feb  4903c0               add      rax, r8
0000000140ca7fee  3b701c               cmp      esi, dword ptr [rax + 0x1c]
0000000140ca7ff1  7205                 jb       0x140ca7ff8
0000000140ca7ff3  3b7020               cmp      esi, dword ptr [rax + 0x20]
0000000140ca7ff6  7211                 jb       0x140ca8009
0000000140ca7ff8  ffc3                 inc      ebx
0000000140ca7ffa  3bda                 cmp      ebx, edx
0000000140ca7ffc  7ce2                 jl       0x140ca7fe0
0000000140ca7ffe  488b5d90             mov      rbx, qword ptr [rbp - 0x70]
0000000140ca8002  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140ca8007  eb6d                 jmp      0x140ca8076
0000000140ca8009  4885c0               test     rax, rax
0000000140ca800c  745a                 je       0x140ca8068
0000000140ca800e  6690                 nop      
0000000140ca8010  488b4828             mov      rcx, qword ptr [rax + 0x28]
0000000140ca8014  488b01               mov      rax, qword ptr [rcx]
0000000140ca8017  ff5078               call     qword ptr [rax + 0x78]
0000000140ca801a  8b9798060000         mov      edx, dword ptr [rdi + 0x698]
0000000140ca8020  ffc3                 inc      ebx
0000000140ca8022  4422e0               and      r12b, al
0000000140ca8025  3bda                 cmp      ebx, edx
0000000140ca8027  7d3a                 jge      0x140ca8063
0000000140ca8029  4c8b8790060000       mov      r8, qword ptr [rdi + 0x690]
0000000140ca8030  4863c3               movsxd   rax, ebx
0000000140ca8033  488d0440             lea      rax, [rax + rax*2]
0000000140ca8037  48c1e004             shl      rax, 4
0000000140ca803b  4903c0               add      rax, r8
0000000140ca803e  3b701c               cmp      esi, dword ptr [rax + 0x1c]
0000000140ca8041  7205                 jb       0x140ca8048
0000000140ca8043  3b7020               cmp      esi, dword ptr [rax + 0x20]
0000000140ca8046  7216                 jb       0x140ca805e
0000000140ca8048  ffc3                 inc      ebx
0000000140ca804a  3bda                 cmp      ebx, edx
0000000140ca804c  7ce2                 jl       0x140ca8030
0000000140ca804e  4c8b4c2440           mov      r9, qword ptr [rsp + 0x40]
0000000140ca8053  488b5d90             mov      rbx, qword ptr [rbp - 0x70]
0000000140ca8057  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140ca805c  eb18                 jmp      0x140ca8076
0000000140ca805e  4885c0               test     rax, rax
0000000140ca8061  75ad                 jne      0x140ca8010
0000000140ca8063  4c8b4c2440           mov      r9, qword ptr [rsp + 0x40]
0000000140ca8068  488b5d90             mov      rbx, qword ptr [rbp - 0x70]
0000000140ca806c  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140ca8071  eb03                 jmp      0x140ca8076
0000000140ca8073  4532e4               xor      r12b, r12b
0000000140ca8076  0f28f7               movaps   xmm6, xmm7
0000000140ca8079  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140ca8083  0fc6f600             shufps   xmm6, xmm6, 0
0000000140ca8087  48ba0d1708b33c9e37e1 movabs   rdx, 0xe1379e3cb308170d
0000000140ca8091  4584e4               test     r12b, r12b
0000000140ca8094  0f8441070000         je       0x140ca87db
0000000140ca809a  f30f104570           movss    xmm0, dword ptr [rbp + 0x70]
0000000140ca809f  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000140ca80a3  0fc6c000             shufps   xmm0, xmm0, 0
0000000140ca80a7  4803c8               add      rcx, rax
0000000140ca80aa  0f5987c0000000       mulps    xmm0, xmmword ptr [rdi + 0xc0]
0000000140ca80b1  48c1c922             ror      rcx, 0x22
0000000140ca80b5  4833ca               xor      rcx, rdx
0000000140ca80b8  b25d                 mov      dl, 0x5d
0000000140ca80ba  48c1c92b             ror      rcx, 0x2b
0000000140ca80be  0f5806               addps    xmm0, xmmword ptr [rsi]
0000000140ca80c1  0f59c6               mulps    xmm0, xmm6
0000000140ca80c4  410f5801             addps    xmm0, xmmword ptr [r9]
0000000140ca80c8  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000140ca80cc  e8af56fb00           call     0x141c5d780
0000000140ca80d1  49bc3333333333333333 movabs   r12, 0x3333333333333333
0000000140ca80db  84c0                 test     al, al
0000000140ca80dd  0f84de010000         je       0x140ca82c1
0000000140ca80e3  488d542470           lea      rdx, [rsp + 0x70]
0000000140ca80e8  488d8fd0100000       lea      rcx, [rdi + 0x10d0]
0000000140ca80ef  e87c65ffff           call     0x140c9e670
0000000140ca80f4  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140ca80f8  4c8d4c2430           lea      r9, [rsp + 0x30]
0000000140ca80fd  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140ca8107  4c8d442434           lea      r8, [rsp + 0x34]
0000000140ca810c  4803d8               add      rbx, rax
0000000140ca810f  488d542468           lea      rdx, [rsp + 0x68]
0000000140ca8114  48c1cb22             ror      rbx, 0x22
0000000140ca8118  488d4c2460           lea      rcx, [rsp + 0x60]
0000000140ca811d  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140ca8127  4833d8               xor      rbx, rax
0000000140ca812a  48c1cb2b             ror      rbx, 0x2b
0000000140ca812e  e8dd4e0a00           call     0x140d4d010
0000000140ca8133  448b442430           mov      r8d, dword ptr [rsp + 0x30]
0000000140ca8138  8b4c2434             mov      ecx, dword ptr [rsp + 0x34]
0000000140ca813c  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140ca8144  488bf2               mov      rsi, rdx
0000000140ca8147  4823542468           and      rdx, qword ptr [rsp + 0x68]
0000000140ca814c  4823742460           and      rsi, qword ptr [rsp + 0x60]
0000000140ca8151  488bc2               mov      rax, rdx
0000000140ca8154  48d1e8               shr      rax, 1
0000000140ca8157  48d3ee               shr      rsi, cl
0000000140ca815a  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140ca8164  4823c1               and      rax, rcx
0000000140ca8167  482bd0               sub      rdx, rax
0000000140ca816a  488bc2               mov      rax, rdx
0000000140ca816d  4923d4               and      rdx, r12
0000000140ca8170  48c1e802             shr      rax, 2
0000000140ca8174  4923c4               and      rax, r12
0000000140ca8177  4803c2               add      rax, rdx
0000000140ca817a  488bc8               mov      rcx, rax
0000000140ca817d  48c1e904             shr      rcx, 4
0000000140ca8181  4803c8               add      rcx, rax
0000000140ca8184  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140ca818e  4823c8               and      rcx, rax
0000000140ca8191  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140ca819b  480fafc8             imul     rcx, rax
0000000140ca819f  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140ca81a8  48c1e938             shr      rcx, 0x38
0000000140ca81ac  4803c8               add      rcx, rax
0000000140ca81af  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140ca81b6  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140ca81ba  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140ca81c4  48c1ca38             ror      rdx, 0x38
0000000140ca81c8  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140ca81cd  4803d0               add      rdx, rax
0000000140ca81d0  488b05c113ed02       mov      rax, qword ptr [rip + 0x2ed13c1]
0000000140ca81d7  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140ca81de  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140ca81e8  4833d0               xor      rdx, rax
0000000140ca81eb  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140ca81f5  482bd0               sub      rdx, rax
0000000140ca81f8  0fb605f4feb902       movzx    eax, byte ptr [rip + 0x2b9fef4]
0000000140ca81ff  4833d0               xor      rdx, rax
0000000140ca8202  4889542440           mov      qword ptr [rsp + 0x40], rdx
0000000140ca8207  e834b289ff           call     0x140543440
0000000140ca820c  0f1f4000             nop      dword ptr [rax]
0000000140ca8210  7d11                 jge      0x140ca8223
0000000140ca8212  c0e900               shr      cl, 0
0000000140ca8215  7c07                 jl       0x140ca821e
0000000140ca8217  90                   nop      
0000000140ca8218  90                   nop      
0000000140ca8219  80c656               add      dh, 0x56
0000000140ca821c  68827c2b6e           push     0x6e2b7c82
0000000140ca8221  81c2907d2389         add      edx, 0x89237d90
0000000140ca8227  81eae186fa03         sub      edx, 0x3fa86e1
0000000140ca822d  e8a6760100           call     0x140cbf8d8
0000000140ca8232  81c28d2fbd98         add      edx, 0x98bd2f8d
0000000140ca8238  e8ee7f0000           call     0x140cb022b
0000000140ca823d  81c723417d08         add      edi, 0x87d4123
0000000140ca8243  83c3dc               add      ebx, -0x24
0000000140ca8246  69af8d7df6488b442440 imul     ebp, dword ptr [rdi + 0x48f67d8d], 0x4024448b
0000000140ca8250  4c8d4da0             lea      r9, [rbp - 0x60]
0000000140ca8254  488b5d90             mov      rbx, qword ptr [rbp - 0x70]
0000000140ca8258  4c8d442470           lea      r8, [rsp + 0x70]
0000000140ca825d  488bc8               mov      rcx, rax
0000000140ca8260  f7de                 neg      esi
0000000140ca8262  48c1e12b             shl      rcx, 0x2b
0000000140ca8266  48c1e815             shr      rax, 0x15
0000000140ca826a  0fb69398000000       movzx    edx, byte ptr [rbx + 0x98]
0000000140ca8271  480bc8               or       rcx, rax
0000000140ca8274  4863c6               movsxd   rax, esi
0000000140ca8277  4823c8               and      rcx, rax
0000000140ca827a  4439b158380000       cmp      dword ptr [rcx + 0x3858], r14d
0000000140ca8281  488bcf               mov      rcx, rdi
0000000140ca8284  0f9ec0               setle    al
0000000140ca8287  88442420             mov      byte ptr [rsp + 0x20], al
0000000140ca828b  e8b0990000           call     0x140cb1c40
0000000140ca8290  488d542438           lea      rdx, [rsp + 0x38]
0000000140ca8295  c74424380100ffff     mov      dword ptr [rsp + 0x38], 0xffff0001
0000000140ca829d  488bcf               mov      rcx, rdi
0000000140ca82a0  66448974243c         mov      word ptr [rsp + 0x3c], r14w
0000000140ca82a6  e8f5f10000           call     0x140cb74a0
0000000140ca82ab  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140ca82b2  488d542438           lea      rdx, [rsp + 0x38]
0000000140ca82b7  e8c44e0102           call     0x142cbd180
0000000140ca82bc  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140ca82c1  443835d888d002       cmp      byte ptr [rip + 0x2d088d8], r14b
0000000140ca82c8  0f2845a0             movaps   xmm0, xmmword ptr [rbp - 0x60]
0000000140ca82cc  8b8394000000         mov      eax, dword ptr [rbx + 0x94]
0000000140ca82d2  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000140ca82d6  f30f1005deabbc02     movss    xmm0, dword ptr [rip + 0x2bcabde]
0000000140ca82de  f30f598728060000     mulss    xmm0, dword ptr [rdi + 0x628]
0000000140ca82e6  f30f117dc0           movss    dword ptr [rbp - 0x40], xmm7
0000000140ca82eb  f30f59c7             mulss    xmm0, xmm7
0000000140ca82ef  f30f1145c4           movss    dword ptr [rbp - 0x3c], xmm0
0000000140ca82f4  740b                 je       0x140ca8301
0000000140ca82f6  8b8f881a0000         mov      ecx, dword ptr [rdi + 0x1a88]
0000000140ca82fc  3bc8                 cmp      ecx, eax
0000000140ca82fe  0f4cc1               cmovl    eax, ecx
0000000140ca8301  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140ca8308  4c8d45b0             lea      r8, [rbp - 0x50]
0000000140ca830c  8945cc               mov      dword ptr [rbp - 0x34], eax
0000000140ca830f  498bd7               mov      rdx, r15
0000000140ca8312  0fb6839a000000       movzx    eax, byte ptr [rbx + 0x9a]
0000000140ca8319  8845d0               mov      byte ptr [rbp - 0x30], al
0000000140ca831c  c745c80ad7a33b       mov      dword ptr [rbp - 0x38], 0x3ba3d70a
0000000140ca8323  e8b84b0102           call     0x142cbcee0
0000000140ca8328  4438357188d002       cmp      byte ptr [rip + 0x2d08871], r14b
0000000140ca832f  7443                 je       0x140ca8374
0000000140ca8331  6b45cc64             imul     eax, dword ptr [rbp - 0x34], 0x64
0000000140ca8335  b9f4010000           mov      ecx, 0x1f4
0000000140ca833a  3bc1                 cmp      eax, ecx
0000000140ca833c  0f4fc1               cmovg    eax, ecx
0000000140ca833f  41398740060000       cmp      dword ptr [r15 + 0x640], eax
0000000140ca8346  8b87881a0000         mov      eax, dword ptr [rdi + 0x1a88]
0000000140ca834c  7e14                 jle      0x140ca8362
0000000140ca834e  99                   cdq      
0000000140ca834f  2bc2                 sub      eax, edx
0000000140ca8351  d1f8                 sar      eax, 1
0000000140ca8353  3b056f88d002         cmp      eax, dword ptr [rip + 0x2d0886f]
0000000140ca8359  0f4c056888d002       cmovl    eax, dword ptr [rip + 0x2d08868]
0000000140ca8360  eb0c                 jmp      0x140ca836e
0000000140ca8362  03c0                 add      eax, eax
0000000140ca8364  b914000000           mov      ecx, 0x14
0000000140ca8369  3bc1                 cmp      eax, ecx
0000000140ca836b  0f4fc1               cmovg    eax, ecx
0000000140ca836e  8987881a0000         mov      dword ptr [rdi + 0x1a88], eax
0000000140ca8374  410f108720060000     movups   xmm0, xmmword ptr [r15 + 0x620]
0000000140ca837c  488d542470           lea      rdx, [rsp + 0x70]
0000000140ca8381  0f100e               movups   xmm1, xmmword ptr [rsi]
0000000140ca8384  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140ca838b  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000140ca838f  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000140ca8394  e877490102           call     0x142cbcd10
0000000140ca8399  410f114500           movups   xmmword ptr [r13], xmm0
0000000140ca839e  4d63a70c020000       movsxd   r12, dword ptr [r15 + 0x20c]
0000000140ca83a5  4585e4               test     r12d, r12d
0000000140ca83a8  0f8e59040000         jle      0x140ca8807
0000000140ca83ae  818fd010000000000200 or       dword ptr [rdi + 0x10d0], 0x20000
0000000140ca83b8  0f107340             movups   xmm6, xmmword ptr [rbx + 0x40]
0000000140ca83bc  0f28d6               movaps   xmm2, xmm6
0000000140ca83bf  0f28c6               movaps   xmm0, xmm6
0000000140ca83c2  0fc6d655             shufps   xmm2, xmm6, 0x55
0000000140ca83c6  0f28ce               movaps   xmm1, xmm6
0000000140ca83c9  f30f59d2             mulss    xmm2, xmm2
0000000140ca83cd  f30f59c6             mulss    xmm0, xmm6
0000000140ca83d1  0fc6ceaa             shufps   xmm1, xmm6, 0xaa
0000000140ca83d5  f30f59c9             mulss    xmm1, xmm1
0000000140ca83d9  f30f58d0             addss    xmm2, xmm0
0000000140ca83dd  f30f58d1             addss    xmm2, xmm1
0000000140ca83e1  0f2f15e8262d02       comiss   xmm2, dword ptr [rip + 0x22d26e8]
0000000140ca83e8  7235                 jb       0x140ca841f
0000000140ca83ea  0f28da               movaps   xmm3, xmm2
0000000140ca83ed  0f28156c7a4602       movaps   xmm2, xmmword ptr [rip + 0x2467a6c]
0000000140ca83f4  0fc6db00             shufps   xmm3, xmm3, 0
0000000140ca83f8  0f52cb               rsqrtps  xmm1, xmm3
0000000140ca83fb  0f28c1               movaps   xmm0, xmm1
0000000140ca83fe  0f59c1               mulps    xmm0, xmm1
0000000140ca8401  0f590d787a4602       mulps    xmm1, xmmword ptr [rip + 0x2467a78]
0000000140ca8408  0f59c3               mulps    xmm0, xmm3
0000000140ca840b  0f5cd0               subps    xmm2, xmm0
0000000140ca840e  0f57c0               xorps    xmm0, xmm0
0000000140ca8411  0f59d1               mulps    xmm2, xmm1
0000000140ca8414  0f59f2               mulps    xmm6, xmm2
0000000140ca8417  0f59d3               mulps    xmm2, xmm3
0000000140ca841a  0f2fd0               comiss   xmm2, xmm0
0000000140ca841d  7307                 jae      0x140ca8426
0000000140ca841f  0f2835aa495e02       movaps   xmm6, xmmword ptr [rip + 0x25e49aa]
0000000140ca8426  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140ca842a  4c8d4c2434           lea      r9, [rsp + 0x34]
0000000140ca842f  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140ca8439  4c8d442430           lea      r8, [rsp + 0x30]
0000000140ca843e  4803d8               add      rbx, rax
0000000140ca8441  488d542460           lea      rdx, [rsp + 0x60]
0000000140ca8446  48c1cb22             ror      rbx, 0x22
0000000140ca844a  488d4c2468           lea      rcx, [rsp + 0x68]
0000000140ca844f  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140ca8459  4833d8               xor      rbx, rax
0000000140ca845c  48c1cb2b             ror      rbx, 0x2b
0000000140ca8460  e8db212500           call     0x140efa640
0000000140ca8465  448b442434           mov      r8d, dword ptr [rsp + 0x34]
0000000140ca846a  8b4c2430             mov      ecx, dword ptr [rsp + 0x30]
0000000140ca846e  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140ca8476  488bf2               mov      rsi, rdx
0000000140ca8479  4823542460           and      rdx, qword ptr [rsp + 0x60]
0000000140ca847e  4823742468           and      rsi, qword ptr [rsp + 0x68]
0000000140ca8483  488bc2               mov      rax, rdx
0000000140ca8486  48d1e8               shr      rax, 1
0000000140ca8489  48d3ee               shr      rsi, cl
0000000140ca848c  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140ca8496  4823c1               and      rax, rcx
0000000140ca8499  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140ca84a3  482bd0               sub      rdx, rax
0000000140ca84a6  488bc2               mov      rax, rdx
0000000140ca84a9  4823d1               and      rdx, rcx
0000000140ca84ac  48c1e802             shr      rax, 2
0000000140ca84b0  4823c1               and      rax, rcx
0000000140ca84b3  4803c2               add      rax, rdx
0000000140ca84b6  488bc8               mov      rcx, rax
0000000140ca84b9  48c1e904             shr      rcx, 4
0000000140ca84bd  4803c8               add      rcx, rax
0000000140ca84c0  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140ca84ca  4823c8               and      rcx, rax
0000000140ca84cd  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140ca84d7  480fafc8             imul     rcx, rax
0000000140ca84db  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140ca84e4  48c1e938             shr      rcx, 0x38
0000000140ca84e8  4803c8               add      rcx, rax
0000000140ca84eb  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140ca84f2  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140ca84f6  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140ca8500  48c1ca38             ror      rdx, 0x38
0000000140ca8504  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140ca8509  4803d0               add      rdx, rax
0000000140ca850c  488b058510ed02       mov      rax, qword ptr [rip + 0x2ed1085]
0000000140ca8513  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140ca851a  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140ca8524  4833d0               xor      rdx, rax
0000000140ca8527  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140ca8531  482bd0               sub      rdx, rax
0000000140ca8534  0fb605b8fbb902       movzx    eax, byte ptr [rip + 0x2b9fbb8]
0000000140ca853b  4833d0               xor      rdx, rax
0000000140ca853e  4889542450           mov      qword ptr [rsp + 0x50], rdx
0000000140ca8543  e8f8ae89ff           call     0x140543440
0000000140ca8548  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140ca8550  730b                 jae      0x140ca855d
0000000140ca8552  c0f700               sal      bh, 0
0000000140ca8555  7211                 jb       0x140ca8568
0000000140ca8557  90                   nop      
0000000140ca8558  90                   nop      
0000000140ca8559  6690                 nop      
0000000140ca855b  0f8673280100         jbe      0x140cbadd4
0000000140ca8561  c6c07e               mov      al, 0x7e
0000000140ca8564  0f31                 rdtsc    
0000000140ca8566  c7c38ad2721f         mov      ebx, 0x1f72d28a
0000000140ca856c  7eaa                 jle      0x140ca8518
0000000140ca856e  6a1a                 push     0x1a
0000000140ca8570  80c561               add      ch, 0x61
0000000140ca8573  f6d8                 neg      al
0000000140ca8575  54                   push     rsp
0000000140ca8576  80c0b8               add      al, 0xb8
0000000140ca8579  0f31                 rdtsc    
0000000140ca857b  80c348               add      bl, 0x48
0000000140ca857e  c6c6c8               mov      dh, 0xc8
0000000140ca8581  c6c6e3               mov      dh, 0xe3
0000000140ca8584  6983ee907301f3488b44 imul     eax, dword ptr [rbx + 0x17390ee], 0x448b48f3
0000000140ca858e  2450                 and      al, 0x50
0000000140ca8590  f7de                 neg      esi
0000000140ca8592  488bd8               mov      rbx, rax
0000000140ca8595  48c1e815             shr      rax, 0x15
0000000140ca8599  48c1e32b             shl      rbx, 0x2b
0000000140ca859d  480bd8               or       rbx, rax
0000000140ca85a0  4863c6               movsxd   rax, esi
0000000140ca85a3  4823d8               and      rbx, rax
0000000140ca85a6  0f8497000000         je       0x140ca8643
0000000140ca85ac  418bf4               mov      esi, r12d
0000000140ca85af  90                   nop      
0000000140ca85b0  498b8700020000       mov      rax, qword ptr [r15 + 0x200]
0000000140ca85b7  4c8d4c2470           lea      r9, [rsp + 0x70]
0000000140ca85bc  0f57d2               xorps    xmm2, xmm2
0000000140ca85bf  4c8d442450           lea      r8, [rsp + 0x50]
0000000140ca85c4  488bcb               mov      rcx, rbx
0000000140ca85c7  410f100c06           movups   xmm1, xmmword ptr [r14 + rax]
0000000140ca85cc  0f59ce               mulps    xmm1, xmm6
0000000140ca85cf  0f28d9               movaps   xmm3, xmm1
0000000140ca85d2  0f28c1               movaps   xmm0, xmm1
0000000140ca85d5  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000140ca85d9  0fc6d900             shufps   xmm3, xmm1, 0
0000000140ca85dd  0f58d8               addps    xmm3, xmm0
0000000140ca85e0  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140ca85e4  0f58d9               addps    xmm3, xmm1
0000000140ca85e7  0f284d80             movaps   xmm1, xmmword ptr [rbp - 0x80]
0000000140ca85eb  0f294c2450           movaps   xmmword ptr [rsp + 0x50], xmm1
0000000140ca85f0  f30f10d3             movss    xmm2, xmm3
0000000140ca85f4  f30f5d97b8190000     minss    xmm2, dword ptr [rdi + 0x19b8]
0000000140ca85fc  f30f1197b8190000     movss    dword ptr [rdi + 0x19b8], xmm2
0000000140ca8604  410f104500           movups   xmm0, xmmword ptr [r13]
0000000140ca8609  498b9700020000       mov      rdx, qword ptr [r15 + 0x200]
0000000140ca8610  488b03               mov      rax, qword ptr [rbx]
0000000140ca8613  4883c214             add      rdx, 0x14
0000000140ca8617  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000140ca861c  4903d6               add      rdx, r14
0000000140ca861f  f30f10874c060000     movss    xmm0, dword ptr [rdi + 0x64c]
0000000140ca8627  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000140ca862d  ff5040               call     qword ptr [rax + 0x40]
0000000140ca8630  4983c620             add      r14, 0x20
0000000140ca8634  4883ee01             sub      rsi, 1
0000000140ca8638  0f8572ffffff         jne      0x140ca85b0
0000000140ca863e  e9c4010000           jmp      0x140ca8807
0000000140ca8643  498bd4               mov      rdx, r12
0000000140ca8646  4983fc04             cmp      r12, 4
0000000140ca864a  0f8c25010000         jl       0x140ca8775
0000000140ca8650  f30f10a7b8190000     movss    xmm4, dword ptr [rdi + 0x19b8]
0000000140ca8658  498d4c24fc           lea      rcx, [r12 - 4]
0000000140ca865d  48c1e902             shr      rcx, 2
0000000140ca8661  4d8bc6               mov      r8, r14
0000000140ca8664  48ffc1               inc      rcx
0000000140ca8667  4c8d348d00000000     lea      r14, [rcx*4]
0000000140ca866f  90                   nop      
0000000140ca8670  498b8700020000       mov      rax, qword ptr [r15 + 0x200]
0000000140ca8677  0f57db               xorps    xmm3, xmm3
0000000140ca867a  410f100c00           movups   xmm1, xmmword ptr [r8 + rax]
0000000140ca867f  0f59ce               mulps    xmm1, xmm6
0000000140ca8682  0f28d1               movaps   xmm2, xmm1
0000000140ca8685  0f28c1               movaps   xmm0, xmm1
0000000140ca8688  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140ca868c  0fc6c100             shufps   xmm0, xmm1, 0
0000000140ca8690  0f58d0               addps    xmm2, xmm0
0000000140ca8693  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140ca8697  0f28c4               movaps   xmm0, xmm4
0000000140ca869a  0f58d1               addps    xmm2, xmm1
0000000140ca869d  f30f10da             movss    xmm3, xmm2
0000000140ca86a1  f30f5ddc             minss    xmm3, xmm4
0000000140ca86a5  0f57e4               xorps    xmm4, xmm4
0000000140ca86a8  f30f119fb8190000     movss    dword ptr [rdi + 0x19b8], xmm3
0000000140ca86b0  498b8700020000       mov      rax, qword ptr [r15 + 0x200]
0000000140ca86b7  410f104c0020         movups   xmm1, xmmword ptr [r8 + rax + 0x20]
0000000140ca86bd  0f59ce               mulps    xmm1, xmm6
0000000140ca86c0  0f28d1               movaps   xmm2, xmm1
0000000140ca86c3  0f28c1               movaps   xmm0, xmm1
0000000140ca86c6  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140ca86ca  0fc6c100             shufps   xmm0, xmm1, 0
0000000140ca86ce  0f58d0               addps    xmm2, xmm0
0000000140ca86d1  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140ca86d5  0f28c3               movaps   xmm0, xmm3
0000000140ca86d8  0f58d1               addps    xmm2, xmm1
0000000140ca86db  f30f10e2             movss    xmm4, xmm2
0000000140ca86df  f30f5de3             minss    xmm4, xmm3
0000000140ca86e3  0f57db               xorps    xmm3, xmm3
0000000140ca86e6  f30f11a7b8190000     movss    dword ptr [rdi + 0x19b8], xmm4
0000000140ca86ee  498b8700020000       mov      rax, qword ptr [r15 + 0x200]
0000000140ca86f5  410f104c0040         movups   xmm1, xmmword ptr [r8 + rax + 0x40]
0000000140ca86fb  0f59ce               mulps    xmm1, xmm6
0000000140ca86fe  0f28d1               movaps   xmm2, xmm1
0000000140ca8701  0f28c1               movaps   xmm0, xmm1
0000000140ca8704  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140ca8708  0fc6c100             shufps   xmm0, xmm1, 0
0000000140ca870c  0f58d0               addps    xmm2, xmm0
0000000140ca870f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140ca8713  0f28c4               movaps   xmm0, xmm4
0000000140ca8716  0f58d1               addps    xmm2, xmm1
0000000140ca8719  f30f10da             movss    xmm3, xmm2
0000000140ca871d  f30f5ddc             minss    xmm3, xmm4
0000000140ca8721  0f57e4               xorps    xmm4, xmm4
0000000140ca8724  f30f119fb8190000     movss    dword ptr [rdi + 0x19b8], xmm3
0000000140ca872c  498b8700020000       mov      rax, qword ptr [r15 + 0x200]
0000000140ca8733  410f104c0060         movups   xmm1, xmmword ptr [r8 + rax + 0x60]
0000000140ca8739  4983e880             sub      r8, -0x80
0000000140ca873d  0f59ce               mulps    xmm1, xmm6
0000000140ca8740  0f28d1               movaps   xmm2, xmm1
0000000140ca8743  0f28c1               movaps   xmm0, xmm1
0000000140ca8746  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140ca874a  0fc6c100             shufps   xmm0, xmm1, 0
0000000140ca874e  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140ca8752  0f58d0               addps    xmm2, xmm0
0000000140ca8755  0f28c3               movaps   xmm0, xmm3
0000000140ca8758  0f58d1               addps    xmm2, xmm1
0000000140ca875b  f30f10e2             movss    xmm4, xmm2
0000000140ca875f  f30f5de3             minss    xmm4, xmm3
0000000140ca8763  f30f11a7b8190000     movss    dword ptr [rdi + 0x19b8], xmm4
0000000140ca876b  4883e901             sub      rcx, 1
0000000140ca876f  0f85fbfeffff         jne      0x140ca8670
0000000140ca8775  4c3bf2               cmp      r14, rdx
0000000140ca8778  0f8d89000000         jge      0x140ca8807
0000000140ca877e  f30f10a7b8190000     movss    xmm4, dword ptr [rdi + 0x19b8]
0000000140ca8786  498bce               mov      rcx, r14
0000000140ca8789  48c1e105             shl      rcx, 5
0000000140ca878d  492bd6               sub      rdx, r14
0000000140ca8790  498b8700020000       mov      rax, qword ptr [r15 + 0x200]
0000000140ca8797  0f57d2               xorps    xmm2, xmm2
0000000140ca879a  0f100c01             movups   xmm1, xmmword ptr [rcx + rax]
0000000140ca879e  4883c120             add      rcx, 0x20
0000000140ca87a2  0f59ce               mulps    xmm1, xmm6
0000000140ca87a5  0f28d9               movaps   xmm3, xmm1
0000000140ca87a8  0f28c1               movaps   xmm0, xmm1
0000000140ca87ab  0fc6d955             shufps   xmm3, xmm1, 0x55
0000000140ca87af  0fc6c100             shufps   xmm0, xmm1, 0
0000000140ca87b3  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140ca87b7  0f58d8               addps    xmm3, xmm0
0000000140ca87ba  0f28c4               movaps   xmm0, xmm4
0000000140ca87bd  0f58d9               addps    xmm3, xmm1
0000000140ca87c0  f30f10d3             movss    xmm2, xmm3
0000000140ca87c4  0f28e2               movaps   xmm4, xmm2
0000000140ca87c7  f30f5de0             minss    xmm4, xmm0
0000000140ca87cb  f30f11a7b8190000     movss    dword ptr [rdi + 0x19b8], xmm4
0000000140ca87d3  4883ea01             sub      rdx, 1
0000000140ca87d7  75b7                 jne      0x140ca8790
0000000140ca87d9  eb2c                 jmp      0x140ca8807
0000000140ca87db  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140ca87e2  e8d9460102           call     0x142cbcec0
0000000140ca87e7  0f5936               mulps    xmm6, xmmword ptr [rsi]
0000000140ca87ea  488d542470           lea      rdx, [rsp + 0x70]
0000000140ca87ef  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140ca87f6  0f58f0               addps    xmm6, xmm0
0000000140ca87f9  0f297580             movaps   xmmword ptr [rbp - 0x80], xmm6
0000000140ca87fd  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000140ca8802  e8a9490102           call     0x142cbd1b0
0000000140ca8807  488b07               mov      rax, qword ptr [rdi]
0000000140ca880a  488bcf               mov      rcx, rdi
0000000140ca880d  ff9098000000         call     qword ptr [rax + 0x98]
0000000140ca8813  f687d010000002       test     byte ptr [rdi + 0x10d0], 2
0000000140ca881a  488d87b4050000       lea      rax, [rdi + 0x5b4]
0000000140ca8821  7507                 jne      0x140ca882a
0000000140ca8823  488d87a8050000       lea      rax, [rdi + 0x5a8]
0000000140ca882a  f30f108fec100000     movss    xmm1, dword ptr [rdi + 0x10ec]
0000000140ca8832  488d5580             lea      rdx, [rbp - 0x80]
0000000140ca8836  f30f5d0da6222d02     minss    xmm1, dword ptr [rip + 0x22d22a6]
0000000140ca883e  0f284580             movaps   xmm0, xmmword ptr [rbp - 0x80]
0000000140ca8842  4d8bc5               mov      r8, r13
0000000140ca8845  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000140ca8849  f30f5908             mulss    xmm1, dword ptr [rax]
0000000140ca884d  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140ca8857  4803c8               add      rcx, rax
0000000140ca885a  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140ca8864  48c1c922             ror      rcx, 0x22
0000000140ca8868  4833c8               xor      rcx, rax
0000000140ca886b  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140ca8875  f30f588ffc100000     addss    xmm1, dword ptr [rdi + 0x10fc]
0000000140ca887d  48c1c92b             ror      rcx, 0x2b
0000000140ca8881  0fc6c900             shufps   xmm1, xmm1, 0
0000000140ca8885  0f598fc0000000       mulps    xmm1, xmmword ptr [rdi + 0xc0]
0000000140ca888c  0f5cc1               subps    xmm0, xmm1
0000000140ca888f  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000140ca8893  488b4928             mov      rcx, qword ptr [rcx + 0x28]
0000000140ca8897  482bc8               sub      rcx, rax
0000000140ca889a  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140ca88a4  4833c8               xor      rcx, rax
0000000140ca88a7  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140ca88b1  482bc8               sub      rcx, rax
0000000140ca88b4  e8e74cfaff           call     0x140c4d5a0
0000000140ca88b9  488d8fd0100000       lea      rcx, [rdi + 0x10d0]
0000000140ca88c0  488d5580             lea      rdx, [rbp - 0x80]
0000000140ca88c4  e8579cffff           call     0x140ca2520
0000000140ca88c9  498bc5               mov      rax, r13
0000000140ca88cc  488b4de0             mov      rcx, qword ptr [rbp - 0x20]
0000000140ca88d0  4833cc               xor      rcx, rsp
0000000140ca88d3  e868b4a101           call     0x1426c3d40
0000000140ca88d8  4c8d9c2410010000     lea      r11, [rsp + 0x110]
0000000140ca88e0  498b5b58             mov      rbx, qword ptr [r11 + 0x58]
0000000140ca88e4  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000140ca88e9  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000140ca88ee  498be3               mov      rsp, r11
0000000140ca88f1  415f                 pop      r15
0000000140ca88f3  415e                 pop      r14
0000000140ca88f5  415d                 pop      r13
0000000140ca88f7  415c                 pop      r12
0000000140ca88f9  5f                   pop      rdi
0000000140ca88fa  5e                   pop      rsi
0000000140ca88fb  5d                   pop      rbp
0000000140ca88fc  c3                   ret      
