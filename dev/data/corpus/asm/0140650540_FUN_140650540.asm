; 0x140650540..0x1406505d7 linear .pdata disassembly
0000000140650540  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140650545  57                   push     rdi
0000000140650546  4883ec20             sub      rsp, 0x20
000000014065054a  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014065054e  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
0000000140650558  4803d8               add      rbx, rax
000000014065055b  488bf9               mov      rdi, rcx
000000014065055e  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
0000000140650568  4833d8               xor      rbx, rax
000000014065056b  745f                 je       0x1406505cc
000000014065056d  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140650572  e859e61900           call     0x1407eebd0
0000000140650577  488b9360010000       mov      rdx, qword ptr [rbx + 0x160]
000000014065057e  48b9a62f19e7c881a93f movabs   rcx, 0x3fa981c8e7192fa6
0000000140650588  4803d1               add      rdx, rcx
000000014065058b  48b98802583a33b48487 movabs   rcx, 0x8784b4333a580288
0000000140650595  48c1ca1f             ror      rdx, 0x1f
0000000140650599  4833d1               xor      rdx, rcx
000000014065059c  0fb608               movzx    ecx, byte ptr [rax]
000000014065059f  48c1ca29             ror      rdx, 0x29
00000001406505a3  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
00000001406505ad  4803c2               add      rax, rdx
00000001406505b0  488b1cc8             mov      rbx, qword ptr [rax + rcx*8]
00000001406505b4  4885db               test     rbx, rbx
00000001406505b7  7413                 je       0x1406505cc
00000001406505b9  488bcf               mov      rcx, rdi
00000001406505bc  e81f885700           call     0x140bc8de0
00000001406505c1  0fb6d0               movzx    edx, al
00000001406505c4  488bcb               mov      rcx, rbx
00000001406505c7  e8f4e41900           call     0x1407eeac0
00000001406505cc  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
00000001406505d1  4883c420             add      rsp, 0x20
00000001406505d5  5f                   pop      rdi
00000001406505d6  c3                   ret      
