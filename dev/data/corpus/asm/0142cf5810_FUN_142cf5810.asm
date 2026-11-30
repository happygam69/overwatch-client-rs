; 0x142cf5810..0x142cf5847 linear .pdata disassembly
0000000142cf5810  4883ec38             sub      rsp, 0x38
0000000142cf5814  4885c9               test     rcx, rcx
0000000142cf5817  7429                 je       0x142cf5842
0000000142cf5819  833901               cmp      dword ptr [rcx], 1
0000000142cf581c  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cf581f  488d542420           lea      rdx, [rsp + 0x20]
0000000142cf5824  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cf5829  750e                 jne      0x142cf5839
0000000142cf582b  488b4910             mov      rcx, qword ptr [rcx + 0x10]
0000000142cf582f  e8dcfafbff           call     0x142cb5310
0000000142cf5834  4883c438             add      rsp, 0x38
0000000142cf5838  c3                   ret      
0000000142cf5839  488b4908             mov      rcx, qword ptr [rcx + 8]
0000000142cf583d  e82efbfdff           call     0x142cd5370
0000000142cf5842  4883c438             add      rsp, 0x38
0000000142cf5846  c3                   ret      
