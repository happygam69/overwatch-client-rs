; 0x142046520..0x1420466b0 linear .pdata disassembly
0000000142046520  4057                 push     rdi
0000000142046522  4883ec20             sub      rsp, 0x20
0000000142046526  48895c2438           mov      qword ptr [rsp + 0x38], rbx
000000014204652b  488bf9               mov      rdi, rcx
000000014204652e  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000142046533  bb01000000           mov      ebx, 1
0000000142046538  e8f327adff           call     0x141b18d30
000000014204653d  8bf0                 mov      esi, eax
000000014204653f  90                   nop      
0000000142046540  8b5720               mov      edx, dword ptr [rdi + 0x20]
0000000142046543  90                   nop      
0000000142046544  8bc2                 mov      eax, edx
0000000142046546  f7c200f0ffff         test     edx, 0xfffff000
000000014204654c  0f850a010000         jne      0x14204665c
0000000142046552  8d8e00100000         lea      ecx, [rsi + 0x1000]
0000000142046558  f00fb14f20           lock cmpxchg dword ptr [rdi + 0x20], ecx
000000014204655d  0f8525010000         jne      0x142046688
0000000142046563  33f6                 xor      esi, esi
0000000142046565  397730               cmp      dword ptr [rdi + 0x30], esi
0000000142046568  7e49                 jle      0x1420465b3
000000014204656a  4c89742448           mov      qword ptr [rsp + 0x48], r14
000000014204656f  4533f6               xor      r14d, r14d
0000000142046572  488b4728             mov      rax, qword ptr [rdi + 0x28]
0000000142046576  498b1c06             mov      rbx, qword ptr [r14 + rax]
000000014204657a  b8ffffffff           mov      eax, 0xffffffff
000000014204657f  f00fc1430c           lock xadd dword ptr [rbx + 0xc], eax
0000000142046584  83f801               cmp      eax, 1
0000000142046587  751a                 jne      0x1420465a3
0000000142046589  488b03               mov      rax, qword ptr [rbx]
000000014204658c  488bcb               mov      rcx, rbx
000000014204658f  ff5030               call     qword ptr [rax + 0x30]
0000000142046592  84c0                 test     al, al
0000000142046594  750d                 jne      0x1420465a3
0000000142046596  488b03               mov      rax, qword ptr [rbx]
0000000142046599  ba05000000           mov      edx, 5
000000014204659e  488bcb               mov      rcx, rbx
00000001420465a1  ff10                 call     qword ptr [rax]
00000001420465a3  ffc6                 inc      esi
00000001420465a5  4983c608             add      r14, 8
00000001420465a9  3b7730               cmp      esi, dword ptr [rdi + 0x30]
00000001420465ac  7cc4                 jl       0x142046572
00000001420465ae  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
00000001420465b3  33f6                 xor      esi, esi
00000001420465b5  c7473000000000       mov      dword ptr [rdi + 0x30], 0
00000001420465bc  39b7f8020000         cmp      dword ptr [rdi + 0x2f8], esi
00000001420465c2  7e2f                 jle      0x1420465f3
00000001420465c4  33db                 xor      ebx, ebx
00000001420465c6  66660f1f840000000000 nop      word ptr [rax + rax]
00000001420465d0  488b8ff0020000       mov      rcx, qword ptr [rdi + 0x2f0]
00000001420465d7  bac0000000           mov      edx, 0xc0
00000001420465dc  488b0c0b             mov      rcx, qword ptr [rbx + rcx]
00000001420465e0  e8ab99b6ff           call     0x141baff90
00000001420465e5  ffc6                 inc      esi
00000001420465e7  488d5b08             lea      rbx, [rbx + 8]
00000001420465eb  3bb7f8020000         cmp      esi, dword ptr [rdi + 0x2f8]
00000001420465f1  7cdd                 jl       0x1420465d0
00000001420465f3  488b8fa0050000       mov      rcx, qword ptr [rdi + 0x5a0]
00000001420465fa  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001420465ff  c787f802000000000000 mov      dword ptr [rdi + 0x2f8], 0
0000000142046609  4885c9               test     rcx, rcx
000000014204660c  741b                 je       0x142046629
000000014204660e  6690                 nop      
0000000142046610  488b9990020000       mov      rbx, qword ptr [rcx + 0x290]
0000000142046617  ba98020000           mov      edx, 0x298
000000014204661c  e86f99b6ff           call     0x141baff90
0000000142046621  488bcb               mov      rcx, rbx
0000000142046624  4885db               test     rbx, rbx
0000000142046627  75e7                 jne      0x142046610
0000000142046629  8b4720               mov      eax, dword ptr [rdi + 0x20]
000000014204662c  90                   nop      
000000014204662d  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000142046632  0500f0ffff           add      eax, 0xfffff000
0000000142046637  a900f03f00           test     eax, 0x3ff000
000000014204663c  7569                 jne      0x1420466a7
000000014204663e  a90000c0ff           test     eax, 0xffc00000
0000000142046643  7460                 je       0x1420466a5
0000000142046645  8b4720               mov      eax, dword ptr [rdi + 0x20]
0000000142046648  90                   nop      
0000000142046649  0500004000           add      eax, 0x400000
000000014204664e  25000cc0ff           and      eax, 0xffc00c00
0000000142046653  874720               xchg     dword ptr [rdi + 0x20], eax
0000000142046656  4883c420             add      rsp, 0x20
000000014204665a  5f                   pop      rdi
000000014204665b  c3                   ret      
000000014204665c  25ff030000           and      eax, 0x3ff
0000000142046661  3bf0                 cmp      esi, eax
0000000142046663  7515                 jne      0x14204667a
0000000142046665  8d8a00100000         lea      ecx, [rdx + 0x1000]
000000014204666b  8bc2                 mov      eax, edx
000000014204666d  f00fb14f20           lock cmpxchg dword ptr [rdi + 0x20], ecx
0000000142046672  0f84ebfeffff         je       0x142046563
0000000142046678  eb0e                 jmp      0x142046688
000000014204667a  0fbae20a             bt       edx, 0xa
000000014204667e  7208                 jb       0x142046688
0000000142046680  f0814f2000040000     lock or  dword ptr [rdi + 0x20], 0x400
0000000142046688  83fb10               cmp      ebx, 0x10
000000014204668b  7707                 ja       0x142046694
000000014204668d  03db                 add      ebx, ebx
000000014204668f  e9acfeffff           jmp      0x142046540
0000000142046694  33c9                 xor      ecx, ecx
0000000142046696  bb01000000           mov      ebx, 1
000000014204669b  e8a022c0ff           call     0x141c48940
00000001420466a0  e99bfeffff           jmp      0x142046540
00000001420466a5  33c0                 xor      eax, eax
00000001420466a7  874720               xchg     dword ptr [rdi + 0x20], eax
00000001420466aa  4883c420             add      rsp, 0x20
00000001420466ae  5f                   pop      rdi
00000001420466af  c3                   ret      
