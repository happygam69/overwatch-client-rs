; 0x142ca9290..0x142ca9330 linear .pdata disassembly
0000000142ca9290  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ca9295  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142ca929a  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000142ca929f  4c8b19               mov      r11, qword ptr [rcx]
0000000142ca92a2  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000142ca92a6  4c3bdb               cmp      r11, rbx
0000000142ca92a9  7373                 jae      0x142ca931e
0000000142ca92ab  488d35f63ae600       lea      rsi, [rip + 0xe63af6]
0000000142ca92b2  488d3dcf3ce600       lea      rdi, [rip + 0xe63ccf]
0000000142ca92b9  0f1f8000000000       nop      dword ptr [rax]
0000000142ca92c0  41803b7c             cmp      byte ptr [r11], 0x7c
0000000142ca92c4  7550                 jne      0x142ca9316
0000000142ca92c6  4c8bd6               mov      r10, rsi
0000000142ca92c9  0f1f8000000000       nop      dword ptr [rax]
0000000142ca92d0  498b5208             mov      rdx, qword ptr [r10 + 8]
0000000142ca92d4  498b02               mov      rax, qword ptr [r10]
0000000142ca92d7  4885d2               test     rdx, rdx
0000000142ca92da  741f                 je       0x142ca92fb
0000000142ca92dc  4d8bcb               mov      r9, r11
0000000142ca92df  4c2bc8               sub      r9, rax
0000000142ca92e2  410fb64c0101         movzx    ecx, byte ptr [r9 + rax + 1]
0000000142ca92e8  48ffca               dec      rdx
0000000142ca92eb  3a08                 cmp      cl, byte ptr [rax]
0000000142ca92ed  751e                 jne      0x142ca930d
0000000142ca92ef  84c9                 test     cl, cl
0000000142ca92f1  7408                 je       0x142ca92fb
0000000142ca92f3  48ffc0               inc      rax
0000000142ca92f6  4885d2               test     rdx, rdx
0000000142ca92f9  75e7                 jne      0x142ca92e2
0000000142ca92fb  b001                 mov      al, 1
0000000142ca92fd  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142ca9302  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000142ca9307  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000142ca930c  c3                   ret      
0000000142ca930d  4983c230             add      r10, 0x30
0000000142ca9311  4c3bd7               cmp      r10, rdi
0000000142ca9314  7cba                 jl       0x142ca92d0
0000000142ca9316  49ffc3               inc      r11
0000000142ca9319  4c3bdb               cmp      r11, rbx
0000000142ca931c  72a2                 jb       0x142ca92c0
0000000142ca931e  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142ca9323  32c0                 xor      al, al
0000000142ca9325  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000142ca932a  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000142ca932f  c3                   ret      
