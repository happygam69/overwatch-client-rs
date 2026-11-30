; 0x1426cced8..0x1426ccf48 linear .pdata disassembly
00000001426cced8  4053                 push     rbx
00000001426cceda  4883ec10             sub      rsp, 0x10
00000001426ccede  4533c0               xor      r8d, r8d
00000001426ccee1  33c9                 xor      ecx, ecx
00000001426ccee3  44890546cdb501       mov      dword ptr [rip + 0x1b5cd46], r8d
00000001426cceea  458d4801             lea      r9d, [r8 + 1]
00000001426cceee  418bc1               mov      eax, r9d
00000001426ccef1  0fa2                 cpuid    
00000001426ccef3  890424               mov      dword ptr [rsp], eax
00000001426ccef6  b800100018           mov      eax, 0x18001000
00000001426ccefb  894c2408             mov      dword ptr [rsp + 8], ecx
00000001426cceff  23c8                 and      ecx, eax
00000001426ccf01  895c2404             mov      dword ptr [rsp + 4], ebx
00000001426ccf05  8954240c             mov      dword ptr [rsp + 0xc], edx
00000001426ccf09  3bc8                 cmp      ecx, eax
00000001426ccf0b  752c                 jne      0x1426ccf39
00000001426ccf0d  33c9                 xor      ecx, ecx
00000001426ccf0f  0f01d0               xgetbv   
00000001426ccf12  48c1e220             shl      rdx, 0x20
00000001426ccf16  480bd0               or       rdx, rax
00000001426ccf19  4889542420           mov      qword ptr [rsp + 0x20], rdx
00000001426ccf1e  488b442420           mov      rax, qword ptr [rsp + 0x20]
00000001426ccf23  448b0506cdb501       mov      r8d, dword ptr [rip + 0x1b5cd06]
00000001426ccf2a  2406                 and      al, 6
00000001426ccf2c  3c06                 cmp      al, 6
00000001426ccf2e  450f44c1             cmove    r8d, r9d
00000001426ccf32  448905f7ccb501       mov      dword ptr [rip + 0x1b5ccf7], r8d
00000001426ccf39  448905f4ccb501       mov      dword ptr [rip + 0x1b5ccf4], r8d
00000001426ccf40  33c0                 xor      eax, eax
00000001426ccf42  4883c410             add      rsp, 0x10
00000001426ccf46  5b                   pop      rbx
00000001426ccf47  c3                   ret      
