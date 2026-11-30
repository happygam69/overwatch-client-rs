; 0x14203f570..0x14203fe24 linear .pdata disassembly
000000014203f570  44884c2420           mov      byte ptr [rsp + 0x20], r9b
000000014203f575  4c89442418           mov      qword ptr [rsp + 0x18], r8
000000014203f57a  4889542410           mov      qword ptr [rsp + 0x10], rdx
000000014203f57f  55                   push     rbp
000000014203f580  53                   push     rbx
000000014203f581  56                   push     rsi
000000014203f582  57                   push     rdi
000000014203f583  4154                 push     r12
000000014203f585  4155                 push     r13
000000014203f587  4156                 push     r14
000000014203f589  4157                 push     r15
000000014203f58b  488bec               mov      rbp, rsp
000000014203f58e  4883ec68             sub      rsp, 0x68
000000014203f592  488bd9               mov      rbx, rcx
000000014203f595  410fb6f9             movzx    edi, r9b
000000014203f599  488b8958070000       mov      rcx, qword ptr [rcx + 0x758]
000000014203f5a0  4883c120             add      rcx, 0x20
000000014203f5a4  e8874daeff           call     0x141b24330
000000014203f5a9  488b8b58070000       mov      rcx, qword ptr [rbx + 0x758]
000000014203f5b0  41bc00040000         mov      r12d, 0x400
000000014203f5b6  4883c128             add      rcx, 0x28
000000014203f5ba  33c0                 xor      eax, eax
000000014203f5bc  f0440fb121           lock cmpxchg dword ptr [rcx], r12d
000000014203f5c1  7408                 je       0x14203f5cb
000000014203f5c3  418bd4               mov      edx, r12d
000000014203f5c6  e805cec1ff           call     0x141c5c3d0
000000014203f5cb  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203f5d2  4c8bef               mov      r13, rdi
000000014203f5d5  49c1e504             shl      r13, 4
000000014203f5d9  488bf7               mov      rsi, rdi
000000014203f5dc  4c896de8             mov      qword ptr [rbp - 0x18], r13
000000014203f5e0  428b4c2838           mov      ecx, dword ptr [rax + r13 + 0x38]
000000014203f5e5  83e901               sub      ecx, 1
000000014203f5e8  4c63f1               movsxd   r14, ecx
000000014203f5eb  0f88d8010000         js       0x14203f7c9
000000014203f5f1  4c8d6703             lea      r12, [rdi + 3]
000000014203f5f5  49bd3333333333333333 movabs   r13, 0x3333333333333333
000000014203f5ff  4d03e4               add      r12, r12
000000014203f602  0f1f4000             nop      dword ptr [rax]
000000014203f606  66660f1f840000000000 nop      word ptr [rax + rax]
000000014203f610  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203f617  4a8b0ce0             mov      rcx, qword ptr [rax + r12*8]
000000014203f61b  428b0cb1             mov      ecx, dword ptr [rcx + r14*4]
000000014203f61f  e89c2ec1ff           call     0x141c524c0
000000014203f624  4c8bf8               mov      r15, rax
000000014203f627  4885c0               test     rax, rax
000000014203f62a  0f8485010000         je       0x14203f7b5
000000014203f630  4c8d4d48             lea      r9, [rbp + 0x48]
000000014203f634  4c8d45c8             lea      r8, [rbp - 0x38]
000000014203f638  488d55e0             lea      rdx, [rbp - 0x20]
000000014203f63c  488d4dd8             lea      rcx, [rbp - 0x28]
000000014203f640  e89bcc0100           call     0x14205c2e0
000000014203f645  448b4548             mov      r8d, dword ptr [rbp + 0x48]
000000014203f649  8b4dc8               mov      ecx, dword ptr [rbp - 0x38]
000000014203f64c  4b8b94c710010000     mov      rdx, qword ptr [r15 + r8*8 + 0x110]
000000014203f654  488bfa               mov      rdi, rdx
000000014203f657  482355e0             and      rdx, qword ptr [rbp - 0x20]
000000014203f65b  48237dd8             and      rdi, qword ptr [rbp - 0x28]
000000014203f65f  488bc2               mov      rax, rdx
000000014203f662  48d1e8               shr      rax, 1
000000014203f665  48d3ef               shr      rdi, cl
000000014203f668  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014203f672  4823c1               and      rax, rcx
000000014203f675  482bd0               sub      rdx, rax
000000014203f678  488bc2               mov      rax, rdx
000000014203f67b  4923d5               and      rdx, r13
000000014203f67e  48c1e802             shr      rax, 2
000000014203f682  4923c5               and      rax, r13
000000014203f685  4803c2               add      rax, rdx
000000014203f688  488bc8               mov      rcx, rax
000000014203f68b  48c1e904             shr      rcx, 4
000000014203f68f  4803c8               add      rcx, rax
000000014203f692  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014203f69c  4823c8               and      rcx, rax
000000014203f69f  48b80101010101010101 movabs   rax, 0x101010101010101
000000014203f6a9  480fafc8             imul     rcx, rax
000000014203f6ad  430fb6843830010000   movzx    eax, byte ptr [r8 + r15 + 0x130]
000000014203f6b6  48c1e938             shr      rcx, 0x38
000000014203f6ba  4803c8               add      rcx, rax
000000014203f6bd  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
000000014203f6c4  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014203f6c8  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014203f6d2  48c1ca38             ror      rdx, 0x38
000000014203f6d6  488d4dd0             lea      rcx, [rbp - 0x30]
000000014203f6da  4803d0               add      rdx, rax
000000014203f6dd  488b05b49eb301       mov      rax, qword ptr [rip + 0x1b39eb4]
000000014203f6e4  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014203f6eb  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014203f6f5  4833d0               xor      rdx, rax
000000014203f6f8  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014203f702  482bd0               sub      rdx, rax
000000014203f705  0fb605e7898001       movzx    eax, byte ptr [rip + 0x18089e7]
000000014203f70c  4833d0               xor      rdx, rax
000000014203f70f  488955d0             mov      qword ptr [rbp - 0x30], rdx
000000014203f713  e8283d50fe           call     0x140543440
000000014203f718  0f1f840000000000     nop      dword ptr [rax + rax]
000000014203f720  792d                 jns      0x14203f74f
000000014203f722  86d2                 xchg     dl, dl
000000014203f724  7832                 js       0x14203f758
000000014203f726  81c094045667         add      eax, 0x67560494
000000014203f72c  80c085               add      al, 0x85
000000014203f72f  712d                 jno      0x14203f75e
000000014203f731  80ef81               sub      bh, 0x81
000000014203f734  c6c0f5               mov      al, 0xf5
000000014203f737  5c                   pop      rsp
000000014203f738  71d3                 jno      0x14203f70d
000000014203f73a  80c673               add      dh, 0x73
000000014203f73d  c6c7b1               mov      bh, 0xb1
000000014203f740  0f31                 rdtsc    
000000014203f742  0f31                 rdtsc    
000000014203f744  c7c56c907911         mov      ebp, 0x1179906c
000000014203f74a  83c2a8               add      edx, -0x58
000000014203f74d  0f8379f60100         jae      0x14205edcc
000000014203f753  7130                 jno      0x14203f785
000000014203f755  c183d290780048       rol      dword ptr [rbx + 0x7890d2], 0x48
000000014203f75c  8b45d0               mov      eax, dword ptr [rbp - 0x30]
000000014203f75f  f7df                 neg      edi
000000014203f761  488bc8               mov      rcx, rax
000000014203f764  48c1e815             shr      rax, 0x15
000000014203f768  48c1e12b             shl      rcx, 0x2b
000000014203f76c  480bc8               or       rcx, rax
000000014203f76f  4863c7               movsxd   rax, edi
000000014203f772  4823c8               and      rcx, rax
000000014203f775  488b4cf150           mov      rcx, qword ptr [rcx + rsi*8 + 0x50]
000000014203f77a  4885c9               test     rcx, rcx
000000014203f77d  7436                 je       0x14203f7b5
000000014203f77f  83b938020000ff       cmp      dword ptr [rcx + 0x238], -1
000000014203f786  752d                 jne      0x14203f7b5
000000014203f788  8b8134020000         mov      eax, dword ptr [rcx + 0x234]
000000014203f78e  a810                 test     al, 0x10
000000014203f790  741e                 je       0x14203f7b0
000000014203f792  0fbaf01e             btr      eax, 0x1e
000000014203f796  898134020000         mov      dword ptr [rcx + 0x234], eax
000000014203f79c  f20f1083c8060000     movsd    xmm0, qword ptr [rbx + 0x6c8]
000000014203f7a4  660f5ac0             cvtpd2ps xmm0, xmm0
000000014203f7a8  f30f118120020000     movss    dword ptr [rcx + 0x220], xmm0
000000014203f7b0  e83b690700           call     0x1420b60f0
000000014203f7b5  4983ee01             sub      r14, 1
000000014203f7b9  0f8951feffff         jns      0x14203f610
000000014203f7bf  4c8b6de8             mov      r13, qword ptr [rbp - 0x18]
000000014203f7c3  41bc00040000         mov      r12d, 0x400
000000014203f7c9  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203f7d0  4533ff               xor      r15d, r15d
000000014203f7d3  46897c2838           mov      dword ptr [rax + r13 + 0x38], r15d
000000014203f7d8  418bc7               mov      eax, r15d
000000014203f7db  488b8b58070000       mov      rcx, qword ptr [rbx + 0x758]
000000014203f7e2  874128               xchg     dword ptr [rcx + 0x28], eax
000000014203f7e5  4438bb15070000       cmp      byte ptr [rbx + 0x715], r15b
000000014203f7ec  7407                 je       0x14203f7f5
000000014203f7ee  f0ff8318070000       lock inc dword ptr [rbx + 0x718]
000000014203f7f5  488b8b58070000       mov      rcx, qword ptr [rbx + 0x758]
000000014203f7fc  4883c150             add      rcx, 0x50
000000014203f800  33c0                 xor      eax, eax
000000014203f802  f0440fb121           lock cmpxchg dword ptr [rcx], r12d
000000014203f807  7408                 je       0x14203f811
000000014203f809  418bd4               mov      edx, r12d
000000014203f80c  e8bfcbc1ff           call     0x141c5c3d0
000000014203f811  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203f818  4c8d7606             lea      r14, [rsi + 6]
000000014203f81c  49c1e604             shl      r14, 4
000000014203f820  4c8975d0             mov      qword ptr [rbp - 0x30], r14
000000014203f824  418b0c06             mov      ecx, dword ptr [r14 + rax]
000000014203f828  83e901               sub      ecx, 1
000000014203f82b  4863f9               movsxd   rdi, ecx
000000014203f82e  0f889f010000         js       0x14203f9d3
000000014203f834  0f1f4000             nop      dword ptr [rax]
000000014203f838  0f1f840000000000     nop      dword ptr [rax + rax]
000000014203f840  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203f847  4a8b4c2858           mov      rcx, qword ptr [rax + r13 + 0x58]
000000014203f84c  8b0cb9               mov      ecx, dword ptr [rcx + rdi*4]
000000014203f84f  e86c2cc1ff           call     0x141c524c0
000000014203f854  4c8bf8               mov      r15, rax
000000014203f857  4885c0               test     rax, rax
000000014203f85a  0f8462010000         je       0x14203f9c2
000000014203f860  4c8d4d48             lea      r9, [rbp + 0x48]
000000014203f864  4c8d45c8             lea      r8, [rbp - 0x38]
000000014203f868  488d55e0             lea      rdx, [rbp - 0x20]
000000014203f86c  488d4de8             lea      rcx, [rbp - 0x18]
000000014203f870  e86bca0100           call     0x14205c2e0
000000014203f875  448b4548             mov      r8d, dword ptr [rbp + 0x48]
000000014203f879  8b4dc8               mov      ecx, dword ptr [rbp - 0x38]
000000014203f87c  4b8b94c710010000     mov      rdx, qword ptr [r15 + r8*8 + 0x110]
000000014203f884  4c8bf2               mov      r14, rdx
000000014203f887  482355e0             and      rdx, qword ptr [rbp - 0x20]
000000014203f88b  4c2375e8             and      r14, qword ptr [rbp - 0x18]
000000014203f88f  488bc2               mov      rax, rdx
000000014203f892  48d1e8               shr      rax, 1
000000014203f895  49d3ee               shr      r14, cl
000000014203f898  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014203f8a2  4823c1               and      rax, rcx
000000014203f8a5  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014203f8af  482bd0               sub      rdx, rax
000000014203f8b2  488bc2               mov      rax, rdx
000000014203f8b5  4823d1               and      rdx, rcx
000000014203f8b8  48c1e802             shr      rax, 2
000000014203f8bc  4823c1               and      rax, rcx
000000014203f8bf  4803c2               add      rax, rdx
000000014203f8c2  488bc8               mov      rcx, rax
000000014203f8c5  48c1e904             shr      rcx, 4
000000014203f8c9  4803c8               add      rcx, rax
000000014203f8cc  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014203f8d6  4823c8               and      rcx, rax
000000014203f8d9  48b80101010101010101 movabs   rax, 0x101010101010101
000000014203f8e3  480fafc8             imul     rcx, rax
000000014203f8e7  430fb6843830010000   movzx    eax, byte ptr [r8 + r15 + 0x130]
000000014203f8f0  48c1e938             shr      rcx, 0x38
000000014203f8f4  4803c8               add      rcx, rax
000000014203f8f7  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
000000014203f8fe  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014203f902  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014203f90c  48c1ca38             ror      rdx, 0x38
000000014203f910  488d4dd8             lea      rcx, [rbp - 0x28]
000000014203f914  4803d0               add      rdx, rax
000000014203f917  488b057a9cb301       mov      rax, qword ptr [rip + 0x1b39c7a]
000000014203f91e  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014203f925  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014203f92f  4833d0               xor      rdx, rax
000000014203f932  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014203f93c  482bd0               sub      rdx, rax
000000014203f93f  0fb605ad878001       movzx    eax, byte ptr [rip + 0x18087ad]
000000014203f946  4833d0               xor      rdx, rax
000000014203f949  488955d8             mov      qword ptr [rbp - 0x28], rdx
000000014203f94d  e8ee3a50fe           call     0x140543440
000000014203f952  7929                 jns      0x14203f97d
000000014203f954  c0e300               shl      bl, 0
000000014203f957  7830                 js       0x14203f989
000000014203f959  90                   nop      
000000014203f95a  90                   nop      
000000014203f95b  53                   push     rbx
000000014203f95c  0f87782d0100         ja       0x1420526da
000000014203f962  5e                   pop      rsi
000000014203f963  81c0b2f9abab         add      eax, 0xababf9b2
000000014203f969  c7c6f5095f00         mov      esi, 0x5f09f5
000000014203f96f  5f                   pop      rdi
000000014203f970  5e                   pop      rsi
000000014203f971  0f31                 rdtsc    
000000014203f973  81c2a64ad619         add      edx, 0x19d64aa6
000000014203f979  81c7fc2f790e         add      edi, 0xe792ffc
000000014203f97f  55                   push     rbp
000000014203f980  e8cbbf0000           call     0x14204b950
000000014203f985  f6d9                 neg      cl
000000014203f987  c1bd78d38cf548       sar      dword ptr [rbp - 0xa732c88], 0x48
000000014203f98e  8b45d8               mov      eax, dword ptr [rbp - 0x28]
000000014203f991  41f7de               neg      r14d
000000014203f994  488bc8               mov      rcx, rax
000000014203f997  48c1e815             shr      rax, 0x15
000000014203f99b  48c1e12b             shl      rcx, 0x2b
000000014203f99f  480bc8               or       rcx, rax
000000014203f9a2  4963c6               movsxd   rax, r14d
000000014203f9a5  4823c8               and      rcx, rax
000000014203f9a8  488b4cf150           mov      rcx, qword ptr [rcx + rsi*8 + 0x50]
000000014203f9ad  4885c9               test     rcx, rcx
000000014203f9b0  7410                 je       0x14203f9c2
000000014203f9b2  83b938020000ff       cmp      dword ptr [rcx + 0x238], -1
000000014203f9b9  7407                 je       0x14203f9c2
000000014203f9bb  33d2                 xor      edx, edx
000000014203f9bd  e83ee00700           call     0x1420bda00
000000014203f9c2  4883ef01             sub      rdi, 1
000000014203f9c6  0f8974feffff         jns      0x14203f840
000000014203f9cc  4c8b75d0             mov      r14, qword ptr [rbp - 0x30]
000000014203f9d0  4533ff               xor      r15d, r15d
000000014203f9d3  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203f9da  4c8d6608             lea      r12, [rsi + 8]
000000014203f9de  49c1e404             shl      r12, 4
000000014203f9e2  4c8965f0             mov      qword ptr [rbp - 0x10], r12
000000014203f9e6  45893c06             mov      dword ptr [r14 + rax], r15d
000000014203f9ea  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203f9f1  418b0c04             mov      ecx, dword ptr [r12 + rax]
000000014203f9f5  83e901               sub      ecx, 1
000000014203f9f8  4863f9               movsxd   rdi, ecx
000000014203f9fb  0f88bb010000         js       0x14203fbbc
000000014203fa01  49bc3333333333333333 movabs   r12, 0x3333333333333333
000000014203fa0b  0f1f440000           nop      dword ptr [rax + rax]
000000014203fa10  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203fa17  4a8b4c2878           mov      rcx, qword ptr [rax + r13 + 0x78]
000000014203fa1c  8b0cb9               mov      ecx, dword ptr [rcx + rdi*4]
000000014203fa1f  e89c2ac1ff           call     0x141c524c0
000000014203fa24  4c8bf8               mov      r15, rax
000000014203fa27  4885c0               test     rax, rax
000000014203fa2a  0f8477010000         je       0x14203fba7
000000014203fa30  4c8d4d48             lea      r9, [rbp + 0x48]
000000014203fa34  4c8d45c8             lea      r8, [rbp - 0x38]
000000014203fa38  488d55e0             lea      rdx, [rbp - 0x20]
000000014203fa3c  488d4de8             lea      rcx, [rbp - 0x18]
000000014203fa40  e89bc80100           call     0x14205c2e0
000000014203fa45  448b4548             mov      r8d, dword ptr [rbp + 0x48]
000000014203fa49  8b4dc8               mov      ecx, dword ptr [rbp - 0x38]
000000014203fa4c  4b8b94c710010000     mov      rdx, qword ptr [r15 + r8*8 + 0x110]
000000014203fa54  4c8bf2               mov      r14, rdx
000000014203fa57  482355e0             and      rdx, qword ptr [rbp - 0x20]
000000014203fa5b  4c2375e8             and      r14, qword ptr [rbp - 0x18]
000000014203fa5f  488bc2               mov      rax, rdx
000000014203fa62  48d1e8               shr      rax, 1
000000014203fa65  49d3ee               shr      r14, cl
000000014203fa68  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014203fa72  4823c1               and      rax, rcx
000000014203fa75  482bd0               sub      rdx, rax
000000014203fa78  488bc2               mov      rax, rdx
000000014203fa7b  4923d4               and      rdx, r12
000000014203fa7e  48c1e802             shr      rax, 2
000000014203fa82  4923c4               and      rax, r12
000000014203fa85  4803c2               add      rax, rdx
000000014203fa88  488bc8               mov      rcx, rax
000000014203fa8b  48c1e904             shr      rcx, 4
000000014203fa8f  4803c8               add      rcx, rax
000000014203fa92  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014203fa9c  4823c8               and      rcx, rax
000000014203fa9f  48b80101010101010101 movabs   rax, 0x101010101010101
000000014203faa9  480fafc8             imul     rcx, rax
000000014203faad  430fb6843830010000   movzx    eax, byte ptr [r8 + r15 + 0x130]
000000014203fab6  48c1e938             shr      rcx, 0x38
000000014203faba  4803c8               add      rcx, rax
000000014203fabd  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
000000014203fac4  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014203fac8  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014203fad2  48c1ca38             ror      rdx, 0x38
000000014203fad6  488d4dd8             lea      rcx, [rbp - 0x28]
000000014203fada  4803d0               add      rdx, rax
000000014203fadd  488b05b49ab301       mov      rax, qword ptr [rip + 0x1b39ab4]
000000014203fae4  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014203faeb  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014203faf5  4833d0               xor      rdx, rax
000000014203faf8  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014203fb02  482bd0               sub      rdx, rax
000000014203fb05  0fb605e7858001       movzx    eax, byte ptr [rip + 0x18085e7]
000000014203fb0c  4833d0               xor      rdx, rax
000000014203fb0f  488955d8             mov      qword ptr [rbp - 0x28], rdx
000000014203fb13  e8283950fe           call     0x140543440
000000014203fb18  0f1f840000000000     nop      dword ptr [rax + rax]
000000014203fb20  f6c79a               test     bh, 0x9a
000000014203fb23  7108                 jno      0x14203fb2d
000000014203fb25  90                   nop      
000000014203fb26  90                   nop      
000000014203fb27  6690                 nop      
000000014203fb29  7b66                 jnp      0x14203fb91
000000014203fb2b  0f8b712c0100         jnp      0x1420527a2
000000014203fb31  0f8acfca0100         jp       0x14205c606
000000014203fb37  0f31                 rdtsc    
000000014203fb39  83c6f6               add      esi, -0xa
000000014203fb3c  80ed2d               sub      ch, 0x2d
000000014203fb3f  80c67d               add      dh, 0x7d
000000014203fb42  e8d1e60100           call     0x14205e218
000000014203fb47  c6c347               mov      bl, 0x47
000000014203fb4a  c7c7aee9b1c4         mov      edi, 0xc4b1e9ae
000000014203fb50  6ae5                 push     -0x1b
000000014203fb52  c7c091f78d85         mov      eax, 0x858df791
000000014203fb58  869484488b45d8       xchg     byte ptr [rsp + rax*4 - 0x27ba74b8], dl
000000014203fb5f  41f7de               neg      r14d
000000014203fb62  488bc8               mov      rcx, rax
000000014203fb65  48c1e815             shr      rax, 0x15
000000014203fb69  48c1e12b             shl      rcx, 0x2b
000000014203fb6d  480bc8               or       rcx, rax
000000014203fb70  4963c6               movsxd   rax, r14d
000000014203fb73  4823c8               and      rcx, rax
000000014203fb76  488b4cf150           mov      rcx, qword ptr [rcx + rsi*8 + 0x50]
000000014203fb7b  4885c9               test     rcx, rcx
000000014203fb7e  7427                 je       0x14203fba7
000000014203fb80  83b93c020000ff       cmp      dword ptr [rcx + 0x23c], -1
000000014203fb87  741e                 je       0x14203fba7
000000014203fb89  488d0476             lea      rax, [rsi + rsi*2]
000000014203fb8d  48c1e007             shl      rax, 7
000000014203fb91  488d55d8             lea      rdx, [rbp - 0x28]
000000014203fb95  480538010000         add      rax, 0x138
000000014203fb9b  4803c3               add      rax, rbx
000000014203fb9e  488945d8             mov      qword ptr [rbp - 0x28], rax
000000014203fba2  e8c9dd0700           call     0x1420bd970
000000014203fba7  4883ef01             sub      rdi, 1
000000014203fbab  0f895ffeffff         jns      0x14203fa10
000000014203fbb1  4c8b65f0             mov      r12, qword ptr [rbp - 0x10]
000000014203fbb5  4533ff               xor      r15d, r15d
000000014203fbb8  4c8b75d0             mov      r14, qword ptr [rbp - 0x30]
000000014203fbbc  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203fbc3  4c8b4d58             mov      r9, qword ptr [rbp + 0x58]
000000014203fbc7  45893c04             mov      dword ptr [r12 + rax], r15d
000000014203fbcb  418bc7               mov      eax, r15d
000000014203fbce  488b8b58070000       mov      rcx, qword ptr [rbx + 0x758]
000000014203fbd5  874150               xchg     dword ptr [rcx + 0x50], eax
000000014203fbd8  8b83d8060000         mov      eax, dword ptr [rbx + 0x6d8]
000000014203fbde  488bcb               mov      rcx, rbx
000000014203fbe1  4c8b4550             mov      r8, qword ptr [rbp + 0x50]
000000014203fbe5  0fb69315070000       movzx    edx, byte ptr [rbx + 0x715]
000000014203fbec  898350040000         mov      dword ptr [rbx + 0x450], eax
000000014203fbf2  0fb64560             movzx    eax, byte ptr [rbp + 0x60]
000000014203fbf6  450fb64048           movzx    r8d, byte ptr [r8 + 0x48]
000000014203fbfb  88442420             mov      byte ptr [rsp + 0x20], al
000000014203fbff  e8cc70fbff           call     0x141ff6cd0
000000014203fc04  488b8b58070000       mov      rcx, qword ptr [rbx + 0x758]
000000014203fc0b  ba00040000           mov      edx, 0x400
000000014203fc10  4883c150             add      rcx, 0x50
000000014203fc14  33c0                 xor      eax, eax
000000014203fc16  f00fb111             lock cmpxchg dword ptr [rcx], edx
000000014203fc1a  7405                 je       0x14203fc21
000000014203fc1c  e8afc7c1ff           call     0x141c5c3d0
000000014203fc21  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203fc28  428b0c30             mov      ecx, dword ptr [rax + r14]
000000014203fc2c  83e901               sub      ecx, 1
000000014203fc2f  4c63f1               movsxd   r14, ecx
000000014203fc32  0f88a4010000         js       0x14203fddc
000000014203fc38  49bc5555555555555555 movabs   r12, 0x5555555555555555
000000014203fc42  0f1f4000             nop      dword ptr [rax]
000000014203fc46  66660f1f840000000000 nop      word ptr [rax + rax]
000000014203fc50  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203fc57  4a8b4c2858           mov      rcx, qword ptr [rax + r13 + 0x58]
000000014203fc5c  428b0cb1             mov      ecx, dword ptr [rcx + r14*4]
000000014203fc60  e85b28c1ff           call     0x141c524c0
000000014203fc65  4c8bf8               mov      r15, rax
000000014203fc68  4885c0               test     rax, rax
000000014203fc6b  0f845e010000         je       0x14203fdcf
000000014203fc71  4c8d4d60             lea      r9, [rbp + 0x60]
000000014203fc75  4c8d4550             lea      r8, [rbp + 0x50]
000000014203fc79  488d55e8             lea      rdx, [rbp - 0x18]
000000014203fc7d  488d4df0             lea      rcx, [rbp - 0x10]
000000014203fc81  e85ac60100           call     0x14205c2e0
000000014203fc86  448b4560             mov      r8d, dword ptr [rbp + 0x60]
000000014203fc8a  8b4d50               mov      ecx, dword ptr [rbp + 0x50]
000000014203fc8d  488b7df0             mov      rdi, qword ptr [rbp - 0x10]
000000014203fc91  4b8b94c710010000     mov      rdx, qword ptr [r15 + r8*8 + 0x110]
000000014203fc99  4823fa               and      rdi, rdx
000000014203fc9c  48d3ef               shr      rdi, cl
000000014203fc9f  488b4de8             mov      rcx, qword ptr [rbp - 0x18]
000000014203fca3  4823ca               and      rcx, rdx
000000014203fca6  48ba3333333333333333 movabs   rdx, 0x3333333333333333
000000014203fcb0  488bc1               mov      rax, rcx
000000014203fcb3  48d1e8               shr      rax, 1
000000014203fcb6  4923c4               and      rax, r12
000000014203fcb9  482bc8               sub      rcx, rax
000000014203fcbc  488bc1               mov      rax, rcx
000000014203fcbf  4823ca               and      rcx, rdx
000000014203fcc2  48c1e802             shr      rax, 2
000000014203fcc6  4823c2               and      rax, rdx
000000014203fcc9  4803c1               add      rax, rcx
000000014203fccc  488bc8               mov      rcx, rax
000000014203fccf  48c1e904             shr      rcx, 4
000000014203fcd3  4803c8               add      rcx, rax
000000014203fcd6  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014203fce0  4823c8               and      rcx, rax
000000014203fce3  48b80101010101010101 movabs   rax, 0x101010101010101
000000014203fced  480fafc8             imul     rcx, rax
000000014203fcf1  430fb6843830010000   movzx    eax, byte ptr [r8 + r15 + 0x130]
000000014203fcfa  48c1e938             shr      rcx, 0x38
000000014203fcfe  4803c8               add      rcx, rax
000000014203fd01  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
000000014203fd08  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014203fd0c  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014203fd16  48c1ca38             ror      rdx, 0x38
000000014203fd1a  488d4d48             lea      rcx, [rbp + 0x48]
000000014203fd1e  4803d0               add      rdx, rax
000000014203fd21  488b057098b301       mov      rax, qword ptr [rip + 0x1b39870]
000000014203fd28  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014203fd2f  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014203fd39  4833d0               xor      rdx, rax
000000014203fd3c  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014203fd46  482bd0               sub      rdx, rax
000000014203fd49  0fb605a3838001       movzx    eax, byte ptr [rip + 0x18083a3]
000000014203fd50  4833d0               xor      rdx, rax
000000014203fd53  48895548             mov      qword ptr [rbp + 0x48], rdx
000000014203fd57  e8e43650fe           call     0x140543440
000000014203fd5c  0f1f4000             nop      dword ptr [rax]
000000014203fd60  7120                 jno      0x14203fd82
000000014203fd62  c0f600               sal      dh, 0
000000014203fd65  702d                 jo       0x14203fd94
000000014203fd67  90                   nop      
000000014203fd68  90                   nop      
000000014203fd69  6690                 nop      
000000014203fd6b  5d                   pop      rbp
000000014203fd6c  0f8e70050100         jle      0x1420502e2
000000014203fd72  5c                   pop      rsp
000000014203fd73  0f8570240100         jne      0x1420521e9
000000014203fd79  c6c0da               mov      al, 0xda
000000014203fd7c  83c1ff               add      ecx, -1
000000014203fd7f  5c                   pop      rsp
000000014203fd80  c7c271068b16         mov      edx, 0x168b0671
000000014203fd86  81ed9606710f         sub      ebp, 0xf710696
000000014203fd8c  83c1b7               add      ecx, -0x49
000000014203fd8f  59                   pop      rcx
000000014203fd90  5c                   pop      rsp
000000014203fd91  50                   push     rax
000000014203fd92  c7c670d88997         mov      esi, 0x9789d870
000000014203fd98  490887488b4548       or       byte ptr [r15 + 0x48458b48], al
000000014203fd9f  f7df                 neg      edi
000000014203fda1  488bc8               mov      rcx, rax
000000014203fda4  48c1e815             shr      rax, 0x15
000000014203fda8  48c1e12b             shl      rcx, 0x2b
000000014203fdac  480bc8               or       rcx, rax
000000014203fdaf  4863c7               movsxd   rax, edi
000000014203fdb2  4823c8               and      rcx, rax
000000014203fdb5  488b4cf150           mov      rcx, qword ptr [rcx + rsi*8 + 0x50]
000000014203fdba  4885c9               test     rcx, rcx
000000014203fdbd  7410                 je       0x14203fdcf
000000014203fdbf  83b938020000ff       cmp      dword ptr [rcx + 0x238], -1
000000014203fdc6  7407                 je       0x14203fdcf
000000014203fdc8  33d2                 xor      edx, edx
000000014203fdca  e831dc0700           call     0x1420bda00
000000014203fdcf  4983ee01             sub      r14, 1
000000014203fdd3  0f8977feffff         jns      0x14203fc50
000000014203fdd9  4533ff               xor      r15d, r15d
000000014203fddc  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203fde3  488b4dd0             mov      rcx, qword ptr [rbp - 0x30]
000000014203fde7  44893c01             mov      dword ptr [rcx + rax], r15d
000000014203fdeb  418bc7               mov      eax, r15d
000000014203fdee  488b8b58070000       mov      rcx, qword ptr [rbx + 0x758]
000000014203fdf5  874150               xchg     dword ptr [rcx + 0x50], eax
000000014203fdf8  80bb1507000000       cmp      byte ptr [rbx + 0x715], 0
000000014203fdff  7407                 je       0x14203fe08
000000014203fe01  f0ff8b18070000       lock dec dword ptr [rbx + 0x718]
000000014203fe08  488b8358070000       mov      rax, qword ptr [rbx + 0x758]
000000014203fe0f  44877820             xchg     dword ptr [rax + 0x20], r15d
000000014203fe13  4883c468             add      rsp, 0x68
000000014203fe17  415f                 pop      r15
000000014203fe19  415e                 pop      r14
000000014203fe1b  415d                 pop      r13
000000014203fe1d  415c                 pop      r12
000000014203fe1f  5f                   pop      rdi
000000014203fe20  5e                   pop      rsi
000000014203fe21  5b                   pop      rbx
000000014203fe22  5d                   pop      rbp
000000014203fe23  c3                   ret      
