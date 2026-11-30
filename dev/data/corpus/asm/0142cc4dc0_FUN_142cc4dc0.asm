; 0x142cc4dc0..0x142cc4ee1 linear .pdata disassembly
0000000142cc4dc0  4053                 push     rbx
0000000142cc4dc2  56                   push     rsi
0000000142cc4dc3  57                   push     rdi
0000000142cc4dc4  4883ec30             sub      rsp, 0x30
0000000142cc4dc8  837914ff             cmp      dword ptr [rcx + 0x14], -1
0000000142cc4dcc  488bf9               mov      rdi, rcx
0000000142cc4dcf  0f85d5000000         jne      0x142cc4eaa
0000000142cc4dd5  448b410c             mov      r8d, dword ptr [rcx + 0xc]
0000000142cc4dd9  418bc0               mov      eax, r8d
0000000142cc4ddc  99                   cdq      
0000000142cc4ddd  4c89742458           mov      qword ptr [rsp + 0x58], r14
0000000142cc4de2  2bc2                 sub      eax, edx
0000000142cc4de4  4c897c2460           mov      qword ptr [rsp + 0x60], r15
0000000142cc4de9  d1f8                 sar      eax, 1
0000000142cc4deb  ba10000000           mov      edx, 0x10
0000000142cc4df0  468d3c00             lea      r15d, [rax + r8]
0000000142cc4df4  b802000000           mov      eax, 2
0000000142cc4df9  443bf8               cmp      r15d, eax
0000000142cc4dfc  4c8d05fd5b2b00       lea      r8, [rip + 0x2b5bfd]
0000000142cc4e03  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cc4e08  440f4cf8             cmovl    r15d, eax
0000000142cc4e0c  4533c9               xor      r9d, r9d
0000000142cc4e0f  438d0c7f             lea      ecx, [r15 + r15*2]
0000000142cc4e13  c1e103               shl      ecx, 3
0000000142cc4e16  e8c590feff           call     0x142cadee0
0000000142cc4e1b  4963df               movsxd   rbx, r15d
0000000142cc4e1e  33d2                 xor      edx, edx
0000000142cc4e20  488bc8               mov      rcx, rax
0000000142cc4e23  4c8bf0               mov      r14, rax
0000000142cc4e26  4c8d045b             lea      r8, [rbx + rbx*2]
0000000142cc4e2a  49c1e003             shl      r8, 3
0000000142cc4e2e  e81d9b2300           call     0x142efe950
0000000142cc4e33  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cc4e37  488b17               mov      rdx, qword ptr [rdi]
0000000142cc4e3a  4c8d0449             lea      r8, [rcx + rcx*2]
0000000142cc4e3e  498bce               mov      rcx, r14
0000000142cc4e41  49c1e003             shl      r8, 3
0000000142cc4e45  e866942300           call     0x142efe2b0
0000000142cc4e4a  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cc4e4e  4c8d43ff             lea      r8, [rbx - 1]
0000000142cc4e52  894f14               mov      dword ptr [rdi + 0x14], ecx
0000000142cc4e55  4c8bc9               mov      r9, rcx
0000000142cc4e58  488d5f14             lea      rbx, [rdi + 0x14]
0000000142cc4e5c  493bc8               cmp      rcx, r8
0000000142cc4e5f  7d22                 jge      0x142cc4e83
0000000142cc4e61  ffc1                 inc      ecx
0000000142cc4e63  4b8d0449             lea      rax, [r9 + r9*2]
0000000142cc4e67  498bd0               mov      rdx, r8
0000000142cc4e6a  498d04c6             lea      rax, [r14 + rax*8]
0000000142cc4e6e  492bd1               sub      rdx, r9
0000000142cc4e71  8908                 mov      dword ptr [rax], ecx
0000000142cc4e73  488d4018             lea      rax, [rax + 0x18]
0000000142cc4e77  ffc1                 inc      ecx
0000000142cc4e79  4883ea01             sub      rdx, 1
0000000142cc4e7d  75f2                 jne      0x142cc4e71
0000000142cc4e7f  488d5f14             lea      rbx, [rdi + 0x14]
0000000142cc4e83  4b8d0440             lea      rax, [r8 + r8*2]
0000000142cc4e87  41c704c6ffffffff     mov      dword ptr [r14 + rax*8], 0xffffffff
0000000142cc4e8f  488b0f               mov      rcx, qword ptr [rdi]
0000000142cc4e92  e86990feff           call     0x142cadf00
0000000142cc4e97  4c8937               mov      qword ptr [rdi], r14
0000000142cc4e9a  4c8b742458           mov      r14, qword ptr [rsp + 0x58]
0000000142cc4e9f  44897f0c             mov      dword ptr [rdi + 0xc], r15d
0000000142cc4ea3  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
0000000142cc4ea8  eb04                 jmp      0x142cc4eae
0000000142cc4eaa  488d5914             lea      rbx, [rcx + 0x14]
0000000142cc4eae  4c634f14             movsxd   r9, dword ptr [rdi + 0x14]
0000000142cc4eb2  488b0f               mov      rcx, qword ptr [rdi]
0000000142cc4eb5  418bc1               mov      eax, r9d
0000000142cc4eb8  4b8d1449             lea      rdx, [r9 + r9*2]
0000000142cc4ebc  4c8d04d1             lea      r8, [rcx + rdx*8]
0000000142cc4ec0  8b0cd1               mov      ecx, dword ptr [rcx + rdx*8]
0000000142cc4ec3  418d5101             lea      edx, [r9 + 1]
0000000142cc4ec7  890b                 mov      dword ptr [rbx], ecx
0000000142cc4ec9  458908               mov      dword ptr [r8], r9d
0000000142cc4ecc  ff4708               inc      dword ptr [rdi + 8]
0000000142cc4ecf  395710               cmp      dword ptr [rdi + 0x10], edx
0000000142cc4ed2  0f4f5710             cmovg    edx, dword ptr [rdi + 0x10]
0000000142cc4ed6  895710               mov      dword ptr [rdi + 0x10], edx
0000000142cc4ed9  4883c430             add      rsp, 0x30
0000000142cc4edd  5f                   pop      rdi
0000000142cc4ede  5e                   pop      rsi
0000000142cc4edf  5b                   pop      rbx
0000000142cc4ee0  c3                   ret      
