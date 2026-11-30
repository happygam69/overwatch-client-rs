; 0x140b3e8e0..0x140b3eaaa linear .pdata disassembly
0000000140b3e8e0  4053                 push     rbx
0000000140b3e8e2  57                   push     rdi
0000000140b3e8e3  4883ec58             sub      rsp, 0x58
0000000140b3e8e7  488bf9               mov      rdi, rcx
0000000140b3e8ea  e881f36001           call     0x14214dc70
0000000140b3e8ef  488bc8               mov      rcx, rax
0000000140b3e8f2  488b10               mov      rdx, qword ptr [rax]
0000000140b3e8f5  ff9270020000         call     qword ptr [rdx + 0x270]
0000000140b3e8fb  488bd8               mov      rbx, rax
0000000140b3e8fe  4885c0               test     rax, rax
0000000140b3e901  0f849c010000         je       0x140b3eaa3
0000000140b3e907  48896c2470           mov      qword ptr [rsp + 0x70], rbp
0000000140b3e90c  488d8c2480000000     lea      rcx, [rsp + 0x80]
0000000140b3e914  4c89642450           mov      qword ptr [rsp + 0x50], r12
0000000140b3e919  4c89742448           mov      qword ptr [rsp + 0x48], r14
0000000140b3e91e  4c897c2440           mov      qword ptr [rsp + 0x40], r15
0000000140b3e923  e868f91000           call     0x140c4e290
0000000140b3e928  488b9360010000       mov      rdx, qword ptr [rbx + 0x160]
0000000140b3e92f  49bea62f19e7c881a93f movabs   r14, 0x3fa981c8e7192fa6
0000000140b3e939  4903d6               add      rdx, r14
0000000140b3e93c  49bf8802583a33b48487 movabs   r15, 0x8784b4333a580288
0000000140b3e946  48c1ca1f             ror      rdx, 0x1f
0000000140b3e94a  49bc1452ddeea2e6a937 movabs   r12, 0x37a9e6a2eedd5214
0000000140b3e954  0fb608               movzx    ecx, byte ptr [rax]
0000000140b3e957  4933d7               xor      rdx, r15
0000000140b3e95a  48c1ca29             ror      rdx, 0x29
0000000140b3e95e  4a8d0422             lea      rax, [rdx + r12]
0000000140b3e962  488b2cc8             mov      rbp, qword ptr [rax + rcx*8]
0000000140b3e966  4885ed               test     rbp, rbp
0000000140b3e969  0f8420010000         je       0x140b3ea8f
0000000140b3e96f  488b0532ad0303       mov      rax, qword ptr [rip + 0x303ad32]
0000000140b3e976  4889742478           mov      qword ptr [rsp + 0x78], rsi
0000000140b3e97b  488b7040             mov      rsi, qword ptr [rax + 0x40]
0000000140b3e97f  4885f6               test     rsi, rsi
0000000140b3e982  0f8402010000         je       0x140b3ea8a
0000000140b3e988  488b1d810a0403       mov      rbx, qword ptr [rip + 0x3040a81]
0000000140b3e98f  488d8c2488000000     lea      rcx, [rsp + 0x88]
0000000140b3e997  e854d5caff           call     0x1407ebef0
0000000140b3e99c  488b9360010000       mov      rdx, qword ptr [rbx + 0x160]
0000000140b3e9a3  4903d6               add      rdx, r14
0000000140b3e9a6  48c1ca1f             ror      rdx, 0x1f
0000000140b3e9aa  0fb608               movzx    ecx, byte ptr [rax]
0000000140b3e9ad  4933d7               xor      rdx, r15
0000000140b3e9b0  48c1ca29             ror      rdx, 0x29
0000000140b3e9b4  4a8d0422             lea      rax, [rdx + r12]
0000000140b3e9b8  4c8b34c8             mov      r14, qword ptr [rax + rcx*8]
0000000140b3e9bc  4d85f6               test     r14, r14
0000000140b3e9bf  0f84c5000000         je       0x140b3ea8a
0000000140b3e9c5  33c0                 xor      eax, eax
0000000140b3e9c7  488d542420           lea      rdx, [rsp + 0x20]
0000000140b3e9cc  488d8fd8010000       lea      rcx, [rdi + 0x1d8]
0000000140b3e9d3  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000140b3e9d8  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140b3e9dd  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000140b3e9e2  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000140b3e9e7  e8c4800000           call     0x140b46ab0
0000000140b3e9ec  488b542420           mov      rdx, qword ptr [rsp + 0x20]
0000000140b3e9f1  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000140b3e9f6  f30f10442438         movss    xmm0, dword ptr [rsp + 0x38]
0000000140b3e9fc  f30f1187f0010000     movss    dword ptr [rdi + 0x1f0], xmm0
0000000140b3ea04  488987e8010000       mov      qword ptr [rdi + 0x1e8], rax
0000000140b3ea0b  4885d2               test     rdx, rdx
0000000140b3ea0e  7413                 je       0x140b3ea23
0000000140b3ea10  837c242c00           cmp      dword ptr [rsp + 0x2c], 0
0000000140b3ea15  7c0c                 jl       0x140b3ea23
0000000140b3ea17  488d0dfa32ec02       lea      rcx, [rip + 0x2ec32fa]
0000000140b3ea1e  e86d97a3ff           call     0x140578190
0000000140b3ea23  0f104520             movups   xmm0, xmmword ptr [rbp + 0x20]
0000000140b3ea27  488bce               mov      rcx, rsi
0000000140b3ea2a  0f1187c0010000       movups   xmmword ptr [rdi + 0x1c0], xmm0
0000000140b3ea31  e85ac9b6ff           call     0x1406ab390
0000000140b3ea36  440fb6c0             movzx    r8d, al
0000000140b3ea3a  488d97c0010000       lea      rdx, [rdi + 0x1c0]
0000000140b3ea41  498bce               mov      rcx, r14
0000000140b3ea44  e8f7cccaff           call     0x1407eb740
0000000140b3ea49  e852051101           call     0x141c4efa0
0000000140b3ea4e  488bc8               mov      rcx, rax
0000000140b3ea51  0f57c0               xorps    xmm0, xmm0
0000000140b3ea54  4885c0               test     rax, rax
0000000140b3ea57  7807                 js       0x140b3ea60
0000000140b3ea59  f2480f2ac0           cvtsi2sd xmm0, rax
0000000140b3ea5e  eb12                 jmp      0x140b3ea72
0000000140b3ea60  48d1e8               shr      rax, 1
0000000140b3ea63  83e101               and      ecx, 1
0000000140b3ea66  480bc1               or       rax, rcx
0000000140b3ea69  f2480f2ac0           cvtsi2sd xmm0, rax
0000000140b3ea6e  f20f58c0             addsd    xmm0, xmm0
0000000140b3ea72  f20f59057e0d6203     mulsd    xmm0, qword ptr [rip + 0x3620d7e]
0000000140b3ea7a  f20f5c053e0d6203     subsd    xmm0, qword ptr [rip + 0x3620d3e]
0000000140b3ea82  f20f1187d0010000     movsd    qword ptr [rdi + 0x1d0], xmm0
0000000140b3ea8a  488b742478           mov      rsi, qword ptr [rsp + 0x78]
0000000140b3ea8f  4c8b642450           mov      r12, qword ptr [rsp + 0x50]
0000000140b3ea94  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
0000000140b3ea99  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000140b3ea9e  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
0000000140b3eaa3  4883c458             add      rsp, 0x58
0000000140b3eaa7  5f                   pop      rdi
0000000140b3eaa8  5b                   pop      rbx
0000000140b3eaa9  c3                   ret      
