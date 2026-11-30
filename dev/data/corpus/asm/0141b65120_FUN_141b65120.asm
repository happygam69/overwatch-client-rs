; 0x141b65120..0x141b651a8 linear .pdata disassembly
0000000141b65120  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141b65125  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000141b6512a  57                   push     rdi
0000000141b6512b  4883ec20             sub      rsp, 0x20
0000000141b6512f  33f6                 xor      esi, esi
0000000141b65131  488bf9               mov      rdi, rcx
0000000141b65134  488931               mov      qword ptr [rcx], rsi
0000000141b65137  ba14000000           mov      edx, 0x14
0000000141b6513c  48897108             mov      qword ptr [rcx + 8], rsi
0000000141b65140  48897110             mov      qword ptr [rcx + 0x10], rsi
0000000141b65144  897118               mov      dword ptr [rcx + 0x18], esi
0000000141b65147  4883c11c             add      rcx, 0x1c
0000000141b6514b  e8e0e20b00           call     0x141c23430
0000000141b65150  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141b65155  48c7c1ffffffff       mov      rcx, 0xffffffffffffffff
0000000141b6515c  66894f1c             mov      word ptr [rdi + 0x1c], cx
0000000141b65160  488bc7               mov      rax, rdi
0000000141b65163  897730               mov      dword ptr [rdi + 0x30], esi
0000000141b65166  48897750             mov      qword ptr [rdi + 0x50], rsi
0000000141b6516a  4889775c             mov      qword ptr [rdi + 0x5c], rsi
0000000141b6516e  897764               mov      dword ptr [rdi + 0x64], esi
0000000141b65171  4088776a             mov      byte ptr [rdi + 0x6a], sil
0000000141b65175  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000141b6517a  48c7473400010000     mov      qword ptr [rdi + 0x34], 0x100
0000000141b65182  c7473c0000ffff       mov      dword ptr [rdi + 0x3c], 0xffff0000
0000000141b65189  48c74740ffff7f7f     mov      qword ptr [rdi + 0x40], 0x7f7fffff
0000000141b65191  48894f48             mov      qword ptr [rdi + 0x48], rcx
0000000141b65195  c74758ffffffff       mov      dword ptr [rdi + 0x58], 0xffffffff
0000000141b6519c  66c747680100         mov      word ptr [rdi + 0x68], 1
0000000141b651a2  4883c420             add      rsp, 0x20
0000000141b651a6  5f                   pop      rdi
0000000141b651a7  c3                   ret      
