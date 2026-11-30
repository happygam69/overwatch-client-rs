; 0x142041ac0..0x142041b29 linear .pdata disassembly
0000000142041ac0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142041ac5  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142041aca  57                   push     rdi
0000000142041acb  4883ec20             sub      rsp, 0x20
0000000142041acf  498bd8               mov      rbx, r8
0000000142041ad2  488bf2               mov      rsi, rdx
0000000142041ad5  e886f4ffff           call     0x142040f60
0000000142041ada  488bf8               mov      rdi, rax
0000000142041add  48c1cb15             ror      rbx, 0x15
0000000142041ae1  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000142041aeb  488bd6               mov      rdx, rsi
0000000142041aee  4833cb               xor      rcx, rbx
0000000142041af1  c6401003             mov      byte ptr [rax + 0x10], 3
0000000142041af5  48b8d85c67b8e5bd1dfe movabs   rax, 0xfe1dbde5b8675cd8
0000000142041aff  48c1c91e             ror      rcx, 0x1e
0000000142041b03  4803c8               add      rcx, rax
0000000142041b06  48894f08             mov      qword ptr [rdi + 8], rcx
0000000142041b0a  488b0f               mov      rcx, qword ptr [rdi]
0000000142041b0d  488b4120             mov      rax, qword ptr [rcx + 0x20]
0000000142041b11  488bcf               mov      rcx, rdi
0000000142041b14  ffd0                 call     rax
0000000142041b16  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142041b1b  488bc7               mov      rax, rdi
0000000142041b1e  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142041b23  4883c420             add      rsp, 0x20
0000000142041b27  5f                   pop      rdi
0000000142041b28  c3                   ret      
