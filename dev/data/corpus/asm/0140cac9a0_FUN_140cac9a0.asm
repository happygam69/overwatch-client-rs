; 0x140cac9a0..0x140caca6b linear .pdata disassembly
0000000140cac9a0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cac9a5  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cac9aa  57                   push     rdi
0000000140cac9ab  4883ec20             sub      rsp, 0x20
0000000140cac9af  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000140cac9b3  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cac9bd  4803d8               add      rbx, rax
0000000140cac9c0  48c7415800000000     mov      qword ptr [rcx + 0x58], 0
0000000140cac9c8  48c1cb22             ror      rbx, 0x22
0000000140cac9cc  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cac9d6  4833d8               xor      rbx, rax
0000000140cac9d9  488bf9               mov      rdi, rcx
0000000140cac9dc  48c1cb2b             ror      rbx, 0x2b
0000000140cac9e0  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cac9e5  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cac9ef  48be69449125fcebe8b9 movabs   rsi, 0xb9e8ebfc25914469
0000000140cac9f9  488b5b28             mov      rbx, qword ptr [rbx + 0x28]
0000000140cac9fd  482bd8               sub      rbx, rax
0000000140caca00  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140caca0a  4833d8               xor      rbx, rax
0000000140caca0d  e8eed0f7ff           call     0x140c29b00
0000000140caca12  488b0c33             mov      rcx, qword ptr [rbx + rsi]
0000000140caca16  4c8d4f60             lea      r9, [rdi + 0x60]
0000000140caca1a  48baa62f19e7c881a93f movabs   rdx, 0x3fa981c8e7192fa6
0000000140caca24  4533c0               xor      r8d, r8d
0000000140caca27  4803ca               add      rcx, rdx
0000000140caca2a  48ba8802583a33b48487 movabs   rdx, 0x8784b4333a580288
0000000140caca34  0fb600               movzx    eax, byte ptr [rax]
0000000140caca37  48c1c91f             ror      rcx, 0x1f
0000000140caca3b  4833ca               xor      rcx, rdx
0000000140caca3e  48ba1452ddeea2e6a937 movabs   rdx, 0x37a9e6a2eedd5214
0000000140caca48  48c1c929             ror      rcx, 0x29
0000000140caca4c  4803ca               add      rcx, rdx
0000000140caca4f  488bd7               mov      rdx, rdi
0000000140caca52  488b0cc1             mov      rcx, qword ptr [rcx + rax*8]
0000000140caca56  e8b5c6f7ff           call     0x140c29110
0000000140caca5b  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000140caca60  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140caca65  4883c420             add      rsp, 0x20
0000000140caca69  5f                   pop      rdi
0000000140caca6a  c3                   ret      
