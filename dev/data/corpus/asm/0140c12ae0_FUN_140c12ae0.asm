; 0x140c12ae0..0x140c12b2d linear .pdata disassembly
0000000140c12ae0  483bca               cmp      rcx, rdx
0000000140c12ae3  7447                 je       0x140c12b2c
0000000140c12ae5  57                   push     rdi
0000000140c12ae6  4883ec20             sub      rsp, 0x20
0000000140c12aea  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000140c12aef  488bfa               mov      rdi, rdx
0000000140c12af2  488d5930             lea      rbx, [rcx + 0x30]
0000000140c12af6  48837b2800           cmp      qword ptr [rbx + 0x28], 0
0000000140c12afb  7c09                 jl       0x140c12b06
0000000140c12afd  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
0000000140c12b01  e8dafdf100           call     0x141b328e0
0000000140c12b06  48833b00             cmp      qword ptr [rbx], 0
0000000140c12b0a  7c09                 jl       0x140c12b15
0000000140c12b0c  488b4bf0             mov      rcx, qword ptr [rbx - 0x10]
0000000140c12b10  e8cbfdf100           call     0x141b328e0
0000000140c12b15  4883c370             add      rbx, 0x70
0000000140c12b19  488d43d0             lea      rax, [rbx - 0x30]
0000000140c12b1d  483bc7               cmp      rax, rdi
0000000140c12b20  75d4                 jne      0x140c12af6
0000000140c12b22  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140c12b27  4883c420             add      rsp, 0x20
0000000140c12b2b  5f                   pop      rdi
0000000140c12b2c  c3                   ret      
