; 0x140689740..0x140689776 linear .pdata disassembly
0000000140689740  4053                 push     rbx
0000000140689742  4883ec20             sub      rsp, 0x20
0000000140689746  488d057bf68f02       lea      rax, [rip + 0x28ff67b]
000000014068974d  488bd9               mov      rbx, rcx
0000000140689750  48894110             mov      qword ptr [rcx + 0x10], rax
0000000140689754  488d051d408f02       lea      rax, [rip + 0x28f401d]
000000014068975b  488901               mov      qword ptr [rcx], rax
000000014068975e  f6c201               test     dl, 1
0000000140689761  740a                 je       0x14068976d
0000000140689763  ba18000000           mov      edx, 0x18
0000000140689768  e823685201           call     0x141baff90
000000014068976d  488bc3               mov      rax, rbx
0000000140689770  4883c420             add      rsp, 0x20
0000000140689774  5b                   pop      rbx
0000000140689775  c3                   ret      
