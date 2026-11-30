; 0x142cffc20..0x142cffdaf linear .pdata disassembly
0000000142cffc20  4883ec08             sub      rsp, 8
0000000142cffc24  4c8bd1               mov      r10, rcx
0000000142cffc27  8b4910               mov      ecx, dword ptr [rcx + 0x10]
0000000142cffc2a  85c9                 test     ecx, ecx
0000000142cffc2c  0f8478010000         je       0x142cffdaa
0000000142cffc32  0f281587d78e00       movaps   xmm2, xmmword ptr [rip + 0x8ed787]
0000000142cffc39  660f6f0d5f1b2800     movdqa   xmm1, xmmword ptr [rip + 0x281b5f]
0000000142cffc41  0f57ca               xorps    xmm1, xmm2
0000000142cffc44  7e1a                 jle      0x142cffc60
0000000142cffc46  498b4208             mov      rax, qword ptr [r10 + 8]
0000000142cffc4a  4883c030             add      rax, 0x30
0000000142cffc4e  6690                 nop      
0000000142cffc50  0f5d10               minps    xmm2, xmmword ptr [rax]
0000000142cffc53  0f5f08               maxps    xmm1, xmmword ptr [rax]
0000000142cffc56  488d4050             lea      rax, [rax + 0x50]
0000000142cffc5a  4883e901             sub      rcx, 1
0000000142cffc5e  75f0                 jne      0x142cffc50
0000000142cffc60  0f101a               movups   xmm3, xmmword ptr [rdx]
0000000142cffc63  0f5cca               subps    xmm1, xmm2
0000000142cffc66  0f2815934d2800       movaps   xmm2, xmmword ptr [rip + 0x284d93]
0000000142cffc6d  0f28c3               movaps   xmm0, xmm3
0000000142cffc70  0fc2c202             cmpleps  xmm0, xmm2
0000000142cffc74  0f50c0               movmskps eax, xmm0
0000000142cffc77  83f80f               cmp      eax, 0xf
0000000142cffc7a  7514                 jne      0x142cffc90
0000000142cffc7c  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cffc80  0fc2c202             cmpleps  xmm0, xmm2
0000000142cffc84  0f50c0               movmskps eax, xmm0
0000000142cffc87  83f80f               cmp      eax, 0xf
0000000142cffc8a  0f841a010000         je       0x142cffdaa
0000000142cffc90  418b5210             mov      edx, dword ptr [r10 + 0x10]
0000000142cffc94  0f59d9               mulps    xmm3, xmm1
0000000142cffc97  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cffc9c  33f6                 xor      esi, esi
0000000142cffc9e  410f5f18             maxps    xmm3, xmmword ptr [r8]
0000000142cffca2  85d2                 test     edx, edx
0000000142cffca4  0f8e9c000000         jle      0x142cffd46
0000000142cffcaa  4d8b5a08             mov      r11, qword ptr [r10 + 8]
0000000142cffcae  8bca                 mov      ecx, edx
0000000142cffcb0  660f6f1538ae2700     movdqa   xmm2, xmmword ptr [rip + 0x27ae38]
0000000142cffcb8  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cffcbd  8bde                 mov      ebx, esi
0000000142cffcbf  48893c24             mov      qword ptr [rsp], rdi
0000000142cffcc3  bf01000000           mov      edi, 1
0000000142cffcc8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cffcd0  8bd1                 mov      edx, ecx
0000000142cffcd2  4238741b48           cmp      byte ptr [rbx + r11 + 0x48], sil
0000000142cffcd7  7555                 jne      0x142cffd2e
0000000142cffcd9  420f104c1b30         movups   xmm1, xmmword ptr [rbx + r11 + 0x30]
0000000142cffcdf  448bcf               mov      r9d, edi
0000000142cffce2  3bf9                 cmp      edi, ecx
0000000142cffce4  7d48                 jge      0x142cffd2e
0000000142cffce6  498bcb               mov      rcx, r11
0000000142cffce9  4c8d4350             lea      r8, [rbx + 0x50]
0000000142cffced  0f1f00               nop      dword ptr [rax]
0000000142cffcf0  4138740848           cmp      byte ptr [r8 + rcx + 0x48], sil
0000000142cffcf5  498d1408             lea      rdx, [r8 + rcx]
0000000142cffcf9  7523                 jne      0x142cffd1e
0000000142cffcfb  0f104230             movups   xmm0, xmmword ptr [rdx + 0x30]
0000000142cffcff  0f5cc1               subps    xmm0, xmm1
0000000142cffd02  0f54c2               andps    xmm0, xmm2
0000000142cffd05  0fc2c301             cmpltps  xmm0, xmm3
0000000142cffd09  0f50c0               movmskps eax, xmm0
0000000142cffd0c  83e007               and      eax, 7
0000000142cffd0f  3c07                 cmp      al, 7
0000000142cffd11  750b                 jne      0x142cffd1e
0000000142cffd13  c6424801             mov      byte ptr [rdx + 0x48], 1
0000000142cffd17  4d8b5a08             mov      r11, qword ptr [r10 + 8]
0000000142cffd1b  498bcb               mov      rcx, r11
0000000142cffd1e  418b5210             mov      edx, dword ptr [r10 + 0x10]
0000000142cffd22  41ffc1               inc      r9d
0000000142cffd25  4983c050             add      r8, 0x50
0000000142cffd29  443bca               cmp      r9d, edx
0000000142cffd2c  7cc2                 jl       0x142cffcf0
0000000142cffd2e  ffc7                 inc      edi
0000000142cffd30  4883c350             add      rbx, 0x50
0000000142cffd34  8bca                 mov      ecx, edx
0000000142cffd36  8d47ff               lea      eax, [rdi - 1]
0000000142cffd39  3bc2                 cmp      eax, edx
0000000142cffd3b  7c93                 jl       0x142cffcd0
0000000142cffd3d  488b3c24             mov      rdi, qword ptr [rsp]
0000000142cffd41  488b5c2410           mov      rbx, qword ptr [rsp + 0x10]
0000000142cffd46  448bc6               mov      r8d, esi
0000000142cffd49  85d2                 test     edx, edx
0000000142cffd4b  7e54                 jle      0x142cffda1
0000000142cffd4d  488bd6               mov      rdx, rsi
0000000142cffd50  488bce               mov      rcx, rsi
0000000142cffd53  498b4208             mov      rax, qword ptr [r10 + 8]
0000000142cffd57  807c014800           cmp      byte ptr [rcx + rax + 0x48], 0
0000000142cffd5c  7536                 jne      0x142cffd94
0000000142cffd5e  0f100401             movups   xmm0, xmmword ptr [rcx + rax]
0000000142cffd62  ffc6                 inc      esi
0000000142cffd64  0f110402             movups   xmmword ptr [rdx + rax], xmm0
0000000142cffd68  0f104c0110           movups   xmm1, xmmword ptr [rcx + rax + 0x10]
0000000142cffd6d  0f114c0210           movups   xmmword ptr [rdx + rax + 0x10], xmm1
0000000142cffd72  0f10440120           movups   xmm0, xmmword ptr [rcx + rax + 0x20]
0000000142cffd77  0f11440220           movups   xmmword ptr [rdx + rax + 0x20], xmm0
0000000142cffd7c  0f104c0130           movups   xmm1, xmmword ptr [rcx + rax + 0x30]
0000000142cffd81  0f114c0230           movups   xmmword ptr [rdx + rax + 0x30], xmm1
0000000142cffd86  0f10440140           movups   xmm0, xmmword ptr [rcx + rax + 0x40]
0000000142cffd8b  0f11440240           movups   xmmword ptr [rdx + rax + 0x40], xmm0
0000000142cffd90  4883c250             add      rdx, 0x50
0000000142cffd94  41ffc0               inc      r8d
0000000142cffd97  4883c150             add      rcx, 0x50
0000000142cffd9b  453b4210             cmp      r8d, dword ptr [r10 + 0x10]
0000000142cffd9f  7cb2                 jl       0x142cffd53
0000000142cffda1  41897210             mov      dword ptr [r10 + 0x10], esi
0000000142cffda5  488b742418           mov      rsi, qword ptr [rsp + 0x18]
0000000142cffdaa  4883c408             add      rsp, 8
0000000142cffdae  c3                   ret      
