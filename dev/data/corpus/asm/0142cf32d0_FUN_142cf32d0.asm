; 0x142cf32d0..0x142cf3323 linear .pdata disassembly
0000000142cf32d0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf32d5  89542410             mov      dword ptr [rsp + 0x10], edx
0000000142cf32d9  57                   push     rdi
0000000142cf32da  4883ec20             sub      rsp, 0x20
0000000142cf32de  8bc2                 mov      eax, edx
0000000142cf32e0  448bca               mov      r9d, edx
0000000142cf32e3  83e003               and      eax, 3
0000000142cf32e6  41c1f902             sar      r9d, 2
0000000142cf32ea  488bf9               mov      rdi, rcx
0000000142cf32ed  418bd1               mov      edx, r9d
0000000142cf32f0  488d0480             lea      rax, [rax + rax*4]
0000000142cf32f4  488d4006             lea      rax, [rax + 6]
0000000142cf32f8  488d0cc1             lea      rcx, [rcx + rax*8]
0000000142cf32fc  e89f8bfcff           call     0x142cbbea0
0000000142cf3301  0fb6d8               movzx    ebx, al
0000000142cf3304  84c0                 test     al, al
0000000142cf3306  7410                 je       0x142cf3318
0000000142cf3308  488d542438           lea      rdx, [rsp + 0x38]
0000000142cf330d  488bcf               mov      rcx, rdi
0000000142cf3310  e82b8c44ff           call     0x14213bf40
0000000142cf3315  0fb6c3               movzx    eax, bl
0000000142cf3318  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf331d  4883c420             add      rsp, 0x20
0000000142cf3321  5f                   pop      rdi
0000000142cf3322  c3                   ret      
