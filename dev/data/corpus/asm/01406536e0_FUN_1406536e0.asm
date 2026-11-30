; 0x1406536e0..0x14065382b linear .pdata disassembly
00000001406536e0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
00000001406536e5  56                   push     rsi
00000001406536e6  57                   push     rdi
00000001406536e7  4156                 push     r14
00000001406536e9  4883ec30             sub      rsp, 0x30
00000001406536ed  488bf1               mov      rsi, rcx
00000001406536f0  498bd8               mov      rbx, r8
00000001406536f3  498bc8               mov      rcx, r8
00000001406536f6  488bfa               mov      rdi, rdx
00000001406536f9  e802796500           call     0x140cab000
00000001406536fe  ba04000000           mov      edx, 4
0000000140653703  894728               mov      dword ptr [rdi + 0x28], eax
0000000140653706  488bcb               mov      rcx, rbx
0000000140653709  e8e2fbfcff           call     0x1406232f0
000000014065370e  884730               mov      byte ptr [rdi + 0x30], al
0000000140653711  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
000000014065371b  488b4ef8             mov      rcx, qword ptr [rsi - 8]
000000014065371f  4803c8               add      rcx, rax
0000000140653722  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014065372c  4833c8               xor      rcx, rax
000000014065372f  e87c87f1ff           call     0x14056beb0
0000000140653734  448b4b1c             mov      r9d, dword ptr [rbx + 0x1c]
0000000140653738  4c8bd0               mov      r10, rax
000000014065373b  8b4318               mov      eax, dword ptr [rbx + 0x18]
000000014065373e  443bc8               cmp      r9d, eax
0000000140653741  0f83b6000000         jae      0x1406537fd
0000000140653747  488b5308             mov      rdx, qword ptr [rbx + 8]
000000014065374b  458d4101             lea      r8d, [r9 + 1]
000000014065374f  418bc9               mov      ecx, r9d
0000000140653752  4489431c             mov      dword ptr [rbx + 0x1c], r8d
0000000140653756  41c1e806             shr      r8d, 6
000000014065375a  48d3ea               shr      rdx, cl
000000014065375d  41c1e906             shr      r9d, 6
0000000140653761  453bc8               cmp      r9d, r8d
0000000140653764  7416                 je       0x14065377c
0000000140653766  83c03f               add      eax, 0x3f
0000000140653769  c1e806               shr      eax, 6
000000014065376c  443bc0               cmp      r8d, eax
000000014065376f  730b                 jae      0x14065377c
0000000140653771  488b03               mov      rax, qword ptr [rbx]
0000000140653774  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140653778  48894b08             mov      qword ptr [rbx + 8], rcx
000000014065377c  f6c201               test     dl, 1
000000014065377f  747c                 je       0x1406537fd
0000000140653781  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000140653786  4d85d2               test     r10, r10
0000000140653789  743d                 je       0x1406537c8
000000014065378b  498bca               mov      rcx, r10
000000014065378e  e8bd926000           call     0x140c5ca50
0000000140653793  ba10000000           mov      edx, 0x10
0000000140653798  488bcb               mov      rcx, rbx
000000014065379b  488be8               mov      rbp, rax
000000014065379e  e84dfbfcff           call     0x1406232f0
00000001406537a3  8bc8                 mov      ecx, eax
00000001406537a5  0f57c0               xorps    xmm0, xmm0
00000001406537a8  f2480f2ac1           cvtsi2sd xmm0, rcx
00000001406537ad  f20f590533159302     mulsd    xmm0, qword ptr [rip + 0x2931533]
00000001406537b5  f20f114660           movsd    qword ptr [rsi + 0x60], xmm0
00000001406537ba  4885ed               test     rbp, rbp
00000001406537bd  742d                 je       0x1406537ec
00000001406537bf  488d8538010000       lea      rax, [rbp + 0x138]
00000001406537c6  eb2b                 jmp      0x1406537f3
00000001406537c8  ba10000000           mov      edx, 0x10
00000001406537cd  488bcb               mov      rcx, rbx
00000001406537d0  e81bfbfcff           call     0x1406232f0
00000001406537d5  0f57c0               xorps    xmm0, xmm0
00000001406537d8  8bc8                 mov      ecx, eax
00000001406537da  f2480f2ac1           cvtsi2sd xmm0, rcx
00000001406537df  f20f590501159302     mulsd    xmm0, qword ptr [rip + 0x2931501]
00000001406537e7  f20f114660           movsd    qword ptr [rsi + 0x60], xmm0
00000001406537ec  488d05f548b303       lea      rax, [rip + 0x3b348f5]
00000001406537f3  8b00                 mov      eax, dword ptr [rax]
00000001406537f5  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
00000001406537fa  894654               mov      dword ptr [rsi + 0x54], eax
00000001406537fd  440fb64f30           movzx    r9d, byte ptr [rdi + 0x30]
0000000140653802  488d4ef0             lea      rcx, [rsi - 0x10]
0000000140653806  448b4728             mov      r8d, dword ptr [rdi + 0x28]
000000014065380a  0f57c0               xorps    xmm0, xmm0
000000014065380d  8b5724               mov      edx, dword ptr [rdi + 0x24]
0000000140653810  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000140653816  e8352f0000           call     0x140656750
000000014065381b  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140653820  33c0                 xor      eax, eax
0000000140653822  4883c430             add      rsp, 0x30
0000000140653826  415e                 pop      r14
0000000140653828  5f                   pop      rdi
0000000140653829  5e                   pop      rsi
000000014065382a  c3                   ret      
