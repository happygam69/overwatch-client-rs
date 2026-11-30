; 0x14204d340..0x14204d389 linear .pdata disassembly
000000014204d340  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014204d345  57                   push     rdi
000000014204d346  4883ec20             sub      rsp, 0x20
000000014204d34a  488d052f063201       lea      rax, [rip + 0x132062f]
000000014204d351  8bda                 mov      ebx, edx
000000014204d353  488901               mov      qword ptr [rcx], rax
000000014204d356  488bf9               mov      rdi, rcx
000000014204d359  488d059001f300       lea      rax, [rip + 0xf30190]
000000014204d360  48894118             mov      qword ptr [rcx + 0x18], rax
000000014204d364  e8c7a74ffe           call     0x140547b30
000000014204d369  f6c301               test     bl, 1
000000014204d36c  740d                 je       0x14204d37b
000000014204d36e  ba68000000           mov      edx, 0x68
000000014204d373  488bcf               mov      rcx, rdi
000000014204d376  e8152cb6ff           call     0x141baff90
000000014204d37b  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014204d380  488bc7               mov      rax, rdi
000000014204d383  4883c420             add      rsp, 0x20
000000014204d387  5f                   pop      rdi
000000014204d388  c3                   ret      
