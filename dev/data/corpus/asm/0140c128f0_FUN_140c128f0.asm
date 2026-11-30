; 0x140c128f0..0x140c12ada linear .pdata disassembly
0000000140c128f0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140c128f5  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140c128fa  57                   push     rdi
0000000140c128fb  4883ec20             sub      rsp, 0x20
0000000140c128ff  8b4108               mov      eax, dword ptr [rcx + 8]
0000000140c12902  488d7908             lea      rdi, [rcx + 8]
0000000140c12906  4863da               movsxd   rbx, edx
0000000140c12909  488bf1               mov      rsi, rcx
0000000140c1290c  3bd8                 cmp      ebx, eax
0000000140c1290e  7d19                 jge      0x140c12929
0000000140c12910  4869cb78010000       imul     rcx, rbx, 0x178
0000000140c12917  2bc3                 sub      eax, ebx
0000000140c12919  48030e               add      rcx, qword ptr [rsi]
0000000140c1291c  4863d0               movsxd   rdx, eax
0000000140c1291f  e89cf898ff           call     0x1405a21c0
0000000140c12924  e99d010000           jmp      0x140c12ac6
0000000140c12929  0f8e97010000         jle      0x140c12ac6
0000000140c1292f  8b410c               mov      eax, dword ptr [rcx + 0xc]
0000000140c12932  4c8bc7               mov      r8, rdi
0000000140c12935  03c0                 add      eax, eax
0000000140c12937  d1f8                 sar      eax, 1
0000000140c12939  3bd8                 cmp      ebx, eax
0000000140c1293b  7e1f                 jle      0x140c1295c
0000000140c1293d  8bd3                 mov      edx, ebx
0000000140c1293f  e80cfd98ff           call     0x1405a2650
0000000140c12944  84c0                 test     al, al
0000000140c12946  7510                 jne      0x140c12958
0000000140c12948  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140c1294d  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140c12952  4883c420             add      rsp, 0x20
0000000140c12956  5f                   pop      rdi
0000000140c12957  c3                   ret      
0000000140c12958  4c8d4608             lea      r8, [rsi + 8]
0000000140c1295c  486317               movsxd   rdx, dword ptr [rdi]
0000000140c1295f  8bc3                 mov      eax, ebx
0000000140c12961  2bc2                 sub      eax, edx
0000000140c12963  498bf8               mov      rdi, r8
0000000140c12966  4869ca78010000       imul     rcx, rdx, 0x178
0000000140c1296d  4898                 cdqe     
0000000140c1296f  48030e               add      rcx, qword ptr [rsi]
0000000140c12972  4869d078010000       imul     rdx, rax, 0x178
0000000140c12979  4803d1               add      rdx, rcx
0000000140c1297c  483bca               cmp      rcx, rdx
0000000140c1297f  0f8441010000         je       0x140c12ac6
0000000140c12985  4883c110             add      rcx, 0x10
0000000140c12989  4533c0               xor      r8d, r8d
0000000140c1298c  0f1f4000             nop      dword ptr [rax]
0000000140c12990  4c8941f0             mov      qword ptr [rcx - 0x10], r8
0000000140c12994  4c8941f8             mov      qword ptr [rcx - 8], r8
0000000140c12998  4c8901               mov      qword ptr [rcx], r8
0000000140c1299b  44894108             mov      dword ptr [rcx + 8], r8d
0000000140c1299f  4488410c             mov      byte ptr [rcx + 0xc], r8b
0000000140c129a3  4c894110             mov      qword ptr [rcx + 0x10], r8
0000000140c129a7  4c894118             mov      qword ptr [rcx + 0x18], r8
0000000140c129ab  4c894120             mov      qword ptr [rcx + 0x20], r8
0000000140c129af  4c894128             mov      qword ptr [rcx + 0x28], r8
0000000140c129b3  4c894130             mov      qword ptr [rcx + 0x30], r8
0000000140c129b7  4c894138             mov      qword ptr [rcx + 0x38], r8
0000000140c129bb  4c894140             mov      qword ptr [rcx + 0x40], r8
0000000140c129bf  4c894148             mov      qword ptr [rcx + 0x48], r8
0000000140c129c3  4c894150             mov      qword ptr [rcx + 0x50], r8
0000000140c129c7  4c894170             mov      qword ptr [rcx + 0x70], r8
0000000140c129cb  4c894178             mov      qword ptr [rcx + 0x78], r8
0000000140c129cf  4c898180000000       mov      qword ptr [rcx + 0x80], r8
0000000140c129d6  4c898188000000       mov      qword ptr [rcx + 0x88], r8
0000000140c129dd  4c898190000000       mov      qword ptr [rcx + 0x90], r8
0000000140c129e4  4c898198000000       mov      qword ptr [rcx + 0x98], r8
0000000140c129eb  4c8981a0000000       mov      qword ptr [rcx + 0xa0], r8
0000000140c129f2  4c8981a8000000       mov      qword ptr [rcx + 0xa8], r8
0000000140c129f9  4c8981b0000000       mov      qword ptr [rcx + 0xb0], r8
0000000140c12a00  4c8981b8000000       mov      qword ptr [rcx + 0xb8], r8
0000000140c12a07  4c8981c0000000       mov      qword ptr [rcx + 0xc0], r8
0000000140c12a0e  4c8981e0000000       mov      qword ptr [rcx + 0xe0], r8
0000000140c12a15  4c8981e8000000       mov      qword ptr [rcx + 0xe8], r8
0000000140c12a1c  4c8981f0000000       mov      qword ptr [rcx + 0xf0], r8
0000000140c12a23  4c898100010000       mov      qword ptr [rcx + 0x100], r8
0000000140c12a2a  4c898108010000       mov      qword ptr [rcx + 0x108], r8
0000000140c12a31  4c898110010000       mov      qword ptr [rcx + 0x110], r8
0000000140c12a38  4c898118010000       mov      qword ptr [rcx + 0x118], r8
0000000140c12a3f  4c898120010000       mov      qword ptr [rcx + 0x120], r8
0000000140c12a46  4c898128010000       mov      qword ptr [rcx + 0x128], r8
0000000140c12a4d  4c898130010000       mov      qword ptr [rcx + 0x130], r8
0000000140c12a54  4c898138010000       mov      qword ptr [rcx + 0x138], r8
0000000140c12a5b  4c898140010000       mov      qword ptr [rcx + 0x140], r8
0000000140c12a62  4c898148010000       mov      qword ptr [rcx + 0x148], r8
0000000140c12a69  4c898150010000       mov      qword ptr [rcx + 0x150], r8
0000000140c12a70  4c898158010000       mov      qword ptr [rcx + 0x158], r8
0000000140c12a77  4c894158             mov      qword ptr [rcx + 0x58], r8
0000000140c12a7b  4c894160             mov      qword ptr [rcx + 0x60], r8
0000000140c12a7f  4c894168             mov      qword ptr [rcx + 0x68], r8
0000000140c12a83  4c8981c8000000       mov      qword ptr [rcx + 0xc8], r8
0000000140c12a8a  4c8981d0000000       mov      qword ptr [rcx + 0xd0], r8
0000000140c12a91  4c8981d8000000       mov      qword ptr [rcx + 0xd8], r8
0000000140c12a98  4c8981f8000000       mov      qword ptr [rcx + 0xf8], r8
0000000140c12a9f  6644898160010000     mov      word ptr [rcx + 0x160], r8w
0000000140c12aa7  44888162010000       mov      byte ptr [rcx + 0x162], r8b
0000000140c12aae  488d8978010000       lea      rcx, [rcx + 0x178]
0000000140c12ab5  488d41f0             lea      rax, [rcx - 0x10]
0000000140c12ab9  483bc2               cmp      rax, rdx
0000000140c12abc  0f85cefeffff         jne      0x140c12990
0000000140c12ac2  488d7e08             lea      rdi, [rsi + 8]
0000000140c12ac6  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140c12acb  b001                 mov      al, 1
0000000140c12acd  891f                 mov      dword ptr [rdi], ebx
0000000140c12acf  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140c12ad4  4883c420             add      rsp, 0x20
0000000140c12ad8  5f                   pop      rdi
0000000140c12ad9  c3                   ret      
