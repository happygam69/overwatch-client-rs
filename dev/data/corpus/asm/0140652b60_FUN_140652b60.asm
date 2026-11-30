; 0x140652b60..0x140652c5e linear .pdata disassembly
0000000140652b60  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140652b65  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140652b6a  57                   push     rdi
0000000140652b6b  4883ec20             sub      rsp, 0x20
0000000140652b6f  488bf9               mov      rdi, rcx
0000000140652b72  c74110ffffff7f       mov      dword ptr [rcx + 0x10], 0x7fffffff
0000000140652b79  c74114ffffff7f       mov      dword ptr [rcx + 0x14], 0x7fffffff
0000000140652b80  488bda               mov      rbx, rdx
0000000140652b83  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140652b88  e8d3721300           call     0x140789e60
0000000140652b8d  440fb6057e551f03     movzx    r8d, byte ptr [rip + 0x31f557e]
0000000140652b95  0fb630               movzx    esi, byte ptr [rax]
0000000140652b98  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000140652b9f  48c1c817             ror      rax, 0x17
0000000140652ba3  4c33c0               xor      r8, rax
0000000140652ba6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140652bb0  85f7                 test     edi, esi
0000000140652bb2  710b                 jno      0x140652bbf
0000000140652bb4  90                   nop      
0000000140652bb5  90                   nop      
0000000140652bb6  81c3221f14fc         add      ebx, 0xfc141f22
0000000140652bbc  81c388907102         add      ebx, 0x2719088
0000000140652bc2  81e971236da8         sub      ecx, 0xa86d2371
0000000140652bc8  7b20                 jnp      0x140652bea
0000000140652bca  0f865dba0100         jbe      0x14066e62d
0000000140652bd0  f6dd                 neg      ch
0000000140652bd2  80eb28               sub      bl, 0x28
0000000140652bd5  0f81904a0000         jno      0x14065766b
0000000140652bdb  81c3dd37673c         add      ebx, 0x3c6737dd
0000000140652be1  83c7f1               add      edi, -0xf
0000000140652be4  80844c42d4488b05     add      byte ptr [rsp + rcx*2 - 0x74b72bbe], 5
0000000140652bec  a869                 test     al, 0x69
0000000140652bee  52                   push     rdx
0000000140652bef  03488d               add      ecx, dword ptr [rax - 0x73]
0000000140652bf2  4c2430               and      al, 0x30
0000000140652bf5  4c33404c             xor      r8, qword ptr [rax + 0x4c]
0000000140652bf9  48b816f0e4878c9f7786 movabs   rax, 0x86779f8c87e4f016
0000000140652c03  4c33c0               xor      r8, rax
0000000140652c06  48b8d22fc62585bf9b30 movabs   rax, 0x309bbf8525c62fd2
0000000140652c10  4c03c0               add      r8, rax
0000000140652c13  4c89442430           mov      qword ptr [rsp + 0x30], r8
0000000140652c18  e85307efff           call     0x140543370
0000000140652c1d  488bc6               mov      rax, rsi
0000000140652c20  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140652c25  48c1e004             shl      rax, 4
0000000140652c29  4803442430           add      rax, qword ptr [rsp + 0x30]
0000000140652c2e  488907               mov      qword ptr [rdi], rax
0000000140652c31  488b9bf0000000       mov      rbx, qword ptr [rbx + 0xf0]
0000000140652c38  e823721300           call     0x140789e60
0000000140652c3d  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140652c42  0fb608               movzx    ecx, byte ptr [rax]
0000000140652c45  488bc7               mov      rax, rdi
0000000140652c48  48c1e104             shl      rcx, 4
0000000140652c4c  4803cb               add      rcx, rbx
0000000140652c4f  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000140652c54  48894f08             mov      qword ptr [rdi + 8], rcx
0000000140652c58  4883c420             add      rsp, 0x20
0000000140652c5c  5f                   pop      rdi
0000000140652c5d  c3                   ret      
