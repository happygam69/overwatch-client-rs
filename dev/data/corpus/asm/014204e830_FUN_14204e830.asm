; 0x14204e830..0x14204e86a linear .pdata disassembly
000000014204e830  4053                 push     rbx
000000014204e832  4883ec30             sub      rsp, 0x30
000000014204e836  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204e83a  488bd9               mov      rbx, rcx
000000014204e83d  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
000000014204e842  0f28f1               movaps   xmm6, xmm1
000000014204e845  0f2eb08c000000       ucomiss  xmm6, dword ptr [rax + 0x8c]
000000014204e84c  7411                 je       0x14204e85f
000000014204e84e  e89d4b0000           call     0x1420533f0
000000014204e853  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204e857  f30f11b08c000000     movss    dword ptr [rax + 0x8c], xmm6
000000014204e85f  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
000000014204e864  4883c430             add      rsp, 0x30
000000014204e868  5b                   pop      rbx
000000014204e869  c3                   ret      
