; 0x142033860..0x14203394e linear .pdata disassembly
0000000142033860  4053                 push     rbx
0000000142033862  4883ec20             sub      rsp, 0x20
0000000142033866  8b056ccf1002         mov      eax, dword ptr [rip + 0x210cf6c]
000000014203386c  488bd9               mov      rbx, rcx
000000014203386f  39813c070000         cmp      dword ptr [rcx + 0x73c], eax
0000000142033875  0f84cd000000         je       0x142033948
000000014203387b  8b8140050000         mov      eax, dword ptr [rcx + 0x540]
0000000142033881  85c0                 test     eax, eax
0000000142033883  0f8499000000         je       0x142033922
0000000142033889  48896c2430           mov      qword ptr [rsp + 0x30], rbp
000000014203388e  33ed                 xor      ebp, ebp
0000000142033890  4889742438           mov      qword ptr [rsp + 0x38], rsi
0000000142033895  48897c2440           mov      qword ptr [rsp + 0x40], rdi
000000014203389a  660f1f440000         nop      word ptr [rax + rax]
00000001420338a0  488b9338050000       mov      rdx, qword ptr [rbx + 0x538]
00000001420338a7  448d04c500000000     lea      r8d, [rax*8]
00000001420338af  488b8b80050000       mov      rcx, qword ptr [rbx + 0x580]
00000001420338b6  e835fabeff           call     0x141c232f0
00000001420338bb  8b8340050000         mov      eax, dword ptr [rbx + 0x540]
00000001420338c1  8bf5                 mov      esi, ebp
00000001420338c3  898390050000         mov      dword ptr [rbx + 0x590], eax
00000001420338c9  89ab40050000         mov      dword ptr [rbx + 0x540], ebp
00000001420338cf  85c0                 test     eax, eax
00000001420338d1  7e30                 jle      0x142033903
00000001420338d3  488bfd               mov      rdi, rbp
00000001420338d6  66660f1f840000000000 nop      word ptr [rax + rax]
00000001420338e0  488b8380050000       mov      rax, qword ptr [rbx + 0x580]
00000001420338e7  488b0c07             mov      rcx, qword ptr [rdi + rax]
00000001420338eb  4885c9               test     rcx, rcx
00000001420338ee  7405                 je       0x1420338f5
00000001420338f0  e8ab25fdff           call     0x142005ea0
00000001420338f5  ffc6                 inc      esi
00000001420338f7  4883c708             add      rdi, 8
00000001420338fb  3bb390050000         cmp      esi, dword ptr [rbx + 0x590]
0000000142033901  7cdd                 jl       0x1420338e0
0000000142033903  89ab90050000         mov      dword ptr [rbx + 0x590], ebp
0000000142033909  8b8340050000         mov      eax, dword ptr [rbx + 0x540]
000000014203390f  85c0                 test     eax, eax
0000000142033911  758d                 jne      0x1420338a0
0000000142033913  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000142033918  488b742438           mov      rsi, qword ptr [rsp + 0x38]
000000014203391d  488b6c2430           mov      rbp, qword ptr [rsp + 0x30]
0000000142033922  ff8344050000         inc      dword ptr [rbx + 0x544]
0000000142033928  41b001               mov      r8b, 1
000000014203392b  33d2                 xor      edx, edx
000000014203392d  488bcb               mov      rcx, rbx
0000000142033930  e8cbc70000           call     0x142040100
0000000142033935  8b059dce1002         mov      eax, dword ptr [rip + 0x210ce9d]
000000014203393b  89833c070000         mov      dword ptr [rbx + 0x73c], eax
0000000142033941  c6831007000001       mov      byte ptr [rbx + 0x710], 1
0000000142033948  4883c420             add      rsp, 0x20
000000014203394c  5b                   pop      rbx
000000014203394d  c3                   ret      
