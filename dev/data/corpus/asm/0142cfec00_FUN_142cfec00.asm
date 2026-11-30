; 0x142cfec00..0x142cfef1e linear .pdata disassembly
0000000142cfec00  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cfec05  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cfec0a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cfec0f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cfec14  4154                 push     r12
0000000142cfec16  4156                 push     r14
0000000142cfec18  4157                 push     r15
0000000142cfec1a  4883ec50             sub      rsp, 0x50
0000000142cfec1e  4c8bf2               mov      r14, rdx
0000000142cfec21  488bf1               mov      rsi, rcx
0000000142cfec24  e887110000           call     0x142cffdb0
0000000142cfec29  458b4608             mov      r8d, dword ptr [r14 + 8]
0000000142cfec2d  4c8d25ccbd2700       lea      r12, [rip + 0x27bdcc]
0000000142cfec34  4539460c             cmp      dword ptr [r14 + 0xc], r8d
0000000142cfec38  458bf8               mov      r15d, r8d
0000000142cfec3b  418b4620             mov      eax, dword ptr [r14 + 0x20]
0000000142cfec3f  ba10000000           mov      edx, 0x10
0000000142cfec44  450f4c7e0c           cmovl    r15d, dword ptr [r14 + 0xc]
0000000142cfec49  4533c9               xor      r9d, r9d
0000000142cfec4c  498b3e               mov      rdi, qword ptr [r14]
0000000142cfec4f  8986b00c0000         mov      dword ptr [rsi + 0xcb0], eax
0000000142cfec55  498b4628             mov      rax, qword ptr [r14 + 0x28]
0000000142cfec59  488986b80c0000       mov      qword ptr [rsi + 0xcb8], rax
0000000142cfec60  418d47fe             lea      eax, [r15 - 2]
0000000142cfec64  8d0c40               lea      ecx, [rax + rax*2]
0000000142cfec67  44894610             mov      dword ptr [rsi + 0x10], r8d
0000000142cfec6b  03c9                 add      ecx, ecx
0000000142cfec6d  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cfec72  894e20               mov      dword ptr [rsi + 0x20], ecx
0000000142cfec75  418d47fe             lea      eax, [r15 - 2]
0000000142cfec79  8d0cc0               lea      ecx, [rax + rax*8]
0000000142cfec7c  03c9                 add      ecx, ecx
0000000142cfec7e  418d47fe             lea      eax, [r15 - 2]
0000000142cfec82  894e38               mov      dword ptr [rsi + 0x38], ecx
0000000142cfec85  6bc815               imul     ecx, eax, 0x15
0000000142cfec88  4103c8               add      ecx, r8d
0000000142cfec8b  4d8bc4               mov      r8, r12
0000000142cfec8e  8d1c89               lea      ebx, [rcx + rcx*4]
0000000142cfec91  c1e304               shl      ebx, 4
0000000142cfec94  8bcb                 mov      ecx, ebx
0000000142cfec96  e845f2faff           call     0x142cadee0
0000000142cfec9b  4c63c3               movsxd   r8, ebx
0000000142cfec9e  33d2                 xor      edx, edx
0000000142cfeca0  488bc8               mov      rcx, rax
0000000142cfeca3  488906               mov      qword ptr [rsi], rax
0000000142cfeca6  e8a5fc1f00           call     0x142efe950
0000000142cfecab  4c634610             movsxd   r8, dword ptr [rsi + 0x10]
0000000142cfecaf  33db                 xor      ebx, ebx
0000000142cfecb1  488b16               mov      rdx, qword ptr [rsi]
0000000142cfecb4  48634620             movsxd   rax, dword ptr [rsi + 0x20]
0000000142cfecb8  48895608             mov      qword ptr [rsi + 8], rdx
0000000142cfecbc  4b8d0c80             lea      rcx, [r8 + r8*4]
0000000142cfecc0  48895e24             mov      qword ptr [rsi + 0x24], rbx
0000000142cfecc4  48c1e104             shl      rcx, 4
0000000142cfecc8  4803d1               add      rdx, rcx
0000000142cfeccb  48895e3c             mov      qword ptr [rsi + 0x3c], rbx
0000000142cfeccf  486bc870             imul     rcx, rax, 0x70
0000000142cfecd3  48895618             mov      qword ptr [rsi + 0x18], rdx
0000000142cfecd7  4803ca               add      rcx, rdx
0000000142cfecda  8bd3                 mov      edx, ebx
0000000142cfecdc  48894e30             mov      qword ptr [rsi + 0x30], rcx
0000000142cfece0  4585c0               test     r8d, r8d
0000000142cfece3  7e37                 jle      0x142cfed1c
0000000142cfece5  8bcb                 mov      ecx, ebx
0000000142cfece7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cfecf0  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142cfecf3  488d4950             lea      rcx, [rcx + 0x50]
0000000142cfecf7  488b4608             mov      rax, qword ptr [rsi + 8]
0000000142cfecfb  488d7f10             lea      rdi, [rdi + 0x10]
0000000142cfecff  895401d8             mov      dword ptr [rcx + rax - 0x28], edx
0000000142cfed03  895401f0             mov      dword ptr [rcx + rax - 0x10], edx
0000000142cfed07  ffc2                 inc      edx
0000000142cfed09  0f114401e0           movups   xmmword ptr [rcx + rax - 0x20], xmm0
0000000142cfed0e  885c01f8             mov      byte ptr [rcx + rax - 8], bl
0000000142cfed12  48895c01c8           mov      qword ptr [rcx + rax - 0x38], rbx
0000000142cfed17  3b5610               cmp      edx, dword ptr [rsi + 0x10]
0000000142cfed1a  7cd4                 jl       0x142cfecf0
0000000142cfed1c  f3410f10461c         movss    xmm0, dword ptr [r14 + 0x1c]
0000000142cfed22  4c8d442430           lea      r8, [rsp + 0x30]
0000000142cfed27  f3410f104e18         movss    xmm1, dword ptr [r14 + 0x18]
0000000142cfed2d  488d542440           lea      rdx, [rsp + 0x40]
0000000142cfed32  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cfed36  488bce               mov      rcx, rsi
0000000142cfed39  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cfed3d  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cfed42  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cfed47  e8d40e0000           call     0x142cffc20
0000000142cfed4c  4533c9               xor      r9d, r9d
0000000142cfed4f  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cfed54  4d8bc4               mov      r8, r12
0000000142cfed57  ba10000000           mov      edx, 0x10
0000000142cfed5c  b918000000           mov      ecx, 0x18
0000000142cfed61  e87af1faff           call     0x142cadee0
0000000142cfed66  488986780c0000       mov      qword ptr [rsi + 0xc78], rax
0000000142cfed6d  4533c9               xor      r9d, r9d
0000000142cfed70  4d8bc4               mov      r8, r12
0000000142cfed73  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cfed78  ba10000000           mov      edx, 0x10
0000000142cfed7d  488918               mov      qword ptr [rax], rbx
0000000142cfed80  48895808             mov      qword ptr [rax + 8], rbx
0000000142cfed84  885810               mov      byte ptr [rax + 0x10], bl
0000000142cfed87  48636e10             movsxd   rbp, dword ptr [rsi + 0x10]
0000000142cfed8b  4c8bb6780c0000       mov      r14, qword ptr [rsi + 0xc78]
0000000142cfed92  8d0ced00000000       lea      ecx, [rbp*8]
0000000142cfed99  e842f1faff           call     0x142cadee0
0000000142cfed9e  498906               mov      qword ptr [r14], rax
0000000142cfeda1  4c8bc8               mov      r9, rax
0000000142cfeda4  8bfb                 mov      edi, ebx
0000000142cfeda6  85ed                 test     ebp, ebp
0000000142cfeda8  7e51                 jle      0x142cfedfb
0000000142cfedaa  83fd02               cmp      ebp, 2
0000000142cfedad  724c                 jb       0x142cfedfb
0000000142cfedaf  8d4dff               lea      ecx, [rbp - 1]
0000000142cfedb2  4863d1               movsxd   rdx, ecx
0000000142cfedb5  488d04d0             lea      rax, [rax + rdx*8]
0000000142cfedb9  4d3bce               cmp      r9, r14
0000000142cfedbc  7705                 ja       0x142cfedc3
0000000142cfedbe  493bc6               cmp      rax, r14
0000000142cfedc1  7338                 jae      0x142cfedfb
0000000142cfedc3  8bc5                 mov      eax, ebp
0000000142cfedc5  2501000080           and      eax, 0x80000001
0000000142cfedca  7d07                 jge      0x142cfedd3
0000000142cfedcc  ffc8                 dec      eax
0000000142cfedce  83c8fe               or       eax, 0xfffffffe
0000000142cfedd1  ffc0                 inc      eax
0000000142cfedd3  8bcd                 mov      ecx, ebp
0000000142cfedd5  2bc8                 sub      ecx, eax
0000000142cfedd7  83c702               add      edi, 2
0000000142cfedda  3bf9                 cmp      edi, ecx
0000000142cfeddc  7cf9                 jl       0x142cfedd7
0000000142cfedde  8d4101               lea      eax, [rcx + 1]
0000000142cfede1  498bc9               mov      rcx, r9
0000000142cfede4  99                   cdq      
0000000142cfede5  2bc2                 sub      eax, edx
0000000142cfede7  33d2                 xor      edx, edx
0000000142cfede9  d1f8                 sar      eax, 1
0000000142cfedeb  4c63c0               movsxd   r8, eax
0000000142cfedee  49c1e004             shl      r8, 4
0000000142cfedf2  4983e0f8             and      r8, 0xfffffffffffffff8
0000000142cfedf6  e855fb1f00           call     0x142efe950
0000000142cfedfb  4863cf               movsxd   rcx, edi
0000000142cfedfe  483bcd               cmp      rcx, rbp
0000000142cfee01  7d1c                 jge      0x142cfee1f
0000000142cfee03  0f1f4000             nop      dword ptr [rax]
0000000142cfee07  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cfee10  498b06               mov      rax, qword ptr [r14]
0000000142cfee13  48891cc8             mov      qword ptr [rax + rcx*8], rbx
0000000142cfee17  48ffc1               inc      rcx
0000000142cfee1a  483bcd               cmp      rcx, rbp
0000000142cfee1d  7cf1                 jl       0x142cfee10
0000000142cfee1f  488bce               mov      rcx, rsi
0000000142cfee22  41896e08             mov      dword ptr [r14 + 8], ebp
0000000142cfee26  41895e0c             mov      dword ptr [r14 + 0xc], ebx
0000000142cfee2a  e8f1160000           call     0x142d00520
0000000142cfee2f  84c0                 test     al, al
0000000142cfee31  0f84c8000000         je       0x142cfeeff
0000000142cfee37  4183c7fc             add      r15d, -4
0000000142cfee3b  8beb                 mov      ebp, ebx
0000000142cfee3d  440f48fb             cmovs    r15d, ebx
0000000142cfee41  4585ff               test     r15d, r15d
0000000142cfee44  7e75                 jle      0x142cfeebb
0000000142cfee46  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cfee50  488bbe780c0000       mov      rdi, qword ptr [rsi + 0xc78]
0000000142cfee57  395f0c               cmp      dword ptr [rdi + 0xc], ebx
0000000142cfee5a  745f                 je       0x142cfeebb
0000000142cfee5c  488b07               mov      rax, qword ptr [rdi]
0000000142cfee5f  4c8b30               mov      r14, qword ptr [rax]
0000000142cfee62  41c706ffffffff       mov      dword ptr [r14], 0xffffffff
0000000142cfee69  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cfee6d  488b17               mov      rdx, qword ptr [rdi]
0000000142cfee70  8d41ff               lea      eax, [rcx - 1]
0000000142cfee73  89470c               mov      dword ptr [rdi + 0xc], eax
0000000142cfee76  85c0                 test     eax, eax
0000000142cfee78  7505                 jne      0x142cfee7f
0000000142cfee7a  48891a               mov      qword ptr [rdx], rbx
0000000142cfee7d  eb25                 jmp      0x142cfeea4
0000000142cfee7f  488b4ccaf8           mov      rcx, qword ptr [rdx + rcx*8 - 8]
0000000142cfee84  48890a               mov      qword ptr [rdx], rcx
0000000142cfee87  33d2                 xor      edx, edx
0000000142cfee89  488b07               mov      rax, qword ptr [rdi]
0000000142cfee8c  488b08               mov      rcx, qword ptr [rax]
0000000142cfee8f  8919                 mov      dword ptr [rcx], ebx
0000000142cfee91  488bcf               mov      rcx, rdi
0000000142cfee94  e867280000           call     0x142d01700
0000000142cfee99  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cfee9d  488b07               mov      rax, qword ptr [rdi]
0000000142cfeea0  48891cc8             mov      qword ptr [rax + rcx*8], rbx
0000000142cfeea4  4d85f6               test     r14, r14
0000000142cfeea7  7412                 je       0x142cfeebb
0000000142cfeea9  498bd6               mov      rdx, r14
0000000142cfeeac  488bce               mov      rcx, rsi
0000000142cfeeaf  e87cf5ffff           call     0x142cfe430
0000000142cfeeb4  ffc5                 inc      ebp
0000000142cfeeb6  413bef               cmp      ebp, r15d
0000000142cfeeb9  7c95                 jl       0x142cfee50
0000000142cfeebb  0f28053e5b2800       movaps   xmm0, xmmword ptr [rip + 0x285b3e]
0000000142cfeec2  488bce               mov      rcx, rsi
0000000142cfeec5  0f1186900c0000       movups   xmmword ptr [rsi + 0xc90], xmm0
0000000142cfeecc  c786a00c0000ffffffff mov      dword ptr [rsi + 0xca0], 0xffffffff
0000000142cfeed6  e855240000           call     0x142d01330
0000000142cfeedb  488bce               mov      rcx, rsi
0000000142cfeede  e8ed100000           call     0x142cfffd0
0000000142cfeee3  488b4648             mov      rax, qword ptr [rsi + 0x48]
0000000142cfeee7  4885c0               test     rax, rax
0000000142cfeeea  7411                 je       0x142cfeefd
0000000142cfeeec  0f1f4000             nop      dword ptr [rax]
0000000142cfeef0  8918                 mov      dword ptr [rax], ebx
0000000142cfeef2  ffc3                 inc      ebx
0000000142cfeef4  488b4020             mov      rax, qword ptr [rax + 0x20]
0000000142cfeef8  4885c0               test     rax, rax
0000000142cfeefb  75f3                 jne      0x142cfeef0
0000000142cfeefd  b001                 mov      al, 1
0000000142cfeeff  4c8d5c2450           lea      r11, [rsp + 0x50]
0000000142cfef04  498b5b20             mov      rbx, qword ptr [r11 + 0x20]
0000000142cfef08  498b6b28             mov      rbp, qword ptr [r11 + 0x28]
0000000142cfef0c  498b7330             mov      rsi, qword ptr [r11 + 0x30]
0000000142cfef10  498b7b38             mov      rdi, qword ptr [r11 + 0x38]
0000000142cfef14  498be3               mov      rsp, r11
0000000142cfef17  415f                 pop      r15
0000000142cfef19  415e                 pop      r14
0000000142cfef1b  415c                 pop      r12
0000000142cfef1d  c3                   ret      
