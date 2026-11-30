; 0x142042e90..0x142042ff1 linear .pdata disassembly
0000000142042e90  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142042e95  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142042e9a  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142042e9f  57                   push     rdi
0000000142042ea0  4883ec20             sub      rsp, 0x20
0000000142042ea4  8bf2                 mov      esi, edx
0000000142042ea6  488bf9               mov      rdi, rcx
0000000142042ea9  bb01000000           mov      ebx, 1
0000000142042eae  bd00040000           mov      ebp, 0x400
0000000142042eb3  8b07                 mov      eax, dword ptr [rdi]
0000000142042eb5  90                   nop      
0000000142042eb6  a900f4ffff           test     eax, 0xfffff400
0000000142042ebb  753b                 jne      0x142042ef8
0000000142042ebd  f00fb12f             lock cmpxchg dword ptr [rdi], ebp
0000000142042ec1  7542                 jne      0x142042f05
0000000142042ec3  48634768             movsxd   rax, dword ptr [rdi + 0x68]
0000000142042ec7  4533d2               xor      r10d, r10d
0000000142042eca  458bc2               mov      r8d, r10d
0000000142042ecd  85c0                 test     eax, eax
0000000142042ecf  0f8e04010000         jle      0x142042fd9
0000000142042ed5  488bd0               mov      rdx, rax
0000000142042ed8  418bca               mov      ecx, r10d
0000000142042edb  488b4760             mov      rax, qword ptr [rdi + 0x60]
0000000142042edf  90                   nop      
0000000142042ee0  3930                 cmp      dword ptr [rax], esi
0000000142042ee2  7438                 je       0x142042f1c
0000000142042ee4  41ffc0               inc      r8d
0000000142042ee7  48ffc1               inc      rcx
0000000142042eea  4883c004             add      rax, 4
0000000142042eee  483bca               cmp      rcx, rdx
0000000142042ef1  7ced                 jl       0x142042ee0
0000000142042ef3  e9e1000000           jmp      0x142042fd9
0000000142042ef8  0fbae00b             bt       eax, 0xb
0000000142042efc  7207                 jb       0x142042f05
0000000142042efe  f0810f00080000       lock or  dword ptr [rdi], 0x800
0000000142042f05  83fb10               cmp      ebx, 0x10
0000000142042f08  7704                 ja       0x142042f0e
0000000142042f0a  03db                 add      ebx, ebx
0000000142042f0c  eba5                 jmp      0x142042eb3
0000000142042f0e  33c9                 xor      ecx, ecx
0000000142042f10  bb01000000           mov      ebx, 1
0000000142042f15  e8265ac0ff           call     0x141c48940
0000000142042f1a  eb97                 jmp      0x142042eb3
0000000142042f1c  4183f8ff             cmp      r8d, -1
0000000142042f20  0f84b3000000         je       0x142042fd9
0000000142042f26  48634f18             movsxd   rcx, dword ptr [rdi + 0x18]
0000000142042f2a  4d63c8               movsxd   r9, r8d
0000000142042f2d  8d41ff               lea      eax, [rcx - 1]
0000000142042f30  443bc0               cmp      r8d, eax
0000000142042f33  7417                 je       0x142042f4c
0000000142042f35  488b5710             mov      rdx, qword ptr [rdi + 0x10]
0000000142042f39  4803c9               add      rcx, rcx
0000000142042f3c  498bc1               mov      rax, r9
0000000142042f3f  4803c0               add      rax, rax
0000000142042f42  0f2844caf0           movaps   xmm0, xmmword ptr [rdx + rcx*8 - 0x10]
0000000142042f47  660f7f04c2           movdqa   xmmword ptr [rdx + rax*8], xmm0
0000000142042f4c  ff4f18               dec      dword ptr [rdi + 0x18]
0000000142042f4f  48634f68             movsxd   rcx, dword ptr [rdi + 0x68]
0000000142042f53  8d41ff               lea      eax, [rcx - 1]
0000000142042f56  443bc0               cmp      r8d, eax
0000000142042f59  740c                 je       0x142042f67
0000000142042f5b  488b5760             mov      rdx, qword ptr [rdi + 0x60]
0000000142042f5f  8b4c8afc             mov      ecx, dword ptr [rdx + rcx*4 - 4]
0000000142042f63  42890c8a             mov      dword ptr [rdx + r9*4], ecx
0000000142042f67  ff4f68               dec      dword ptr [rdi + 0x68]
0000000142042f6a  48638f88000000       movsxd   rcx, dword ptr [rdi + 0x88]
0000000142042f71  8d41ff               lea      eax, [rcx - 1]
0000000142042f74  443bc0               cmp      r8d, eax
0000000142042f77  7410                 je       0x142042f89
0000000142042f79  488b9780000000       mov      rdx, qword ptr [rdi + 0x80]
0000000142042f80  0fb64c11ff           movzx    ecx, byte ptr [rcx + rdx - 1]
0000000142042f85  42880c0a             mov      byte ptr [rdx + r9], cl
0000000142042f89  ff8f88000000         dec      dword ptr [rdi + 0x88]
0000000142042f8f  48638fa0000000       movsxd   rcx, dword ptr [rdi + 0xa0]
0000000142042f96  8d41ff               lea      eax, [rcx - 1]
0000000142042f99  443bc0               cmp      r8d, eax
0000000142042f9c  7410                 je       0x142042fae
0000000142042f9e  488b9798000000       mov      rdx, qword ptr [rdi + 0x98]
0000000142042fa5  488b4ccaf8           mov      rcx, qword ptr [rdx + rcx*8 - 8]
0000000142042faa  4a890cca             mov      qword ptr [rdx + r9*8], rcx
0000000142042fae  ff8fa0000000         dec      dword ptr [rdi + 0xa0]
0000000142042fb4  48638fd0000000       movsxd   rcx, dword ptr [rdi + 0xd0]
0000000142042fbb  8d41ff               lea      eax, [rcx - 1]
0000000142042fbe  443bc0               cmp      r8d, eax
0000000142042fc1  7410                 je       0x142042fd3
0000000142042fc3  488b97c8000000       mov      rdx, qword ptr [rdi + 0xc8]
0000000142042fca  0fb64c11ff           movzx    ecx, byte ptr [rcx + rdx - 1]
0000000142042fcf  42880c0a             mov      byte ptr [rdx + r9], cl
0000000142042fd3  ff8fd0000000         dec      dword ptr [rdi + 0xd0]
0000000142042fd9  448717               xchg     dword ptr [rdi], r10d
0000000142042fdc  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000142042fe1  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142042fe6  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142042feb  4883c420             add      rsp, 0x20
0000000142042fef  5f                   pop      rdi
0000000142042ff0  c3                   ret      
