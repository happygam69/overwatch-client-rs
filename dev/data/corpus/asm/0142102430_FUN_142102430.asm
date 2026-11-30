; 0x142102430..0x1421024aa linear .pdata disassembly
0000000142102430  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142102435  48896c2410           mov      qword ptr [rsp + 0x10], rbp
000000014210243a  4889742418           mov      qword ptr [rsp + 0x18], rsi
000000014210243f  57                   push     rdi
0000000142102440  4883ec20             sub      rsp, 0x20
0000000142102444  0fb78228020000       movzx    eax, word ptr [rdx + 0x228]
000000014210244b  488bda               mov      rbx, rdx
000000014210244e  488bbab8010000       mov      rdi, qword ptr [rdx + 0x1b8]
0000000142102455  488be9               mov      rbp, rcx
0000000142102458  488bcb               mov      rcx, rbx
000000014210245b  4c8d0440             lea      r8, [rax + rax*2]
000000014210245f  488b07               mov      rax, qword ptr [rdi]
0000000142102462  4a8d34c0             lea      rsi, [rax + r8*8]
0000000142102466  41b001               mov      r8b, 1
0000000142102469  488bd6               mov      rdx, rsi
000000014210246c  e83f000000           call     0x1421024b0
0000000142102471  48b80000000000080000 movabs   rax, 0x80000000000
000000014210247b  48858330020000       test     qword ptr [rbx + 0x230], rax
0000000142102482  7404                 je       0x142102488
0000000142102484  c6453c01             mov      byte ptr [rbp + 0x3c], 1
0000000142102488  4c8bc6               mov      r8, rsi
000000014210248b  488bd3               mov      rdx, rbx
000000014210248e  488bcf               mov      rcx, rdi
0000000142102491  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142102496  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
000000014210249b  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001421024a0  4883c420             add      rsp, 0x20
00000001421024a4  5f                   pop      rdi
00000001421024a5  e9060e0000           jmp      0x1421032b0
