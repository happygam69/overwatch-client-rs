; 0x142053e90..0x1420540f6 linear .pdata disassembly
0000000142053e90  4053                 push     rbx
0000000142053e92  55                   push     rbp
0000000142053e93  56                   push     rsi
0000000142053e94  57                   push     rdi
0000000142053e95  4883ec38             sub      rsp, 0x38
0000000142053e99  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000142053e9d  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000142053ea2  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000142053eac  4c8d442468           lea      r8, [rsp + 0x68]
0000000142053eb1  4803d8               add      rbx, rax
0000000142053eb4  488d542420           lea      rdx, [rsp + 0x20]
0000000142053eb9  48c1cb22             ror      rbx, 0x22
0000000142053ebd  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000142053ec7  4833d8               xor      rbx, rax
0000000142053eca  488bf9               mov      rdi, rcx
0000000142053ecd  488d4c2478           lea      rcx, [rsp + 0x78]
0000000142053ed2  48c1cb2b             ror      rbx, 0x2b
0000000142053ed6  e8a5e0faff           call     0x142001f80
0000000142053edb  448b442460           mov      r8d, dword ptr [rsp + 0x60]
0000000142053ee0  8b4c2468             mov      ecx, dword ptr [rsp + 0x68]
0000000142053ee4  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000142053eec  488bea               mov      rbp, rdx
0000000142053eef  4823542420           and      rdx, qword ptr [rsp + 0x20]
0000000142053ef4  48236c2478           and      rbp, qword ptr [rsp + 0x78]
0000000142053ef9  488bc2               mov      rax, rdx
0000000142053efc  48d1e8               shr      rax, 1
0000000142053eff  48d3ed               shr      rbp, cl
0000000142053f02  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142053f0c  4823c1               and      rax, rcx
0000000142053f0f  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142053f19  482bd0               sub      rdx, rax
0000000142053f1c  488bc2               mov      rax, rdx
0000000142053f1f  4823d1               and      rdx, rcx
0000000142053f22  48c1e802             shr      rax, 2
0000000142053f26  4823c1               and      rax, rcx
0000000142053f29  4803c2               add      rax, rdx
0000000142053f2c  488bc8               mov      rcx, rax
0000000142053f2f  48c1e904             shr      rcx, 4
0000000142053f33  4803c8               add      rcx, rax
0000000142053f36  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142053f40  4823c8               and      rcx, rax
0000000142053f43  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142053f4d  480fafc8             imul     rcx, rax
0000000142053f51  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000142053f5a  48c1e938             shr      rcx, 0x38
0000000142053f5e  4803c8               add      rcx, rax
0000000142053f61  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142053f68  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142053f6c  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142053f76  48c1ca38             ror      rdx, 0x38
0000000142053f7a  488d4c2470           lea      rcx, [rsp + 0x70]
0000000142053f7f  4803d0               add      rdx, rax
0000000142053f82  488b050f56b201       mov      rax, qword ptr [rip + 0x1b2560f]
0000000142053f89  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142053f90  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142053f9a  4833d0               xor      rdx, rax
0000000142053f9d  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142053fa7  482bd0               sub      rdx, rax
0000000142053faa  0fb60542417f01       movzx    eax, byte ptr [rip + 0x17f4142]
0000000142053fb1  4833d0               xor      rdx, rax
0000000142053fb4  4889542470           mov      qword ptr [rsp + 0x70], rdx
0000000142053fb9  e882f44efe           call     0x140543440
0000000142053fbe  6690                 nop      
0000000142053fc0  7535                 jne      0x142053ff7
0000000142053fc2  86d2                 xchg     dl, dl
0000000142053fc4  7435                 je       0x142053ffb
0000000142053fc6  0f31                 rdtsc    
0000000142053fc8  c6c5ac               mov      ch, 0xac
0000000142053fcb  0f8e27970000         jle      0x14205d6f8
0000000142053fd1  81ea342f70e1         sub      edx, 0xe1702f34
0000000142053fd7  80e9d6               sub      cl, 0xd6
0000000142053fda  5b                   pop      rbx
0000000142053fdb  58                   pop      rax
0000000142053fdc  80c117               add      cl, 0x17
0000000142053fdf  795d                 jns      0x14205403e
0000000142053fe1  0f883c130000         js       0x142055323
0000000142053fe7  f6dd                 neg      ch
0000000142053fe9  59                   pop      rcx
0000000142053fea  80ef26               sub      bh, 0x26
0000000142053fed  0f8a314b0000         jp       0x142058b24
0000000142053ff3  c7c5d859eb02         mov      ebp, 0x2eb59d8
0000000142053ff9  0f9f488b             setg     byte ptr [rax - 0x75]
0000000142053ffd  442470               and      al, 0x70
0000000142054000  f7dd                 neg      ebp
0000000142054002  488bf0               mov      rsi, rax
0000000142054005  33d2                 xor      edx, edx
0000000142054007  48c1e815             shr      rax, 0x15
000000014205400b  b970000000           mov      ecx, 0x70
0000000142054010  48c1e62b             shl      rsi, 0x2b
0000000142054014  480bf0               or       rsi, rax
0000000142054017  4863c5               movsxd   rax, ebp
000000014205401a  4823f0               and      rsi, rax
000000014205401d  e80ebfb5ff           call     0x141baff30
0000000142054022  488bd8               mov      rbx, rax
0000000142054025  4885c0               test     rax, rax
0000000142054028  7455                 je       0x14205407f
000000014205402a  c7400802000000       mov      dword ptr [rax + 8], 2
0000000142054031  488d05280d0501       lea      rax, [rip + 0x1050d28]
0000000142054038  488903               mov      qword ptr [rbx], rax
000000014205403b  0f28057e8d2301       movaps   xmm0, xmmword ptr [rip + 0x1238d7e]
0000000142054042  0f114310             movups   xmmword ptr [rbx + 0x10], xmm0
0000000142054046  0f280d838d2301       movaps   xmm1, xmmword ptr [rip + 0x1238d83]
000000014205404d  0f114b20             movups   xmmword ptr [rbx + 0x20], xmm1
0000000142054051  0f2805888d2301       movaps   xmm0, xmmword ptr [rip + 0x1238d88]
0000000142054058  0f114330             movups   xmmword ptr [rbx + 0x30], xmm0
000000014205405c  0f57c0               xorps    xmm0, xmm0
000000014205405f  0f280d8a8d2301       movaps   xmm1, xmmword ptr [rip + 0x1238d8a]
0000000142054066  0f114b40             movups   xmmword ptr [rbx + 0x40], xmm1
000000014205406a  0f114350             movups   xmmword ptr [rbx + 0x50], xmm0
000000014205406e  48c7436000000000     mov      qword ptr [rbx + 0x60], 0
0000000142054076  c74368ffff7f7f       mov      dword ptr [rbx + 0x68], 0x7f7fffff
000000014205407d  eb02                 jmp      0x142054081
000000014205407f  33db                 xor      ebx, ebx
0000000142054081  8b6f30               mov      ebp, dword ptr [rdi + 0x30]
0000000142054084  488d4f28             lea      rcx, [rdi + 0x28]
0000000142054088  488d542470           lea      rdx, [rsp + 0x70]
000000014205408d  48895c2470           mov      qword ptr [rsp + 0x70], rbx
0000000142054092  e8191d51fe           call     0x140565db0
0000000142054097  f687d000000002       test     byte ptr [rdi + 0xd0], 2
000000014205409e  742b                 je       0x1420540cb
00000001420540a0  488bce               mov      rcx, rsi
00000001420540a3  e878bdfaff           call     0x141fffe20
00000001420540a8  83a7d8000000fe       and      dword ptr [rdi + 0xd8], 0xfffffffe
00000001420540af  838fd800000002       or       dword ptr [rdi + 0xd8], 2
00000001420540b6  85ed                 test     ebp, ebp
00000001420540b8  7511                 jne      0x1420540cb
00000001420540ba  488b8e50020000       mov      rcx, qword ptr [rsi + 0x250]
00000001420540c1  4885c9               test     rcx, rcx
00000001420540c4  7405                 je       0x1420540cb
00000001420540c6  e825cefdff           call     0x142030ef0
00000001420540cb  83bfd400000000       cmp      dword ptr [rdi + 0xd4], 0
00000001420540d2  7616                 jbe      0x1420540ea
00000001420540d4  488bce               mov      rcx, rsi
00000001420540d7  e844bdfaff           call     0x141fffe20
00000001420540dc  83a7d8000000fb       and      dword ptr [rdi + 0xd8], 0xfffffffb
00000001420540e3  838fd800000008       or       dword ptr [rdi + 0xd8], 8
00000001420540ea  488bc3               mov      rax, rbx
00000001420540ed  4883c438             add      rsp, 0x38
00000001420540f1  5f                   pop      rdi
00000001420540f2  5e                   pop      rsi
00000001420540f3  5d                   pop      rbp
00000001420540f4  5b                   pop      rbx
00000001420540f5  c3                   ret      
