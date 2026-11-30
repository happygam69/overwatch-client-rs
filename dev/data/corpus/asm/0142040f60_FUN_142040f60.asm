; 0x142040f60..0x142041234 linear .pdata disassembly
0000000142040f60  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142040f65  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142040f6a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142040f6f  57                   push     rdi
0000000142040f70  4883ec20             sub      rsp, 0x20
0000000142040f74  33ed                 xor      ebp, ebp
0000000142040f76  488d7138             lea      rsi, [rcx + 0x38]
0000000142040f7a  896914               mov      dword ptr [rcx + 0x14], ebp
0000000142040f7d  48b8cad5453d1d1a3eca movabs   rax, 0xca3e1a1d3d45d5ca
0000000142040f87  48894108             mov      qword ptr [rcx + 8], rax
0000000142040f8b  488bd9               mov      rbx, rcx
0000000142040f8e  488d05c3873201       lea      rax, [rip + 0x13287c3]
0000000142040f95  488901               mov      qword ptr [rcx], rax
0000000142040f98  8bc5                 mov      eax, ebp
0000000142040f9a  896920               mov      dword ptr [rcx + 0x20], ebp
0000000142040f9d  874120               xchg     dword ptr [rcx + 0x20], eax
0000000142040fa0  48896928             mov      qword ptr [rcx + 0x28], rbp
0000000142040fa4  48896930             mov      qword ptr [rcx + 0x30], rbp
0000000142040fa8  488bce               mov      rcx, rsi
0000000142040fab  e8b047caff           call     0x141ce5760
0000000142040fb0  48896e10             mov      qword ptr [rsi + 0x10], rbp
0000000142040fb4  488d0565873201       lea      rax, [rip + 0x1328765]
0000000142040fbb  488906               mov      qword ptr [rsi], rax
0000000142040fbe  8bc5                 mov      eax, ebp
0000000142040fc0  896b50               mov      dword ptr [rbx + 0x50], ebp
0000000142040fc3  874350               xchg     dword ptr [rbx + 0x50], eax
0000000142040fc6  896b68               mov      dword ptr [rbx + 0x68], ebp
0000000142040fc9  488d4370             lea      rax, [rbx + 0x70]
0000000142040fcd  48894360             mov      qword ptr [rbx + 0x60], rax
0000000142040fd1  488d83c0000000       lea      rax, [rbx + 0xc0]
0000000142040fd8  488983b0000000       mov      qword ptr [rbx + 0xb0], rax
0000000142040fdf  488d83e0000000       lea      rax, [rbx + 0xe0]
0000000142040fe6  488983d0000000       mov      qword ptr [rbx + 0xd0], rax
0000000142040fed  488d83f8000000       lea      rax, [rbx + 0xf8]
0000000142040ff4  488983e8000000       mov      qword ptr [rbx + 0xe8], rax
0000000142040ffb  488d8328010000       lea      rax, [rbx + 0x128]
0000000142041002  48898318010000       mov      qword ptr [rbx + 0x118], rax
0000000142041009  8bc5                 mov      eax, ebp
000000014204100b  c7436c04000080       mov      dword ptr [rbx + 0x6c], 0x80000004
0000000142041012  89abb8000000         mov      dword ptr [rbx + 0xb8], ebp
0000000142041018  c783bc00000004000080 mov      dword ptr [rbx + 0xbc], 0x80000004
0000000142041022  89abd8000000         mov      dword ptr [rbx + 0xd8], ebp
0000000142041028  c783dc00000004000080 mov      dword ptr [rbx + 0xdc], 0x80000004
0000000142041032  89abf0000000         mov      dword ptr [rbx + 0xf0], ebp
0000000142041038  c783f400000004000080 mov      dword ptr [rbx + 0xf4], 0x80000004
0000000142041042  89ab20010000         mov      dword ptr [rbx + 0x120], ebp
0000000142041048  c7832401000004000080 mov      dword ptr [rbx + 0x124], 0x80000004
0000000142041052  89ab30010000         mov      dword ptr [rbx + 0x130], ebp
0000000142041058  878330010000         xchg     dword ptr [rbx + 0x130], eax
000000014204105e  89ab48010000         mov      dword ptr [rbx + 0x148], ebp
0000000142041064  488d8350010000       lea      rax, [rbx + 0x150]
000000014204106b  48898340010000       mov      qword ptr [rbx + 0x140], rax
0000000142041072  488d83a0010000       lea      rax, [rbx + 0x1a0]
0000000142041079  48898390010000       mov      qword ptr [rbx + 0x190], rax
0000000142041080  488d83c0010000       lea      rax, [rbx + 0x1c0]
0000000142041087  488983b0010000       mov      qword ptr [rbx + 0x1b0], rax
000000014204108e  488d83d8010000       lea      rax, [rbx + 0x1d8]
0000000142041095  488983c8010000       mov      qword ptr [rbx + 0x1c8], rax
000000014204109c  488d8308020000       lea      rax, [rbx + 0x208]
00000001420410a3  488983f8010000       mov      qword ptr [rbx + 0x1f8], rax
00000001420410aa  8bc5                 mov      eax, ebp
00000001420410ac  c7834c01000004000080 mov      dword ptr [rbx + 0x14c], 0x80000004
00000001420410b6  89ab98010000         mov      dword ptr [rbx + 0x198], ebp
00000001420410bc  c7839c01000004000080 mov      dword ptr [rbx + 0x19c], 0x80000004
00000001420410c6  89abb8010000         mov      dword ptr [rbx + 0x1b8], ebp
00000001420410cc  c783bc01000004000080 mov      dword ptr [rbx + 0x1bc], 0x80000004
00000001420410d6  89abd0010000         mov      dword ptr [rbx + 0x1d0], ebp
00000001420410dc  c783d401000004000080 mov      dword ptr [rbx + 0x1d4], 0x80000004
00000001420410e6  89ab00020000         mov      dword ptr [rbx + 0x200], ebp
00000001420410ec  c7830402000004000080 mov      dword ptr [rbx + 0x204], 0x80000004
00000001420410f6  89ab10020000         mov      dword ptr [rbx + 0x210], ebp
00000001420410fc  878310020000         xchg     dword ptr [rbx + 0x210], eax
0000000142041102  488d8330020000       lea      rax, [rbx + 0x230]
0000000142041109  89ab28020000         mov      dword ptr [rbx + 0x228], ebp
000000014204110f  48898320020000       mov      qword ptr [rbx + 0x220], rax
0000000142041116  488d8380020000       lea      rax, [rbx + 0x280]
000000014204111d  48898370020000       mov      qword ptr [rbx + 0x270], rax
0000000142041124  488d83a0020000       lea      rax, [rbx + 0x2a0]
000000014204112b  48898390020000       mov      qword ptr [rbx + 0x290], rax
0000000142041132  488d83b8020000       lea      rax, [rbx + 0x2b8]
0000000142041139  488983a8020000       mov      qword ptr [rbx + 0x2a8], rax
0000000142041140  c7832c02000004000080 mov      dword ptr [rbx + 0x22c], 0x80000004
000000014204114a  89ab78020000         mov      dword ptr [rbx + 0x278], ebp
0000000142041150  c7837c02000004000080 mov      dword ptr [rbx + 0x27c], 0x80000004
000000014204115a  89ab98020000         mov      dword ptr [rbx + 0x298], ebp
0000000142041160  c7839c02000004000080 mov      dword ptr [rbx + 0x29c], 0x80000004
000000014204116a  89abb0020000         mov      dword ptr [rbx + 0x2b0], ebp
0000000142041170  488d83e8020000       lea      rax, [rbx + 0x2e8]
0000000142041177  488983d8020000       mov      qword ptr [rbx + 0x2d8], rax
000000014204117e  488d8300030000       lea      rax, [rbx + 0x300]
0000000142041185  c783b402000004000080 mov      dword ptr [rbx + 0x2b4], 0x80000004
000000014204118f  89abe0020000         mov      dword ptr [rbx + 0x2e0], ebp
0000000142041195  c783e402000004000080 mov      dword ptr [rbx + 0x2e4], 0x80000004
000000014204119f  488983f0020000       mov      qword ptr [rbx + 0x2f0], rax
00000001420411a6  89abf8020000         mov      dword ptr [rbx + 0x2f8], ebp
00000001420411ac  c783fc02000002000080 mov      dword ptr [rbx + 0x2fc], 0x80000002
00000001420411b6  89aba8050000         mov      dword ptr [rbx + 0x5a8], ebp
00000001420411bc  c683b0050000ff       mov      byte ptr [rbx + 0x5b0], 0xff
00000001420411c3  f0ff460c             lock inc dword ptr [rsi + 0xc]
00000001420411c7  f0ff460c             lock inc dword ptr [rsi + 0xc]
00000001420411cb  8b5330               mov      edx, dword ptr [rbx + 0x30]
00000001420411ce  488d4b28             lea      rcx, [rbx + 0x28]
00000001420411d2  ffc2                 inc      edx
00000001420411d4  e8476f51fe           call     0x140558120
00000001420411d9  84c0                 test     al, al
00000001420411db  740f                 je       0x1420411ec
00000001420411dd  48634b30             movsxd   rcx, dword ptr [rbx + 0x30]
00000001420411e1  488b4328             mov      rax, qword ptr [rbx + 0x28]
00000001420411e5  488934c8             mov      qword ptr [rax + rcx*8], rsi
00000001420411e9  ff4330               inc      dword ptr [rbx + 0x30]
00000001420411ec  488d8b90050000       lea      rcx, [rbx + 0x590]
00000001420411f3  4088abb3050000       mov      byte ptr [rbx + 0x5b3], bpl
00000001420411fa  ba10000000           mov      edx, 0x10
00000001420411ff  48896b18             mov      qword ptr [rbx + 0x18], rbp
0000000142041203  e82822beff           call     0x141c23430
0000000142041208  488b742440           mov      rsi, qword ptr [rsp + 0x40]
000000014204120d  488bc3               mov      rax, rbx
0000000142041210  4889aba0050000       mov      qword ptr [rbx + 0x5a0], rbp
0000000142041217  89abac050000         mov      dword ptr [rbx + 0x5ac], ebp
000000014204121d  6689abb1050000       mov      word ptr [rbx + 0x5b1], bp
0000000142041224  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142041229  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
000000014204122e  4883c420             add      rsp, 0x20
0000000142041232  5f                   pop      rdi
0000000142041233  c3                   ret      
