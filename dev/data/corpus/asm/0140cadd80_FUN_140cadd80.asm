; 0x140cadd80..0x140cade73 linear .pdata disassembly
0000000140cadd80  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140cadd85  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000140cadd8a  4156                 push     r14
0000000140cadd8c  4883ec30             sub      rsp, 0x30
0000000140cadd90  807c246000           cmp      byte ptr [rsp + 0x60], 0
0000000140cadd95  498bf0               mov      rsi, r8
0000000140cadd98  4c8bf2               mov      r14, rdx
0000000140cadd9b  488bf9               mov      rdi, rcx
0000000140cadd9e  7469                 je       0x140cade09
0000000140cadda0  448b5118             mov      r10d, dword ptr [rcx + 0x18]
0000000140cadda4  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140cadda7  413bc2               cmp      eax, r10d
0000000140caddaa  7339                 jae      0x140cadde5
0000000140caddac  488b5708             mov      rdx, qword ptr [rdi + 8]
0000000140caddb0  448d4001             lea      r8d, [rax + 1]
0000000140caddb4  8bc8                 mov      ecx, eax
0000000140caddb6  4489471c             mov      dword ptr [rdi + 0x1c], r8d
0000000140caddba  41c1e806             shr      r8d, 6
0000000140caddbe  48d3ea               shr      rdx, cl
0000000140caddc1  c1e806               shr      eax, 6
0000000140caddc4  413bc0               cmp      eax, r8d
0000000140caddc7  7417                 je       0x140cadde0
0000000140caddc9  418d423f             lea      eax, [r10 + 0x3f]
0000000140caddcd  c1e806               shr      eax, 6
0000000140caddd0  443bc0               cmp      r8d, eax
0000000140caddd3  730b                 jae      0x140cadde0
0000000140caddd5  488b07               mov      rax, qword ptr [rdi]
0000000140caddd8  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140cadddc  48894f08             mov      qword ptr [rdi + 8], rcx
0000000140cadde0  f6c201               test     dl, 1
0000000140cadde3  7524                 jne      0x140cade09
0000000140cadde5  418b06               mov      eax, dword ptr [r14]
0000000140cadde8  8906                 mov      dword ptr [rsi], eax
0000000140caddea  418b4604             mov      eax, dword ptr [r14 + 4]
0000000140caddee  894604               mov      dword ptr [rsi + 4], eax
0000000140caddf1  418b4608             mov      eax, dword ptr [r14 + 8]
0000000140caddf5  894608               mov      dword ptr [rsi + 8], eax
0000000140caddf8  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000140caddfd  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000140cade02  4883c430             add      rsp, 0x30
0000000140cade06  415e                 pop      r14
0000000140cade08  c3                   ret      
0000000140cade09  f3410f100e           movss    xmm1, dword ptr [r14]
0000000140cade0e  4c8bc6               mov      r8, rsi
0000000140cade11  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000140cade16  488bcf               mov      rcx, rdi
0000000140cade19  410fb6d9             movzx    ebx, r9b
0000000140cade1d  448bcb               mov      r9d, ebx
0000000140cade20  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140cade25  e876fdffff           call     0x140cadba0
0000000140cade2a  f3410f104e04         movss    xmm1, dword ptr [r14 + 4]
0000000140cade30  4c8d4604             lea      r8, [rsi + 4]
0000000140cade34  448bcb               mov      r9d, ebx
0000000140cade37  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140cade3c  488bcf               mov      rcx, rdi
0000000140cade3f  e85cfdffff           call     0x140cadba0
0000000140cade44  f3410f104e08         movss    xmm1, dword ptr [r14 + 8]
0000000140cade4a  4c8d4608             lea      r8, [rsi + 8]
0000000140cade4e  448bcb               mov      r9d, ebx
0000000140cade51  c644246001           mov      byte ptr [rsp + 0x60], 1
0000000140cade56  488bcf               mov      rcx, rdi
0000000140cade59  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140cade5e  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000140cade63  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000140cade68  4883c430             add      rsp, 0x30
0000000140cade6c  415e                 pop      r14
0000000140cade6e  e92dfdffff           jmp      0x140cadba0
