; 0x142cc0b50..0x142cc0cbe linear .pdata disassembly
0000000142cc0b50  4056                 push     rsi
0000000142cc0b52  57                   push     rdi
0000000142cc0b53  4883ec48             sub      rsp, 0x48
0000000142cc0b57  8bb19c040000         mov      esi, dword ptr [rcx + 0x49c]
0000000142cc0b5d  488bf9               mov      rdi, rcx
0000000142cc0b60  85f6                 test     esi, esi
0000000142cc0b62  0f844f010000         je       0x142cc0cb7
0000000142cc0b68  48896c2470           mov      qword ptr [rsp + 0x70], rbp
0000000142cc0b6d  ba00060000           mov      edx, 0x600
0000000142cc0b72  4c89642478           mov      qword ptr [rsp + 0x78], r12
0000000142cc0b77  4881c190000000       add      rcx, 0x90
0000000142cc0b7e  4c896c2440           mov      qword ptr [rsp + 0x40], r13
0000000142cc0b83  4c89742438           mov      qword ptr [rsp + 0x38], r14
0000000142cc0b88  4c897c2430           mov      qword ptr [rsp + 0x30], r15
0000000142cc0b8d  e84ed50200           call     0x142cee0e0
0000000142cc0b92  4c8bf8               mov      r15, rax
0000000142cc0b95  41bc20000000         mov      r12d, 0x20
0000000142cc0b9b  81fe00080000         cmp      esi, 0x800
0000000142cc0ba1  7e0f                 jle      0x142cc0bb2
0000000142cc0ba3  8d463f               lea      eax, [rsi + 0x3f]
0000000142cc0ba6  99                   cdq      
0000000142cc0ba7  83e23f               and      edx, 0x3f
0000000142cc0baa  448d2402             lea      r12d, [rdx + rax]
0000000142cc0bae  41c1fc06             sar      r12d, 6
0000000142cc0bb2  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142cc0bb7  e874409dff           call     0x142694c30
0000000142cc0bbc  33c9                 xor      ecx, ecx
0000000142cc0bbe  48895c2468           mov      qword ptr [rsp + 0x68], rbx
0000000142cc0bc3  33ed                 xor      ebp, ebp
0000000142cc0bc5  4d8d7714             lea      r14, [r15 + 0x14]
0000000142cc0bc9  0f1f8000000000       nop      dword ptr [rax]
0000000142cc0bd0  3bce                 cmp      ecx, esi
0000000142cc0bd2  7d4d                 jge      0x142cc0c21
0000000142cc0bd4  428d1c21             lea      ebx, [rcx + r12]
0000000142cc0bd8  41894efc             mov      dword ptr [r14 - 4], ecx
0000000142cc0bdc  49897eec             mov      qword ptr [r14 - 0x14], rdi
0000000142cc0be0  488d442460           lea      rax, [rsp + 0x60]
0000000142cc0be5  498946f4             mov      qword ptr [r14 - 0xc], rax
0000000142cc0be9  488d146d00000000     lea      rdx, [rbp*2]
0000000142cc0bf1  3bf3                 cmp      esi, ebx
0000000142cc0bf3  0f4cde               cmovl    ebx, esi
0000000142cc0bf6  4803d5               add      rdx, rbp
0000000142cc0bf9  41891e               mov      dword ptr [r14], ebx
0000000142cc0bfc  488b8f70010000       mov      rcx, qword ptr [rdi + 0x170]
0000000142cc0c03  4d8d04d7             lea      r8, [r15 + rdx*8]
0000000142cc0c07  488d1502feffff       lea      rdx, [rip - 0x1fe]
0000000142cc0c0e  488b01               mov      rax, qword ptr [rcx]
0000000142cc0c11  ff5010               call     qword ptr [rax + 0x10]
0000000142cc0c14  ffc5                 inc      ebp
0000000142cc0c16  4983c618             add      r14, 0x18
0000000142cc0c1a  8bcb                 mov      ecx, ebx
0000000142cc0c1c  83fd40               cmp      ebp, 0x40
0000000142cc0c1f  7caf                 jl       0x142cc0bd0
0000000142cc0c21  488b8f70010000       mov      rcx, qword ptr [rdi + 0x170]
0000000142cc0c28  488b01               mov      rax, qword ptr [rcx]
0000000142cc0c2b  ff5030               call     qword ptr [rax + 0x30]
0000000142cc0c2e  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142cc0c33  e8e89787fd           call     0x14053a420
0000000142cc0c38  498bd7               mov      rdx, r15
0000000142cc0c3b  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000142cc0c42  e8b9d60200           call     0x142cee300
0000000142cc0c47  83bf9804000000       cmp      dword ptr [rdi + 0x498], 0
0000000142cc0c4e  4c8b7c2430           mov      r15, qword ptr [rsp + 0x30]
0000000142cc0c53  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
0000000142cc0c58  4c8b6c2440           mov      r13, qword ptr [rsp + 0x40]
0000000142cc0c5d  4c8b642478           mov      r12, qword ptr [rsp + 0x78]
0000000142cc0c62  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000142cc0c67  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000142cc0c6c  c7879c04000000000000 mov      dword ptr [rdi + 0x49c], 0
0000000142cc0c76  7d3f                 jge      0x142cc0cb7
0000000142cc0c78  488b8f90040000       mov      rcx, qword ptr [rdi + 0x490]
0000000142cc0c7f  c7879804000000000000 mov      dword ptr [rdi + 0x498], 0
0000000142cc0c89  e872d2feff           call     0x142cadf00
0000000142cc0c8e  8b8f98040000         mov      ecx, dword ptr [rdi + 0x498]
0000000142cc0c94  4c8d05659d2b00       lea      r8, [rip + 0x2b9d65]
0000000142cc0c9b  c1e102               shl      ecx, 2
0000000142cc0c9e  4533c9               xor      r9d, r9d
0000000142cc0ca1  ba10000000           mov      edx, 0x10
0000000142cc0ca6  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cc0cab  e830d2feff           call     0x142cadee0
0000000142cc0cb0  48898790040000       mov      qword ptr [rdi + 0x490], rax
0000000142cc0cb7  4883c448             add      rsp, 0x48
0000000142cc0cbb  5f                   pop      rdi
0000000142cc0cbc  5e                   pop      rsi
0000000142cc0cbd  c3                   ret      
