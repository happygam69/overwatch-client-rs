; 0x142cd00c0..0x142cd0174 linear .pdata disassembly
0000000142cd00c0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cd00c5  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cd00ca  57                   push     rdi
0000000142cd00cb  4883ec30             sub      rsp, 0x30
0000000142cd00cf  488bd9               mov      rbx, rcx
0000000142cd00d2  488bf2               mov      rsi, rdx
0000000142cd00d5  8b8908020000         mov      ecx, dword ptr [rcx + 0x208]
0000000142cd00db  398b0c020000         cmp      dword ptr [rbx + 0x20c], ecx
0000000142cd00e1  7568                 jne      0x142cd014b
0000000142cd00e3  8d0409               lea      eax, [rcx + rcx]
0000000142cd00e6  48896c2440           mov      qword ptr [rsp + 0x40], rbp
0000000142cd00eb  4c8d050ea92a00       lea      r8, [rip + 0x2aa90e]
0000000142cd00f2  898308020000         mov      dword ptr [rbx + 0x208], eax
0000000142cd00f8  8d0ccd00000000       lea      ecx, [rcx*8]
0000000142cd00ff  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd0104  4533c9               xor      r9d, r9d
0000000142cd0107  ba10000000           mov      edx, 0x10
0000000142cd010c  e8cfddfdff           call     0x142cadee0
0000000142cd0111  4c63830c020000       movsxd   r8, dword ptr [rbx + 0x20c]
0000000142cd0118  488bc8               mov      rcx, rax
0000000142cd011b  488b9300020000       mov      rdx, qword ptr [rbx + 0x200]
0000000142cd0122  488be8               mov      rbp, rax
0000000142cd0125  49c1e002             shl      r8, 2
0000000142cd0129  e882e12200           call     0x142efe2b0
0000000142cd012e  488b8b00020000       mov      rcx, qword ptr [rbx + 0x200]
0000000142cd0135  483bcb               cmp      rcx, rbx
0000000142cd0138  7405                 je       0x142cd013f
0000000142cd013a  e8c1ddfdff           call     0x142cadf00
0000000142cd013f  4889ab00020000       mov      qword ptr [rbx + 0x200], rbp
0000000142cd0146  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142cd014b  4863930c020000       movsxd   rdx, dword ptr [rbx + 0x20c]
0000000142cd0152  8b06                 mov      eax, dword ptr [rsi]
0000000142cd0154  488b8b00020000       mov      rcx, qword ptr [rbx + 0x200]
0000000142cd015b  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142cd0160  890491               mov      dword ptr [rcx + rdx*4], eax
0000000142cd0163  ff830c020000         inc      dword ptr [rbx + 0x20c]
0000000142cd0169  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000142cd016e  4883c430             add      rsp, 0x30
0000000142cd0172  5f                   pop      rdi
0000000142cd0173  c3                   ret      
