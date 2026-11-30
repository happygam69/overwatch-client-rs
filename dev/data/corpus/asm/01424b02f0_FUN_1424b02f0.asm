; 0x1424b02f0..0x1424b044d linear .pdata disassembly
00000001424b02f0  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001424b02f5  57                   push     rdi
00000001424b02f6  4883ec20             sub      rsp, 0x20
00000001424b02fa  488bf2               mov      rsi, rdx
00000001424b02fd  488bf9               mov      rdi, rcx
00000001424b0300  4d85c0               test     r8, r8
00000001424b0303  0f8437010000         je       0x1424b0440
00000001424b0309  4c894110             mov      qword ptr [rcx + 0x10], r8
00000001424b030d  837a5000             cmp      dword ptr [rdx + 0x50], 0
00000001424b0311  0f8429010000         je       0x1424b0440
00000001424b0317  48895c2430           mov      qword ptr [rsp + 0x30], rbx
00000001424b031c  488b5a40             mov      rbx, qword ptr [rdx + 0x40]
00000001424b0320  4c89742438           mov      qword ptr [rsp + 0x38], r14
00000001424b0325  4885db               test     rbx, rbx
00000001424b0328  7509                 jne      0x1424b0333
00000001424b032a  488d1dcfa6ac00       lea      rbx, [rip + 0xaca6cf]
00000001424b0331  eb0d                 jmp      0x1424b0340
00000001424b0333  803b2f               cmp      byte ptr [rbx], 0x2f
00000001424b0336  7508                 jne      0x1424b0340
00000001424b0338  48ffc3               inc      rbx
00000001424b033b  803b2f               cmp      byte ptr [rbx], 0x2f
00000001424b033e  74f8                 je       0x1424b0338
00000001424b0340  488bcb               mov      rcx, rbx
00000001424b0343  e8e8ca2100           call     0x1426cce30
00000001424b0348  448bc0               mov      r8d, eax
00000001424b034b  488d8fa8010000       lea      rcx, [rdi + 0x1a8]
00000001424b0352  488bd3               mov      rdx, rbx
00000001424b0355  e836741e00           call     0x142697790
00000001424b035a  440fb687a8010000     movzx    r8d, byte ptr [rdi + 0x1a8]
00000001424b0362  ba17000000           mov      edx, 0x17
00000001424b0367  4180e001             and      r8b, 1
00000001424b036b  740d                 je       0x1424b037a
00000001424b036d  0fb687c7010000       movzx    eax, byte ptr [rdi + 0x1c7]
00000001424b0374  8bca                 mov      ecx, edx
00000001424b0376  2bc8                 sub      ecx, eax
00000001424b0378  eb06                 jmp      0x1424b0380
00000001424b037a  8b8fb8010000         mov      ecx, dword ptr [rdi + 0x1b8]
00000001424b0380  85c9                 test     ecx, ecx
00000001424b0382  7467                 je       0x1424b03eb
00000001424b0384  4584c0               test     r8b, r8b
00000001424b0387  7418                 je       0x1424b03a1
00000001424b0389  0fb687c7010000       movzx    eax, byte ptr [rdi + 0x1c7]
00000001424b0390  b916000000           mov      ecx, 0x16
00000001424b0395  2bc8                 sub      ecx, eax
00000001424b0397  0fb68c39b0010000     movzx    ecx, byte ptr [rcx + rdi + 0x1b0]
00000001424b039f  eb13                 jmp      0x1424b03b4
00000001424b03a1  8b8fb8010000         mov      ecx, dword ptr [rdi + 0x1b8]
00000001424b03a7  488b87b0010000       mov      rax, qword ptr [rdi + 0x1b0]
00000001424b03ae  ffc9                 dec      ecx
00000001424b03b0  0fb60c01             movzx    ecx, byte ptr [rcx + rax]
00000001424b03b4  80f92f               cmp      cl, 0x2f
00000001424b03b7  7432                 je       0x1424b03eb
00000001424b03b9  c64424402f           mov      byte ptr [rsp + 0x40], 0x2f
00000001424b03be  4584c0               test     r8b, r8b
00000001424b03c1  740b                 je       0x1424b03ce
00000001424b03c3  0fb687c7010000       movzx    eax, byte ptr [rdi + 0x1c7]
00000001424b03ca  2bd0                 sub      edx, eax
00000001424b03cc  eb06                 jmp      0x1424b03d4
00000001424b03ce  8b97b8010000         mov      edx, dword ptr [rdi + 0x1b8]
00000001424b03d4  41b901000000         mov      r9d, 1
00000001424b03da  4c8d442440           lea      r8, [rsp + 0x40]
00000001424b03df  488d8fa8010000       lea      rcx, [rdi + 0x1a8]
00000001424b03e6  e8b5741e00           call     0x1426978a0
00000001424b03eb  0f104630             movups   xmm0, xmmword ptr [rsi + 0x30]
00000001424b03ef  488bd7               mov      rdx, rdi
00000001424b03f2  488d4f28             lea      rcx, [rdi + 0x28]
00000001424b03f6  0f1187c8010000       movups   xmmword ptr [rdi + 0x1c8], xmm0
00000001424b03fd  488b86c8000000       mov      rax, qword ptr [rsi + 0xc8]
00000001424b0404  48894718             mov      qword ptr [rdi + 0x18], rax
00000001424b0408  488b86d0000000       mov      rax, qword ptr [rsi + 0xd0]
00000001424b040f  48894720             mov      qword ptr [rdi + 0x20], rax
00000001424b0413  448b4e50             mov      r9d, dword ptr [rsi + 0x50]
00000001424b0417  4c8b4648             mov      r8, qword ptr [rsi + 0x48]
00000001424b041b  e8d0b20000           call     0x1424bb6f0
00000001424b0420  488d4f28             lea      rcx, [rdi + 0x28]
00000001424b0424  e817c50000           call     0x1424bc940
00000001424b0429  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
00000001424b042e  32c0                 xor      al, al
00000001424b0430  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424b0435  488b742448           mov      rsi, qword ptr [rsp + 0x48]
00000001424b043a  4883c420             add      rsp, 0x20
00000001424b043e  5f                   pop      rdi
00000001424b043f  c3                   ret      
00000001424b0440  488b742448           mov      rsi, qword ptr [rsp + 0x48]
00000001424b0445  b003                 mov      al, 3
00000001424b0447  4883c420             add      rsp, 0x20
00000001424b044b  5f                   pop      rdi
00000001424b044c  c3                   ret      
