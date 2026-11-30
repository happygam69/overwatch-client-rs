; 0x141c233c0..0x141c23425 linear .pdata disassembly
0000000141c233c0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141c233c5  57                   push     rdi
0000000141c233c6  4883ec20             sub      rsp, 0x20
0000000141c233ca  418bc0               mov      eax, r8d
0000000141c233cd  8bfa                 mov      edi, edx
0000000141c233cf  c1e708               shl      edi, 8
0000000141c233d2  4183e003             and      r8d, 3
0000000141c233d6  0bfa                 or       edi, edx
0000000141c233d8  c1e802               shr      eax, 2
0000000141c233db  c1e708               shl      edi, 8
0000000141c233de  448bca               mov      r9d, edx
0000000141c233e1  0bfa                 or       edi, edx
0000000141c233e3  488bd9               mov      rbx, rcx
0000000141c233e6  c1e708               shl      edi, 8
0000000141c233e9  0bfa                 or       edi, edx
0000000141c233eb  85c0                 test     eax, eax
0000000141c233ed  741a                 je       0x141c23409
0000000141c233ef  488d148500000000     lea      rdx, [rax*4]
0000000141c233f7  8bc7                 mov      eax, edi
0000000141c233f9  488bca               mov      rcx, rdx
0000000141c233fc  488bfb               mov      rdi, rbx
0000000141c233ff  48c1e902             shr      rcx, 2
0000000141c23403  f3ab                 rep stosd dword ptr [rdi], eax
0000000141c23405  488d0c1a             lea      rcx, [rdx + rbx]
0000000141c23409  4585c0               test     r8d, r8d
0000000141c2340c  7409                 je       0x141c23417
0000000141c2340e  410fb6d1             movzx    edx, r9b
0000000141c23412  e839b52d01           call     0x142efe950
0000000141c23417  488bc3               mov      rax, rbx
0000000141c2341a  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141c2341f  4883c420             add      rsp, 0x20
0000000141c23423  5f                   pop      rdi
0000000141c23424  c3                   ret      
