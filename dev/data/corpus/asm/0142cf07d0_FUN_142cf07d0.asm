; 0x142cf07d0..0x142cf08fc linear .pdata disassembly
0000000142cf07d0  4056                 push     rsi
0000000142cf07d2  4883ec20             sub      rsp, 0x20
0000000142cf07d6  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000142cf07db  4c8bc2               mov      r8, rdx
0000000142cf07de  48896c2438           mov      qword ptr [rsp + 0x38], rbp
0000000142cf07e3  488bf1               mov      rsi, rcx
0000000142cf07e6  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000142cf07eb  4c89742448           mov      qword ptr [rsp + 0x48], r14
0000000142cf07f0  4c8bf2               mov      r14, rdx
0000000142cf07f3  488b11               mov      rdx, qword ptr [rcx]
0000000142cf07f6  e805010000           call     0x142cf0900
0000000142cf07fb  498b1e               mov      rbx, qword ptr [r14]
0000000142cf07fe  498bee               mov      rbp, r14
0000000142cf0801  4885db               test     rbx, rbx
0000000142cf0804  7446                 je       0x142cf084c
0000000142cf0806  837b1801             cmp      dword ptr [rbx + 0x18], 1
0000000142cf080a  7447                 je       0x142cf0853
0000000142cf080c  488b3b               mov      rdi, qword ptr [rbx]
0000000142cf080f  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000142cf0813  483bcb               cmp      rcx, rbx
0000000142cf0816  7506                 jne      0x142cf081e
0000000142cf0818  488b4710             mov      rax, qword ptr [rdi + 0x10]
0000000142cf081c  eb03                 jmp      0x142cf0821
0000000142cf081e  488bc1               mov      rax, rcx
0000000142cf0821  4885c0               test     rax, rax
0000000142cf0824  746e                 je       0x142cf0894
0000000142cf0826  83781802             cmp      dword ptr [rax + 0x18], 2
0000000142cf082a  7568                 jne      0x142cf0894
0000000142cf082c  c7431801000000       mov      dword ptr [rbx + 0x18], 1
0000000142cf0833  488bef               mov      rbp, rdi
0000000142cf0836  c7401801000000       mov      dword ptr [rax + 0x18], 1
0000000142cf083d  c7471802000000       mov      dword ptr [rdi + 0x18], 2
0000000142cf0844  488b1f               mov      rbx, qword ptr [rdi]
0000000142cf0847  4885db               test     rbx, rbx
0000000142cf084a  75ba                 jne      0x142cf0806
0000000142cf084c  c7451801000000       mov      dword ptr [rbp + 0x18], 1
0000000142cf0853  488b0e               mov      rcx, qword ptr [rsi]
0000000142cf0856  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000142cf085b  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000142cf0860  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf0865  4885c9               test     rcx, rcx
0000000142cf0868  7506                 jne      0x142cf0870
0000000142cf086a  4c8936               mov      qword ptr [rsi], r14
0000000142cf086d  498bce               mov      rcx, r14
0000000142cf0870  488b09               mov      rcx, qword ptr [rcx]
0000000142cf0873  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
0000000142cf0878  4885c9               test     rcx, rcx
0000000142cf087b  7411                 je       0x142cf088e
0000000142cf087d  0f1f00               nop      dword ptr [rax]
0000000142cf0880  48890e               mov      qword ptr [rsi], rcx
0000000142cf0883  488b01               mov      rax, qword ptr [rcx]
0000000142cf0886  488bc8               mov      rcx, rax
0000000142cf0889  4885c0               test     rax, rax
0000000142cf088c  75f2                 jne      0x142cf0880
0000000142cf088e  4883c420             add      rsp, 0x20
0000000142cf0892  5e                   pop      rsi
0000000142cf0893  c3                   ret      
0000000142cf0894  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cf0898  483bcb               cmp      rcx, rbx
0000000142cf089b  752e                 jne      0x142cf08cb
0000000142cf089d  483bc5               cmp      rax, rbp
0000000142cf08a0  740e                 je       0x142cf08b0
0000000142cf08a2  488bd3               mov      rdx, rbx
0000000142cf08a5  488bce               mov      rcx, rsi
0000000142cf08a8  e8b3070000           call     0x142cf1060
0000000142cf08ad  488bdd               mov      rbx, rbp
0000000142cf08b0  488bd7               mov      rdx, rdi
0000000142cf08b3  488bce               mov      rcx, rsi
0000000142cf08b6  e8e5070000           call     0x142cf10a0
0000000142cf08bb  c7431801000000       mov      dword ptr [rbx + 0x18], 1
0000000142cf08c2  c7471802000000       mov      dword ptr [rdi + 0x18], 2
0000000142cf08c9  eb88                 jmp      0x142cf0853
0000000142cf08cb  483bc5               cmp      rax, rbp
0000000142cf08ce  750e                 jne      0x142cf08de
0000000142cf08d0  488bd3               mov      rdx, rbx
0000000142cf08d3  488bce               mov      rcx, rsi
0000000142cf08d6  e8c5070000           call     0x142cf10a0
0000000142cf08db  488bdd               mov      rbx, rbp
0000000142cf08de  488bd7               mov      rdx, rdi
0000000142cf08e1  488bce               mov      rcx, rsi
0000000142cf08e4  e877070000           call     0x142cf1060
0000000142cf08e9  c7431801000000       mov      dword ptr [rbx + 0x18], 1
0000000142cf08f0  c7471802000000       mov      dword ptr [rdi + 0x18], 2
0000000142cf08f7  e957ffffff           jmp      0x142cf0853
