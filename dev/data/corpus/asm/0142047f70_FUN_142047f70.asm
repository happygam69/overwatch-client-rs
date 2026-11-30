; 0x142047f70..0x14204806e linear .pdata disassembly
0000000142047f70  4053                 push     rbx
0000000142047f72  57                   push     rdi
0000000142047f73  4156                 push     r14
0000000142047f75  4883ec20             sub      rsp, 0x20
0000000142047f79  488d590c             lea      rbx, [rcx + 0xc]
0000000142047f7d  4c8bf1               mov      r14, rcx
0000000142047f80  8b0b                 mov      ecx, dword ptr [rbx]
0000000142047f82  8bfa                 mov      edi, edx
0000000142047f84  8d0409               lea      eax, [rcx + rcx]
0000000142047f87  d1f8                 sar      eax, 1
0000000142047f89  3bc2                 cmp      eax, edx
0000000142047f8b  750b                 jne      0x142047f98
0000000142047f8d  b001                 mov      al, 1
0000000142047f8f  4883c420             add      rsp, 0x20
0000000142047f93  415e                 pop      r14
0000000142047f95  5f                   pop      rdi
0000000142047f96  5b                   pop      rbx
0000000142047f97  c3                   ret      
0000000142047f98  48896c2440           mov      qword ptr [rsp + 0x40], rbp
0000000142047f9d  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000142047fa2  33f6                 xor      esi, esi
0000000142047fa4  4c897c2450           mov      qword ptr [rsp + 0x50], r15
0000000142047fa9  8bee                 mov      ebp, esi
0000000142047fab  458b7e08             mov      r15d, dword ptr [r14 + 8]
0000000142047faf  413bff               cmp      edi, r15d
0000000142047fb2  440f4cff             cmovl    r15d, edi
0000000142047fb6  85ff                 test     edi, edi
0000000142047fb8  7e33                 jle      0x142047fed
0000000142047fba  85c9                 test     ecx, ecx
0000000142047fbc  7904                 jns      0x142047fc2
0000000142047fbe  3bf8                 cmp      edi, eax
0000000142047fc0  7e3d                 jle      0x142047fff
0000000142047fc2  8d1492               lea      edx, [rdx + rdx*4]
0000000142047fc5  41b801000000         mov      r8d, 1
0000000142047fcb  c1e204               shl      edx, 4
0000000142047fce  488d0d439d9b01       lea      rcx, [rip + 0x19b9d43]
0000000142047fd5  e8b6b4bdff           call     0x141c23490
0000000142047fda  4885c0               test     rax, rax
0000000142047fdd  8bce                 mov      ecx, esi
0000000142047fdf  0f45cf               cmovne   ecx, edi
0000000142047fe2  8bf9                 mov      edi, ecx
0000000142047fe4  7419                 je       0x142047fff
0000000142047fe6  488bf0               mov      rsi, rax
0000000142047fe9  498d5e0c             lea      rbx, [r14 + 0xc]
0000000142047fed  498b16               mov      rdx, qword ptr [r14]
0000000142047ff0  4885d2               test     rdx, rdx
0000000142047ff3  744d                 je       0x142048042
0000000142047ff5  483bd6               cmp      rdx, rsi
0000000142047ff8  751d                 jne      0x142048017
0000000142047ffa  488bf2               mov      rsi, rdx
0000000142047ffd  eb43                 jmp      0x142048042
0000000142047fff  8b03                 mov      eax, dword ptr [rbx]
0000000142048001  8be8                 mov      ebp, eax
0000000142048003  498b36               mov      rsi, qword ptr [r14]
0000000142048006  c1ed1f               shr      ebp, 0x1f
0000000142048009  8d3c00               lea      edi, [rax + rax]
000000014204800c  d1ff                 sar      edi, 1
000000014204800e  4885f6               test     rsi, rsi
0000000142048011  75d6                 jne      0x142047fe9
0000000142048013  32c0                 xor      al, al
0000000142048015  eb3f                 jmp      0x142048056
0000000142048017  4885f6               test     rsi, rsi
000000014204801a  7412                 je       0x14204802e
000000014204801c  4d63c7               movsxd   r8, r15d
000000014204801f  488bce               mov      rcx, rsi
0000000142048022  e8b9e8ffff           call     0x1420468e0
0000000142048027  488bf0               mov      rsi, rax
000000014204802a  498d5e0c             lea      rbx, [r14 + 0xc]
000000014204802e  833b00               cmp      dword ptr [rbx], 0
0000000142048031  7c0f                 jl       0x142048042
0000000142048033  498b16               mov      rdx, qword ptr [r14]
0000000142048036  488d0ddb9c9b01       lea      rcx, [rip + 0x19b9cdb]
000000014204803d  e84e0153fe           call     0x140578190
0000000142048042  c1e51f               shl      ebp, 0x1f
0000000142048045  0fbaf71f             btr      edi, 0x1f
0000000142048049  0bef                 or       ebp, edi
000000014204804b  498936               mov      qword ptr [r14], rsi
000000014204804e  892b                 mov      dword ptr [rbx], ebp
0000000142048050  b001                 mov      al, 1
0000000142048052  45897e08             mov      dword ptr [r14 + 8], r15d
0000000142048056  488b742448           mov      rsi, qword ptr [rsp + 0x48]
000000014204805b  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142048060  4c8b7c2450           mov      r15, qword ptr [rsp + 0x50]
0000000142048065  4883c420             add      rsp, 0x20
0000000142048069  415e                 pop      r14
000000014204806b  5f                   pop      rdi
000000014204806c  5b                   pop      rbx
000000014204806d  c3                   ret      
