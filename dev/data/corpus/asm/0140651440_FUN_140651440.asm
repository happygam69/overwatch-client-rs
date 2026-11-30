; 0x140651440..0x140651625 linear .pdata disassembly
0000000140651440  4885d2               test     rdx, rdx
0000000140651443  0f84db010000         je       0x140651624
0000000140651449  53                   push     rbx
000000014065144a  56                   push     rsi
000000014065144b  4156                 push     r14
000000014065144d  4883ec30             sub      rsp, 0x30
0000000140651451  488b05b8df5203       mov      rax, qword ptr [rip + 0x352dfb8]
0000000140651458  488bda               mov      rbx, rdx
000000014065145b  488bf1               mov      rsi, rcx
000000014065145e  4c8bb090020000       mov      r14, qword ptr [rax + 0x290]
0000000140651465  4d85f6               test     r14, r14
0000000140651468  0f84ae010000         je       0x14065161c
000000014065146e  488b01               mov      rax, qword ptr [rcx]
0000000140651471  48896c2450           mov      qword ptr [rsp + 0x50], rbp
0000000140651476  48897c2458           mov      qword ptr [rsp + 0x58], rdi
000000014065147b  8b7a18               mov      edi, dword ptr [rdx + 0x18]
000000014065147e  4c89642460           mov      qword ptr [rsp + 0x60], r12
0000000140651483  4c896c2428           mov      qword ptr [rsp + 0x28], r13
0000000140651488  4c897c2420           mov      qword ptr [rsp + 0x20], r15
000000014065148d  ff90f0000000         call     qword ptr [rax + 0xf0]
0000000140651493  8b4e44               mov      ecx, dword ptr [rsi + 0x44]
0000000140651496  440fb6e8             movzx    r13d, al
000000014065149a  440fb66321           movzx    r12d, byte ptr [rbx + 0x21]
000000014065149f  83f91e               cmp      ecx, 0x1e
00000001406514a2  741e                 je       0x1406514c2
00000001406514a4  83f91f               cmp      ecx, 0x1f
00000001406514a7  7419                 je       0x1406514c2
00000001406514a9  41807e1800           cmp      byte ptr [r14 + 0x18], 0
00000001406514ae  7512                 jne      0x1406514c2
00000001406514b0  83ff28               cmp      edi, 0x28
00000001406514b3  740d                 je       0x1406514c2
00000001406514b5  40b501               mov      bpl, 1
00000001406514b8  85ff                 test     edi, edi
00000001406514ba  7509                 jne      0x1406514c5
00000001406514bc  440fb6fd             movzx    r15d, bpl
00000001406514c0  eb06                 jmp      0x1406514c8
00000001406514c2  4032ed               xor      bpl, bpl
00000001406514c5  4532ff               xor      r15b, r15b
00000001406514c8  400fb6d5             movzx    edx, bpl
00000001406514cc  488bcb               mov      rcx, rbx
00000001406514cf  e8ccf55900           call     0x140bf0aa0
00000001406514d4  84c0                 test     al, al
00000001406514d6  0f85c1000000         jne      0x14065159d
00000001406514dc  4584ff               test     r15b, r15b
00000001406514df  0f85b8000000         jne      0x14065159d
00000001406514e5  83ef01               sub      edi, 1
00000001406514e8  0f848e000000         je       0x14065157c
00000001406514ee  83ef01               sub      edi, 1
00000001406514f1  744e                 je       0x140651541
00000001406514f3  83ef01               sub      edi, 1
00000001406514f6  7430                 je       0x140651528
00000001406514f8  83ff01               cmp      edi, 1
00000001406514fb  0f8502010000         jne      0x140651603
0000000140651501  837e4400             cmp      dword ptr [rsi + 0x44], 0
0000000140651505  7507                 jne      0x14065150e
0000000140651507  8bd7                 mov      edx, edi
0000000140651509  e9ed000000           jmp      0x1406515fb
000000014065150e  488bce               mov      rcx, rsi
0000000140651511  e8fa335800           call     0x140bd4910
0000000140651516  84c0                 test     al, al
0000000140651518  0f84e5000000         je       0x140651603
000000014065151e  ba0f000000           mov      edx, 0xf
0000000140651523  e9d3000000           jmp      0x1406515fb
0000000140651528  837e4400             cmp      dword ptr [rsi + 0x44], 0
000000014065152c  0f84d1000000         je       0x140651603
0000000140651532  b201                 mov      dl, 1
0000000140651534  488bcb               mov      rcx, rbx
0000000140651537  e854f35900           call     0x140bf0890
000000014065153c  e9b5000000           jmp      0x1406515f6
0000000140651541  837e4400             cmp      dword ptr [rsi + 0x44], 0
0000000140651545  0f85b8000000         jne      0x140651603
000000014065154b  488b0dbede5203       mov      rcx, qword ptr [rip + 0x352debe]
0000000140651552  488b8190020000       mov      rax, qword ptr [rcx + 0x290]
0000000140651559  80781800             cmp      byte ptr [rax + 0x18], 0
000000014065155d  7516                 jne      0x140651575
000000014065155f  488b81e8020000       mov      rax, qword ptr [rcx + 0x2e8]
0000000140651566  488bce               mov      rcx, rsi
0000000140651569  c680e802000001       mov      byte ptr [rax + 0x2e8], 1
0000000140651570  e80b805700           call     0x140bc9580
0000000140651575  ba03000000           mov      edx, 3
000000014065157a  eb7f                 jmp      0x1406515fb
000000014065157c  488bce               mov      rcx, rsi
000000014065157f  e8ac795700           call     0x140bc8f30
0000000140651584  33d2                 xor      edx, edx
0000000140651586  498bce               mov      rcx, r14
0000000140651589  e8a208fcff           call     0x140611e30
000000014065158e  498bce               mov      rcx, r14
0000000140651591  e82a06fcff           call     0x140611bc0
0000000140651596  ba02000000           mov      edx, 2
000000014065159b  eb5e                 jmp      0x1406515fb
000000014065159d  4584ed               test     r13b, r13b
00000001406515a0  742c                 je       0x1406515ce
00000001406515a2  80be5407000000       cmp      byte ptr [rsi + 0x754], 0
00000001406515a9  7523                 jne      0x1406515ce
00000001406515ab  4084ed               test     bpl, bpl
00000001406515ae  743c                 je       0x1406515ec
00000001406515b0  4584e4               test     r12b, r12b
00000001406515b3  741e                 je       0x1406515d3
00000001406515b5  488bce               mov      rcx, rsi
00000001406515b8  e8a3775700           call     0x140bc8d60
00000001406515bd  84c0                 test     al, al
00000001406515bf  ba01000000           mov      edx, 1
00000001406515c4  b90d000000           mov      ecx, 0xd
00000001406515c9  0f44d1               cmove    edx, ecx
00000001406515cc  eb0a                 jmp      0x1406515d8
00000001406515ce  4084ed               test     bpl, bpl
00000001406515d1  7419                 je       0x1406515ec
00000001406515d3  ba01000000           mov      edx, 1
00000001406515d8  488bcb               mov      rcx, rbx
00000001406515db  e840f45900           call     0x140bf0a20
00000001406515e0  33d2                 xor      edx, edx
00000001406515e2  488bcb               mov      rcx, rbx
00000001406515e5  e8a6f25900           call     0x140bf0890
00000001406515ea  eb17                 jmp      0x140651603
00000001406515ec  ba0b000000           mov      edx, 0xb
00000001406515f1  4584e4               test     r12b, r12b
00000001406515f4  7505                 jne      0x1406515fb
00000001406515f6  ba04000000           mov      edx, 4
00000001406515fb  488bcb               mov      rcx, rbx
00000001406515fe  e81df45900           call     0x140bf0a20
0000000140651603  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000140651608  4c8b642460           mov      r12, qword ptr [rsp + 0x60]
000000014065160d  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
0000000140651612  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000140651617  4c8b6c2428           mov      r13, qword ptr [rsp + 0x28]
000000014065161c  4883c430             add      rsp, 0x30
0000000140651620  415e                 pop      r14
0000000140651622  5e                   pop      rsi
0000000140651623  5b                   pop      rbx
0000000140651624  c3                   ret      
