; 0x142053c20..0x142053e86 linear .pdata disassembly
0000000142053c20  4053                 push     rbx
0000000142053c22  55                   push     rbp
0000000142053c23  56                   push     rsi
0000000142053c24  57                   push     rdi
0000000142053c25  4883ec38             sub      rsp, 0x38
0000000142053c29  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000142053c2d  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000142053c32  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000142053c3c  4c8d442468           lea      r8, [rsp + 0x68]
0000000142053c41  4803d8               add      rbx, rax
0000000142053c44  488d542420           lea      rdx, [rsp + 0x20]
0000000142053c49  48c1cb22             ror      rbx, 0x22
0000000142053c4d  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000142053c57  4833d8               xor      rbx, rax
0000000142053c5a  488bf9               mov      rdi, rcx
0000000142053c5d  488d4c2478           lea      rcx, [rsp + 0x78]
0000000142053c62  48c1cb2b             ror      rbx, 0x2b
0000000142053c66  e815e3faff           call     0x142001f80
0000000142053c6b  448b442460           mov      r8d, dword ptr [rsp + 0x60]
0000000142053c70  8b4c2468             mov      ecx, dword ptr [rsp + 0x68]
0000000142053c74  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000142053c7c  488bea               mov      rbp, rdx
0000000142053c7f  4823542420           and      rdx, qword ptr [rsp + 0x20]
0000000142053c84  48236c2478           and      rbp, qword ptr [rsp + 0x78]
0000000142053c89  488bc2               mov      rax, rdx
0000000142053c8c  48d1e8               shr      rax, 1
0000000142053c8f  48d3ed               shr      rbp, cl
0000000142053c92  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142053c9c  4823c1               and      rax, rcx
0000000142053c9f  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142053ca9  482bd0               sub      rdx, rax
0000000142053cac  488bc2               mov      rax, rdx
0000000142053caf  4823d1               and      rdx, rcx
0000000142053cb2  48c1e802             shr      rax, 2
0000000142053cb6  4823c1               and      rax, rcx
0000000142053cb9  4803c2               add      rax, rdx
0000000142053cbc  488bc8               mov      rcx, rax
0000000142053cbf  48c1e904             shr      rcx, 4
0000000142053cc3  4803c8               add      rcx, rax
0000000142053cc6  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142053cd0  4823c8               and      rcx, rax
0000000142053cd3  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142053cdd  480fafc8             imul     rcx, rax
0000000142053ce1  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000142053cea  48c1e938             shr      rcx, 0x38
0000000142053cee  4803c8               add      rcx, rax
0000000142053cf1  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142053cf8  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142053cfc  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142053d06  48c1ca38             ror      rdx, 0x38
0000000142053d0a  488d4c2470           lea      rcx, [rsp + 0x70]
0000000142053d0f  4803d0               add      rdx, rax
0000000142053d12  488b057f58b201       mov      rax, qword ptr [rip + 0x1b2587f]
0000000142053d19  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142053d20  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142053d2a  4833d0               xor      rdx, rax
0000000142053d2d  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142053d37  482bd0               sub      rdx, rax
0000000142053d3a  0fb605b2437f01       movzx    eax, byte ptr [rip + 0x17f43b2]
0000000142053d41  4833d0               xor      rdx, rax
0000000142053d44  4889542470           mov      qword ptr [rsp + 0x70], rdx
0000000142053d49  e8f2f64efe           call     0x140543440
0000000142053d4e  6690                 nop      
0000000142053d50  7533                 jne      0x142053d85
0000000142053d52  c0e100               shl      cl, 0
0000000142053d55  7401                 je       0x142053d58
0000000142053d57  e8eb310100           call     0x142066f47
0000000142053d5c  0f8e48850100         jle      0x14206c2aa
0000000142053d62  80ee3d               sub      dh, 0x3d
0000000142053d65  c7c2e15b7c0b         mov      edx, 0xb7c5be1
0000000142053d6b  5d                   pop      rbp
0000000142053d6c  80c299               add      dl, 0x99
0000000142053d6f  80c343               add      bl, 0x43
0000000142053d72  748b                 je       0x142053cff
0000000142053d74  83c734               add      edi, 0x34
0000000142053d77  c7c1eee6750e         mov      ecx, 0xe75e6ee
0000000142053d7d  e8aa800000           call     0x14205be2c
0000000142053d82  c7c0529075f3         mov      eax, 0xf3759052
0000000142053d88  0880fc488b44         or       byte ptr [rax + 0x448b48fc], al
0000000142053d8e  2470                 and      al, 0x70
0000000142053d90  f7dd                 neg      ebp
0000000142053d92  488bf0               mov      rsi, rax
0000000142053d95  33d2                 xor      edx, edx
0000000142053d97  48c1e815             shr      rax, 0x15
0000000142053d9b  b990000000           mov      ecx, 0x90
0000000142053da0  48c1e62b             shl      rsi, 0x2b
0000000142053da4  480bf0               or       rsi, rax
0000000142053da7  4863c5               movsxd   rax, ebp
0000000142053daa  4823f0               and      rsi, rax
0000000142053dad  e87ec1b5ff           call     0x141baff30
0000000142053db2  488bd8               mov      rbx, rax
0000000142053db5  4885c0               test     rax, rax
0000000142053db8  7455                 je       0x142053e0f
0000000142053dba  c7400801000000       mov      dword ptr [rax + 8], 1
0000000142053dc1  488d05680f0501       lea      rax, [rip + 0x1050f68]
0000000142053dc8  488903               mov      qword ptr [rbx], rax
0000000142053dcb  0f2805ee8f2301       movaps   xmm0, xmmword ptr [rip + 0x1238fee]
0000000142053dd2  0f114310             movups   xmmword ptr [rbx + 0x10], xmm0
0000000142053dd6  0f280df38f2301       movaps   xmm1, xmmword ptr [rip + 0x1238ff3]
0000000142053ddd  0f114b20             movups   xmmword ptr [rbx + 0x20], xmm1
0000000142053de1  0f2805f88f2301       movaps   xmm0, xmmword ptr [rip + 0x1238ff8]
0000000142053de8  0f114330             movups   xmmword ptr [rbx + 0x30], xmm0
0000000142053dec  0f57c0               xorps    xmm0, xmm0
0000000142053def  0f280dfa8f2301       movaps   xmm1, xmmword ptr [rip + 0x1238ffa]
0000000142053df6  0f114b40             movups   xmmword ptr [rbx + 0x40], xmm1
0000000142053dfa  0f114350             movups   xmmword ptr [rbx + 0x50], xmm0
0000000142053dfe  0f114360             movups   xmmword ptr [rbx + 0x60], xmm0
0000000142053e02  0f114370             movups   xmmword ptr [rbx + 0x70], xmm0
0000000142053e06  0f118380000000       movups   xmmword ptr [rbx + 0x80], xmm0
0000000142053e0d  eb02                 jmp      0x142053e11
0000000142053e0f  33db                 xor      ebx, ebx
0000000142053e11  8b6f30               mov      ebp, dword ptr [rdi + 0x30]
0000000142053e14  488d4f28             lea      rcx, [rdi + 0x28]
0000000142053e18  488d542470           lea      rdx, [rsp + 0x70]
0000000142053e1d  48895c2470           mov      qword ptr [rsp + 0x70], rbx
0000000142053e22  e8891f51fe           call     0x140565db0
0000000142053e27  f687d000000002       test     byte ptr [rdi + 0xd0], 2
0000000142053e2e  742b                 je       0x142053e5b
0000000142053e30  488bce               mov      rcx, rsi
0000000142053e33  e8e8bffaff           call     0x141fffe20
0000000142053e38  83a7d8000000fe       and      dword ptr [rdi + 0xd8], 0xfffffffe
0000000142053e3f  838fd800000002       or       dword ptr [rdi + 0xd8], 2
0000000142053e46  85ed                 test     ebp, ebp
0000000142053e48  7511                 jne      0x142053e5b
0000000142053e4a  488b8e50020000       mov      rcx, qword ptr [rsi + 0x250]
0000000142053e51  4885c9               test     rcx, rcx
0000000142053e54  7405                 je       0x142053e5b
0000000142053e56  e895d0fdff           call     0x142030ef0
0000000142053e5b  83bfd400000000       cmp      dword ptr [rdi + 0xd4], 0
0000000142053e62  7616                 jbe      0x142053e7a
0000000142053e64  488bce               mov      rcx, rsi
0000000142053e67  e8b4bffaff           call     0x141fffe20
0000000142053e6c  83a7d8000000fb       and      dword ptr [rdi + 0xd8], 0xfffffffb
0000000142053e73  838fd800000008       or       dword ptr [rdi + 0xd8], 8
0000000142053e7a  488bc3               mov      rax, rbx
0000000142053e7d  4883c438             add      rsp, 0x38
0000000142053e81  5f                   pop      rdi
0000000142053e82  5e                   pop      rsi
0000000142053e83  5d                   pop      rbp
0000000142053e84  5b                   pop      rbx
0000000142053e85  c3                   ret      
