; 0x142cdf080..0x142cdf1b2 linear .pdata disassembly
0000000142cdf080  4053                 push     rbx
0000000142cdf082  55                   push     rbp
0000000142cdf083  57                   push     rdi
0000000142cdf084  4883ec30             sub      rsp, 0x30
0000000142cdf088  80b98800000000       cmp      byte ptr [rcx + 0x88], 0
0000000142cdf08f  488bda               mov      rbx, rdx
0000000142cdf092  488be9               mov      rbp, rcx
0000000142cdf095  0f840d010000         je       0x142cdf1a8
0000000142cdf09b  4889742450           mov      qword ptr [rsp + 0x50], rsi
0000000142cdf0a0  48637124             movsxd   rsi, dword ptr [rcx + 0x24]
0000000142cdf0a4  4885f6               test     rsi, rsi
0000000142cdf0a7  0f8ec5000000         jle      0x142cdf172
0000000142cdf0ad  4c89642458           mov      qword ptr [rsp + 0x58], r12
0000000142cdf0b2  33ff                 xor      edi, edi
0000000142cdf0b4  4c89742460           mov      qword ptr [rsp + 0x60], r14
0000000142cdf0b9  4c8d2540b92900       lea      r12, [rip + 0x29b940]
0000000142cdf0c0  4c897c2468           mov      qword ptr [rsp + 0x68], r15
0000000142cdf0c5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cdf0d0  8b8b08010000         mov      ecx, dword ptr [rbx + 0x108]
0000000142cdf0d6  4c8b7518             mov      r14, qword ptr [rbp + 0x18]
0000000142cdf0da  398b0c010000         cmp      dword ptr [rbx + 0x10c], ecx
0000000142cdf0e0  7556                 jne      0x142cdf138
0000000142cdf0e2  8d0409               lea      eax, [rcx + rcx]
0000000142cdf0e5  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cdf0ea  c1e104               shl      ecx, 4
0000000142cdf0ed  4533c9               xor      r9d, r9d
0000000142cdf0f0  4d8bc4               mov      r8, r12
0000000142cdf0f3  898308010000         mov      dword ptr [rbx + 0x108], eax
0000000142cdf0f9  ba10000000           mov      edx, 0x10
0000000142cdf0fe  e8ddedfcff           call     0x142cadee0
0000000142cdf103  4c63830c010000       movsxd   r8, dword ptr [rbx + 0x10c]
0000000142cdf10a  488bc8               mov      rcx, rax
0000000142cdf10d  488b9300010000       mov      rdx, qword ptr [rbx + 0x100]
0000000142cdf114  4c8bf8               mov      r15, rax
0000000142cdf117  49c1e003             shl      r8, 3
0000000142cdf11b  e890f12100           call     0x142efe2b0
0000000142cdf120  488b8b00010000       mov      rcx, qword ptr [rbx + 0x100]
0000000142cdf127  483bcb               cmp      rcx, rbx
0000000142cdf12a  7405                 je       0x142cdf131
0000000142cdf12c  e8cfedfcff           call     0x142cadf00
0000000142cdf131  4c89bb00010000       mov      qword ptr [rbx + 0x100], r15
0000000142cdf138  498b443e34           mov      rax, qword ptr [r14 + rdi + 0x34]
0000000142cdf13d  4883c740             add      rdi, 0x40
0000000142cdf141  4863930c010000       movsxd   rdx, dword ptr [rbx + 0x10c]
0000000142cdf148  488b8b00010000       mov      rcx, qword ptr [rbx + 0x100]
0000000142cdf14f  488904d1             mov      qword ptr [rcx + rdx*8], rax
0000000142cdf153  ff830c010000         inc      dword ptr [rbx + 0x10c]
0000000142cdf159  4883ee01             sub      rsi, 1
0000000142cdf15d  0f856dffffff         jne      0x142cdf0d0
0000000142cdf163  4c8b7c2468           mov      r15, qword ptr [rsp + 0x68]
0000000142cdf168  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
0000000142cdf16d  4c8b642458           mov      r12, qword ptr [rsp + 0x58]
0000000142cdf172  488bbd40010000       mov      rdi, qword ptr [rbp + 0x140]
0000000142cdf179  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142cdf17e  4885ff               test     rdi, rdi
0000000142cdf181  741b                 je       0x142cdf19e
0000000142cdf183  488bd3               mov      rdx, rbx
0000000142cdf186  488bcf               mov      rcx, rdi
0000000142cdf189  e8f2feffff           call     0x142cdf080
0000000142cdf18e  84c0                 test     al, al
0000000142cdf190  7416                 je       0x142cdf1a8
0000000142cdf192  488bbf50010000       mov      rdi, qword ptr [rdi + 0x150]
0000000142cdf199  4885ff               test     rdi, rdi
0000000142cdf19c  75e5                 jne      0x142cdf183
0000000142cdf19e  b001                 mov      al, 1
0000000142cdf1a0  4883c430             add      rsp, 0x30
0000000142cdf1a4  5f                   pop      rdi
0000000142cdf1a5  5d                   pop      rbp
0000000142cdf1a6  5b                   pop      rbx
0000000142cdf1a7  c3                   ret      
0000000142cdf1a8  32c0                 xor      al, al
0000000142cdf1aa  4883c430             add      rsp, 0x30
0000000142cdf1ae  5f                   pop      rdi
0000000142cdf1af  5d                   pop      rbp
0000000142cdf1b0  5b                   pop      rbx
0000000142cdf1b1  c3                   ret      
