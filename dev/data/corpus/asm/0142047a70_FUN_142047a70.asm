; 0x142047a70..0x142047c2d linear .pdata disassembly
0000000142047a70  4053                 push     rbx
0000000142047a72  56                   push     rsi
0000000142047a73  57                   push     rdi
0000000142047a74  4883ec30             sub      rsp, 0x30
0000000142047a78  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000142047a7c  4c8d4c2450           lea      r9, [rsp + 0x50]
0000000142047a81  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000142047a8b  4c8d442458           lea      r8, [rsp + 0x58]
0000000142047a90  4803d8               add      rbx, rax
0000000142047a93  488d542420           lea      rdx, [rsp + 0x20]
0000000142047a98  48c1cb22             ror      rbx, 0x22
0000000142047a9c  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000142047aa6  4833d8               xor      rbx, rax
0000000142047aa9  488bf9               mov      rdi, rcx
0000000142047aac  488d4c2468           lea      rcx, [rsp + 0x68]
0000000142047ab1  48c1cb2b             ror      rbx, 0x2b
0000000142047ab5  e8c6a4fbff           call     0x142001f80
0000000142047aba  448b442450           mov      r8d, dword ptr [rsp + 0x50]
0000000142047abf  8b4c2458             mov      ecx, dword ptr [rsp + 0x58]
0000000142047ac3  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000142047acb  488bf2               mov      rsi, rdx
0000000142047ace  4823542420           and      rdx, qword ptr [rsp + 0x20]
0000000142047ad3  4823742468           and      rsi, qword ptr [rsp + 0x68]
0000000142047ad8  488bc2               mov      rax, rdx
0000000142047adb  48d1e8               shr      rax, 1
0000000142047ade  48d3ee               shr      rsi, cl
0000000142047ae1  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142047aeb  4823c1               and      rax, rcx
0000000142047aee  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142047af8  482bd0               sub      rdx, rax
0000000142047afb  488bc2               mov      rax, rdx
0000000142047afe  4823d1               and      rdx, rcx
0000000142047b01  48c1e802             shr      rax, 2
0000000142047b05  4823c1               and      rax, rcx
0000000142047b08  4803c2               add      rax, rdx
0000000142047b0b  488bc8               mov      rcx, rax
0000000142047b0e  48c1e904             shr      rcx, 4
0000000142047b12  4803c8               add      rcx, rax
0000000142047b15  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142047b1f  4823c8               and      rcx, rax
0000000142047b22  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142047b2c  480fafc8             imul     rcx, rax
0000000142047b30  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000142047b39  48c1e938             shr      rcx, 0x38
0000000142047b3d  4803c8               add      rcx, rax
0000000142047b40  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142047b47  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142047b4b  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142047b55  48c1ca38             ror      rdx, 0x38
0000000142047b59  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142047b5e  4803d0               add      rdx, rax
0000000142047b61  488b05301ab301       mov      rax, qword ptr [rip + 0x1b31a30]
0000000142047b68  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142047b6f  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142047b79  4833d0               xor      rdx, rax
0000000142047b7c  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142047b86  482bd0               sub      rdx, rax
0000000142047b89  0fb60563058001       movzx    eax, byte ptr [rip + 0x1800563]
0000000142047b90  4833d0               xor      rdx, rax
0000000142047b93  4889542460           mov      qword ptr [rsp + 0x60], rdx
0000000142047b98  e8a3b84ffe           call     0x140543440
0000000142047b9d  0f1f00               nop      dword ptr [rax]
0000000142047ba0  85f1                 test     ecx, esi
0000000142047ba2  8af6                 mov      dh, dh
0000000142047ba4  712c                 jno      0x142047bd2
0000000142047ba6  90                   nop      
0000000142047ba7  90                   nop      
0000000142047ba8  e815b10100           call     0x142062cc2
0000000142047bad  f6df                 neg      bh
0000000142047baf  83c692               add      esi, -0x6e
0000000142047bb2  c6c37e               mov      bl, 0x7e
0000000142047bb5  c6c700               mov      bh, 0
0000000142047bb8  81c0a4e5ae78         add      eax, 0x78aee5a4
0000000142047bbe  80c671               add      dh, 0x71
0000000142047bc1  81c19e20cf62         add      ecx, 0x62cf209e
0000000142047bc7  83c153               add      ecx, 0x53
0000000142047bca  80c312               add      bl, 0x12
0000000142047bcd  f6dd                 neg      ch
0000000142047bcf  81ef00907104         sub      edi, 0x4719000
0000000142047bd5  4ec1a0247100488b     shl      qword ptr [rax + 0x48007124], 0x8b
0000000142047bdd  4f304885             xor      byte ptr [r8 - 0x7b], r9b
0000000142047be1  c9                   leave    
0000000142047be2  7441                 je       0x142047c25
0000000142047be4  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000142047be9  f7de                 neg      esi
0000000142047beb  488bd0               mov      rdx, rax
0000000142047bee  48c1e815             shr      rax, 0x15
0000000142047bf2  48c1e22b             shl      rdx, 0x2b
0000000142047bf6  480bd0               or       rdx, rax
0000000142047bf9  4863c6               movsxd   rax, esi
0000000142047bfc  4823d0               and      rdx, rax
0000000142047bff  f6824802000004       test     byte ptr [rdx + 0x248], 4
0000000142047c06  751d                 jne      0x142047c25
0000000142047c08  e8837b53fe           call     0x14057f790
0000000142047c0d  488bcf               mov      rcx, rdi
0000000142047c10  e82b330000           call     0x14204af40
0000000142047c15  488bcf               mov      rcx, rdi
0000000142047c18  e8d3260000           call     0x14204a2f0
0000000142047c1d  488bcf               mov      rcx, rdi
0000000142047c20  e87b1c0000           call     0x1420498a0
0000000142047c25  4883c430             add      rsp, 0x30
0000000142047c29  5f                   pop      rdi
0000000142047c2a  5e                   pop      rsi
0000000142047c2b  5b                   pop      rbx
0000000142047c2c  c3                   ret      
