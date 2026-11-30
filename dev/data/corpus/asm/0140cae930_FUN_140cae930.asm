; 0x140cae930..0x140caeb32 linear .pdata disassembly
0000000140cae930  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140cae935  57                   push     rdi
0000000140cae936  4883ec20             sub      rsp, 0x20
0000000140cae93a  80b9b400000000       cmp      byte ptr [rcx + 0xb4], 0
0000000140cae941  488d05401e4602       lea      rax, [rip + 0x2461e40]
0000000140cae948  488901               mov      qword ptr [rcx], rax
0000000140cae94b  488bf9               mov      rdi, rcx
0000000140cae94e  0f84ca000000         je       0x140caea1e
0000000140cae954  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000140cae958  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cae962  4803d8               add      rbx, rax
0000000140cae965  4889742438           mov      qword ptr [rsp + 0x38], rsi
0000000140cae96a  48c1cb22             ror      rbx, 0x22
0000000140cae96e  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cae973  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cae97d  48be69449125fcebe8b9 movabs   rsi, 0xb9e8ebfc25914469
0000000140cae987  4833d8               xor      rbx, rax
0000000140cae98a  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cae994  48c1cb2b             ror      rbx, 0x2b
0000000140cae998  488b5b28             mov      rbx, qword ptr [rbx + 0x28]
0000000140cae99c  482bd8               sub      rbx, rax
0000000140cae99f  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140cae9a9  4833d8               xor      rbx, rax
0000000140cae9ac  e8ef0af9ff           call     0x140c3f4a0
0000000140cae9b1  488b1433             mov      rdx, qword ptr [rbx + rsi]
0000000140cae9b5  48b9a62f19e7c881a93f movabs   rcx, 0x3fa981c8e7192fa6
0000000140cae9bf  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140cae9c4  4803d1               add      rdx, rcx
0000000140cae9c7  48c1ca1f             ror      rdx, 0x1f
0000000140cae9cb  48b98802583a33b48487 movabs   rcx, 0x8784b4333a580288
0000000140cae9d5  4833d1               xor      rdx, rcx
0000000140cae9d8  0fb608               movzx    ecx, byte ptr [rax]
0000000140cae9db  48c1ca29             ror      rdx, 0x29
0000000140cae9df  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
0000000140cae9e9  4803c2               add      rax, rdx
0000000140cae9ec  488b1cc8             mov      rbx, qword ptr [rax + rcx*8]
0000000140cae9f0  4885db               test     rbx, rbx
0000000140cae9f3  7422                 je       0x140caea17
0000000140cae9f5  488b5740             mov      rdx, qword ptr [rdi + 0x40]
0000000140cae9f9  488d4b20             lea      rcx, [rbx + 0x20]
0000000140cae9fd  e8ceeffdff           call     0x140c8d9d0
0000000140caea02  4885c0               test     rax, rax
0000000140caea05  7410                 je       0x140caea17
0000000140caea07  488b5740             mov      rdx, qword ptr [rdi + 0x40]
0000000140caea0b  488d4b20             lea      rcx, [rbx + 0x20]
0000000140caea0f  4c8bc0               mov      r8, rax
0000000140caea12  e8a951feff           call     0x140c93bc0
0000000140caea17  c687b400000000       mov      byte ptr [rdi + 0xb4], 0
0000000140caea1e  488b97f0040000       mov      rdx, qword ptr [rdi + 0x4f0]
0000000140caea25  33db                 xor      ebx, ebx
0000000140caea27  4885d2               test     rdx, rdx
0000000140caea2a  7425                 je       0x140caea51
0000000140caea2c  399ffc040000         cmp      dword ptr [rdi + 0x4fc], ebx
0000000140caea32  7c1d                 jl       0x140caea51
0000000140caea34  488d0ddd32d502       lea      rcx, [rip + 0x2d532dd]
0000000140caea3b  e850978cff           call     0x140578190
0000000140caea40  81a7fc04000000000080 and      dword ptr [rdi + 0x4fc], 0x80000000
0000000140caea4a  48899ff0040000       mov      qword ptr [rdi + 0x4f0], rbx
0000000140caea51  899ff8040000         mov      dword ptr [rdi + 0x4f8], ebx
0000000140caea57  488b97c0040000       mov      rdx, qword ptr [rdi + 0x4c0]
0000000140caea5e  4885d2               test     rdx, rdx
0000000140caea61  7425                 je       0x140caea88
0000000140caea63  399fcc040000         cmp      dword ptr [rdi + 0x4cc], ebx
0000000140caea69  7c1d                 jl       0x140caea88
0000000140caea6b  488d0da632d502       lea      rcx, [rip + 0x2d532a6]
0000000140caea72  e819978cff           call     0x140578190
0000000140caea77  81a7cc04000000000080 and      dword ptr [rdi + 0x4cc], 0x80000000
0000000140caea81  48899fc0040000       mov      qword ptr [rdi + 0x4c0], rbx
0000000140caea88  488d8f58040000       lea      rcx, [rdi + 0x458]
0000000140caea8f  899fc8040000         mov      dword ptr [rdi + 0x4c8], ebx
0000000140caea95  e8960b4901           call     0x14213f630
0000000140caea9a  488d8f70010000       lea      rcx, [rdi + 0x170]
0000000140caeaa1  e8caaab5ff           call     0x140809570
0000000140caeaa6  488d8f30010000       lea      rcx, [rdi + 0x130]
0000000140caeaad  e8be9f8fff           call     0x1405a8a70
0000000140caeab2  488b97d8000000       mov      rdx, qword ptr [rdi + 0xd8]
0000000140caeab9  4885d2               test     rdx, rdx
0000000140caeabc  7425                 je       0x140caeae3
0000000140caeabe  399fe4000000         cmp      dword ptr [rdi + 0xe4], ebx
0000000140caeac4  7c1d                 jl       0x140caeae3
0000000140caeac6  488d0d4b32d502       lea      rcx, [rip + 0x2d5324b]
0000000140caeacd  e8be968cff           call     0x140578190
0000000140caead2  81a7e400000000000080 and      dword ptr [rdi + 0xe4], 0x80000000
0000000140caeadc  48899fd8000000       mov      qword ptr [rdi + 0xd8], rbx
0000000140caeae3  899fe0000000         mov      dword ptr [rdi + 0xe0], ebx
0000000140caeae9  488b97b8000000       mov      rdx, qword ptr [rdi + 0xb8]
0000000140caeaf0  4885d2               test     rdx, rdx
0000000140caeaf3  7425                 je       0x140caeb1a
0000000140caeaf5  399fc4000000         cmp      dword ptr [rdi + 0xc4], ebx
0000000140caeafb  7c1d                 jl       0x140caeb1a
0000000140caeafd  488d0d1432d502       lea      rcx, [rip + 0x2d53214]
0000000140caeb04  e887968cff           call     0x140578190
0000000140caeb09  81a7c400000000000080 and      dword ptr [rdi + 0xc4], 0x80000000
0000000140caeb13  48899fb8000000       mov      qword ptr [rdi + 0xb8], rbx
0000000140caeb1a  488bcf               mov      rcx, rdi
0000000140caeb1d  899fc0000000         mov      dword ptr [rdi + 0xc0], ebx
0000000140caeb23  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140caeb28  4883c420             add      rsp, 0x20
0000000140caeb2c  5f                   pop      rdi
0000000140caeb2d  e9fe8f89ff           jmp      0x140547b30
