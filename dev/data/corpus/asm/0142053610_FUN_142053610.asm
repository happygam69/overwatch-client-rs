; 0x142053610..0x142053673 linear .pdata disassembly
0000000142053610  4053                 push     rbx
0000000142053612  4883ec20             sub      rsp, 0x20
0000000142053616  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014205361a  488bd9               mov      rbx, rcx
000000014205361d  4885c0               test     rax, rax
0000000142053620  744b                 je       0x14205366d
0000000142053622  8b80c8000000         mov      eax, dword ptr [rax + 0xc8]
0000000142053628  c1e811               shr      eax, 0x11
000000014205362b  a801                 test     al, 1
000000014205362d  743e                 je       0x14205366d
000000014205362f  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
0000000142053639  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
0000000142053643  48030d3eb99501       add      rcx, qword ptr [rip + 0x195b93e]
000000014205364a  488bd3               mov      rdx, rbx
000000014205364d  4833c8               xor      rcx, rax
0000000142053650  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
000000014205365a  4803c8               add      rcx, rax
000000014205365d  488b01               mov      rax, qword ptr [rcx]
0000000142053660  ff9088070000         call     qword ptr [rax + 0x788]
0000000142053666  c7433800000000       mov      dword ptr [rbx + 0x38], 0
000000014205366d  4883c420             add      rsp, 0x20
0000000142053671  5b                   pop      rbx
0000000142053672  c3                   ret      
