; 0x142033d90..0x142033f61 linear .pdata disassembly
0000000142033d90  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142033d95  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142033d9a  56                   push     rsi
0000000142033d9b  57                   push     rdi
0000000142033d9c  4156                 push     r14
0000000142033d9e  4883ec40             sub      rsp, 0x40
0000000142033da2  418be9               mov      ebp, r9d
0000000142033da5  450fb6f0             movzx    r14d, r8b
0000000142033da9  488bda               mov      rbx, rdx
0000000142033dac  4c8d4c2468           lea      r9, [rsp + 0x68]
0000000142033db1  488bf1               mov      rsi, rcx
0000000142033db4  4c8d442420           lea      r8, [rsp + 0x20]
0000000142033db9  488d542438           lea      rdx, [rsp + 0x38]
0000000142033dbe  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142033dc3  e8b8e1fcff           call     0x142001f80
0000000142033dc8  448b5c2468           mov      r11d, dword ptr [rsp + 0x68]
0000000142033dcd  8b4c2420             mov      ecx, dword ptr [rsp + 0x20]
0000000142033dd1  4e8b94db10010000     mov      r10, qword ptr [rbx + r11*8 + 0x110]
0000000142033dd9  498bfa               mov      rdi, r10
0000000142033ddc  4c23542438           and      r10, qword ptr [rsp + 0x38]
0000000142033de1  48237c2430           and      rdi, qword ptr [rsp + 0x30]
0000000142033de6  498bc2               mov      rax, r10
0000000142033de9  48d1e8               shr      rax, 1
0000000142033dec  48d3ef               shr      rdi, cl
0000000142033def  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142033df9  4823c1               and      rax, rcx
0000000142033dfc  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142033e06  4c2bd0               sub      r10, rax
0000000142033e09  498bc2               mov      rax, r10
0000000142033e0c  4c23d1               and      r10, rcx
0000000142033e0f  48c1e802             shr      rax, 2
0000000142033e13  4823c1               and      rax, rcx
0000000142033e16  4903c2               add      rax, r10
0000000142033e19  488bc8               mov      rcx, rax
0000000142033e1c  48c1e904             shr      rcx, 4
0000000142033e20  4803c8               add      rcx, rax
0000000142033e23  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142033e2d  4823c8               and      rcx, rax
0000000142033e30  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142033e3a  480fafc8             imul     rcx, rax
0000000142033e3e  410fb6841b30010000   movzx    eax, byte ptr [r11 + rbx + 0x130]
0000000142033e47  48c1e938             shr      rcx, 0x38
0000000142033e4b  4803c8               add      rcx, rax
0000000142033e4e  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142033e55  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142033e59  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142033e63  48c1ca38             ror      rdx, 0x38
0000000142033e67  488d4c2428           lea      rcx, [rsp + 0x28]
0000000142033e6c  4803d0               add      rdx, rax
0000000142033e6f  488b052257b401       mov      rax, qword ptr [rip + 0x1b45722]
0000000142033e76  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142033e7d  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142033e87  4833d0               xor      rdx, rax
0000000142033e8a  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142033e94  482bd0               sub      rdx, rax
0000000142033e97  0fb60555428101       movzx    eax, byte ptr [rip + 0x1814255]
0000000142033e9e  4833d0               xor      rdx, rax
0000000142033ea1  4889542428           mov      qword ptr [rsp + 0x28], rdx
0000000142033ea6  e895f550fe           call     0x140543440
0000000142033eab  0f1f440000           nop      dword ptr [rax + rax]
0000000142033eb0  a98c907112           test     eax, 0x1271908c
0000000142033eb5  71fb                 jno      0x142033eb2
0000000142033eb7  90                   nop      
0000000142033eb8  90                   nop      
0000000142033eb9  6690                 nop      
0000000142033ebb  f6df                 neg      bh
0000000142033ebd  0f8d479d0000         jge      0x14203dc0a
0000000142033ec3  81ed13137122         sub      ebp, 0x22711313
0000000142033ec9  0f85a1800100         jne      0x14204bf70
0000000142033ecf  0f8e8bed0000         jle      0x142042c60
0000000142033ed5  80c542               add      ch, 0x42
0000000142033ed8  56                   push     rsi
0000000142033ed9  81ef53a5e815         sub      edi, 0x15e8a553
0000000142033edf  83c09e               add      eax, -0x62
0000000142033ee2  0f87bfe60000         ja       0x1420425a7
0000000142033ee8  858d91488b44         test     dword ptr [rbp + 0x448b4891], ecx
0000000142033eee  2428                 and      al, 0x28
0000000142033ef0  f7df                 neg      edi
0000000142033ef2  488bd8               mov      rbx, rax
0000000142033ef5  48c1e815             shr      rax, 0x15
0000000142033ef9  48c1e32b             shl      rbx, 0x2b
0000000142033efd  480bd8               or       rbx, rax
0000000142033f00  4863c7               movsxd   rax, edi
0000000142033f03  4823d8               and      rbx, rax
0000000142033f06  7446                 je       0x142033f4e
0000000142033f08  488d8e00010000       lea      rcx, [rsi + 0x100]
0000000142033f0f  e85c73c1ff           call     0x141c4b270
0000000142033f14  33d2                 xor      edx, edx
0000000142033f16  488d0debf8f400       lea      rcx, [rip + 0xf4f8eb]
0000000142033f1d  48895008             mov      qword ptr [rax + 8], rdx
0000000142033f21  488908               mov      qword ptr [rax], rcx
0000000142033f24  48895810             mov      qword ptr [rax + 0x10], rbx
0000000142033f28  f0ff83e0020000       lock inc dword ptr [rbx + 0x2e0]
0000000142033f2f  488d0d72363301       lea      rcx, [rip + 0x1333672]
0000000142033f36  89501c               mov      dword ptr [rax + 0x1c], edx
0000000142033f39  488908               mov      qword ptr [rax], rcx
0000000142033f3c  488bd0               mov      rdx, rax
0000000142033f3f  488bce               mov      rcx, rsi
0000000142033f42  896818               mov      dword ptr [rax + 0x18], ebp
0000000142033f45  44887020             mov      byte ptr [rax + 0x20], r14b
0000000142033f49  e88245ffff           call     0x1420284d0
0000000142033f4e  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000142033f53  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000142033f58  4883c440             add      rsp, 0x40
0000000142033f5c  415e                 pop      r14
0000000142033f5e  5f                   pop      rdi
0000000142033f5f  5e                   pop      rsi
0000000142033f60  c3                   ret      
