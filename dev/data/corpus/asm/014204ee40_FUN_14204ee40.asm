; 0x14204ee40..0x14204ee90 linear .pdata disassembly
000000014204ee40  4053                 push     rbx
000000014204ee42  4883ec30             sub      rsp, 0x30
000000014204ee46  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204ee4a  488bd9               mov      rbx, rcx
000000014204ee4d  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
000000014204ee52  0f28f1               movaps   xmm6, xmm1
000000014204ee55  0f2eb0a8000000       ucomiss  xmm6, dword ptr [rax + 0xa8]
000000014204ee5c  7427                 je       0x14204ee85
000000014204ee5e  e88d450000           call     0x1420533f0
000000014204ee63  f30f100579bcf200     movss    xmm0, dword ptr [rip + 0xf2bc79]
000000014204ee6b  f30f5c433c           subss    xmm0, dword ptr [rbx + 0x3c]
000000014204ee70  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204ee74  f30f59c6             mulss    xmm0, xmm6
000000014204ee78  f30f1180a8000000     movss    dword ptr [rax + 0xa8], xmm0
000000014204ee80  f30f117360           movss    dword ptr [rbx + 0x60], xmm6
000000014204ee85  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
000000014204ee8a  4883c430             add      rsp, 0x30
000000014204ee8e  5b                   pop      rbx
000000014204ee8f  c3                   ret      
