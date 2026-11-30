; 0x14204f8f0..0x14204fab0 linear .pdata disassembly
000000014204f8f0  4053                 push     rbx
000000014204f8f2  57                   push     rdi
000000014204f8f3  4883ec38             sub      rsp, 0x38
000000014204f8f7  488bda               mov      rbx, rdx
000000014204f8fa  488bf9               mov      rdi, rcx
000000014204f8fd  e8ee3a0000           call     0x1420533f0
000000014204f902  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
000000014204f906  4883c160             add      rcx, 0x60
000000014204f90a  483bcb               cmp      rcx, rbx
000000014204f90d  740b                 je       0x14204f91a
000000014204f90f  4c8b03               mov      r8, qword ptr [rbx]
000000014204f912  8b5308               mov      edx, dword ptr [rbx + 8]
000000014204f915  e8766852fe           call     0x140576190
000000014204f91a  488b5f08             mov      rbx, qword ptr [rdi + 8]
000000014204f91e  4c8d4c2450           lea      r9, [rsp + 0x50]
000000014204f923  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204f92d  4c8d442458           lea      r8, [rsp + 0x58]
000000014204f932  4803d8               add      rbx, rax
000000014204f935  488d542420           lea      rdx, [rsp + 0x20]
000000014204f93a  48c1cb22             ror      rbx, 0x22
000000014204f93e  488d4c2468           lea      rcx, [rsp + 0x68]
000000014204f943  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204f94d  4833d8               xor      rbx, rax
000000014204f950  48c1cb2b             ror      rbx, 0x2b
000000014204f954  e82726fbff           call     0x142001f80
000000014204f959  448b442450           mov      r8d, dword ptr [rsp + 0x50]
000000014204f95e  8b4c2458             mov      ecx, dword ptr [rsp + 0x58]
000000014204f962  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204f96a  488bfa               mov      rdi, rdx
000000014204f96d  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014204f972  48237c2468           and      rdi, qword ptr [rsp + 0x68]
000000014204f977  488bc2               mov      rax, rdx
000000014204f97a  48d1e8               shr      rax, 1
000000014204f97d  48d3ef               shr      rdi, cl
000000014204f980  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204f98a  4823c1               and      rax, rcx
000000014204f98d  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204f997  482bd0               sub      rdx, rax
000000014204f99a  488bc2               mov      rax, rdx
000000014204f99d  4823d1               and      rdx, rcx
000000014204f9a0  48c1e802             shr      rax, 2
000000014204f9a4  4823c1               and      rax, rcx
000000014204f9a7  4803c2               add      rax, rdx
000000014204f9aa  488bc8               mov      rcx, rax
000000014204f9ad  48c1e904             shr      rcx, 4
000000014204f9b1  4803c8               add      rcx, rax
000000014204f9b4  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204f9be  4823c8               and      rcx, rax
000000014204f9c1  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204f9cb  480fafc8             imul     rcx, rax
000000014204f9cf  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204f9d8  48c1e938             shr      rcx, 0x38
000000014204f9dc  4803c8               add      rcx, rax
000000014204f9df  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204f9e6  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204f9ea  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204f9f4  48c1ca38             ror      rdx, 0x38
000000014204f9f8  488d4c2460           lea      rcx, [rsp + 0x60]
000000014204f9fd  4803d0               add      rdx, rax
000000014204fa00  488b05919bb201       mov      rax, qword ptr [rip + 0x1b29b91]
000000014204fa07  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204fa0e  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204fa18  4833d0               xor      rdx, rax
000000014204fa1b  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204fa25  482bd0               sub      rdx, rax
000000014204fa28  0fb605c4867f01       movzx    eax, byte ptr [rip + 0x17f86c4]
000000014204fa2f  4833d0               xor      rdx, rax
000000014204fa32  4889542460           mov      qword ptr [rsp + 0x60], rdx
000000014204fa37  e8043a4ffe           call     0x140543440
000000014204fa3c  0f1f4000             nop      dword ptr [rax]
000000014204fa40  f8                   clc      
000000014204fa41  8adb                 mov      bl, bl
000000014204fa43  7313                 jae      0x14204fa58
000000014204fa45  81c7e0b5984b         add      edi, 0x4b98b5e0
000000014204fa4b  0f854dfb0100         jne      0x14206f59e
000000014204fa51  83c7f4               add      edi, -0xc
000000014204fa54  5f                   pop      rdi
000000014204fa55  81c2ff73082e         add      edx, 0x2e0873ff
000000014204fa5b  80c66d               add      dh, 0x6d
000000014204fa5e  83c1af               add      ecx, -0x51
000000014204fa61  e873050100           call     0x14205ffd9
000000014204fa66  81eb807310ec         sub      ebx, 0xec107380
000000014204fa6c  0f31                 rdtsc    
000000014204fa6e  0f31                 rdtsc    
000000014204fa70  e895280100           call     0x14206230a
000000014204fa75  69b117fde4c4488b4c24 imul     esi, dword ptr [rcx - 0x3b1b02e9], 0x244c8b48
000000014204fa7f  60                   .byte    0x60
000000014204fa80  f7df                 neg      edi
000000014204fa82  488bc1               mov      rax, rcx
000000014204fa85  48c1e915             shr      rcx, 0x15
000000014204fa89  48c1e02b             shl      rax, 0x2b
000000014204fa8d  480bc1               or       rax, rcx
000000014204fa90  4863cf               movsxd   rcx, edi
000000014204fa93  4823c1               and      rax, rcx
000000014204fa96  7411                 je       0x14204faa9
000000014204fa98  488b8850020000       mov      rcx, qword ptr [rax + 0x250]
000000014204fa9f  4885c9               test     rcx, rcx
000000014204faa2  7405                 je       0x14204faa9
000000014204faa4  e8a73efeff           call     0x142033950
000000014204faa9  4883c438             add      rsp, 0x38
000000014204faad  5f                   pop      rdi
000000014204faae  5b                   pop      rbx
000000014204faaf  c3                   ret      
