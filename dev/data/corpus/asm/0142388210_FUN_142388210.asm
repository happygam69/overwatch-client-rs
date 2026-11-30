; 0x142388210..0x142388297 linear .pdata disassembly
0000000142388210  4057                 push     rdi
0000000142388212  4883ec20             sub      rsp, 0x20
0000000142388216  488bf9               mov      rdi, rcx
0000000142388219  8b4914               mov      ecx, dword ptr [rcx + 0x14]
000000014238821c  3bd1                 cmp      edx, ecx
000000014238821e  7671                 jbe      0x142388291
0000000142388220  448bc1               mov      r8d, ecx
0000000142388223  48895c2438           mov      qword ptr [rsp + 0x38], rbx
0000000142388228  41d1e8               shr      r8d, 1
000000014238822b  41b908000000         mov      r9d, 8
0000000142388231  4403c1               add      r8d, ecx
0000000142388234  488b0f               mov      rcx, qword ptr [rdi]
0000000142388237  413bd0               cmp      edx, r8d
000000014238823a  440f47c2             cmova    r8d, edx
000000014238823e  488d542430           lea      rdx, [rsp + 0x30]
0000000142388243  488b01               mov      rax, qword ptr [rcx]
0000000142388246  453bc1               cmp      r8d, r9d
0000000142388249  450f42c1             cmovb    r8d, r9d
000000014238824d  49c1e003             shl      r8, 3
0000000142388251  ff5010               call     qword ptr [rax + 0x10]
0000000142388254  448b4710             mov      r8d, dword ptr [rdi + 0x10]
0000000142388258  488bc8               mov      rcx, rax
000000014238825b  488b5708             mov      rdx, qword ptr [rdi + 8]
000000014238825f  49c1e003             shl      r8, 3
0000000142388263  e84860b700           call     0x142efe2b0
0000000142388268  488b0f               mov      rcx, qword ptr [rdi]
000000014238826b  488bd8               mov      rbx, rax
000000014238826e  488b11               mov      rdx, qword ptr [rcx]
0000000142388271  4c8b4230             mov      r8, qword ptr [rdx + 0x30]
0000000142388275  488b5708             mov      rdx, qword ptr [rdi + 8]
0000000142388279  41ffd0               call     r8
000000014238827c  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142388281  48c1e803             shr      rax, 3
0000000142388285  48895f08             mov      qword ptr [rdi + 8], rbx
0000000142388289  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
000000014238828e  894714               mov      dword ptr [rdi + 0x14], eax
0000000142388291  4883c420             add      rsp, 0x20
0000000142388295  5f                   pop      rdi
0000000142388296  c3                   ret      
