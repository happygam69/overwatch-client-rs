; 0x14204a5b0..0x14204a65b linear .pdata disassembly
000000014204a5b0  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014204a5b5  57                   push     rdi
000000014204a5b6  4883ec20             sub      rsp, 0x20
000000014204a5ba  488bd9               mov      rbx, rcx
000000014204a5bd  33ff                 xor      edi, edi
000000014204a5bf  488b89e8000000       mov      rcx, qword ptr [rcx + 0xe8]
000000014204a5c6  4885c9               test     rcx, rcx
000000014204a5c9  740c                 je       0x14204a5d7
000000014204a5cb  e800acadff           call     0x141b251d0
000000014204a5d0  4889bbe8000000       mov      qword ptr [rbx + 0xe8], rdi
000000014204a5d7  836370fe             and      dword ptr [rbx + 0x70], 0xfffffffe
000000014204a5db  488bcb               mov      rcx, rbx
000000014204a5de  e8bd030000           call     0x14204a9a0
000000014204a5e3  488bcb               mov      rcx, rbx
000000014204a5e6  e805fbffff           call     0x14204a0f0
000000014204a5eb  488bcb               mov      rcx, rbx
000000014204a5ee  e8fdfcffff           call     0x14204a2f0
000000014204a5f3  488bcb               mov      rcx, rbx
000000014204a5f6  e8f5faffff           call     0x14204a0f0
000000014204a5fb  488b8b10010000       mov      rcx, qword ptr [rbx + 0x110]
000000014204a602  4885c9               test     rcx, rcx
000000014204a605  740c                 je       0x14204a613
000000014204a607  e88459b6ff           call     0x141baff90
000000014204a60c  4889bb10010000       mov      qword ptr [rbx + 0x110], rdi
000000014204a613  488b8b90000000       mov      rcx, qword ptr [rbx + 0x90]
000000014204a61a  89bb18010000         mov      dword ptr [rbx + 0x118], edi
000000014204a620  4885c9               test     rcx, rcx
000000014204a623  740c                 je       0x14204a631
000000014204a625  e86659b6ff           call     0x141baff90
000000014204a62a  4889bb90000000       mov      qword ptr [rbx + 0x90], rdi
000000014204a631  488b8ba8000000       mov      rcx, qword ptr [rbx + 0xa8]
000000014204a638  4885c9               test     rcx, rcx
000000014204a63b  740c                 je       0x14204a649
000000014204a63d  e84e59b6ff           call     0x141baff90
000000014204a642  4889bba8000000       mov      qword ptr [rbx + 0xa8], rdi
000000014204a649  4889bbb0000000       mov      qword ptr [rbx + 0xb0], rdi
000000014204a650  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014204a655  4883c420             add      rsp, 0x20
000000014204a659  5f                   pop      rdi
000000014204a65a  c3                   ret      
