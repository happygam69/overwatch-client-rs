; 0x140b3e800..0x140b3e872 linear .pdata disassembly
0000000140b3e800  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140b3e805  57                   push     rdi
0000000140b3e806  4883ec20             sub      rsp, 0x20
0000000140b3e80a  32db                 xor      bl, bl
0000000140b3e80c  498bf8               mov      rdi, r8
0000000140b3e80f  4d85c0               test     r8, r8
0000000140b3e812  7422                 je       0x140b3e836
0000000140b3e814  488b0df50b0403       mov      rcx, qword ptr [rip + 0x3040bf5]
0000000140b3e81b  e890a60e00           call     0x140c28eb0
0000000140b3e820  4885c0               test     rax, rax
0000000140b3e823  7411                 je       0x140b3e836
0000000140b3e825  41b839000000         mov      r8d, 0x39
0000000140b3e82b  488bd7               mov      rdx, rdi
0000000140b3e82e  488bc8               mov      rcx, rax
0000000140b3e831  e81ab00e00           call     0x140c29850
0000000140b3e836  488b056bae0303       mov      rax, qword ptr [rip + 0x303ae6b]
0000000140b3e83d  488b4040             mov      rax, qword ptr [rax + 0x40]
0000000140b3e841  4885c0               test     rax, rax
0000000140b3e844  7412                 je       0x140b3e858
0000000140b3e846  8b80f8000000         mov      eax, dword ptr [rax + 0xf8]
0000000140b3e84c  83f802               cmp      eax, 2
0000000140b3e84f  7405                 je       0x140b3e856
0000000140b3e851  83f803               cmp      eax, 3
0000000140b3e854  7502                 jne      0x140b3e858
0000000140b3e856  b301                 mov      bl, 1
0000000140b3e858  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
0000000140b3e85d  0fb6d3               movzx    edx, bl
0000000140b3e860  e89b23e000           call     0x141940c00
0000000140b3e865  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140b3e86a  b001                 mov      al, 1
0000000140b3e86c  4883c420             add      rsp, 0x20
0000000140b3e870  5f                   pop      rdi
0000000140b3e871  c3                   ret      
