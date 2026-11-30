; 0x142cd8260..0x142cd8671 linear .pdata disassembly
0000000142cd8260  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142cd8265  55                   push     rbp
0000000142cd8266  57                   push     rdi
0000000142cd8267  4156                 push     r14
0000000142cd8269  4883ec30             sub      rsp, 0x30
0000000142cd826d  33db                 xor      ebx, ebx
0000000142cd826f  488bf9               mov      rdi, rcx
0000000142cd8272  48895920             mov      qword ptr [rcx + 0x20], rbx
0000000142cd8276  4d8bf0               mov      r14, r8
0000000142cd8279  48895928             mov      qword ptr [rcx + 0x28], rbx
0000000142cd827d  488bea               mov      rbp, rdx
0000000142cd8280  48895930             mov      qword ptr [rcx + 0x30], rbx
0000000142cd8284  488919               mov      qword ptr [rcx], rbx
0000000142cd8287  48895908             mov      qword ptr [rcx + 8], rbx
0000000142cd828b  48895910             mov      qword ptr [rcx + 0x10], rbx
0000000142cd828f  48895918             mov      qword ptr [rcx + 0x18], rbx
0000000142cd8293  48895938             mov      qword ptr [rcx + 0x38], rbx
0000000142cd8297  8b4a10               mov      ecx, dword ptr [rdx + 0x10]
0000000142cd829a  894f2c               mov      dword ptr [rdi + 0x2c], ecx
0000000142cd829d  8b4224               mov      eax, dword ptr [rdx + 0x24]
0000000142cd82a0  894730               mov      dword ptr [rdi + 0x30], eax
0000000142cd82a3  81f9ff000000         cmp      ecx, 0xff
0000000142cd82a9  0f8db2030000         jge      0x142cd8661
0000000142cd82af  3d00010000           cmp      eax, 0x100
0000000142cd82b4  0f8da7030000         jge      0x142cd8661
0000000142cd82ba  83c0fe               add      eax, -2
0000000142cd82bd  03c1                 add      eax, ecx
0000000142cd82bf  3d80000000           cmp      eax, 0x80
0000000142cd82c4  0f8d97030000         jge      0x142cd8661
0000000142cd82ca  4889742450           mov      qword ptr [rsp + 0x50], rsi
0000000142cd82cf  8d0c49               lea      ecx, [rcx + rcx*2]
0000000142cd82d2  4c89642458           mov      qword ptr [rsp + 0x58], r12
0000000142cd82d7  4533c9               xor      r9d, r9d
0000000142cd82da  4c8d251f272a00       lea      r12, [rip + 0x2a271f]
0000000142cd82e1  c1e102               shl      ecx, 2
0000000142cd82e4  4d8bc4               mov      r8, r12
0000000142cd82e7  4c897c2460           mov      qword ptr [rsp + 0x60], r15
0000000142cd82ec  ba10000000           mov      edx, 0x10
0000000142cd82f1  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cd82f6  e8e55bfdff           call     0x142cadee0
0000000142cd82fb  448bc3               mov      r8d, ebx
0000000142cd82fe  488907               mov      qword ptr [rdi], rax
0000000142cd8301  395f2c               cmp      dword ptr [rdi + 0x2c], ebx
0000000142cd8304  7e44                 jle      0x142cd834a
0000000142cd8306  8bcb                 mov      ecx, ebx
0000000142cd8308  8bd3                 mov      edx, ebx
0000000142cd830a  660f1f440000         nop      word ptr [rax + rax]
0000000142cd8310  488b4508             mov      rax, qword ptr [rbp + 8]
0000000142cd8314  488d5250             lea      rdx, [rdx + 0x50]
0000000142cd8318  41ffc0               inc      r8d
0000000142cd831b  488d490c             lea      rcx, [rcx + 0xc]
0000000142cd831f  0f104c02e0           movups   xmm1, xmmword ptr [rdx + rax - 0x20]
0000000142cd8324  488b07               mov      rax, qword ptr [rdi]
0000000142cd8327  0f28c1               movaps   xmm0, xmm1
0000000142cd832a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd832e  f30f114c08f4         movss    dword ptr [rax + rcx - 0xc], xmm1
0000000142cd8334  f30f114408f8         movss    dword ptr [rax + rcx - 8], xmm0
0000000142cd833a  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd833e  f30f114c08fc         movss    dword ptr [rax + rcx - 4], xmm1
0000000142cd8344  443b472c             cmp      r8d, dword ptr [rdi + 0x2c]
0000000142cd8348  7cc6                 jl       0x142cd8310
0000000142cd834a  488b4548             mov      rax, qword ptr [rbp + 0x48]
0000000142cd834e  8bf3                 mov      esi, ebx
0000000142cd8350  4885c0               test     rax, rax
0000000142cd8353  7417                 je       0x142cd836c
0000000142cd8355  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd8360  037060               add      esi, dword ptr [rax + 0x60]
0000000142cd8363  488b4020             mov      rax, qword ptr [rax + 0x20]
0000000142cd8367  4885c0               test     rax, rax
0000000142cd836a  75f4                 jne      0x142cd8360
0000000142cd836c  8b4f30               mov      ecx, dword ptr [rdi + 0x30]
0000000142cd836f  4533c9               xor      r9d, r9d
0000000142cd8372  c1e104               shl      ecx, 4
0000000142cd8375  4d8bc4               mov      r8, r12
0000000142cd8378  ba10000000           mov      edx, 0x10
0000000142cd837d  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cd8382  e8595bfdff           call     0x142cadee0
0000000142cd8387  8b4f30               mov      ecx, dword ptr [rdi + 0x30]
0000000142cd838a  4533c9               xor      r9d, r9d
0000000142cd838d  c1e102               shl      ecx, 2
0000000142cd8390  4d8bc4               mov      r8, r12
0000000142cd8393  ba10000000           mov      edx, 0x10
0000000142cd8398  48894708             mov      qword ptr [rdi + 8], rax
0000000142cd839c  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cd83a1  e83a5bfdff           call     0x142cadee0
0000000142cd83a6  8d0cb500000000       lea      ecx, [rsi*4]
0000000142cd83ad  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cd83b2  4533c9               xor      r9d, r9d
0000000142cd83b5  4d8bc4               mov      r8, r12
0000000142cd83b8  ba10000000           mov      edx, 0x10
0000000142cd83bd  4c8bf8               mov      r15, rax
0000000142cd83c0  e81b5bfdff           call     0x142cadee0
0000000142cd83c5  488bf0               mov      rsi, rax
0000000142cd83c8  41381e               cmp      byte ptr [r14], bl
0000000142cd83cb  0f84a5010000         je       0x142cd8576
0000000142cd83d1  8b4f30               mov      ecx, dword ptr [rdi + 0x30]
0000000142cd83d4  4533c9               xor      r9d, r9d
0000000142cd83d7  c1e104               shl      ecx, 4
0000000142cd83da  4d8bc4               mov      r8, r12
0000000142cd83dd  ba10000000           mov      edx, 0x10
0000000142cd83e2  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cd83e7  e8f45afdff           call     0x142cadee0
0000000142cd83ec  4c8b4d48             mov      r9, qword ptr [rbp + 0x48]
0000000142cd83f0  4c8bf0               mov      r14, rax
0000000142cd83f3  448bdb               mov      r11d, ebx
0000000142cd83f6  448bd3               mov      r10d, ebx
0000000142cd83f9  4d85c9               test     r9, r9
0000000142cd83fc  745b                 je       0x142cd8459
0000000142cd83fe  488d5008             lea      rdx, [rax + 8]
0000000142cd8402  44895af8             mov      dword ptr [rdx - 8], r11d
0000000142cd8406  8bcb                 mov      ecx, ebx
0000000142cd8408  410f104150           movups   xmm0, xmmword ptr [r9 + 0x50]
0000000142cd840d  0f59c0               mulps    xmm0, xmm0
0000000142cd8410  0f28c8               movaps   xmm1, xmm0
0000000142cd8413  0fc6c8f5             shufps   xmm1, xmm0, 0xf5
0000000142cd8417  0f58c8               addps    xmm1, xmm0
0000000142cd841a  0f28c1               movaps   xmm0, xmm1
0000000142cd841d  0fc6c1aa             shufps   xmm0, xmm1, 0xaa
0000000142cd8421  f30f58c8             addss    xmm1, xmm0
0000000142cd8425  f30f51c9             sqrtss   xmm1, xmm1
0000000142cd8429  f30f114afc           movss    dword ptr [rdx - 4], xmm1
0000000142cd842e  4d8b4108             mov      r8, qword ptr [r9 + 8]
0000000142cd8432  498bc0               mov      rax, r8
0000000142cd8435  488b4020             mov      rax, qword ptr [rax + 0x20]
0000000142cd8439  ffc1                 inc      ecx
0000000142cd843b  493bc0               cmp      rax, r8
0000000142cd843e  75f5                 jne      0x142cd8435
0000000142cd8440  44895204             mov      dword ptr [rdx + 4], r10d
0000000142cd8444  41ffc3               inc      r11d
0000000142cd8447  890a                 mov      dword ptr [rdx], ecx
0000000142cd8449  4403d1               add      r10d, ecx
0000000142cd844c  4d8b4920             mov      r9, qword ptr [r9 + 0x20]
0000000142cd8450  4883c210             add      rdx, 0x10
0000000142cd8454  4d85c9               test     r9, r9
0000000142cd8457  75a9                 jne      0x142cd8402
0000000142cd8459  4c634730             movsxd   r8, dword ptr [rdi + 0x30]
0000000142cd845d  4533c9               xor      r9d, r9d
0000000142cd8460  498bd0               mov      rdx, r8
0000000142cd8463  498bce               mov      rcx, r14
0000000142cd8466  48c1e204             shl      rdx, 4
0000000142cd846a  4903d6               add      rdx, r14
0000000142cd846d  e83ee4ffff           call     0x142cd68b0
0000000142cd8472  4c8b4d48             mov      r9, qword ptr [rbp + 0x48]
0000000142cd8476  448bdb               mov      r11d, ebx
0000000142cd8479  4d85c9               test     r9, r9
0000000142cd847c  0f84e7000000         je       0x142cd8569
0000000142cd8482  0f1f4000             nop      dword ptr [rax]
0000000142cd8486  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd8490  448b5730             mov      r10d, dword ptr [rdi + 0x30]
0000000142cd8494  48c7c5ffffffff       mov      rbp, 0xffffffffffffffff
0000000142cd849b  448bc3               mov      r8d, ebx
0000000142cd849e  8bcb                 mov      ecx, ebx
0000000142cd84a0  488bd3               mov      rdx, rbx
0000000142cd84a3  4585d2               test     r10d, r10d
0000000142cd84a6  7e24                 jle      0x142cd84cc
0000000142cd84a8  498bc6               mov      rax, r14
0000000142cd84ab  0f1f440000           nop      dword ptr [rax + rax]
0000000142cd84b0  443918               cmp      dword ptr [rax], r11d
0000000142cd84b3  7414                 je       0x142cd84c9
0000000142cd84b5  44034008             add      r8d, dword ptr [rax + 8]
0000000142cd84b9  ffc1                 inc      ecx
0000000142cd84bb  4883c010             add      rax, 0x10
0000000142cd84bf  48ffc2               inc      rdx
0000000142cd84c2  413bca               cmp      ecx, r10d
0000000142cd84c5  7ce9                 jl       0x142cd84b0
0000000142cd84c7  eb03                 jmp      0x142cd84cc
0000000142cd84c9  488bea               mov      rbp, rdx
0000000142cd84cc  410f104930           movups   xmm1, xmmword ptr [r9 + 0x30]
0000000142cd84d1  488bcd               mov      rcx, rbp
0000000142cd84d4  488b4708             mov      rax, qword ptr [rdi + 8]
0000000142cd84d8  4803c9               add      rcx, rcx
0000000142cd84db  0f28c1               movaps   xmm0, xmm1
0000000142cd84de  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd84e2  f30f110cc8           movss    dword ptr [rax + rcx*8], xmm1
0000000142cd84e7  f30f1144c804         movss    dword ptr [rax + rcx*8 + 4], xmm0
0000000142cd84ed  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd84f1  f30f114cc808         movss    dword ptr [rax + rcx*8 + 8], xmm1
0000000142cd84f7  488b4708             mov      rax, qword ptr [rdi + 8]
0000000142cd84fb  410f105140           movups   xmm2, xmmword ptr [r9 + 0x40]
0000000142cd8500  410f595130           mulps    xmm2, xmmword ptr [r9 + 0x30]
0000000142cd8505  0f28ca               movaps   xmm1, xmm2
0000000142cd8508  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd850c  f30f58d1             addss    xmm2, xmm1
0000000142cd8510  0f28c1               movaps   xmm0, xmm1
0000000142cd8513  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd8517  f30f58d0             addss    xmm2, xmm0
0000000142cd851b  f30f1154c80c         movss    dword ptr [rax + rcx*8 + 0xc], xmm2
0000000142cd8521  418b4160             mov      eax, dword ptr [r9 + 0x60]
0000000142cd8525  418904af             mov      dword ptr [r15 + rbp*4], eax
0000000142cd8529  498b5108             mov      rdx, qword ptr [r9 + 8]
0000000142cd852d  4963c0               movsxd   rax, r8d
0000000142cd8530  4c8d0486             lea      r8, [rsi + rax*4]
0000000142cd8534  0f1f4000             nop      dword ptr [rax]
0000000142cd8538  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd8540  488b4208             mov      rax, qword ptr [rdx + 8]
0000000142cd8544  4d8d4004             lea      r8, [r8 + 4]
0000000142cd8548  8b4828               mov      ecx, dword ptr [rax + 0x28]
0000000142cd854b  418948fc             mov      dword ptr [r8 - 4], ecx
0000000142cd854f  488b5220             mov      rdx, qword ptr [rdx + 0x20]
0000000142cd8553  493b5108             cmp      rdx, qword ptr [r9 + 8]
0000000142cd8557  75e7                 jne      0x142cd8540
0000000142cd8559  4d8b4920             mov      r9, qword ptr [r9 + 0x20]
0000000142cd855d  41ffc3               inc      r11d
0000000142cd8560  4d85c9               test     r9, r9
0000000142cd8563  0f8527ffffff         jne      0x142cd8490
0000000142cd8569  498bce               mov      rcx, r14
0000000142cd856c  e88f59fdff           call     0x142cadf00
0000000142cd8571  e9a6000000           jmp      0x142cd861c
0000000142cd8576  4c8b4548             mov      r8, qword ptr [rbp + 0x48]
0000000142cd857a  4d85c0               test     r8, r8
0000000142cd857d  0f8499000000         je       0x142cd861c
0000000142cd8583  4c8bcb               mov      r9, rbx
0000000142cd8586  4d8bd7               mov      r10, r15
0000000142cd8589  0f1f8000000000       nop      dword ptr [rax]
0000000142cd8590  410f104830           movups   xmm1, xmmword ptr [r8 + 0x30]
0000000142cd8595  488b4708             mov      rax, qword ptr [rdi + 8]
0000000142cd8599  0f28c1               movaps   xmm0, xmm1
0000000142cd859c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd85a0  f3420f110c08         movss    dword ptr [rax + r9], xmm1
0000000142cd85a6  f3420f11440804       movss    dword ptr [rax + r9 + 4], xmm0
0000000142cd85ad  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd85b1  f3420f114c0808       movss    dword ptr [rax + r9 + 8], xmm1
0000000142cd85b8  410f105040           movups   xmm2, xmmword ptr [r8 + 0x40]
0000000142cd85bd  410f595030           mulps    xmm2, xmmword ptr [r8 + 0x30]
0000000142cd85c2  488b4708             mov      rax, qword ptr [rdi + 8]
0000000142cd85c6  0f28ca               movaps   xmm1, xmm2
0000000142cd85c9  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd85cd  f30f58d1             addss    xmm2, xmm1
0000000142cd85d1  0f28c1               movaps   xmm0, xmm1
0000000142cd85d4  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd85d8  f30f58d0             addss    xmm2, xmm0
0000000142cd85dc  f3420f1154080c       movss    dword ptr [rax + r9 + 0xc], xmm2
0000000142cd85e3  418b4060             mov      eax, dword ptr [r8 + 0x60]
0000000142cd85e7  418902               mov      dword ptr [r10], eax
0000000142cd85ea  498b5008             mov      rdx, qword ptr [r8 + 8]
0000000142cd85ee  6690                 nop      
0000000142cd85f0  488b4208             mov      rax, qword ptr [rdx + 8]
0000000142cd85f4  8b4828               mov      ecx, dword ptr [rax + 0x28]
0000000142cd85f7  890c9e               mov      dword ptr [rsi + rbx*4], ecx
0000000142cd85fa  48ffc3               inc      rbx
0000000142cd85fd  488b5220             mov      rdx, qword ptr [rdx + 0x20]
0000000142cd8601  493b5008             cmp      rdx, qword ptr [r8 + 8]
0000000142cd8605  75e9                 jne      0x142cd85f0
0000000142cd8607  4d8b4020             mov      r8, qword ptr [r8 + 0x20]
0000000142cd860b  4983c110             add      r9, 0x10
0000000142cd860f  4983c204             add      r10, 4
0000000142cd8613  4d85c0               test     r8, r8
0000000142cd8616  0f8574ffffff         jne      0x142cd8590
0000000142cd861c  4c8bc6               mov      r8, rsi
0000000142cd861f  498bd7               mov      rdx, r15
0000000142cd8622  488bcf               mov      rcx, rdi
0000000142cd8625  e856f5ffff           call     0x142cd7b80
0000000142cd862a  498bcf               mov      rcx, r15
0000000142cd862d  e8ce58fdff           call     0x142cadf00
0000000142cd8632  488bce               mov      rcx, rsi
0000000142cd8635  e8c658fdff           call     0x142cadf00
0000000142cd863a  488bcf               mov      rcx, rdi
0000000142cd863d  e80ee8ffff           call     0x142cd6e50
0000000142cd8642  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
0000000142cd8647  b001                 mov      al, 1
0000000142cd8649  4c8b642458           mov      r12, qword ptr [rsp + 0x58]
0000000142cd864e  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142cd8653  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000142cd8658  4883c430             add      rsp, 0x30
0000000142cd865c  415e                 pop      r14
0000000142cd865e  5f                   pop      rdi
0000000142cd865f  5d                   pop      rbp
0000000142cd8660  c3                   ret      
0000000142cd8661  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000142cd8666  32c0                 xor      al, al
0000000142cd8668  4883c430             add      rsp, 0x30
0000000142cd866c  415e                 pop      r14
0000000142cd866e  5f                   pop      rdi
0000000142cd866f  5d                   pop      rbp
0000000142cd8670  c3                   ret      
