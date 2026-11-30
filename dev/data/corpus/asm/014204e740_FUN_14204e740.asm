; 0x14204e740..0x14204e7b6 linear .pdata disassembly
000000014204e740  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014204e745  4889742410           mov      qword ptr [rsp + 0x10], rsi
000000014204e74a  57                   push     rdi
000000014204e74b  4883ec20             sub      rsp, 0x20
000000014204e74f  83491c01             or       dword ptr [rcx + 0x1c], 1
000000014204e753  488bda               mov      rbx, rdx
000000014204e756  488b4108             mov      rax, qword ptr [rcx + 8]
000000014204e75a  488bf9               mov      rdi, rcx
000000014204e75d  4885c0               test     rax, rax
000000014204e760  7444                 je       0x14204e7a6
000000014204e762  8b80c8000000         mov      eax, dword ptr [rax + 0xc8]
000000014204e768  0fb6c0               movzx    eax, al
000000014204e76b  83f801               cmp      eax, 1
000000014204e76e  7405                 je       0x14204e775
000000014204e770  83f802               cmp      eax, 2
000000014204e773  7512                 jne      0x14204e787
000000014204e775  ff82e4010000         inc      dword ptr [rdx + 0x1e4]
000000014204e77b  488b8a58020000       mov      rcx, qword ptr [rdx + 0x258]
000000014204e782  e839bde2ff           call     0x141e7a4c0
000000014204e787  4c8b442450           mov      r8, qword ptr [rsp + 0x50]
000000014204e78c  488d4fe8             lea      rcx, [rdi - 0x18]
000000014204e790  488bd3               mov      rdx, rbx
000000014204e793  e8584f0000           call     0x1420536f0
000000014204e798  f6471c01             test     byte ptr [rdi + 0x1c], 1
000000014204e79c  7408                 je       0x14204e7a6
000000014204e79e  488bcb               mov      rcx, rbx
000000014204e7a1  e87a16fbff           call     0x141fffe20
000000014204e7a6  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014204e7ab  488b742438           mov      rsi, qword ptr [rsp + 0x38]
000000014204e7b0  4883c420             add      rsp, 0x20
000000014204e7b4  5f                   pop      rdi
000000014204e7b5  c3                   ret      
