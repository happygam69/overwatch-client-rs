; 0x140cbacc0..0x140cbaed2 linear .pdata disassembly
0000000140cbacc0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cbacc5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cbacca  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cbaccf  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140cbacd4  4154                 push     r12
0000000140cbacd6  4156                 push     r14
0000000140cbacd8  4157                 push     r15
0000000140cbacda  4883ec30             sub      rsp, 0x30
0000000140cbacde  f30f10421c           movss    xmm0, dword ptr [rdx + 0x1c]
0000000140cbace3  488db9d0100000       lea      rdi, [rcx + 0x10d0]
0000000140cbacea  f30f5c81ec100000     subss    xmm0, dword ptr [rcx + 0x10ec]
0000000140cbacf2  448b32               mov      r14d, dword ptr [rdx]
0000000140cbacf5  488bf2               mov      rsi, rdx
0000000140cbacf8  448b3f               mov      r15d, dword ptr [rdi]
0000000140cbacfb  488bd9               mov      rbx, rcx
0000000140cbacfe  8b8250040000         mov      eax, dword ptr [rdx + 0x450]
0000000140cbad04  41d1ee               shr      r14d, 1
0000000140cbad07  0f5405e2fd2b02       andps    xmm0, xmmword ptr [rip + 0x22bfde2]
0000000140cbad0e  4183e601             and      r14d, 1
0000000140cbad12  41d1ef               shr      r15d, 1
0000000140cbad15  4183e701             and      r15d, 1
0000000140cbad19  0f2f05b4fd2b02       comiss   xmm0, dword ptr [rip + 0x22bfdb4]
0000000140cbad20  410f97c4             seta     r12b
0000000140cbad24  398120150000         cmp      dword ptr [rcx + 0x1520], eax
0000000140cbad2a  7513                 jne      0x140cbad3f
0000000140cbad2c  8b8254040000         mov      eax, dword ptr [rdx + 0x454]
0000000140cbad32  398124150000         cmp      dword ptr [rcx + 0x1524], eax
0000000140cbad38  7505                 jne      0x140cbad3f
0000000140cbad3a  4032ed               xor      bpl, bpl
0000000140cbad3d  eb03                 jmp      0x140cbad42
0000000140cbad3f  40b501               mov      bpl, 1
0000000140cbad42  488bcf               mov      rcx, rdi
0000000140cbad45  e8268199ff           call     0x140652e70
0000000140cbad4a  488d8b40150000       lea      rcx, [rbx + 0x1540]
0000000140cbad51  488bd7               mov      rdx, rdi
0000000140cbad54  e8178199ff           call     0x140652e70
0000000140cbad59  4883bbd81a000000     cmp      qword ptr [rbx + 0x1ad8], 0
0000000140cbad61  0f844c010000         je       0x140cbaeb3
0000000140cbad67  f70700200000         test     dword ptr [rdi], 0x2000
0000000140cbad6d  750b                 jne      0x140cbad7a
0000000140cbad6f  80bb5206000000       cmp      byte ptr [rbx + 0x652], 0
0000000140cbad76  b046                 mov      al, 0x46
0000000140cbad78  7502                 jne      0x140cbad7c
0000000140cbad7a  b044                 mov      al, 0x44
0000000140cbad7c  8883791a0000         mov      byte ptr [rbx + 0x1a79], al
0000000140cbad82  80bb771a000000       cmp      byte ptr [rbx + 0x1a77], 0
0000000140cbad89  7505                 jne      0x140cbad90
0000000140cbad8b  4084ed               test     bpl, bpl
0000000140cbad8e  7410                 je       0x140cbada0
0000000140cbad90  488bcb               mov      rcx, rbx
0000000140cbad93  e8b8e4feff           call     0x140ca9250
0000000140cbad98  488bcb               mov      rcx, rbx
0000000140cbad9b  e870e4feff           call     0x140ca9210
0000000140cbada0  8b8320150000         mov      eax, dword ptr [rbx + 0x1520]
0000000140cbada6  3b053cd34c03         cmp      eax, dword ptr [rip + 0x34cd33c]
0000000140cbadac  746e                 je       0x140cbae1c
0000000140cbadae  25ffffff1f           and      eax, 0x1fffffff
0000000140cbadb3  3dffffff1f           cmp      eax, 0x1fffffff
0000000140cbadb8  7462                 je       0x140cbae1c
0000000140cbadba  488bcf               mov      rcx, rdi
0000000140cbadbd  e83e42feff           call     0x140c9f000
0000000140cbadc2  4885c0               test     rax, rax
0000000140cbadc5  7555                 jne      0x140cbae1c
0000000140cbadc7  0f108b40110000       movups   xmm1, xmmword ptr [rbx + 0x1140]
0000000140cbadce  488bcf               mov      rcx, rdi
0000000140cbadd1  0f28d1               movaps   xmm2, xmm1
0000000140cbadd4  0f28c1               movaps   xmm0, xmm1
0000000140cbadd7  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cbaddb  0f5993a01a0000       mulps    xmm2, xmmword ptr [rbx + 0x1aa0]
0000000140cbade2  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cbade6  0f5983901a0000       mulps    xmm0, xmmword ptr [rbx + 0x1a90]
0000000140cbaded  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cbadf1  0f598bb01a0000       mulps    xmm1, xmmword ptr [rbx + 0x1ab0]
0000000140cbadf8  0f58d0               addps    xmm2, xmm0
0000000140cbadfb  0f58d1               addps    xmm2, xmm1
0000000140cbadfe  0f5893c01a0000       addps    xmm2, xmmword ptr [rbx + 0x1ac0]
0000000140cbae05  0f29542420           movaps   xmmword ptr [rsp + 0x20], xmm2
0000000140cbae0a  e811f8fdff           call     0x140c9a620
0000000140cbae0f  488d542420           lea      rdx, [rsp + 0x20]
0000000140cbae14  488bcf               mov      rcx, rdi
0000000140cbae17  e80477feff           call     0x140ca2520
0000000140cbae1c  488bcb               mov      rcx, rbx
0000000140cbae1f  e8bc1d0000           call     0x140cbcbe0
0000000140cbae24  488bcb               mov      rcx, rbx
0000000140cbae27  e8a4550000           call     0x140cc03d0
0000000140cbae2c  453bf7               cmp      r14d, r15d
0000000140cbae2f  7505                 jne      0x140cbae36
0000000140cbae31  4584e4               test     r12b, r12b
0000000140cbae34  740c                 je       0x140cbae42
0000000140cbae36  410fb6d4             movzx    edx, r12b
0000000140cbae3a  488bcb               mov      rcx, rbx
0000000140cbae3d  e8debbffff           call     0x140cb6a20
0000000140cbae42  8b5608               mov      edx, dword ptr [rsi + 8]
0000000140cbae45  488bcb               mov      rcx, rbx
0000000140cbae48  e883570000           call     0x140cc05d0
0000000140cbae4d  803d445bcf0200       cmp      byte ptr [rip + 0x2cf5b44], 0
0000000140cbae54  745d                 je       0x140cbaeb3
0000000140cbae56  488b5308             mov      rdx, qword ptr [rbx + 8]
0000000140cbae5a  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cbae64  448b4e08             mov      r9d, dword ptr [rsi + 8]
0000000140cbae68  4803d0               add      rdx, rax
0000000140cbae6b  48c1ca22             ror      rdx, 0x22
0000000140cbae6f  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cbae79  4833d0               xor      rdx, rax
0000000140cbae7c  488bcf               mov      rcx, rdi
0000000140cbae7f  48c1ca2b             ror      rdx, 0x2b
0000000140cbae83  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cbae8d  4c8b4228             mov      r8, qword ptr [rdx + 0x28]
0000000140cbae91  4c2bc0               sub      r8, rax
0000000140cbae94  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140cbae9e  4c33c0               xor      r8, rax
0000000140cbaea1  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140cbaeab  4c2bc0               sub      r8, rax
0000000140cbaeae  e88df7fdff           call     0x140c9a640
0000000140cbaeb3  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000140cbaeb8  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000140cbaebd  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000140cbaec2  488b7c2468           mov      rdi, qword ptr [rsp + 0x68]
0000000140cbaec7  4883c430             add      rsp, 0x30
0000000140cbaecb  415f                 pop      r15
0000000140cbaecd  415e                 pop      r14
0000000140cbaecf  415c                 pop      r12
0000000140cbaed1  c3                   ret      
