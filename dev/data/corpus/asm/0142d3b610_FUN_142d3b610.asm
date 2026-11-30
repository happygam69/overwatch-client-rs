; 0x142d3b610..0x142d3b69d linear .pdata disassembly
0000000142d3b610  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142d3b615  48897c2410           mov      qword ptr [rsp + 0x10], rdi
0000000142d3b61a  488bda               mov      rbx, rdx
0000000142d3b61d  4885c9               test     rcx, rcx
0000000142d3b620  746e                 je       0x142d3b690
0000000142d3b622  4c8b5120             mov      r10, qword ptr [rcx + 0x20]
0000000142d3b626  33c0                 xor      eax, eax
0000000142d3b628  4c8b4918             mov      r9, qword ptr [rcx + 0x18]
0000000142d3b62c  4983fa01             cmp      r10, 1
0000000142d3b630  bf0000ffff           mov      edi, 0xffff0000
0000000142d3b635  498d4908             lea      rcx, [r9 + 8]
0000000142d3b639  490f45c9             cmovne   rcx, r9
0000000142d3b63d  448b01               mov      r8d, dword ptr [rcx]
0000000142d3b640  413bc0               cmp      eax, r8d
0000000142d3b643  7d4b                 jge      0x142d3b690
0000000142d3b645  4863d0               movsxd   rdx, eax
0000000142d3b648  498d4908             lea      rcx, [r9 + 8]
0000000142d3b64c  4803d2               add      rdx, rdx
0000000142d3b64f  4983fa01             cmp      r10, 1
0000000142d3b653  490f44c9             cmove    rcx, r9
0000000142d3b657  488b09               mov      rcx, qword ptr [rcx]
0000000142d3b65a  488b54d108           mov      rdx, qword ptr [rcx + rdx*8 + 8]
0000000142d3b65f  488b4a18             mov      rcx, qword ptr [rdx + 0x18]
0000000142d3b663  488bd1               mov      rdx, rcx
0000000142d3b666  0fb7c9               movzx    ecx, cx
0000000142d3b669  4823d7               and      rdx, rdi
0000000142d3b66c  4881cacd000000       or       rdx, 0xcd
0000000142d3b673  48c1e210             shl      rdx, 0x10
0000000142d3b677  480bd1               or       rdx, rcx
0000000142d3b67a  483bd3               cmp      rdx, rbx
0000000142d3b67d  7404                 je       0x142d3b683
0000000142d3b67f  ffc0                 inc      eax
0000000142d3b681  ebbd                 jmp      0x142d3b640
0000000142d3b683  b001                 mov      al, 1
0000000142d3b685  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142d3b68a  488b7c2410           mov      rdi, qword ptr [rsp + 0x10]
0000000142d3b68f  c3                   ret      
0000000142d3b690  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142d3b695  32c0                 xor      al, al
0000000142d3b697  488b7c2410           mov      rdi, qword ptr [rsp + 0x10]
0000000142d3b69c  c3                   ret      
