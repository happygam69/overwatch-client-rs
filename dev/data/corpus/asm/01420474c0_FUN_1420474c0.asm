; 0x1420474c0..0x142047516 linear .pdata disassembly
00000001420474c0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001420474c5  57                   push     rdi
00000001420474c6  4883ec20             sub      rsp, 0x20
00000001420474ca  488d59e0             lea      rbx, [rcx - 0x20]
00000001420474ce  488bfa               mov      rdi, rdx
00000001420474d1  488b4b30             mov      rcx, qword ptr [rbx + 0x30]
00000001420474d5  4885c9               test     rcx, rcx
00000001420474d8  7415                 je       0x1420474ef
00000001420474da  e8a19b0800           call     0x1420d1080
00000001420474df  488bcb               mov      rcx, rbx
00000001420474e2  e8092e0000           call     0x14204a2f0
00000001420474e7  488bcb               mov      rcx, rbx
00000001420474ea  e8513a0000           call     0x14204af40
00000001420474ef  ba02000000           mov      edx, 2
00000001420474f4  488bcf               mov      rcx, rdi
00000001420474f7  e8f4d0faff           call     0x141ff45f0
00000001420474fc  488bcb               mov      rcx, rbx
00000001420474ff  e8ec2b0000           call     0x14204a0f0
0000000142047504  488bcf               mov      rcx, rdi
0000000142047507  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014204750c  4883c420             add      rsp, 0x20
0000000142047510  5f                   pop      rdi
0000000142047511  e90a89fbff           jmp      0x141fffe20
