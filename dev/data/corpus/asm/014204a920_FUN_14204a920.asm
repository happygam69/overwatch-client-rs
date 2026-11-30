; 0x14204a920..0x14204a998 linear .pdata disassembly
000000014204a920  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014204a925  57                   push     rdi
000000014204a926  4883ec20             sub      rsp, 0x20
000000014204a92a  4883793800           cmp      qword ptr [rcx + 0x38], 0
000000014204a92f  488bfa               mov      rdi, rdx
000000014204a932  488bd9               mov      rbx, rcx
000000014204a935  7456                 je       0x14204a98d
000000014204a937  41f6805404000002     test     byte ptr [r8 + 0x454], 2
000000014204a93f  744c                 je       0x14204a98d
000000014204a941  448b81b4000000       mov      r8d, dword ptr [rcx + 0xb4]
000000014204a948  418bc0               mov      eax, r8d
000000014204a94b  c1e006               shl      eax, 6
000000014204a94e  428d14c5af010000     lea      edx, [r8*8 + 0x1af]
000000014204a956  83e2f0               and      edx, 0xfffffff0
000000014204a959  03d0                 add      edx, eax
000000014204a95b  4883b99800000000     cmp      qword ptr [rcx + 0x98], 0
000000014204a963  7402                 je       0x14204a967
000000014204a965  03d0                 add      edx, eax
000000014204a967  41b002               mov      r8b, 2
000000014204a96a  488bcf               mov      rcx, rdi
000000014204a96d  e8ce52fbff           call     0x141fffc40
000000014204a972  ff8338010000         inc      dword ptr [rbx + 0x138]
000000014204a978  488bd7               mov      rdx, rdi
000000014204a97b  ff87e4010000         inc      dword ptr [rdi + 0x1e4]
000000014204a981  488b8f58020000       mov      rcx, qword ptr [rdi + 0x258]
000000014204a988  e833fbe2ff           call     0x141e7a4c0
000000014204a98d  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014204a992  4883c420             add      rsp, 0x20
000000014204a996  5f                   pop      rdi
000000014204a997  c3                   ret      
