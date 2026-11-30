; 0x142033bb0..0x142033d81 linear .pdata disassembly
0000000142033bb0  488bc4               mov      rax, rsp
0000000142033bb3  53                   push     rbx
0000000142033bb4  55                   push     rbp
0000000142033bb5  56                   push     rsi
0000000142033bb6  57                   push     rdi
0000000142033bb7  4883ec48             sub      rsp, 0x48
0000000142033bbb  410fb6e8             movzx    ebp, r8b
0000000142033bbf  0f2970c8             movaps   xmmword ptr [rax - 0x38], xmm6
0000000142033bc3  488bda               mov      rbx, rdx
0000000142033bc6  4c8d4020             lea      r8, [rax + 0x20]
0000000142033bca  488bf1               mov      rsi, rcx
0000000142033bcd  488d50b8             lea      rdx, [rax - 0x48]
0000000142033bd1  488d4810             lea      rcx, [rax + 0x10]
0000000142033bd5  0f28f3               movaps   xmm6, xmm3
0000000142033bd8  4c8d4818             lea      r9, [rax + 0x18]
0000000142033bdc  e89fe3fcff           call     0x142001f80
0000000142033be1  448b942480000000     mov      r10d, dword ptr [rsp + 0x80]
0000000142033be9  8b8c2488000000       mov      ecx, dword ptr [rsp + 0x88]
0000000142033bf0  4e8b8cd310010000     mov      r9, qword ptr [rbx + r10*8 + 0x110]
0000000142033bf8  498bf9               mov      rdi, r9
0000000142033bfb  4c234c2420           and      r9, qword ptr [rsp + 0x20]
0000000142033c00  48237c2478           and      rdi, qword ptr [rsp + 0x78]
0000000142033c05  498bc1               mov      rax, r9
0000000142033c08  48d1e8               shr      rax, 1
0000000142033c0b  48d3ef               shr      rdi, cl
0000000142033c0e  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142033c18  4823c1               and      rax, rcx
0000000142033c1b  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142033c25  4c2bc8               sub      r9, rax
0000000142033c28  498bc1               mov      rax, r9
0000000142033c2b  4c23c9               and      r9, rcx
0000000142033c2e  48c1e802             shr      rax, 2
0000000142033c32  4823c1               and      rax, rcx
0000000142033c35  4903c1               add      rax, r9
0000000142033c38  488bc8               mov      rcx, rax
0000000142033c3b  48c1e904             shr      rcx, 4
0000000142033c3f  4803c8               add      rcx, rax
0000000142033c42  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142033c4c  4823c8               and      rcx, rax
0000000142033c4f  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142033c59  480fafc8             imul     rcx, rax
0000000142033c5d  410fb6841a30010000   movzx    eax, byte ptr [r10 + rbx + 0x130]
0000000142033c66  48c1e938             shr      rcx, 0x38
0000000142033c6a  4803c8               add      rcx, rax
0000000142033c6d  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142033c74  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142033c78  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142033c82  48c1ca38             ror      rdx, 0x38
0000000142033c86  488d4c2470           lea      rcx, [rsp + 0x70]
0000000142033c8b  4803d0               add      rdx, rax
0000000142033c8e  488b050359b401       mov      rax, qword ptr [rip + 0x1b45903]
0000000142033c95  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142033c9c  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142033ca6  4833d0               xor      rdx, rax
0000000142033ca9  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142033cb3  482bd0               sub      rdx, rax
0000000142033cb6  0fb60536448101       movzx    eax, byte ptr [rip + 0x1814436]
0000000142033cbd  4833d0               xor      rdx, rax
0000000142033cc0  4889542470           mov      qword ptr [rsp + 0x70], rdx
0000000142033cc5  e876f750fe           call     0x140543440
0000000142033cca  660f1f440000         nop      word ptr [rax + rax]
0000000142033cd0  85dc                 test     esp, ebx
0000000142033cd2  711c                 jno      0x142033cf0
0000000142033cd4  6690                 nop      
0000000142033cd6  6690                 nop      
0000000142033cd8  81c386d2712d         add      ebx, 0x2d71d286
0000000142033cde  f6da                 neg      dl
0000000142033ce0  c6c672               mov      dh, 0x72
0000000142033ce3  c6c3f7               mov      bl, 0xf7
0000000142033ce6  81ef18f4de80         sub      edi, 0x80def418
0000000142033cec  80c5f9               add      ch, 0xf9
0000000142033cef  e8ebe80000           call     0x1420425df
0000000142033cf4  c7c767bb237f         mov      edi, 0x7f23bb67
0000000142033cfa  80eba0               sub      bl, 0xa0
0000000142033cfd  83c79b               add      edi, -0x65
0000000142033d00  83c654               add      esi, 0x54
0000000142033d03  80ac04320ee0e4e0     sub      byte ptr [rsp + rax - 0x1b1ff1ce], 0xe0
0000000142033d0b  488d8e00010000       lea      rcx, [rsi + 0x100]
0000000142033d12  e85975c1ff           call     0x141c4b270
0000000142033d17  488d0deafaf400       lea      rcx, [rip + 0xf4faea]
0000000142033d1e  f7df                 neg      edi
0000000142033d20  488908               mov      qword ptr [rax], rcx
0000000142033d23  488b4c2470           mov      rcx, qword ptr [rsp + 0x70]
0000000142033d28  488bd1               mov      rdx, rcx
0000000142033d2b  48c7400800000000     mov      qword ptr [rax + 8], 0
0000000142033d33  48c1e915             shr      rcx, 0x15
0000000142033d37  48c1e22b             shl      rdx, 0x2b
0000000142033d3b  480bd1               or       rdx, rcx
0000000142033d3e  4863cf               movsxd   rcx, edi
0000000142033d41  4823d1               and      rdx, rcx
0000000142033d44  48895010             mov      qword ptr [rax + 0x10], rdx
0000000142033d48  f0ff82e0020000       lock inc dword ptr [rdx + 0x2e0]
0000000142033d4f  488d0d52383301       lea      rcx, [rip + 0x1333852]
0000000142033d56  f30f11701c           movss    dword ptr [rax + 0x1c], xmm6
0000000142033d5b  488908               mov      qword ptr [rax], rcx
0000000142033d5e  488bd0               mov      rdx, rax
0000000142033d61  488bce               mov      rcx, rsi
0000000142033d64  c7401803000000       mov      dword ptr [rax + 0x18], 3
0000000142033d6b  40886820             mov      byte ptr [rax + 0x20], bpl
0000000142033d6f  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000142033d74  4883c448             add      rsp, 0x48
0000000142033d78  5f                   pop      rdi
0000000142033d79  5e                   pop      rsi
0000000142033d7a  5d                   pop      rbp
0000000142033d7b  5b                   pop      rbx
0000000142033d7c  e94f47ffff           jmp      0x1420284d0
