; 0x1420339e0..0x142033bad linear .pdata disassembly
00000001420339e0  4053                 push     rbx
00000001420339e2  55                   push     rbp
00000001420339e3  56                   push     rsi
00000001420339e4  57                   push     rdi
00000001420339e5  4156                 push     r14
00000001420339e7  4883ec30             sub      rsp, 0x30
00000001420339eb  458bf1               mov      r14d, r9d
00000001420339ee  410fb6e8             movzx    ebp, r8b
00000001420339f2  488bda               mov      rbx, rdx
00000001420339f5  4c8d4c2470           lea      r9, [rsp + 0x70]
00000001420339fa  488bf1               mov      rsi, rcx
00000001420339fd  4c8d442478           lea      r8, [rsp + 0x78]
0000000142033a02  488d542420           lea      rdx, [rsp + 0x20]
0000000142033a07  488d4c2468           lea      rcx, [rsp + 0x68]
0000000142033a0c  e86fe5fcff           call     0x142001f80
0000000142033a11  448b5c2470           mov      r11d, dword ptr [rsp + 0x70]
0000000142033a16  8b4c2478             mov      ecx, dword ptr [rsp + 0x78]
0000000142033a1a  4e8b94db10010000     mov      r10, qword ptr [rbx + r11*8 + 0x110]
0000000142033a22  498bfa               mov      rdi, r10
0000000142033a25  4c23542420           and      r10, qword ptr [rsp + 0x20]
0000000142033a2a  48237c2468           and      rdi, qword ptr [rsp + 0x68]
0000000142033a2f  498bc2               mov      rax, r10
0000000142033a32  48d1e8               shr      rax, 1
0000000142033a35  48d3ef               shr      rdi, cl
0000000142033a38  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142033a42  4823c1               and      rax, rcx
0000000142033a45  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142033a4f  4c2bd0               sub      r10, rax
0000000142033a52  498bc2               mov      rax, r10
0000000142033a55  4c23d1               and      r10, rcx
0000000142033a58  48c1e802             shr      rax, 2
0000000142033a5c  4823c1               and      rax, rcx
0000000142033a5f  4903c2               add      rax, r10
0000000142033a62  488bc8               mov      rcx, rax
0000000142033a65  48c1e904             shr      rcx, 4
0000000142033a69  4803c8               add      rcx, rax
0000000142033a6c  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142033a76  4823c8               and      rcx, rax
0000000142033a79  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142033a83  480fafc8             imul     rcx, rax
0000000142033a87  410fb6841b30010000   movzx    eax, byte ptr [r11 + rbx + 0x130]
0000000142033a90  48c1e938             shr      rcx, 0x38
0000000142033a94  4803c8               add      rcx, rax
0000000142033a97  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142033a9e  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142033aa2  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142033aac  48c1ca38             ror      rdx, 0x38
0000000142033ab0  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142033ab5  4803d0               add      rdx, rax
0000000142033ab8  488b05d95ab401       mov      rax, qword ptr [rip + 0x1b45ad9]
0000000142033abf  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142033ac6  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142033ad0  4833d0               xor      rdx, rax
0000000142033ad3  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142033add  482bd0               sub      rdx, rax
0000000142033ae0  0fb6050c468101       movzx    eax, byte ptr [rip + 0x181460c]
0000000142033ae7  4833d0               xor      rdx, rax
0000000142033aea  4889542460           mov      qword ptr [rsp + 0x60], rdx
0000000142033aef  e84cf950fe           call     0x140543440
0000000142033af4  7e17                 jle      0x142033b0d
0000000142033af6  8ac9                 mov      cl, cl
0000000142033af8  7f20                 jg       0x142033b1a
0000000142033afa  e8a91b0000           call     0x1420356a8
0000000142033aff  c7c265d01fe2         mov      edx, 0xe21fd065
0000000142033b05  80c2be               add      dl, 0xbe
0000000142033b08  5e                   pop      rsi
0000000142033b09  c7c031917e20         mov      eax, 0x207e9131
0000000142033b0f  83c2a7               add      edx, -0x59
0000000142033b12  f6da                 neg      dl
0000000142033b14  7a30                 jp       0x142033b46
0000000142033b16  5b                   pop      rbx
0000000142033b17  f6dd                 neg      ch
0000000142033b19  e87f110100           call     0x142044c9d
0000000142033b1e  81c1557f0c41         add      ecx, 0x410c7f55
0000000142033b24  81ed57a910fa         sub      ebp, 0xfa10a957
0000000142033b2a  809b83ebf2488d       sbb      byte ptr [rbx + 0x48f2eb83], 0x8d
0000000142033b31  8e00                 mov      es, word ptr [rax]
0000000142033b33  0100                 add      dword ptr [rax], eax
0000000142033b35  00e8                 add      al, ch
0000000142033b37  3577c1ff48           xor      eax, 0x48ffc177
0000000142033b3c  8b4c2460             mov      ecx, dword ptr [rsp + 0x60]
0000000142033b40  4c8bc0               mov      r8, rax
0000000142033b43  488bd1               mov      rdx, rcx
0000000142033b46  f7df                 neg      edi
0000000142033b48  48c1e915             shr      rcx, 0x15
0000000142033b4c  4533c9               xor      r9d, r9d
0000000142033b4f  48c1e22b             shl      rdx, 0x2b
0000000142033b53  480bd1               or       rdx, rcx
0000000142033b56  4c894808             mov      qword ptr [rax + 8], r9
0000000142033b5a  4863cf               movsxd   rcx, edi
0000000142033b5d  488d05a4fcf400       lea      rax, [rip + 0xf4fca4]
0000000142033b64  4823d1               and      rdx, rcx
0000000142033b67  498900               mov      qword ptr [r8], rax
0000000142033b6a  49895010             mov      qword ptr [r8 + 0x10], rdx
0000000142033b6e  f0ff82e0020000       lock inc dword ptr [rdx + 0x2e0]
0000000142033b75  49c7401802000000     mov      qword ptr [r8 + 0x18], 2
0000000142033b7d  488d05243a3301       lea      rax, [rip + 0x1333a24]
0000000142033b84  498900               mov      qword ptr [r8], rax
0000000142033b87  498bd0               mov      rdx, r8
0000000142033b8a  41886820             mov      byte ptr [r8 + 0x20], bpl
0000000142033b8e  8b8ed8060000         mov      ecx, dword ptr [rsi + 0x6d8]
0000000142033b94  4103ce               add      ecx, r14d
0000000142033b97  4189481c             mov      dword ptr [r8 + 0x1c], ecx
0000000142033b9b  488bce               mov      rcx, rsi
0000000142033b9e  4883c430             add      rsp, 0x30
0000000142033ba2  415e                 pop      r14
0000000142033ba4  5f                   pop      rdi
0000000142033ba5  5e                   pop      rsi
0000000142033ba6  5d                   pop      rbp
0000000142033ba7  5b                   pop      rbx
0000000142033ba8  e92349ffff           jmp      0x1420284d0
