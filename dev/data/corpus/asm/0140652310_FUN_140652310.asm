; 0x140652310..0x140652510 linear .pdata disassembly
0000000140652310  4881ec98000000       sub      rsp, 0x98
0000000140652317  488d4c2450           lea      rcx, [rsp + 0x50]
000000014065231c  e85f6b5601           call     0x141bb8e80
0000000140652321  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140652326  e8556b5601           call     0x141bb8e80
000000014065232b  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
0000000140652335  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
000000014065233f  48030d32cc3503       add      rcx, qword ptr [rip + 0x335cc32]
0000000140652346  4833c8               xor      rcx, rax
0000000140652349  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
0000000140652353  4803c8               add      rcx, rax
0000000140652356  7471                 je       0x1406523c9
0000000140652358  488b01               mov      rax, qword ptr [rcx]
000000014065235b  ff5068               call     qword ptr [rax + 0x68]
000000014065235e  84c0                 test     al, al
0000000140652360  7567                 jne      0x1406523c9
0000000140652362  48ba254800000000e00d movabs   rdx, 0xde0000000004825
000000014065236c  488d4c2470           lea      rcx, [rsp + 0x70]
0000000140652371  41b801000000         mov      r8d, 1
0000000140652377  e8a4a44c01           call     0x141b1c820
000000014065237c  488bd0               mov      rdx, rax
000000014065237f  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140652384  e807845601           call     0x141bba790
0000000140652389  488d4c2470           lea      rcx, [rsp + 0x70]
000000014065238e  e80d6b5601           call     0x141bb8ea0
0000000140652393  48bab84b00000000e00d movabs   rdx, 0xde0000000004bb8
000000014065239d  488d4c2470           lea      rcx, [rsp + 0x70]
00000001406523a2  41b801000000         mov      r8d, 1
00000001406523a8  e873a44c01           call     0x141b1c820
00000001406523ad  488bd0               mov      rdx, rax
00000001406523b0  488d4c2430           lea      rcx, [rsp + 0x30]
00000001406523b5  e8d6835601           call     0x141bba790
00000001406523ba  488d4c2470           lea      rcx, [rsp + 0x70]
00000001406523bf  e8dc6a5601           call     0x141bb8ea0
00000001406523c4  e9d7000000           jmp      0x1406524a0
00000001406523c9  48899c24a0000000     mov      qword ptr [rsp + 0xa0], rbx
00000001406523d1  33db                 xor      ebx, ebx
00000001406523d3  381da2062003         cmp      byte ptr [rip + 0x32006a2], bl
00000001406523d9  4889bc2490000000     mov      qword ptr [rsp + 0x90], rdi
00000001406523e1  488d3d18dc9aff       lea      rdi, [rip - 0x6523e8]
00000001406523e8  7444                 je       0x14065242e
00000001406523ea  f70584062003ffffff00 test     dword ptr [rip + 0x3200684], 0xffffff
00000001406523f4  8bd3                 mov      edx, ebx
00000001406523f6  7630                 jbe      0x140652428
00000001406523f8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140652400  8bc2                 mov      eax, edx
0000000140652402  ffc2                 inc      edx
0000000140652404  488d887c2a8503       lea      rcx, [rax + 0x3852a7c]
000000014065240b  83e007               and      eax, 7
000000014065240e  0fb68438702a8503     movzx    eax, byte ptr [rax + rdi + 0x3852a70]
0000000140652416  300439               xor      byte ptr [rcx + rdi], al
0000000140652419  8b0559062003         mov      eax, dword ptr [rip + 0x3200659]
000000014065241f  25ffffff00           and      eax, 0xffffff
0000000140652424  3bd0                 cmp      edx, eax
0000000140652426  72d8                 jb       0x140652400
0000000140652428  881d4d062003         mov      byte ptr [rip + 0x320064d], bl
000000014065242e  488d1547062003       lea      rdx, [rip + 0x3200647]
0000000140652435  488d4c2450           lea      rcx, [rsp + 0x50]
000000014065243a  e861825601           call     0x141bba6a0
000000014065243f  381d4e062003         cmp      byte ptr [rip + 0x320064e], bl
0000000140652445  7438                 je       0x14065247f
0000000140652447  f7053f062003ffffff00 test     dword ptr [rip + 0x320063f], 0xffffff
0000000140652451  7625                 jbe      0x140652478
0000000140652453  8bc3                 mov      eax, ebx
0000000140652455  83e007               and      eax, 7
0000000140652458  0fb68438882a8503     movzx    eax, byte ptr [rax + rdi + 0x3852a88]
0000000140652460  30843b942a8503       xor      byte ptr [rbx + rdi + 0x3852a94], al
0000000140652467  ffc3                 inc      ebx
0000000140652469  8b0521062003         mov      eax, dword ptr [rip + 0x3200621]
000000014065246f  25ffffff00           and      eax, 0xffffff
0000000140652474  3bd8                 cmp      ebx, eax
0000000140652476  72db                 jb       0x140652453
0000000140652478  c6051406200300       mov      byte ptr [rip + 0x3200614], 0
000000014065247f  488d150e062003       lea      rdx, [rip + 0x320060e]
0000000140652486  488d4c2430           lea      rcx, [rsp + 0x30]
000000014065248b  e810825601           call     0x141bba6a0
0000000140652490  488bbc2490000000     mov      rdi, qword ptr [rsp + 0x90]
0000000140652498  488b9c24a0000000     mov      rbx, qword ptr [rsp + 0xa0]
00000001406524a0  837c244410           cmp      dword ptr [rsp + 0x44], 0x10
00000001406524a5  488d442430           lea      rax, [rsp + 0x30]
00000001406524aa  488b0d5fcf5203       mov      rcx, qword ptr [rip + 0x352cf5f]
00000001406524b1  4c8d4c2450           lea      r9, [rsp + 0x50]
00000001406524b6  480f47442430         cmova    rax, qword ptr [rsp + 0x30]
00000001406524bc  48ba8d06000000004002 movabs   rdx, 0x24000000000068d
00000001406524c6  837c246410           cmp      dword ptr [rsp + 0x64], 0x10
00000001406524cb  49b8610300000000400a movabs   r8, 0xa40000000000361
00000001406524d5  4889442428           mov      qword ptr [rsp + 0x28], rax
00000001406524da  48b8630300000000400a movabs   rax, 0xa40000000000363
00000001406524e4  4c0f474c2450         cmova    r9, qword ptr [rsp + 0x50]
00000001406524ea  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001406524ef  e8ec1ff3ff           call     0x1405844e0
00000001406524f4  488d4c2430           lea      rcx, [rsp + 0x30]
00000001406524f9  e8a2695601           call     0x141bb8ea0
00000001406524fe  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140652503  e898695601           call     0x141bb8ea0
0000000140652508  4881c498000000       add      rsp, 0x98
000000014065250f  c3                   ret      
