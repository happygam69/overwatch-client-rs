; 0x142050030..0x142050080 linear .pdata disassembly
0000000142050030  4053                 push     rbx
0000000142050032  4883ec30             sub      rsp, 0x30
0000000142050036  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014205003a  488bd9               mov      rbx, rcx
000000014205003d  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000142050042  0f28f1               movaps   xmm6, xmm1
0000000142050045  0f2eb0ac000000       ucomiss  xmm6, dword ptr [rax + 0xac]
000000014205004c  7427                 je       0x142050075
000000014205004e  e89d330000           call     0x1420533f0
0000000142050053  f30f100589aaf200     movss    xmm0, dword ptr [rip + 0xf2aa89]
000000014205005b  f30f5c433c           subss    xmm0, dword ptr [rbx + 0x3c]
0000000142050060  488b4320             mov      rax, qword ptr [rbx + 0x20]
0000000142050064  f30f59c6             mulss    xmm0, xmm6
0000000142050068  f30f1180ac000000     movss    dword ptr [rax + 0xac], xmm0
0000000142050070  f30f117364           movss    dword ptr [rbx + 0x64], xmm6
0000000142050075  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
000000014205007a  4883c430             add      rsp, 0x30
000000014205007e  5b                   pop      rbx
000000014205007f  c3                   ret      
