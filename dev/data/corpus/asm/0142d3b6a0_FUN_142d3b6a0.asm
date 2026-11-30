; 0x142d3b6a0..0x142d3b768 linear .pdata disassembly
0000000142d3b6a0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142d3b6a5  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142d3b6aa  57                   push     rdi
0000000142d3b6ab  4883ec20             sub      rsp, 0x20
0000000142d3b6af  488bfa               mov      rdi, rdx
0000000142d3b6b2  e8d98329ff           call     0x141fd3a90
0000000142d3b6b7  488bd8               mov      rbx, rax
0000000142d3b6ba  4885c0               test     rax, rax
0000000142d3b6bd  0f8493000000         je       0x142d3b756
0000000142d3b6c3  488b08               mov      rcx, qword ptr [rax]
0000000142d3b6c6  488d1553891801       lea      rdx, [rip + 0x1188953]
0000000142d3b6cd  4c8b4110             mov      r8, qword ptr [rcx + 0x10]
0000000142d3b6d1  488bc8               mov      rcx, rax
0000000142d3b6d4  41ffd0               call     r8
0000000142d3b6d7  84c0                 test     al, al
0000000142d3b6d9  747b                 je       0x142d3b756
0000000142d3b6db  4c8b4b18             mov      r9, qword ptr [rbx + 0x18]
0000000142d3b6df  4533c0               xor      r8d, r8d
0000000142d3b6e2  4c8b5320             mov      r10, qword ptr [rbx + 0x20]
0000000142d3b6e6  be0000ffff           mov      esi, 0xffff0000
0000000142d3b6eb  4983fa01             cmp      r10, 1
0000000142d3b6ef  498d4108             lea      rax, [r9 + 8]
0000000142d3b6f3  490f45c1             cmovne   rax, r9
0000000142d3b6f7  448b18               mov      r11d, dword ptr [rax]
0000000142d3b6fa  660f1f440000         nop      word ptr [rax + rax]
0000000142d3b700  453bc3               cmp      r8d, r11d
0000000142d3b703  7d51                 jge      0x142d3b756
0000000142d3b705  4963c0               movsxd   rax, r8d
0000000142d3b708  48c1e004             shl      rax, 4
0000000142d3b70c  4983fa01             cmp      r10, 1
0000000142d3b710  7505                 jne      0x142d3b717
0000000142d3b712  490301               add      rax, qword ptr [r9]
0000000142d3b715  eb04                 jmp      0x142d3b71b
0000000142d3b717  49034108             add      rax, qword ptr [r9 + 8]
0000000142d3b71b  488b4008             mov      rax, qword ptr [rax + 8]
0000000142d3b71f  488b4818             mov      rcx, qword ptr [rax + 0x18]
0000000142d3b723  488bd1               mov      rdx, rcx
0000000142d3b726  0fb7c1               movzx    eax, cx
0000000142d3b729  4823d6               and      rdx, rsi
0000000142d3b72c  4881cacd000000       or       rdx, 0xcd
0000000142d3b733  48c1e210             shl      rdx, 0x10
0000000142d3b737  480bd0               or       rdx, rax
0000000142d3b73a  483bd7               cmp      rdx, rdi
0000000142d3b73d  7405                 je       0x142d3b744
0000000142d3b73f  41ffc0               inc      r8d
0000000142d3b742  ebbc                 jmp      0x142d3b700
0000000142d3b744  b001                 mov      al, 1
0000000142d3b746  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142d3b74b  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142d3b750  4883c420             add      rsp, 0x20
0000000142d3b754  5f                   pop      rdi
0000000142d3b755  c3                   ret      
0000000142d3b756  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142d3b75b  32c0                 xor      al, al
0000000142d3b75d  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142d3b762  4883c420             add      rsp, 0x20
0000000142d3b766  5f                   pop      rdi
0000000142d3b767  c3                   ret      
