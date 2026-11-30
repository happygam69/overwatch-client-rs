; 0x140689560..0x1406895c3 linear .pdata disassembly
0000000140689560  4053                 push     rbx
0000000140689562  4883ec20             sub      rsp, 0x20
0000000140689566  488bd9               mov      rbx, rcx
0000000140689569  4881c1b0010000       add      rcx, 0x1b0
0000000140689570  e86b79f9ff           call     0x140620ee0
0000000140689575  488b9368010000       mov      rdx, qword ptr [rbx + 0x168]
000000014068957c  4885d2               test     rdx, rdx
000000014068957f  7434                 je       0x1406895b5
0000000140689581  83bb7401000000       cmp      dword ptr [rbx + 0x174], 0
0000000140689588  7c2b                 jl       0x1406895b5
000000014068958a  488d0d87873703       lea      rcx, [rip + 0x3378787]
0000000140689591  e8faebeeff           call     0x140578190
0000000140689596  33c0                 xor      eax, eax
0000000140689598  81a37401000000000080 and      dword ptr [rbx + 0x174], 0x80000000
00000001406895a2  48898368010000       mov      qword ptr [rbx + 0x168], rax
00000001406895a9  898370010000         mov      dword ptr [rbx + 0x170], eax
00000001406895af  4883c420             add      rsp, 0x20
00000001406895b3  5b                   pop      rbx
00000001406895b4  c3                   ret      
00000001406895b5  33c0                 xor      eax, eax
00000001406895b7  898370010000         mov      dword ptr [rbx + 0x170], eax
00000001406895bd  4883c420             add      rsp, 0x20
00000001406895c1  5b                   pop      rbx
00000001406895c2  c3                   ret      
