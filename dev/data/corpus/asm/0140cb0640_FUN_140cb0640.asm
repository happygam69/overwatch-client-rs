; 0x140cb0640..0x140cb079e linear .pdata disassembly
0000000140cb0640  4155                 push     r13
0000000140cb0642  4156                 push     r14
0000000140cb0644  4157                 push     r15
0000000140cb0646  4883ec30             sub      rsp, 0x30
0000000140cb064a  4d69f010020000       imul     r14, r8, 0x210
0000000140cb0651  4c8bfa               mov      r15, rdx
0000000140cb0654  4c8be9               mov      r13, rcx
0000000140cb0657  4c03f1               add      r14, rcx
0000000140cb065a  493bce               cmp      rcx, r14
0000000140cb065d  0f842d010000         je       0x140cb0790
0000000140cb0663  48895c2450           mov      qword ptr [rsp + 0x50], rbx
0000000140cb0668  4533d2               xor      r10d, r10d
0000000140cb066b  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000140cb0670  488d590c             lea      rbx, [rcx + 0xc]
0000000140cb0674  48897c2428           mov      qword ptr [rsp + 0x28], rdi
0000000140cb0679  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000140cb067e  4889742460           mov      qword ptr [rsp + 0x60], rsi
0000000140cb0683  0f1f4000             nop      dword ptr [rax]
0000000140cb0687  660f1f840000000000   nop      word ptr [rax + rax]
0000000140cb0690  498bd7               mov      rdx, r15
0000000140cb0693  448953fc             mov      dword ptr [rbx - 4], r10d
0000000140cb0697  498bef               mov      rbp, r15
0000000140cb069a  c70320000080         mov      dword ptr [rbx], 0x80000020
0000000140cb06a0  488d4304             lea      rax, [rbx + 4]
0000000140cb06a4  4d8bc7               mov      r8, r15
0000000140cb06a7  488943f4             mov      qword ptr [rbx - 0xc], rax
0000000140cb06ab  4d8bcf               mov      r9, r15
0000000140cb06ae  8b4a0c               mov      ecx, dword ptr [rdx + 0xc]
0000000140cb06b1  4d8be7               mov      r12, r15
0000000140cb06b4  8b7d08               mov      edi, dword ptr [rbp + 8]
0000000140cb06b7  4981c710020000       add      r15, 0x210
0000000140cb06be  85c9                 test     ecx, ecx
0000000140cb06c0  796b                 jns      0x140cb072d
0000000140cb06c2  83ff20               cmp      edi, 0x20
0000000140cb06c5  7e2a                 jle      0x140cb06f1
0000000140cb06c7  8bd7                 mov      edx, edi
0000000140cb06c9  488d0d4816d502       lea      rcx, [rip + 0x2d51648]
0000000140cb06d0  c1e204               shl      edx, 4
0000000140cb06d3  41b801000000         mov      r8d, 1
0000000140cb06d9  e8b22df700           call     0x141c23490
0000000140cb06de  4533d2               xor      r10d, r10d
0000000140cb06e1  4885c0               test     rax, rax
0000000140cb06e4  418bf2               mov      esi, r10d
0000000140cb06e7  0f45f7               cmovne   esi, edi
0000000140cb06ea  7405                 je       0x140cb06f1
0000000140cb06ec  418bfa               mov      edi, r10d
0000000140cb06ef  eb0e                 jmp      0x140cb06ff
0000000140cb06f1  8b3b                 mov      edi, dword ptr [rbx]
0000000140cb06f3  488b43f4             mov      rax, qword ptr [rbx - 0xc]
0000000140cb06f7  8d343f               lea      esi, [rdi + rdi]
0000000140cb06fa  d1fe                 sar      esi, 1
0000000140cb06fc  c1ef1f               shr      edi, 0x1f
0000000140cb06ff  4c634508             movsxd   r8, dword ptr [rbp + 8]
0000000140cb0703  488bc8               mov      rcx, rax
0000000140cb0706  498b1424             mov      rdx, qword ptr [r12]
0000000140cb070a  49c1e004             shl      r8, 4
0000000140cb070e  e89ddb2402           call     0x142efe2b0
0000000140cb0713  c1e71f               shl      edi, 0x1f
0000000140cb0716  0fbaf61f             btr      esi, 0x1f
0000000140cb071a  0bfe                 or       edi, esi
0000000140cb071c  488943f4             mov      qword ptr [rbx - 0xc], rax
0000000140cb0720  8b4508               mov      eax, dword ptr [rbp + 8]
0000000140cb0723  4533d2               xor      r10d, r10d
0000000140cb0726  893b                 mov      dword ptr [rbx], edi
0000000140cb0728  8943fc               mov      dword ptr [rbx - 4], eax
0000000140cb072b  eb32                 jmp      0x140cb075f
0000000140cb072d  85ff                 test     edi, edi
0000000140cb072f  7f08                 jg       0x140cb0739
0000000140cb0731  8d0409               lea      eax, [rcx + rcx]
0000000140cb0734  83f840               cmp      eax, 0x40
0000000140cb0737  7e2a                 jle      0x140cb0763
0000000140cb0739  0fbaf11f             btr      ecx, 0x1f
0000000140cb073d  8bc1                 mov      eax, ecx
0000000140cb073f  0d00000080           or       eax, 0x80000000
0000000140cb0744  8903                 mov      dword ptr [rbx], eax
0000000140cb0746  8b4508               mov      eax, dword ptr [rbp + 8]
0000000140cb0749  8943fc               mov      dword ptr [rbx - 4], eax
0000000140cb074c  498b01               mov      rax, qword ptr [r9]
0000000140cb074f  488943f4             mov      qword ptr [rbx - 0xc], rax
0000000140cb0753  890b                 mov      dword ptr [rbx], ecx
0000000140cb0755  81620c00000080       and      dword ptr [rdx + 0xc], 0x80000000
0000000140cb075c  4d8910               mov      qword ptr [r8], r10
0000000140cb075f  44895508             mov      dword ptr [rbp + 8], r10d
0000000140cb0763  4881c310020000       add      rbx, 0x210
0000000140cb076a  488d43f4             lea      rax, [rbx - 0xc]
0000000140cb076e  493bc6               cmp      rax, r14
0000000140cb0771  0f8519ffffff         jne      0x140cb0690
0000000140cb0777  4c8b642420           mov      r12, qword ptr [rsp + 0x20]
0000000140cb077c  488b7c2428           mov      rdi, qword ptr [rsp + 0x28]
0000000140cb0781  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000140cb0786  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000140cb078b  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000140cb0790  498bc5               mov      rax, r13
0000000140cb0793  4883c430             add      rsp, 0x30
0000000140cb0797  415f                 pop      r15
0000000140cb0799  415e                 pop      r14
0000000140cb079b  415d                 pop      r13
0000000140cb079d  c3                   ret      
