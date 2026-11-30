; 0x142cf3150..0x142cf3206 linear .pdata disassembly
0000000142cf3150  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf3155  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cf315a  57                   push     rdi
0000000142cf315b  4883ec30             sub      rsp, 0x30
0000000142cf315f  48635c2460           movsxd   rbx, dword ptr [rsp + 0x60]
0000000142cf3164  488bf9               mov      rdi, rcx
0000000142cf3167  4d63c0               movsxd   r8, r8d
0000000142cf316a  4c8d0c9d06000000     lea      r9, [rbx*4 + 6]
0000000142cf3172  4c03cb               add      r9, rbx
0000000142cf3175  4a8d0cc9             lea      rcx, [rcx + r9*8]
0000000142cf3179  e8a285fcff           call     0x142cbb720
0000000142cf317e  ff87d0000000         inc      dword ptr [rdi + 0xd0]
0000000142cf3184  8bf0                 mov      esi, eax
0000000142cf3186  8b4f08               mov      ecx, dword ptr [rdi + 8]
0000000142cf3189  c1e602               shl      esi, 2
0000000142cf318c  0bf3                 or       esi, ebx
0000000142cf318e  394f0c               cmp      dword ptr [rdi + 0xc], ecx
0000000142cf3191  7554                 jne      0x142cf31e7
0000000142cf3193  8bc1                 mov      eax, ecx
0000000142cf3195  4c8d0564782800       lea      r8, [rip + 0x287864]
0000000142cf319c  d1f8                 sar      eax, 1
0000000142cf319e  ba10000000           mov      edx, 0x10
0000000142cf31a3  03c8                 add      ecx, eax
0000000142cf31a5  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cf31aa  b802000000           mov      eax, 2
0000000142cf31af  3bc8                 cmp      ecx, eax
0000000142cf31b1  0f4cc8               cmovl    ecx, eax
0000000142cf31b4  4533c9               xor      r9d, r9d
0000000142cf31b7  894f08               mov      dword ptr [rdi + 8], ecx
0000000142cf31ba  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cf31c1  e81aadfbff           call     0x142cadee0
0000000142cf31c6  4c63470c             movsxd   r8, dword ptr [rdi + 0xc]
0000000142cf31ca  488bc8               mov      rcx, rax
0000000142cf31cd  488b17               mov      rdx, qword ptr [rdi]
0000000142cf31d0  488bd8               mov      rbx, rax
0000000142cf31d3  49c1e002             shl      r8, 2
0000000142cf31d7  e8d4b02000           call     0x142efe2b0
0000000142cf31dc  488b0f               mov      rcx, qword ptr [rdi]
0000000142cf31df  e81cadfbff           call     0x142cadf00
0000000142cf31e4  48891f               mov      qword ptr [rdi], rbx
0000000142cf31e7  4863570c             movsxd   rdx, dword ptr [rdi + 0xc]
0000000142cf31eb  8bc6                 mov      eax, esi
0000000142cf31ed  488b0f               mov      rcx, qword ptr [rdi]
0000000142cf31f0  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cf31f5  893491               mov      dword ptr [rcx + rdx*4], esi
0000000142cf31f8  ff470c               inc      dword ptr [rdi + 0xc]
0000000142cf31fb  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142cf3200  4883c430             add      rsp, 0x30
0000000142cf3204  5f                   pop      rdi
0000000142cf3205  c3                   ret      
