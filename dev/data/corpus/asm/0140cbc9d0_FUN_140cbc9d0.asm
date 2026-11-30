; 0x140cbc9d0..0x140cbcbe0 linear .pdata disassembly
0000000140cbc9d0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cbc9d5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140cbc9da  56                   push     rsi
0000000140cbc9db  57                   push     rdi
0000000140cbc9dc  4154                 push     r12
0000000140cbc9de  4156                 push     r14
0000000140cbc9e0  4157                 push     r15
0000000140cbc9e2  4883ec20             sub      rsp, 0x20
0000000140cbc9e6  33db                 xor      ebx, ebx
0000000140cbc9e8  4c8da190060000       lea      r12, [rcx + 0x690]
0000000140cbc9ef  488be9               mov      rbp, rcx
0000000140cbc9f2  448bfb               mov      r15d, ebx
0000000140cbc9f5  399998060000         cmp      dword ptr [rcx + 0x698], ebx
0000000140cbc9fb  0f8e7f000000         jle      0x140cbca80
0000000140cbca01  4c896c2450           mov      qword ptr [rsp + 0x50], r13
0000000140cbca06  4c8db1d0100000       lea      r14, [rcx + 0x10d0]
0000000140cbca0d  8bfb                 mov      edi, ebx
0000000140cbca0f  90                   nop      
0000000140cbca10  498b3424             mov      rsi, qword ptr [r12]
0000000140cbca14  8b85e4000000         mov      eax, dword ptr [rbp + 0xe4]
0000000140cbca1a  3b44371c             cmp      eax, dword ptr [rdi + rsi + 0x1c]
0000000140cbca1e  721e                 jb       0x140cbca3e
0000000140cbca20  3b443720             cmp      eax, dword ptr [rdi + rsi + 0x20]
0000000140cbca24  7318                 jae      0x140cbca3e
0000000140cbca26  488b4c3728           mov      rcx, qword ptr [rdi + rsi + 0x28]
0000000140cbca2b  498bd6               mov      rdx, r14
0000000140cbca2e  e84daf2200           call     0x140ee7980
0000000140cbca33  488b4c3728           mov      rcx, qword ptr [rdi + rsi + 0x28]
0000000140cbca38  488b01               mov      rax, qword ptr [rcx]
0000000140cbca3b  ff5010               call     qword ptr [rax + 0x10]
0000000140cbca3e  8b443720             mov      eax, dword ptr [rdi + rsi + 0x20]
0000000140cbca42  3985e4000000         cmp      dword ptr [rbp + 0xe4], eax
0000000140cbca48  721a                 jb       0x140cbca64
0000000140cbca4a  488b4c3728           mov      rcx, qword ptr [rdi + rsi + 0x28]
0000000140cbca4f  498bd6               mov      rdx, r14
0000000140cbca52  e869ad2200           call     0x140ee77c0
0000000140cbca57  488b4c3728           mov      rcx, qword ptr [rdi + rsi + 0x28]
0000000140cbca5c  488b01               mov      rax, qword ptr [rcx]
0000000140cbca5f  ff5018               call     qword ptr [rax + 0x18]
0000000140cbca62  eb07                 jmp      0x140cbca6b
0000000140cbca64  4c8db5d0100000       lea      r14, [rbp + 0x10d0]
0000000140cbca6b  41ffc7               inc      r15d
0000000140cbca6e  4883c730             add      rdi, 0x30
0000000140cbca72  443bbd98060000       cmp      r15d, dword ptr [rbp + 0x698]
0000000140cbca79  7c95                 jl       0x140cbca10
0000000140cbca7b  4c8b6c2450           mov      r13, qword ptr [rsp + 0x50]
0000000140cbca80  488bbdf0000000       mov      rdi, qword ptr [rbp + 0xf0]
0000000140cbca87  486385f8000000       movsxd   rax, dword ptr [rbp + 0xf8]
0000000140cbca8e  488d3440             lea      rsi, [rax + rax*2]
0000000140cbca92  48c1e604             shl      rsi, 4
0000000140cbca96  4803f7               add      rsi, rdi
0000000140cbca99  483bfe               cmp      rdi, rsi
0000000140cbca9c  741c                 je       0x140cbcaba
0000000140cbca9e  6690                 nop      
0000000140cbcaa0  488b07               mov      rax, qword ptr [rdi]
0000000140cbcaa3  33d2                 xor      edx, edx
0000000140cbcaa5  488bcf               mov      rcx, rdi
0000000140cbcaa8  ff10                 call     qword ptr [rax]
0000000140cbcaaa  4883c730             add      rdi, 0x30
0000000140cbcaae  483bfe               cmp      rdi, rsi
0000000140cbcab1  75ed                 jne      0x140cbcaa0
0000000140cbcab3  4c8da590060000       lea      r12, [rbp + 0x690]
0000000140cbcaba  899df8000000         mov      dword ptr [rbp + 0xf8], ebx
0000000140cbcac0  418b542408           mov      edx, dword ptr [r12 + 8]
0000000140cbcac5  8bb5e4000000         mov      esi, dword ptr [rbp + 0xe4]
0000000140cbcacb  85d2                 test     edx, edx
0000000140cbcacd  0f8ef6000000         jle      0x140cbcbc9
0000000140cbcad3  4d8b0424             mov      r8, qword ptr [r12]
0000000140cbcad7  660f1f840000000000   nop      word ptr [rax + rax]
0000000140cbcae0  4863c3               movsxd   rax, ebx
0000000140cbcae3  488d3c40             lea      rdi, [rax + rax*2]
0000000140cbcae7  48c1e704             shl      rdi, 4
0000000140cbcaeb  4903f8               add      rdi, r8
0000000140cbcaee  3b771c               cmp      esi, dword ptr [rdi + 0x1c]
0000000140cbcaf1  7205                 jb       0x140cbcaf8
0000000140cbcaf3  3b7720               cmp      esi, dword ptr [rdi + 0x20]
0000000140cbcaf6  720b                 jb       0x140cbcb03
0000000140cbcaf8  ffc3                 inc      ebx
0000000140cbcafa  3bda                 cmp      ebx, edx
0000000140cbcafc  7ce2                 jl       0x140cbcae0
0000000140cbcafe  e9c6000000           jmp      0x140cbcbc9
0000000140cbcb03  4885ff               test     rdi, rdi
0000000140cbcb06  0f84bd000000         je       0x140cbcbc9
0000000140cbcb0c  4881c5f0000000       add      rbp, 0xf0
0000000140cbcb13  4c8d35e6354502       lea      r14, [rip + 0x24535e6]
0000000140cbcb1a  4c8d3def354502       lea      r15, [rip + 0x24535ef]
0000000140cbcb21  8b450c               mov      eax, dword ptr [rbp + 0xc]
0000000140cbcb24  8b5508               mov      edx, dword ptr [rbp + 8]
0000000140cbcb27  03c0                 add      eax, eax
0000000140cbcb29  d1f8                 sar      eax, 1
0000000140cbcb2b  ffc2                 inc      edx
0000000140cbcb2d  3bd0                 cmp      edx, eax
0000000140cbcb2f  7e0c                 jle      0x140cbcb3d
0000000140cbcb31  488bcd               mov      rcx, rbp
0000000140cbcb34  e8c7510000           call     0x140cc1d00
0000000140cbcb39  84c0                 test     al, al
0000000140cbcb3b  7448                 je       0x140cbcb85
0000000140cbcb3d  48634508             movsxd   rax, dword ptr [rbp + 8]
0000000140cbcb41  488b4d00             mov      rcx, qword ptr [rbp]
0000000140cbcb45  488d1440             lea      rdx, [rax + rax*2]
0000000140cbcb49  4803d2               add      rdx, rdx
0000000140cbcb4c  4c8934d1             mov      qword ptr [rcx + rdx*8], r14
0000000140cbcb50  8b4708               mov      eax, dword ptr [rdi + 8]
0000000140cbcb53  8944d108             mov      dword ptr [rcx + rdx*8 + 8], eax
0000000140cbcb57  488b4710             mov      rax, qword ptr [rdi + 0x10]
0000000140cbcb5b  488944d110           mov      qword ptr [rcx + rdx*8 + 0x10], rax
0000000140cbcb60  8b4718               mov      eax, dword ptr [rdi + 0x18]
0000000140cbcb63  8944d118             mov      dword ptr [rcx + rdx*8 + 0x18], eax
0000000140cbcb67  8b471c               mov      eax, dword ptr [rdi + 0x1c]
0000000140cbcb6a  8944d11c             mov      dword ptr [rcx + rdx*8 + 0x1c], eax
0000000140cbcb6e  8b4720               mov      eax, dword ptr [rdi + 0x20]
0000000140cbcb71  8944d120             mov      dword ptr [rcx + rdx*8 + 0x20], eax
0000000140cbcb75  4c893cd1             mov      qword ptr [rcx + rdx*8], r15
0000000140cbcb79  488b4728             mov      rax, qword ptr [rdi + 0x28]
0000000140cbcb7d  488944d128           mov      qword ptr [rcx + rdx*8 + 0x28], rax
0000000140cbcb82  ff4508               inc      dword ptr [rbp + 8]
0000000140cbcb85  418b542408           mov      edx, dword ptr [r12 + 8]
0000000140cbcb8a  ffc3                 inc      ebx
0000000140cbcb8c  3bda                 cmp      ebx, edx
0000000140cbcb8e  7d39                 jge      0x140cbcbc9
0000000140cbcb90  4d8b0424             mov      r8, qword ptr [r12]
0000000140cbcb94  0f1f4000             nop      dword ptr [rax]
0000000140cbcb98  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140cbcba0  4863c3               movsxd   rax, ebx
0000000140cbcba3  488d3c40             lea      rdi, [rax + rax*2]
0000000140cbcba7  48c1e704             shl      rdi, 4
0000000140cbcbab  4903f8               add      rdi, r8
0000000140cbcbae  3b771c               cmp      esi, dword ptr [rdi + 0x1c]
0000000140cbcbb1  7205                 jb       0x140cbcbb8
0000000140cbcbb3  3b7720               cmp      esi, dword ptr [rdi + 0x20]
0000000140cbcbb6  7208                 jb       0x140cbcbc0
0000000140cbcbb8  ffc3                 inc      ebx
0000000140cbcbba  3bda                 cmp      ebx, edx
0000000140cbcbbc  7ce2                 jl       0x140cbcba0
0000000140cbcbbe  eb09                 jmp      0x140cbcbc9
0000000140cbcbc0  4885ff               test     rdi, rdi
0000000140cbcbc3  0f8558ffffff         jne      0x140cbcb21
0000000140cbcbc9  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000140cbcbce  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
0000000140cbcbd3  4883c420             add      rsp, 0x20
0000000140cbcbd7  415f                 pop      r15
0000000140cbcbd9  415e                 pop      r14
0000000140cbcbdb  415c                 pop      r12
0000000140cbcbdd  5f                   pop      rdi
0000000140cbcbde  5e                   pop      rsi
0000000140cbcbdf  c3                   ret      
