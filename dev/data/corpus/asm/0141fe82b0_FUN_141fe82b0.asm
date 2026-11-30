; 0x141fe82b0..0x141fe8334 linear .pdata disassembly
0000000141fe82b0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141fe82b5  57                   push     rdi
0000000141fe82b6  4883ec20             sub      rsp, 0x20
0000000141fe82ba  895110               mov      dword ptr [rcx + 0x10], edx
0000000141fe82bd  488bd9               mov      rbx, rcx
0000000141fe82c0  44884109             mov      byte ptr [rcx + 9], r8b
0000000141fe82c4  8d14d500000000       lea      edx, [rdx*8]
0000000141fe82cb  44884908             mov      byte ptr [rcx + 8], r9b
0000000141fe82cf  33ff                 xor      edi, edi
0000000141fe82d1  897914               mov      dword ptr [rcx + 0x14], edi
0000000141fe82d4  41b801000000         mov      r8d, 1
0000000141fe82da  488b4120             mov      rax, qword ptr [rcx + 0x20]
0000000141fe82de  4883c120             add      rcx, 0x20
0000000141fe82e2  ff5030               call     qword ptr [rax + 0x30]
0000000141fe82e5  48894318             mov      qword ptr [rbx + 0x18], rax
0000000141fe82e9  4885c0               test     rax, rax
0000000141fe82ec  750b                 jne      0x141fe82f9
0000000141fe82ee  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141fe82f3  4883c420             add      rsp, 0x20
0000000141fe82f7  5f                   pop      rdi
0000000141fe82f8  c3                   ret      
0000000141fe82f9  8bcf                 mov      ecx, edi
0000000141fe82fb  394b10               cmp      dword ptr [rbx + 0x10], ecx
0000000141fe82fe  7e24                 jle      0x141fe8324
0000000141fe8300  4c8bc7               mov      r8, rdi
0000000141fe8303  0f1f4000             nop      dword ptr [rax]
0000000141fe8307  660f1f840000000000   nop      word ptr [rax + rax]
0000000141fe8310  488b5318             mov      rdx, qword ptr [rbx + 0x18]
0000000141fe8314  4d8d4008             lea      r8, [r8 + 8]
0000000141fe8318  ffc1                 inc      ecx
0000000141fe831a  49897c10f8           mov      qword ptr [r8 + rdx - 8], rdi
0000000141fe831f  3b4b10               cmp      ecx, dword ptr [rbx + 0x10]
0000000141fe8322  7cec                 jl       0x141fe8310
0000000141fe8324  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141fe8329  b801000000           mov      eax, 1
0000000141fe832e  4883c420             add      rsp, 0x20
0000000141fe8332  5f                   pop      rdi
0000000141fe8333  c3                   ret      
