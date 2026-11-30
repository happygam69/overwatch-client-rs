; 0x1420333c0..0x142033473 linear .pdata disassembly
00000001420333c0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
00000001420333c5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
00000001420333ca  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001420333cf  57                   push     rdi
00000001420333d0  4883ec20             sub      rsp, 0x20
00000001420333d4  488bf2               mov      rsi, rdx
00000001420333d7  488bf9               mov      rdi, rcx
00000001420333da  ba00040000           mov      edx, 0x400
00000001420333df  33c0                 xor      eax, eax
00000001420333e1  f00fb15168           lock cmpxchg dword ptr [rcx + 0x68], edx
00000001420333e6  7409                 je       0x1420333f1
00000001420333e8  4883c168             add      rcx, 0x68
00000001420333ec  e8df8fc2ff           call     0x141c5c3d0
00000001420333f1  488b4608             mov      rax, qword ptr [rsi + 8]
00000001420333f5  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
00000001420333ff  8b5778               mov      edx, dword ptr [rdi + 0x78]
0000000142033402  4803c1               add      rax, rcx
0000000142033405  48c1c822             ror      rax, 0x22
0000000142033409  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000142033413  4833c1               xor      rax, rcx
0000000142033416  33ed                 xor      ebp, ebp
0000000142033418  48c1c82b             ror      rax, 0x2b
000000014203341c  8bcd                 mov      ecx, ebp
000000014203341e  8bb034010000         mov      esi, dword ptr [rax + 0x134]
0000000142033424  85d2                 test     edx, edx
0000000142033426  7e16                 jle      0x14203343e
0000000142033428  488b4770             mov      rax, qword ptr [rdi + 0x70]
000000014203342c  0f1f4000             nop      dword ptr [rax]
0000000142033430  3930                 cmp      dword ptr [rax], esi
0000000142033432  7427                 je       0x14203345b
0000000142033434  ffc1                 inc      ecx
0000000142033436  4883c004             add      rax, 4
000000014203343a  3bca                 cmp      ecx, edx
000000014203343c  7cf2                 jl       0x142033430
000000014203343e  ffc2                 inc      edx
0000000142033440  488d4f70             lea      rcx, [rdi + 0x70]
0000000142033444  e8578750fe           call     0x14053bba0
0000000142033449  84c0                 test     al, al
000000014203344b  740e                 je       0x14203345b
000000014203344d  48634f78             movsxd   rcx, dword ptr [rdi + 0x78]
0000000142033451  488b4770             mov      rax, qword ptr [rdi + 0x70]
0000000142033455  893488               mov      dword ptr [rax + rcx*4], esi
0000000142033458  ff4778               inc      dword ptr [rdi + 0x78]
000000014203345b  876f68               xchg     dword ptr [rdi + 0x68], ebp
000000014203345e  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142033463  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000142033468  488b742448           mov      rsi, qword ptr [rsp + 0x48]
000000014203346d  4883c420             add      rsp, 0x20
0000000142033471  5f                   pop      rdi
0000000142033472  c3                   ret      
