; 0x142054100..0x142054361 linear .pdata disassembly
0000000142054100  4053                 push     rbx
0000000142054102  55                   push     rbp
0000000142054103  56                   push     rsi
0000000142054104  57                   push     rdi
0000000142054105  4883ec38             sub      rsp, 0x38
0000000142054109  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014205410d  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000142054112  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014205411c  4c8d442468           lea      r8, [rsp + 0x68]
0000000142054121  4803d8               add      rbx, rax
0000000142054124  488d542420           lea      rdx, [rsp + 0x20]
0000000142054129  48c1cb22             ror      rbx, 0x22
000000014205412d  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000142054137  4833d8               xor      rbx, rax
000000014205413a  488bf9               mov      rdi, rcx
000000014205413d  488d4c2478           lea      rcx, [rsp + 0x78]
0000000142054142  48c1cb2b             ror      rbx, 0x2b
0000000142054146  e835defaff           call     0x142001f80
000000014205414b  448b442460           mov      r8d, dword ptr [rsp + 0x60]
0000000142054150  8b4c2468             mov      ecx, dword ptr [rsp + 0x68]
0000000142054154  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014205415c  488bea               mov      rbp, rdx
000000014205415f  4823542420           and      rdx, qword ptr [rsp + 0x20]
0000000142054164  48236c2478           and      rbp, qword ptr [rsp + 0x78]
0000000142054169  488bc2               mov      rax, rdx
000000014205416c  48d1e8               shr      rax, 1
000000014205416f  48d3ed               shr      rbp, cl
0000000142054172  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014205417c  4823c1               and      rax, rcx
000000014205417f  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142054189  482bd0               sub      rdx, rax
000000014205418c  488bc2               mov      rax, rdx
000000014205418f  4823d1               and      rdx, rcx
0000000142054192  48c1e802             shr      rax, 2
0000000142054196  4823c1               and      rax, rcx
0000000142054199  4803c2               add      rax, rdx
000000014205419c  488bc8               mov      rcx, rax
000000014205419f  48c1e904             shr      rcx, 4
00000001420541a3  4803c8               add      rcx, rax
00000001420541a6  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
00000001420541b0  4823c8               and      rcx, rax
00000001420541b3  48b80101010101010101 movabs   rax, 0x101010101010101
00000001420541bd  480fafc8             imul     rcx, rax
00000001420541c1  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
00000001420541ca  48c1e938             shr      rcx, 0x38
00000001420541ce  4803c8               add      rcx, rax
00000001420541d1  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
00000001420541d8  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
00000001420541dc  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
00000001420541e6  48c1ca38             ror      rdx, 0x38
00000001420541ea  488d4c2470           lea      rcx, [rsp + 0x70]
00000001420541ef  4803d0               add      rdx, rax
00000001420541f2  488b059f53b201       mov      rax, qword ptr [rip + 0x1b2539f]
00000001420541f9  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142054200  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014205420a  4833d0               xor      rdx, rax
000000014205420d  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142054217  482bd0               sub      rdx, rax
000000014205421a  0fb605d23e7f01       movzx    eax, byte ptr [rip + 0x17f3ed2]
0000000142054221  4833d0               xor      rdx, rax
0000000142054224  4889542470           mov      qword ptr [rsp + 0x70], rdx
0000000142054229  e812f24efe           call     0x140543440
000000014205422e  6690                 nop      
0000000142054230  762b                 jbe      0x14205425d
0000000142054232  86d2                 xchg     dl, dl
0000000142054234  771f                 ja       0x142054255
0000000142054236  6690                 nop      
0000000142054238  6690                 nop      
000000014205423a  0f8576460000         jne      0x1420588b6
0000000142054240  7dc5                 jge      0x142054207
0000000142054242  83c733               add      edi, 0x33
0000000142054245  80c7f6               add      bh, 0xf6
0000000142054248  53                   push     rbx
0000000142054249  80c558               add      ch, 0x58
000000014205424c  81c3761ba0f6         add      ebx, 0xf6a01b76
0000000142054252  81effc7714c3         sub      edi, 0xc31477fc
0000000142054258  80c1d9               add      cl, 0xd9
000000014205425b  81eb76ef4b78         sub      ebx, 0x784bef76
0000000142054261  71c0                 jno      0x142054223
0000000142054263  4d8393499f1225ac     adc      qword ptr [r11 + 0x25129f49], -0x54
000000014205426b  488b442470           mov      rax, qword ptr [rsp + 0x70]
0000000142054270  f7dd                 neg      ebp
0000000142054272  488bf0               mov      rsi, rax
0000000142054275  33d2                 xor      edx, edx
0000000142054277  48c1e815             shr      rax, 0x15
000000014205427b  b970000000           mov      ecx, 0x70
0000000142054280  48c1e62b             shl      rsi, 0x2b
0000000142054284  480bf0               or       rsi, rax
0000000142054287  4863c5               movsxd   rax, ebp
000000014205428a  4823f0               and      rsi, rax
000000014205428d  e89ebcb5ff           call     0x141baff30
0000000142054292  488bd8               mov      rbx, rax
0000000142054295  4885c0               test     rax, rax
0000000142054298  744f                 je       0x1420542e9
000000014205429a  c7400803000000       mov      dword ptr [rax + 8], 3
00000001420542a1  488d05e80a0501       lea      rax, [rip + 0x1050ae8]
00000001420542a8  488903               mov      qword ptr [rbx], rax
00000001420542ab  33c0                 xor      eax, eax
00000001420542ad  0f28050c8b2301       movaps   xmm0, xmmword ptr [rip + 0x1238b0c]
00000001420542b4  0f114310             movups   xmmword ptr [rbx + 0x10], xmm0
00000001420542b8  0f280d118b2301       movaps   xmm1, xmmword ptr [rip + 0x1238b11]
00000001420542bf  0f114b20             movups   xmmword ptr [rbx + 0x20], xmm1
00000001420542c3  0f2805168b2301       movaps   xmm0, xmmword ptr [rip + 0x1238b16]
00000001420542ca  0f114330             movups   xmmword ptr [rbx + 0x30], xmm0
00000001420542ce  0f280d1b8b2301       movaps   xmm1, xmmword ptr [rip + 0x1238b1b]
00000001420542d5  0f114b40             movups   xmmword ptr [rbx + 0x40], xmm1
00000001420542d9  894350               mov      dword ptr [rbx + 0x50], eax
00000001420542dc  48894358             mov      qword ptr [rbx + 0x58], rax
00000001420542e0  48894360             mov      qword ptr [rbx + 0x60], rax
00000001420542e4  894368               mov      dword ptr [rbx + 0x68], eax
00000001420542e7  eb03                 jmp      0x1420542ec
00000001420542e9  488bd8               mov      rbx, rax
00000001420542ec  8b6f30               mov      ebp, dword ptr [rdi + 0x30]
00000001420542ef  488d4f28             lea      rcx, [rdi + 0x28]
00000001420542f3  488d542470           lea      rdx, [rsp + 0x70]
00000001420542f8  48895c2470           mov      qword ptr [rsp + 0x70], rbx
00000001420542fd  e8ae1a51fe           call     0x140565db0
0000000142054302  f687d000000002       test     byte ptr [rdi + 0xd0], 2
0000000142054309  742b                 je       0x142054336
000000014205430b  488bce               mov      rcx, rsi
000000014205430e  e80dbbfaff           call     0x141fffe20
0000000142054313  83a7d8000000fe       and      dword ptr [rdi + 0xd8], 0xfffffffe
000000014205431a  838fd800000002       or       dword ptr [rdi + 0xd8], 2
0000000142054321  85ed                 test     ebp, ebp
0000000142054323  7511                 jne      0x142054336
0000000142054325  488b8e50020000       mov      rcx, qword ptr [rsi + 0x250]
000000014205432c  4885c9               test     rcx, rcx
000000014205432f  7405                 je       0x142054336
0000000142054331  e8bacbfdff           call     0x142030ef0
0000000142054336  83bfd400000000       cmp      dword ptr [rdi + 0xd4], 0
000000014205433d  7616                 jbe      0x142054355
000000014205433f  488bce               mov      rcx, rsi
0000000142054342  e8d9bafaff           call     0x141fffe20
0000000142054347  83a7d8000000fb       and      dword ptr [rdi + 0xd8], 0xfffffffb
000000014205434e  838fd800000008       or       dword ptr [rdi + 0xd8], 8
0000000142054355  488bc3               mov      rax, rbx
0000000142054358  4883c438             add      rsp, 0x38
000000014205435c  5f                   pop      rdi
000000014205435d  5e                   pop      rsi
000000014205435e  5d                   pop      rbp
000000014205435f  5b                   pop      rbx
0000000142054360  c3                   ret      
