; 0x140b3ed80..0x140b3ee10 linear .pdata disassembly
0000000140b3ed80  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140b3ed85  57                   push     rdi
0000000140b3ed86  4883ec20             sub      rsp, 0x20
0000000140b3ed8a  488bd9               mov      rbx, rcx
0000000140b3ed8d  e8deee6001           call     0x14214dc70
0000000140b3ed92  488bc8               mov      rcx, rax
0000000140b3ed95  488b10               mov      rdx, qword ptr [rax]
0000000140b3ed98  ff9270020000         call     qword ptr [rdx + 0x270]
0000000140b3ed9e  488bf8               mov      rdi, rax
0000000140b3eda1  4885c0               test     rax, rax
0000000140b3eda4  745f                 je       0x140b3ee05
0000000140b3eda6  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140b3edab  e8e0f41000           call     0x140c4e290
0000000140b3edb0  488b9760010000       mov      rdx, qword ptr [rdi + 0x160]
0000000140b3edb7  48b9a62f19e7c881a93f movabs   rcx, 0x3fa981c8e7192fa6
0000000140b3edc1  4803d1               add      rdx, rcx
0000000140b3edc4  48b98802583a33b48487 movabs   rcx, 0x8784b4333a580288
0000000140b3edce  48c1ca1f             ror      rdx, 0x1f
0000000140b3edd2  4833d1               xor      rdx, rcx
0000000140b3edd5  0fb608               movzx    ecx, byte ptr [rax]
0000000140b3edd8  48c1ca29             ror      rdx, 0x29
0000000140b3eddc  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
0000000140b3ede6  4803c2               add      rax, rdx
0000000140b3ede9  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140b3eded  4885d2               test     rdx, rdx
0000000140b3edf0  7413                 je       0x140b3ee05
0000000140b3edf2  0f104220             movups   xmm0, xmmword ptr [rdx + 0x20]
0000000140b3edf6  488bcb               mov      rcx, rbx
0000000140b3edf9  0f1183c0010000       movups   xmmword ptr [rbx + 0x1c0], xmm0
0000000140b3ee00  e8dba90000           call     0x140b497e0
0000000140b3ee05  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140b3ee0a  4883c420             add      rsp, 0x20
0000000140b3ee0e  5f                   pop      rdi
0000000140b3ee0f  c3                   ret      
