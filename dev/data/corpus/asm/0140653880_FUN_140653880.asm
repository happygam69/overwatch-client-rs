; 0x140653880..0x140653a10 linear .pdata disassembly
0000000140653880  4053                 push     rbx
0000000140653882  4883ec40             sub      rsp, 0x40
0000000140653886  488b51f8             mov      rdx, qword ptr [rcx - 8]
000000014065388a  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
0000000140653894  4803d0               add      rdx, rax
0000000140653897  488bd9               mov      rbx, rcx
000000014065389a  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
00000001406538a4  488d4c2420           lea      rcx, [rsp + 0x20]
00000001406538a9  4833d0               xor      rdx, rax
00000001406538ac  e8aff2ffff           call     0x140652b60
00000001406538b1  4c8b4c2420           mov      r9, qword ptr [rsp + 0x20]
00000001406538b6  4c8b442428           mov      r8, qword ptr [rsp + 0x28]
00000001406538bb  418b5108             mov      edx, dword ptr [r9 + 8]
00000001406538bf  418b4808             mov      ecx, dword ptr [r8 + 8]
00000001406538c3  8d0411               lea      eax, [rcx + rdx]
00000001406538c6  85c0                 test     eax, eax
00000001406538c8  0f843a010000         je       0x140653a08
00000001406538ce  85d2                 test     edx, edx
00000001406538d0  7516                 jne      0x1406538e8
00000001406538d2  85c9                 test     ecx, ecx
00000001406538d4  7507                 jne      0x1406538dd
00000001406538d6  33c9                 xor      ecx, ecx
00000001406538d8  e908010000           jmp      0x1406539e5
00000001406538dd  498b00               mov      rax, qword ptr [r8]
00000001406538e0  488b08               mov      rcx, qword ptr [rax]
00000001406538e3  e9fd000000           jmp      0x1406539e5
00000001406538e8  498b01               mov      rax, qword ptr [r9]
00000001406538eb  48b9a9ff70a0157139ba movabs   rcx, 0xba397115a070ffa9
00000001406538f5  488b10               mov      rdx, qword ptr [rax]
00000001406538f8  48b8891a91c7a9aa9440 movabs   rax, 0x4094aaa9c7911a89
0000000140653902  4833d1               xor      rdx, rcx
0000000140653905  4803d0               add      rdx, rax
0000000140653908  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140653910  7228                 jb       0x14065393a
0000000140653912  c0f100               sal      cl, 0
0000000140653915  7332                 jae      0x140653949
0000000140653917  90                   nop      
0000000140653918  90                   nop      
0000000140653919  6690                 nop      
000000014065391b  c7c3afa74605         mov      ebx, 0x546a7af
0000000140653921  80c0fa               add      al, 0xfa
0000000140653924  81ea627214ca         sub      edx, 0xca147262
000000014065392a  81edd13ba07b         sub      ebp, 0x7ba03bd1
0000000140653930  80c2c9               add      dl, 0xc9
0000000140653933  80c5cf               add      ch, 0xcf
0000000140653936  80c595               add      ch, 0x95
0000000140653939  e872100100           call     0x1406649b0
000000014065393e  e8f3ce0100           call     0x140670836
0000000140653943  80c216               add      dl, 0x16
0000000140653946  4c80a1907300488b     and      byte ptr [rcx + 0x48007390], 0x8b
000000014065394e  ca48b8               retf     0xb848
0000000140653951  38dd                 cmp      ch, bl
0000000140653953  47fa                 cli      
0000000140653955  90                   nop      
0000000140653956  a9191148c1           test     eax, 0xc1481119
000000014065395b  e138                 loope    0x140653995
000000014065395d  48c1ea08             shr      rdx, 8
0000000140653961  480bca               or       rcx, rdx
0000000140653964  4803c8               add      rcx, rax
0000000140653967  0fb6055d4d1f03       movzx    eax, byte ptr [rip + 0x31f4d5d]
000000014065396e  4833c8               xor      rcx, rax
0000000140653971  48894c2450           mov      qword ptr [rsp + 0x50], rcx
0000000140653976  488d4c2450           lea      rcx, [rsp + 0x50]
000000014065397b  e830fbeeff           call     0x1405434b0
0000000140653980  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000140653985  488bc8               mov      rcx, rax
0000000140653988  48c1e021             shl      rax, 0x21
000000014065398c  48c1e91f             shr      rcx, 0x1f
0000000140653990  480bc8               or       rcx, rax
0000000140653993  f8                   clc      
0000000140653994  8ac0                 mov      al, al
0000000140653996  7309                 jae      0x1406539a1
0000000140653998  90                   nop      
0000000140653999  90                   nop      
000000014065399a  6690                 nop      
000000014065399c  59                   pop      rcx
000000014065399d  7ea0                 jle      0x14065393f
000000014065399f  0f8273210100         jb       0x140665b18
00000001406539a5  0f89adb20100         jns      0x14066ec58
00000001406539ab  80c2d1               add      dl, 0xd1
00000001406539ae  e8ba4f0100           call     0x14066896d
00000001406539b3  c7c24b73e5bc         mov      edx, 0xbce5734b
00000001406539b9  80c6a3               add      dh, 0xa3
00000001406539bc  81c2e8e9fe2d         add      edx, 0x2dfee9e8
00000001406539c2  81ea731152ef         sub      edx, 0xef521173
00000001406539c8  81c325fe9d9a         add      ebx, 0x9a9dfe25
00000001406539ce  68159d4231           push     0x31429d15
00000001406539d3  808e9df1488b05       or       byte ptr [rsi - 0x74b70e63], 5
00000001406539da  ba5b520348           mov      edx, 0x4803525b
00000001406539df  3388ac000000         xor      ecx, dword ptr [rax + 0xac]
00000001406539e5  807b3800             cmp      byte ptr [rbx + 0x38], 0
00000001406539e9  741d                 je       0x140653a08
00000001406539eb  4885c9               test     rcx, rcx
00000001406539ee  7418                 je       0x140653a08
00000001406539f0  837b3cff             cmp      dword ptr [rbx + 0x3c], -1
00000001406539f4  7412                 je       0x140653a08
00000001406539f6  8b4340               mov      eax, dword ptr [rbx + 0x40]
00000001406539f9  3981300e0000         cmp      dword ptr [rcx + 0xe30], eax
00000001406539ff  0f95c0               setne    al
0000000140653a02  4883c440             add      rsp, 0x40
0000000140653a06  5b                   pop      rbx
0000000140653a07  c3                   ret      
0000000140653a08  32c0                 xor      al, al
0000000140653a0a  4883c440             add      rsp, 0x40
0000000140653a0e  5b                   pop      rbx
0000000140653a0f  c3                   ret      
