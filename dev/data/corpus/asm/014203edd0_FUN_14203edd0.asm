; 0x14203edd0..0x14203f0bf linear .pdata disassembly
000000014203edd0  4053                 push     rbx
000000014203edd2  57                   push     rdi
000000014203edd3  4157                 push     r15
000000014203edd5  4883ec60             sub      rsp, 0x60
000000014203edd9  4c8bf9               mov      r15, rcx
000000014203eddc  488db990000000       lea      rdi, [rcx + 0x90]
000000014203ede3  bb01000000           mov      ebx, 1
000000014203ede8  0f1f840000000000     nop      dword ptr [rax + rax]
000000014203edf0  8b07                 mov      eax, dword ptr [rdi]
000000014203edf2  90                   nop      
000000014203edf3  a9000c0000           test     eax, 0xc00
000000014203edf8  0f8530020000         jne      0x14203f02e
000000014203edfe  8d8800100000         lea      ecx, [rax + 0x1000]
000000014203ee04  f00fb10f             lock cmpxchg dword ptr [rdi], ecx
000000014203ee08  75e6                 jne      0x14203edf0
000000014203ee0a  4983bf6007000000     cmp      qword ptr [r15 + 0x760], 0
000000014203ee12  0f8497020000         je       0x14203f0af
000000014203ee18  4c89642448           mov      qword ptr [rsp + 0x48], r12
000000014203ee1d  4d63a7b0000000       movsxd   r12, dword ptr [r15 + 0xb0]
000000014203ee24  4d85e4               test     r12, r12
000000014203ee27  0f8e4f020000         jle      0x14203f07c
000000014203ee2d  48896c2458           mov      qword ptr [rsp + 0x58], rbp
000000014203ee32  48bf28a398471a42e201 movabs   rdi, 0x1e2421a4798a328
000000014203ee3c  4889742450           mov      qword ptr [rsp + 0x50], rsi
000000014203ee41  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
000000014203ee4b  4c896c2440           mov      qword ptr [rsp + 0x40], r13
000000014203ee50  33f6                 xor      esi, esi
000000014203ee52  49bd3333333333333333 movabs   r13, 0x3333333333333333
000000014203ee5c  4c89742438           mov      qword ptr [rsp + 0x38], r14
000000014203ee61  498b87a8000000       mov      rax, qword ptr [r15 + 0xa8]
000000014203ee68  488b2cf0             mov      rbp, qword ptr [rax + rsi*8]
000000014203ee6c  f6854802000084       test     byte ptr [rbp + 0x248], 0x84
000000014203ee73  0f85dc010000         jne      0x14203f055
000000014203ee79  f6853002000008       test     byte ptr [rbp + 0x230], 8
000000014203ee80  0f84cf010000         je       0x14203f055
000000014203ee86  488b5d08             mov      rbx, qword ptr [rbp + 8]
000000014203ee8a  4c8d8c2480000000     lea      r9, [rsp + 0x80]
000000014203ee92  4803df               add      rbx, rdi
000000014203ee95  4c8d842488000000     lea      r8, [rsp + 0x88]
000000014203ee9d  48c1cb22             ror      rbx, 0x22
000000014203eea1  488d542420           lea      rdx, [rsp + 0x20]
000000014203eea6  4833d9               xor      rbx, rcx
000000014203eea9  488d8c2498000000     lea      rcx, [rsp + 0x98]
000000014203eeb1  48c1cb2b             ror      rbx, 0x2b
000000014203eeb5  e8d69afdff           call     0x142018990
000000014203eeba  448b842480000000     mov      r8d, dword ptr [rsp + 0x80]
000000014203eec2  8b8c2488000000       mov      ecx, dword ptr [rsp + 0x88]
000000014203eec9  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014203eed1  4c8bf2               mov      r14, rdx
000000014203eed4  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014203eed9  4c23b42498000000     and      r14, qword ptr [rsp + 0x98]
000000014203eee1  488bc2               mov      rax, rdx
000000014203eee4  48d1e8               shr      rax, 1
000000014203eee7  49d3ee               shr      r14, cl
000000014203eeea  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014203eef4  4823c1               and      rax, rcx
000000014203eef7  482bd0               sub      rdx, rax
000000014203eefa  488bc2               mov      rax, rdx
000000014203eefd  4923d5               and      rdx, r13
000000014203ef00  48c1e802             shr      rax, 2
000000014203ef04  4923c5               and      rax, r13
000000014203ef07  4803c2               add      rax, rdx
000000014203ef0a  488bc8               mov      rcx, rax
000000014203ef0d  48c1e904             shr      rcx, 4
000000014203ef11  4803c8               add      rcx, rax
000000014203ef14  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014203ef1e  4823c8               and      rcx, rax
000000014203ef21  48b80101010101010101 movabs   rax, 0x101010101010101
000000014203ef2b  480fafc8             imul     rcx, rax
000000014203ef2f  420fb6840330010000   movzx    eax, byte ptr [rbx + r8 + 0x130]
000000014203ef38  48c1e938             shr      rcx, 0x38
000000014203ef3c  4803c8               add      rcx, rax
000000014203ef3f  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014203ef46  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014203ef4a  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014203ef54  48c1ca38             ror      rdx, 0x38
000000014203ef58  488d8c2490000000     lea      rcx, [rsp + 0x90]
000000014203ef60  4803d0               add      rdx, rax
000000014203ef63  488b052ea6b301       mov      rax, qword ptr [rip + 0x1b3a62e]
000000014203ef6a  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014203ef71  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014203ef7b  4833d0               xor      rdx, rax
000000014203ef7e  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014203ef88  482bd0               sub      rdx, rax
000000014203ef8b  0fb60561918001       movzx    eax, byte ptr [rip + 0x1809161]
000000014203ef92  4833d0               xor      rdx, rax
000000014203ef95  4889942490000000     mov      qword ptr [rsp + 0x90], rdx
000000014203ef9d  e89e4450fe           call     0x140543440
000000014203efa2  f8                   clc      
000000014203efa3  7335                 jae      0x14203efda
000000014203efa5  e873350100           call     0x14205251d
000000014203efaa  80edd4               sub      ch, 0xd4
000000014203efad  f6dd                 neg      ch
000000014203efaf  c6c25c               mov      dl, 0x5c
000000014203efb2  e81c780100           call     0x1420567d3
000000014203efb7  0f89dec40000         jns      0x14204b49b
000000014203efbd  80effc               sub      bh, 0xfc
000000014203efc0  54                   push     rsp
000000014203efc1  c7c165ee8c8a         mov      ecx, 0x8a8cee65
000000014203efc7  e8efff0100           call     0x14205efbb
000000014203efcc  80c569               add      ch, 0x69
000000014203efcf  83c603               add      esi, 3
000000014203efd2  e8a64b0000           call     0x142043b7d
000000014203efd7  8099f19073c948       sbb      byte ptr [rcx - 0x368c6f0f], 0x48
000000014203efde  8b842490000000       mov      eax, dword ptr [rsp + 0x90]
000000014203efe5  41f7de               neg      r14d
000000014203efe8  488bd8               mov      rbx, rax
000000014203efeb  48c1e815             shr      rax, 0x15
000000014203efef  48c1e32b             shl      rbx, 0x2b
000000014203eff3  480bd8               or       rbx, rax
000000014203eff6  4963c6               movsxd   rax, r14d
000000014203eff9  4823d8               and      rbx, rax
000000014203effc  744d                 je       0x14203f04b
000000014203effe  8b8320040000         mov      eax, dword ptr [rbx + 0x420]
000000014203f004  48a901008000         test     rax, 0x800001
000000014203f00a  753f                 jne      0x14203f04b
000000014203f00c  488bd5               mov      rdx, rbp
000000014203f00f  488bcb               mov      rcx, rbx
000000014203f012  e8a943fdff           call     0x1420133c0
000000014203f017  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
000000014203f021  84c0                 test     al, al
000000014203f023  7430                 je       0x14203f055
000000014203f025  c683820a000002       mov      byte ptr [rbx + 0xa82], 2
000000014203f02c  eb27                 jmp      0x14203f055
000000014203f02e  83fb10               cmp      ebx, 0x10
000000014203f031  7707                 ja       0x14203f03a
000000014203f033  03db                 add      ebx, ebx
000000014203f035  e9b6fdffff           jmp      0x14203edf0
000000014203f03a  33c9                 xor      ecx, ecx
000000014203f03c  bb01000000           mov      ebx, 1
000000014203f041  e8fa98c0ff           call     0x141c48940
000000014203f046  e9a5fdffff           jmp      0x14203edf0
000000014203f04b  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
000000014203f055  48ffc6               inc      rsi
000000014203f058  493bf4               cmp      rsi, r12
000000014203f05b  0f8c00feffff         jl       0x14203ee61
000000014203f061  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
000000014203f066  498dbf90000000       lea      rdi, [r15 + 0x90]
000000014203f06d  4c8b6c2440           mov      r13, qword ptr [rsp + 0x40]
000000014203f072  488b742450           mov      rsi, qword ptr [rsp + 0x50]
000000014203f077  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
000000014203f07c  498b8f60070000       mov      rcx, qword ptr [r15 + 0x760]
000000014203f083  33d2                 xor      edx, edx
000000014203f085  e8b69fc2ff           call     0x141c69040
000000014203f08a  498d8f68070000       lea      rcx, [r15 + 0x768]
000000014203f091  e8fad3c1ff           call     0x141c5c490
000000014203f096  498b8f60070000       mov      rcx, qword ptr [r15 + 0x760]
000000014203f09d  4533c9               xor      r9d, r9d
000000014203f0a0  4533c0               xor      r8d, r8d
000000014203f0a3  33d2                 xor      edx, edx
000000014203f0a5  e8f6a2c2ff           call     0x141c693a0
000000014203f0aa  4c8b642448           mov      r12, qword ptr [rsp + 0x48]
000000014203f0af  f0810700f0ffff       lock add dword ptr [rdi], 0xfffff000
000000014203f0b6  4883c460             add      rsp, 0x60
000000014203f0ba  415f                 pop      r15
000000014203f0bc  5f                   pop      rdi
000000014203f0bd  5b                   pop      rbx
000000014203f0be  c3                   ret      
