; 0x140655090..0x140655105 linear .pdata disassembly
0000000140655090  4053                 push     rbx
0000000140655092  4883ec20             sub      rsp, 0x20
0000000140655096  8b4118               mov      eax, dword ptr [rcx + 0x18]
0000000140655099  488bd9               mov      rbx, rcx
000000014065509c  8b4914               mov      ecx, dword ptr [rcx + 0x14]
000000014065509f  c1e803               shr      eax, 3
00000001406550a2  83c008               add      eax, 8
00000001406550a5  3bc1                 cmp      eax, ecx
00000001406550a7  7634                 jbe      0x1406550dd
00000001406550a9  48897c2430           mov      qword ptr [rsp + 0x30], rdi
00000001406550ae  8db8ff000000         lea      edi, [rax + 0xff]
00000001406550b4  81e700ffffff         and      edi, 0xffffff00
00000001406550ba  85c9                 test     ecx, ecx
00000001406550bc  740c                 je       0x1406550ca
00000001406550be  488b0b               mov      rcx, qword ptr [rbx]
00000001406550c1  8bd7                 mov      edx, edi
00000001406550c3  e898165601           call     0x141bb6760
00000001406550c8  eb08                 jmp      0x1406550d2
00000001406550ca  488bcf               mov      rcx, rdi
00000001406550cd  e82e5a4c01           call     0x141b1ab00
00000001406550d2  488903               mov      qword ptr [rbx], rax
00000001406550d5  897b14               mov      dword ptr [rbx + 0x14], edi
00000001406550d8  488b7c2430           mov      rdi, qword ptr [rsp + 0x30]
00000001406550dd  8b5318               mov      edx, dword ptr [rbx + 0x18]
00000001406550e0  488b4308             mov      rax, qword ptr [rbx + 8]
00000001406550e4  488b0b               mov      rcx, qword ptr [rbx]
00000001406550e7  48c1ea03             shr      rdx, 3
00000001406550eb  4889040a             mov      qword ptr [rdx + rcx], rax
00000001406550ef  83431840             add      dword ptr [rbx + 0x18], 0x40
00000001406550f3  c6431000             mov      byte ptr [rbx + 0x10], 0
00000001406550f7  48c7430800000000     mov      qword ptr [rbx + 8], 0
00000001406550ff  4883c420             add      rsp, 0x20
0000000140655103  5b                   pop      rbx
0000000140655104  c3                   ret      
