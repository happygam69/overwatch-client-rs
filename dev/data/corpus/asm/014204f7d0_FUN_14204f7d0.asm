; 0x14204f7d0..0x14204f8bb linear .pdata disassembly
000000014204f7d0  4053                 push     rbx
000000014204f7d2  4883ec20             sub      rsp, 0x20
000000014204f7d6  f30f10413c           movss    xmm0, dword ptr [rcx + 0x3c]
000000014204f7db  488bd9               mov      rbx, rcx
000000014204f7de  f30f5cc1             subss    xmm0, xmm1
000000014204f7e2  0f540507b3f200       andps    xmm0, xmmword ptr [rip + 0xf2b307]
000000014204f7e9  0f2f05901ff300       comiss   xmm0, dword ptr [rip + 0xf31f90]
000000014204f7f0  0f86bf000000         jbe      0x14204f8b5
000000014204f7f6  f30f11493c           movss    dword ptr [rcx + 0x3c], xmm1
000000014204f7fb  e8f03b0000           call     0x1420533f0
000000014204f800  834b3401             or       dword ptr [rbx + 0x34], 1
000000014204f804  f30f101dd8b2f200     movss    xmm3, dword ptr [rip + 0xf2b2d8]
000000014204f80c  f30f5c5b3c           subss    xmm3, dword ptr [rbx + 0x3c]
000000014204f811  0f28c3               movaps   xmm0, xmm3
000000014204f814  0f28d3               movaps   xmm2, xmm3
000000014204f817  f30f594344           mulss    xmm0, dword ptr [rbx + 0x44]
000000014204f81c  0f28cb               movaps   xmm1, xmm3
000000014204f81f  f30f594b4c           mulss    xmm1, dword ptr [rbx + 0x4c]
000000014204f824  f30f595348           mulss    xmm2, dword ptr [rbx + 0x48]
000000014204f829  f30f114328           movss    dword ptr [rbx + 0x28], xmm0
000000014204f82e  0f28c3               movaps   xmm0, xmm3
000000014204f831  f30f114b30           movss    dword ptr [rbx + 0x30], xmm1
000000014204f836  0f28cb               movaps   xmm1, xmm3
000000014204f839  f30f11532c           movss    dword ptr [rbx + 0x2c], xmm2
000000014204f83e  0f28d3               movaps   xmm2, xmm3
000000014204f841  f30f594350           mulss    xmm0, dword ptr [rbx + 0x50]
000000014204f846  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204f84a  f30f594b58           mulss    xmm1, dword ptr [rbx + 0x58]
000000014204f84f  f30f595354           mulss    xmm2, dword ptr [rbx + 0x54]
000000014204f854  f30f118080000000     movss    dword ptr [rax + 0x80], xmm0
000000014204f85c  0f28c3               movaps   xmm0, xmm3
000000014204f85f  f30f118888000000     movss    dword ptr [rax + 0x88], xmm1
000000014204f867  0f28cb               movaps   xmm1, xmm3
000000014204f86a  f30f119084000000     movss    dword ptr [rax + 0x84], xmm2
000000014204f872  f30f594364           mulss    xmm0, dword ptr [rbx + 0x64]
000000014204f877  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204f87b  f30f1180ac000000     movss    dword ptr [rax + 0xac], xmm0
000000014204f883  0f57c0               xorps    xmm0, xmm0
000000014204f886  f30f594b5c           mulss    xmm1, dword ptr [rbx + 0x5c]
000000014204f88b  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204f88f  0f2fc8               comiss   xmm1, xmm0
000000014204f892  7308                 jae      0x14204f89c
000000014204f894  f30f100d9c58f300     movss    xmm1, dword ptr [rip + 0xf3589c]
000000014204f89c  f30f1188a4000000     movss    dword ptr [rax + 0xa4], xmm1
000000014204f8a4  f30f595b60           mulss    xmm3, dword ptr [rbx + 0x60]
000000014204f8a9  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204f8ad  f30f1198a8000000     movss    dword ptr [rax + 0xa8], xmm3
000000014204f8b5  4883c420             add      rsp, 0x20
000000014204f8b9  5b                   pop      rbx
000000014204f8ba  c3                   ret      
