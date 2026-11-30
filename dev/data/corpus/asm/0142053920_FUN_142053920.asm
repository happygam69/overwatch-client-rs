; 0x142053920..0x142053a6d linear .pdata disassembly
0000000142053920  4053                 push     rbx
0000000142053922  4883ec30             sub      rsp, 0x30
0000000142053926  48896c2440           mov      qword ptr [rsp + 0x40], rbp
000000014205392b  488d050ec23101       lea      rax, [rip + 0x131c20e]
0000000142053932  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000142053937  488bd9               mov      rbx, rcx
000000014205393a  4c89742428           mov      qword ptr [rsp + 0x28], r14
000000014205393f  448bf2               mov      r14d, edx
0000000142053942  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000142053947  4533ff               xor      r15d, r15d
000000014205394a  418bef               mov      ebp, r15d
000000014205394d  488901               mov      qword ptr [rcx], rax
0000000142053950  488d0529c23101       lea      rax, [rip + 0x131c229]
0000000142053957  48894118             mov      qword ptr [rcx + 0x18], rax
000000014205395b  44397930             cmp      dword ptr [rcx + 0x30], r15d
000000014205395f  7e3e                 jle      0x14205399f
0000000142053961  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142053966  418bff               mov      edi, r15d
0000000142053969  0f1f8000000000       nop      dword ptr [rax]
0000000142053970  488b4328             mov      rax, qword ptr [rbx + 0x28]
0000000142053974  488b0c07             mov      rcx, qword ptr [rdi + rax]
0000000142053978  4885c9               test     rcx, rcx
000000014205397b  7412                 je       0x14205398f
000000014205397d  488b01               mov      rax, qword ptr [rcx]
0000000142053980  ba05000000           mov      edx, 5
0000000142053985  ff10                 call     qword ptr [rax]
0000000142053987  488b4328             mov      rax, qword ptr [rbx + 0x28]
000000014205398b  4c893c07             mov      qword ptr [rdi + rax], r15
000000014205398f  ffc5                 inc      ebp
0000000142053991  4883c708             add      rdi, 8
0000000142053995  3b6b30               cmp      ebp, dword ptr [rbx + 0x30]
0000000142053998  7cd6                 jl       0x142053970
000000014205399a  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
000000014205399f  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
00000001420539a4  44897b30             mov      dword ptr [rbx + 0x30], r15d
00000001420539a8  488b5370             mov      rdx, qword ptr [rbx + 0x70]
00000001420539ac  4885d2               test     rdx, rdx
00000001420539af  741d                 je       0x1420539ce
00000001420539b1  44397b7c             cmp      dword ptr [rbx + 0x7c], r15d
00000001420539b5  7c17                 jl       0x1420539ce
00000001420539b7  488d0d5ae39a01       lea      rcx, [rip + 0x19ae35a]
00000001420539be  e8cd4752fe           call     0x140578190
00000001420539c3  81637c00000080       and      dword ptr [rbx + 0x7c], 0x80000000
00000001420539ca  4c897b70             mov      qword ptr [rbx + 0x70], r15
00000001420539ce  488d4b50             lea      rcx, [rbx + 0x50]
00000001420539d2  44897b78             mov      dword ptr [rbx + 0x78], r15d
00000001420539d6  e835f276fe           call     0x1407c2c10
00000001420539db  488b5338             mov      rdx, qword ptr [rbx + 0x38]
00000001420539df  4885d2               test     rdx, rdx
00000001420539e2  741d                 je       0x142053a01
00000001420539e4  44397b44             cmp      dword ptr [rbx + 0x44], r15d
00000001420539e8  7c17                 jl       0x142053a01
00000001420539ea  488d0d27e39a01       lea      rcx, [rip + 0x19ae327]
00000001420539f1  e89a4752fe           call     0x140578190
00000001420539f6  81634400000080       and      dword ptr [rbx + 0x44], 0x80000000
00000001420539fd  4c897b38             mov      qword ptr [rbx + 0x38], r15
0000000142053a01  44897b40             mov      dword ptr [rbx + 0x40], r15d
0000000142053a05  488b5328             mov      rdx, qword ptr [rbx + 0x28]
0000000142053a09  4885d2               test     rdx, rdx
0000000142053a0c  741d                 je       0x142053a2b
0000000142053a0e  44397b34             cmp      dword ptr [rbx + 0x34], r15d
0000000142053a12  7c17                 jl       0x142053a2b
0000000142053a14  488d0dfde29a01       lea      rcx, [rip + 0x19ae2fd]
0000000142053a1b  e8704752fe           call     0x140578190
0000000142053a20  81633400000080       and      dword ptr [rbx + 0x34], 0x80000000
0000000142053a27  4c897b28             mov      qword ptr [rbx + 0x28], r15
0000000142053a2b  488d05be9af200       lea      rax, [rip + 0xf29abe]
0000000142053a32  44897b30             mov      dword ptr [rbx + 0x30], r15d
0000000142053a36  488bcb               mov      rcx, rbx
0000000142053a39  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142053a3d  e8ee404ffe           call     0x140547b30
0000000142053a42  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000142053a47  41f6c601             test     r14b, 1
0000000142053a4b  4c8b742428           mov      r14, qword ptr [rsp + 0x28]
0000000142053a50  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142053a55  740d                 je       0x142053a64
0000000142053a57  bae0000000           mov      edx, 0xe0
0000000142053a5c  488bcb               mov      rcx, rbx
0000000142053a5f  e82cc5b5ff           call     0x141baff90
0000000142053a64  488bc3               mov      rax, rbx
0000000142053a67  4883c430             add      rsp, 0x30
0000000142053a6b  5b                   pop      rbx
0000000142053a6c  c3                   ret      
