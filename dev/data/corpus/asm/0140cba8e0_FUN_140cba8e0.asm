; 0x140cba8e0..0x140cbaa7c linear .pdata disassembly
0000000140cba8e0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cba8e5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cba8ea  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cba8ef  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140cba8f4  4154                 push     r12
0000000140cba8f6  4156                 push     r14
0000000140cba8f8  4157                 push     r15
0000000140cba8fa  4883ec20             sub      rsp, 0x20
0000000140cba8fe  4c8be2               mov      r12, rdx
0000000140cba901  4963d8               movsxd   rbx, r8d
0000000140cba904  488b11               mov      rdx, qword ptr [rcx]
0000000140cba907  488bf1               mov      rsi, rcx
0000000140cba90a  4869fb88010000       imul     rdi, rbx, 0x188
0000000140cba911  498bcc               mov      rcx, r12
0000000140cba914  4803d7               add      rdx, rdi
0000000140cba917  e8f493feff           call     0x140ca3d10
0000000140cba91c  488b2e               mov      rbp, qword ptr [rsi]
0000000140cba91f  8b4608               mov      eax, dword ptr [rsi + 8]
0000000140cba922  4803ef               add      rbp, rdi
0000000140cba925  2bc3                 sub      eax, ebx
0000000140cba927  ffc8                 dec      eax
0000000140cba929  4c63f8               movsxd   r15, eax
0000000140cba92c  4c8db588010000       lea      r14, [rbp + 0x188]
0000000140cba933  493bee               cmp      rbp, r14
0000000140cba936  0f84eb000000         je       0x140cbaa27
0000000140cba93c  85c0                 test     eax, eax
0000000140cba93e  0f84e3000000         je       0x140cbaa27
0000000140cba944  498bd6               mov      rdx, r14
0000000140cba947  488bcd               mov      rcx, rbp
0000000140cba94a  498bde               mov      rbx, r14
0000000140cba94d  488bfd               mov      rdi, rbp
0000000140cba950  4981c688010000       add      r14, 0x188
0000000140cba957  4881c588010000       add      rbp, 0x188
0000000140cba95e  8b4208               mov      eax, dword ptr [rdx + 8]
0000000140cba961  488d5228             lea      rdx, [rdx + 0x28]
0000000140cba965  894108               mov      dword ptr [rcx + 8], eax
0000000140cba968  488d4928             lea      rcx, [rcx + 0x28]
0000000140cba96c  488b42e8             mov      rax, qword ptr [rdx - 0x18]
0000000140cba970  488941e8             mov      qword ptr [rcx - 0x18], rax
0000000140cba974  8b42f0               mov      eax, dword ptr [rdx - 0x10]
0000000140cba977  8941f0               mov      dword ptr [rcx - 0x10], eax
0000000140cba97a  8b42f4               mov      eax, dword ptr [rdx - 0xc]
0000000140cba97d  8941f4               mov      dword ptr [rcx - 0xc], eax
0000000140cba980  8b42f8               mov      eax, dword ptr [rdx - 8]
0000000140cba983  8941f8               mov      dword ptr [rcx - 8], eax
0000000140cba986  e8f59cfeff           call     0x140ca4680
0000000140cba98b  0fb68358010000       movzx    eax, byte ptr [rbx + 0x158]
0000000140cba992  888758010000         mov      byte ptr [rdi + 0x158], al
0000000140cba998  0fb68359010000       movzx    eax, byte ptr [rbx + 0x159]
0000000140cba99f  888759010000         mov      byte ptr [rdi + 0x159], al
0000000140cba9a5  8b835c010000         mov      eax, dword ptr [rbx + 0x15c]
0000000140cba9ab  89875c010000         mov      dword ptr [rdi + 0x15c], eax
0000000140cba9b1  8b8360010000         mov      eax, dword ptr [rbx + 0x160]
0000000140cba9b7  898760010000         mov      dword ptr [rdi + 0x160], eax
0000000140cba9bd  8b8364010000         mov      eax, dword ptr [rbx + 0x164]
0000000140cba9c3  898764010000         mov      dword ptr [rdi + 0x164], eax
0000000140cba9c9  8b8368010000         mov      eax, dword ptr [rbx + 0x168]
0000000140cba9cf  898768010000         mov      dword ptr [rdi + 0x168], eax
0000000140cba9d5  8b836c010000         mov      eax, dword ptr [rbx + 0x16c]
0000000140cba9db  89876c010000         mov      dword ptr [rdi + 0x16c], eax
0000000140cba9e1  8b8370010000         mov      eax, dword ptr [rbx + 0x170]
0000000140cba9e7  898770010000         mov      dword ptr [rdi + 0x170], eax
0000000140cba9ed  8b8374010000         mov      eax, dword ptr [rbx + 0x174]
0000000140cba9f3  898774010000         mov      dword ptr [rdi + 0x174], eax
0000000140cba9f9  8b8378010000         mov      eax, dword ptr [rbx + 0x178]
0000000140cba9ff  898778010000         mov      dword ptr [rdi + 0x178], eax
0000000140cbaa05  8b837c010000         mov      eax, dword ptr [rbx + 0x17c]
0000000140cbaa0b  89877c010000         mov      dword ptr [rdi + 0x17c], eax
0000000140cbaa11  8b8380010000         mov      eax, dword ptr [rbx + 0x180]
0000000140cbaa17  898780010000         mov      dword ptr [rdi + 0x180], eax
0000000140cbaa1d  4983ef01             sub      r15, 1
0000000140cbaa21  0f851dffffff         jne      0x140cba944
0000000140cbaa27  48634608             movsxd   rax, dword ptr [rsi + 8]
0000000140cbaa2b  4869f888010000       imul     rdi, rax, 0x188
0000000140cbaa32  48033e               add      rdi, qword ptr [rsi]
0000000140cbaa35  488d9f78feffff       lea      rbx, [rdi - 0x188]
0000000140cbaa3c  483bdf               cmp      rbx, rdi
0000000140cbaa3f  7416                 je       0x140cbaa57
0000000140cbaa41  488b03               mov      rax, qword ptr [rbx]
0000000140cbaa44  33d2                 xor      edx, edx
0000000140cbaa46  488bcb               mov      rcx, rbx
0000000140cbaa49  ff10                 call     qword ptr [rax]
0000000140cbaa4b  4881c388010000       add      rbx, 0x188
0000000140cbaa52  483bdf               cmp      rbx, rdi
0000000140cbaa55  75ea                 jne      0x140cbaa41
0000000140cbaa57  ff4e08               dec      dword ptr [rsi + 8]
0000000140cbaa5a  498bc4               mov      rax, r12
0000000140cbaa5d  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140cbaa62  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140cbaa67  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000140cbaa6c  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
0000000140cbaa71  4883c420             add      rsp, 0x20
0000000140cbaa75  415f                 pop      r15
0000000140cbaa77  415e                 pop      r14
0000000140cbaa79  415c                 pop      r12
0000000140cbaa7b  c3                   ret      
