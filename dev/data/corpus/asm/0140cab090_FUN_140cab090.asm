; 0x140cab090..0x140cab0e7 linear .pdata disassembly
0000000140cab090  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cab095  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140cab09a  57                   push     rdi
0000000140cab09b  4883ec20             sub      rsp, 0x20
0000000140cab09f  488bfa               mov      rdi, rdx
0000000140cab0a2  488bf1               mov      rsi, rcx
0000000140cab0a5  488bcf               mov      rcx, rdi
0000000140cab0a8  ba02000000           mov      edx, 2
0000000140cab0ad  e83e8297ff           call     0x1406232f0
0000000140cab0b2  488bd8               mov      rbx, rax
0000000140cab0b5  488bcf               mov      rcx, rdi
0000000140cab0b8  83cbfc               or       ebx, 0xfffffffc
0000000140cab0bb  c1e31d               shl      ebx, 0x1d
0000000140cab0be  e87df6fb00           call     0x141c6a740
0000000140cab0c3  0bc3                 or       eax, ebx
0000000140cab0c5  a9ffffff1f           test     eax, 0x1fffffff
0000000140cab0ca  7506                 jne      0x140cab0d2
0000000140cab0cc  8b0516d04d03         mov      eax, dword ptr [rip + 0x34dd016]
0000000140cab0d2  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140cab0d7  8906                 mov      dword ptr [rsi], eax
0000000140cab0d9  488bc6               mov      rax, rsi
0000000140cab0dc  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140cab0e1  4883c420             add      rsp, 0x20
0000000140cab0e5  5f                   pop      rdi
0000000140cab0e6  c3                   ret      
