; 0x1420536f0..0x1420537ce linear .pdata disassembly
00000001420536f0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001420536f5  4889742410           mov      qword ptr [rsp + 0x10], rsi
00000001420536fa  57                   push     rdi
00000001420536fb  4883ec30             sub      rsp, 0x30
00000001420536ff  4883792000           cmp      qword ptr [rcx + 0x20], 0
0000000142053704  498bf0               mov      rsi, r8
0000000142053707  488bfa               mov      rdi, rdx
000000014205370a  488bd9               mov      rbx, rcx
000000014205370d  0f84ab000000         je       0x1420537be
0000000142053713  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
000000014205371a  4885c9               test     rcx, rcx
000000014205371d  0f849b000000         je       0x1420537be
0000000142053723  e8c8c8fdff           call     0x14202fff0
0000000142053728  83f805               cmp      eax, 5
000000014205372b  0f858d000000         jne      0x1420537be
0000000142053731  e80a88adff           call     0x141b2bf40
0000000142053736  85c0                 test     eax, eax
0000000142053738  7f19                 jg       0x142053753
000000014205373a  488d542420           lea      rdx, [rsp + 0x20]
000000014205373f  488bcb               mov      rcx, rbx
0000000142053742  e8f9f895fe           call     0x1409b3040
0000000142053747  48833800             cmp      qword ptr [rax], 0
000000014205374b  7506                 jne      0x142053753
000000014205374d  837b380a             cmp      dword ptr [rbx + 0x38], 0xa
0000000142053751  7367                 jae      0x1420537ba
0000000142053753  ff4338               inc      dword ptr [rbx + 0x38]
0000000142053756  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014205375a  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
0000000142053760  c1e911               shr      ecx, 0x11
0000000142053763  f6c101               test     cl, 1
0000000142053766  7452                 je       0x1420537ba
0000000142053768  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
0000000142053772  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
000000014205377c  48030d05b89501       add      rcx, qword ptr [rip + 0x195b805]
0000000142053783  488bd3               mov      rdx, rbx
0000000142053786  4833c8               xor      rcx, rax
0000000142053789  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
0000000142053793  4803c8               add      rcx, rax
0000000142053796  f6874802000004       test     byte ptr [rdi + 0x248], 4
000000014205379d  488b01               mov      rax, qword ptr [rcx]
00000001420537a0  740f                 je       0x1420537b1
00000001420537a2  ff9088070000         call     qword ptr [rax + 0x788]
00000001420537a8  c7433800000000       mov      dword ptr [rbx + 0x38], 0
00000001420537af  eb09                 jmp      0x1420537ba
00000001420537b1  4c8bc6               mov      r8, rsi
00000001420537b4  ff9080070000         call     qword ptr [rax + 0x780]
00000001420537ba  836334fe             and      dword ptr [rbx + 0x34], 0xfffffffe
00000001420537be  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
00000001420537c3  488b742448           mov      rsi, qword ptr [rsp + 0x48]
00000001420537c8  4883c430             add      rsp, 0x30
00000001420537cc  5f                   pop      rdi
00000001420537cd  c3                   ret      
