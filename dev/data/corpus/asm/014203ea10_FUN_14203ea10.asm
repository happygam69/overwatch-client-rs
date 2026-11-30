; 0x14203ea10..0x14203edcb linear .pdata disassembly
000000014203ea10  4889542410           mov      qword ptr [rsp + 0x10], rdx
000000014203ea15  53                   push     rbx
000000014203ea16  56                   push     rsi
000000014203ea17  57                   push     rdi
000000014203ea18  4155                 push     r13
000000014203ea1a  4156                 push     r14
000000014203ea1c  4883ec50             sub      rsp, 0x50
000000014203ea20  4533f6               xor      r14d, r14d
000000014203ea23  488d9990000000       lea      rbx, [rcx + 0x90]
000000014203ea2a  33f6                 xor      esi, esi
000000014203ea2c  48895c2438           mov      qword ptr [rsp + 0x38], rbx
000000014203ea31  4c8be9               mov      r13, rcx
000000014203ea34  bf01000000           mov      edi, 1
000000014203ea39  0f1f8000000000       nop      dword ptr [rax]
000000014203ea40  8b03                 mov      eax, dword ptr [rbx]
000000014203ea42  90                   nop      
000000014203ea43  a9000c0000           test     eax, 0xc00
000000014203ea48  0f85fe020000         jne      0x14203ed4c
000000014203ea4e  8d8800100000         lea      ecx, [rax + 0x1000]
000000014203ea54  f00fb10b             lock cmpxchg dword ptr [rbx], ecx
000000014203ea58  75e6                 jne      0x14203ea40
000000014203ea5a  496385a0000000       movsxd   rax, dword ptr [r13 + 0xa0]
000000014203ea61  4885c0               test     rax, rax
000000014203ea64  0f8e4e030000         jle      0x14203edb8
000000014203ea6a  4889ac2490000000     mov      qword ptr [rsp + 0x90], rbp
000000014203ea72  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
000000014203ea7c  4c897c2440           mov      qword ptr [rsp + 0x40], r15
000000014203ea81  48ba0d1708b33c9e37e1 movabs   rdx, 0xe1379e3cb308170d
000000014203ea8b  4533ff               xor      r15d, r15d
000000014203ea8e  4c89642448           mov      qword ptr [rsp + 0x48], r12
000000014203ea93  488bd8               mov      rbx, rax
000000014203ea96  66660f1f840000000000 nop      word ptr [rax + rax]
000000014203eaa0  498b8598000000       mov      rax, qword ptr [r13 + 0x98]
000000014203eaa7  4a8b2cf8             mov      rbp, qword ptr [rax + r15*8]
000000014203eaab  f6854802000084       test     byte ptr [rbp + 0x248], 0x84
000000014203eab2  0f85c5020000         jne      0x14203ed7d
000000014203eab8  f6853002000008       test     byte ptr [rbp + 0x230], 8
000000014203eabf  0f84b8020000         je       0x14203ed7d
000000014203eac5  488b7d08             mov      rdi, qword ptr [rbp + 8]
000000014203eac9  4c8d8c2480000000     lea      r9, [rsp + 0x80]
000000014203ead1  4803f9               add      rdi, rcx
000000014203ead4  4c8d842498000000     lea      r8, [rsp + 0x98]
000000014203eadc  48c1cf22             ror      rdi, 0x22
000000014203eae0  488d4c2428           lea      rcx, [rsp + 0x28]
000000014203eae5  4833fa               xor      rdi, rdx
000000014203eae8  488d542430           lea      rdx, [rsp + 0x30]
000000014203eaed  48c1cf2b             ror      rdi, 0x2b
000000014203eaf1  e89a9efdff           call     0x142018990
000000014203eaf6  448b842480000000     mov      r8d, dword ptr [rsp + 0x80]
000000014203eafe  8b8c2498000000       mov      ecx, dword ptr [rsp + 0x98]
000000014203eb05  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
000000014203eb0d  4c8be2               mov      r12, rdx
000000014203eb10  4823542430           and      rdx, qword ptr [rsp + 0x30]
000000014203eb15  4c23642428           and      r12, qword ptr [rsp + 0x28]
000000014203eb1a  488bc2               mov      rax, rdx
000000014203eb1d  48d1e8               shr      rax, 1
000000014203eb20  49d3ec               shr      r12, cl
000000014203eb23  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014203eb2d  4823c1               and      rax, rcx
000000014203eb30  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014203eb3a  482bd0               sub      rdx, rax
000000014203eb3d  488bc2               mov      rax, rdx
000000014203eb40  4823d1               and      rdx, rcx
000000014203eb43  48c1e802             shr      rax, 2
000000014203eb47  4823c1               and      rax, rcx
000000014203eb4a  4803c2               add      rax, rdx
000000014203eb4d  488bc8               mov      rcx, rax
000000014203eb50  48c1e904             shr      rcx, 4
000000014203eb54  4803c8               add      rcx, rax
000000014203eb57  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014203eb61  4823c8               and      rcx, rax
000000014203eb64  48b80101010101010101 movabs   rax, 0x101010101010101
000000014203eb6e  480fafc8             imul     rcx, rax
000000014203eb72  420fb6840730010000   movzx    eax, byte ptr [rdi + r8 + 0x130]
000000014203eb7b  48c1e938             shr      rcx, 0x38
000000014203eb7f  4803c8               add      rcx, rax
000000014203eb82  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014203eb89  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014203eb8d  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014203eb97  48c1ca38             ror      rdx, 0x38
000000014203eb9b  488d4c2420           lea      rcx, [rsp + 0x20]
000000014203eba0  4803d0               add      rdx, rax
000000014203eba3  488b05eea9b301       mov      rax, qword ptr [rip + 0x1b3a9ee]
000000014203ebaa  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014203ebb1  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014203ebbb  4833d0               xor      rdx, rax
000000014203ebbe  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014203ebc8  482bd0               sub      rdx, rax
000000014203ebcb  0fb60521958001       movzx    eax, byte ptr [rip + 0x1809521]
000000014203ebd2  4833d0               xor      rdx, rax
000000014203ebd5  4889542420           mov      qword ptr [rsp + 0x20], rdx
000000014203ebda  e8614850fe           call     0x140543440
000000014203ebdf  90                   nop      
000000014203ebe0  701c                 jo       0x14203ebfe
000000014203ebe2  8aff                 mov      bh, bh
000000014203ebe4  7105                 jno      0x14203ebeb
000000014203ebe6  90                   nop      
000000014203ebe7  90                   nop      
000000014203ebe8  6690                 nop      
000000014203ebea  e871170000           call     0x142040360
000000014203ebef  81c639907026         add      esi, 0x26709039
000000014203ebf5  58                   pop      rax
000000014203ebf6  c6c608               mov      dh, 8
000000014203ebf9  7fa8                 jg       0x14203eba3
000000014203ebfb  f6df                 neg      bh
000000014203ebfd  e870140000           call     0x142040072
000000014203ec02  0f8a71050000         jp       0x14203f179
000000014203ec08  81c349710ecb         add      ebx, 0xcb0e7149
000000014203ec0e  5d                   pop      rbp
000000014203ec0f  80ed2f               sub      ch, 0x2f
000000014203ec12  81ef70dca905         sub      edi, 0x5a9dc70
000000014203ec18  4f89ac488b442420     mov      qword ptr [r8 + r9*2 + 0x2024448b], r13
000000014203ec20  41f7dc               neg      r12d
000000014203ec23  488bf8               mov      rdi, rax
000000014203ec26  48c1e815             shr      rax, 0x15
000000014203ec2a  48c1e72b             shl      rdi, 0x2b
000000014203ec2e  480bf8               or       rdi, rax
000000014203ec31  4963c4               movsxd   rax, r12d
000000014203ec34  4823f8               and      rdi, rax
000000014203ec37  0f842c010000         je       0x14203ed69
000000014203ec3d  8b8720040000         mov      eax, dword ptr [rdi + 0x420]
000000014203ec43  48a901008000         test     rax, 0x800001
000000014203ec49  0f851a010000         jne      0x14203ed69
000000014203ec4f  8b15831b1002         mov      edx, dword ptr [rip + 0x2101b83]
000000014203ec55  488bcd               mov      rcx, rbp
000000014203ec58  e833f6ffff           call     0x14203e290
000000014203ec5d  84c0                 test     al, al
000000014203ec5f  0f8504010000         jne      0x14203ed69
000000014203ec65  488bd5               mov      rdx, rbp
000000014203ec68  488bcf               mov      rcx, rdi
000000014203ec6b  e85047fdff           call     0x1420133c0
000000014203ec70  84c0                 test     al, al
000000014203ec72  0f84f1000000         je       0x14203ed69
000000014203ec78  c687820a000002       mov      byte ptr [rdi + 0xa82], 2
000000014203ec7f  4d85f6               test     r14, r14
000000014203ec82  0f8584000000         jne      0x14203ed0c
000000014203ec88  443835ec1aa601       cmp      byte ptr [rip + 0x1a61aec], r14b
000000014203ec8f  7448                 je       0x14203ecd9
000000014203ec91  33d2                 xor      edx, edx
000000014203ec93  f705db1aa601ffffff00 test     dword ptr [rip + 0x1a61adb], 0xffffff
000000014203ec9d  7633                 jbe      0x14203ecd2
000000014203ec9f  4c8d05ca1aa601       lea      r8, [rip + 0x1a61aca]
000000014203eca6  66660f1f840000000000 nop      word ptr [rax + rax]
000000014203ecb0  8bc2                 mov      eax, edx
000000014203ecb2  4a8d0c02             lea      rcx, [rdx + r8]
000000014203ecb6  83e007               and      eax, 7
000000014203ecb9  ffc2                 inc      edx
000000014203ecbb  420fb60400           movzx    eax, byte ptr [rax + r8]
000000014203ecc0  30410c               xor      byte ptr [rcx + 0xc], al
000000014203ecc3  8b05af1aa601         mov      eax, dword ptr [rip + 0x1a61aaf]
000000014203ecc9  25ffffff00           and      eax, 0xffffff
000000014203ecce  3bd0                 cmp      edx, eax
000000014203ecd0  72de                 jb       0x14203ecb0
000000014203ecd2  c605a21aa60100       mov      byte ptr [rip + 0x1a61aa2], 0
000000014203ecd9  4c8d059c1aa601       lea      r8, [rip + 0x1a61a9c]
000000014203ece0  ba30000000           mov      edx, 0x30
000000014203ece5  488d0d8481ffff       lea      rcx, [rip - 0x7e7c]
000000014203ecec  e89f5cbeff           call     0x141c24990
000000014203ecf1  4c8bf0               mov      r14, rax
000000014203ecf4  488b7008             mov      rsi, qword ptr [rax + 8]
000000014203ecf8  4c892e               mov      qword ptr [rsi], r13
000000014203ecfb  418b8dec060000       mov      ecx, dword ptr [r13 + 0x6ec]
000000014203ed02  894e2c               mov      dword ptr [rsi + 0x2c], ecx
000000014203ed05  c7462800000000       mov      dword ptr [rsi + 0x28], 0
000000014203ed0c  48634e28             movsxd   rcx, dword ptr [rsi + 0x28]
000000014203ed10  488bbc2488000000     mov      rdi, qword ptr [rsp + 0x88]
000000014203ed18  48896cce08           mov      qword ptr [rsi + rcx*8 + 8], rbp
000000014203ed1d  ff4628               inc      dword ptr [rsi + 0x28]
000000014203ed20  837e2804             cmp      dword ptr [rsi + 0x28], 4
000000014203ed24  7510                 jne      0x14203ed36
000000014203ed26  498bd6               mov      rdx, r14
000000014203ed29  488bcf               mov      rcx, rdi
000000014203ed2c  e8bf9cc2ff           call     0x141c689f0
000000014203ed31  4533f6               xor      r14d, r14d
000000014203ed34  33f6                 xor      esi, esi
000000014203ed36  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
000000014203ed40  48ba0d1708b33c9e37e1 movabs   rdx, 0xe1379e3cb308170d
000000014203ed4a  eb39                 jmp      0x14203ed85
000000014203ed4c  83ff10               cmp      edi, 0x10
000000014203ed4f  7707                 ja       0x14203ed58
000000014203ed51  03ff                 add      edi, edi
000000014203ed53  e9e8fcffff           jmp      0x14203ea40
000000014203ed58  33c9                 xor      ecx, ecx
000000014203ed5a  bf01000000           mov      edi, 1
000000014203ed5f  e8dc9bc0ff           call     0x141c48940
000000014203ed64  e9d7fcffff           jmp      0x14203ea40
000000014203ed69  48ba0d1708b33c9e37e1 movabs   rdx, 0xe1379e3cb308170d
000000014203ed73  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
000000014203ed7d  488bbc2488000000     mov      rdi, qword ptr [rsp + 0x88]
000000014203ed85  49ffc7               inc      r15
000000014203ed88  4c3bfb               cmp      r15, rbx
000000014203ed8b  0f8c0ffdffff         jl       0x14203eaa0
000000014203ed91  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
000000014203ed96  4c8b642448           mov      r12, qword ptr [rsp + 0x48]
000000014203ed9b  488bac2490000000     mov      rbp, qword ptr [rsp + 0x90]
000000014203eda3  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
000000014203eda8  4d85f6               test     r14, r14
000000014203edab  740b                 je       0x14203edb8
000000014203edad  498bd6               mov      rdx, r14
000000014203edb0  488bcf               mov      rcx, rdi
000000014203edb3  e8389cc2ff           call     0x141c689f0
000000014203edb8  f0810300f0ffff       lock add dword ptr [rbx], 0xfffff000
000000014203edbf  4883c450             add      rsp, 0x50
000000014203edc3  415e                 pop      r14
000000014203edc5  415d                 pop      r13
000000014203edc7  5f                   pop      rdi
000000014203edc8  5e                   pop      rsi
000000014203edc9  5b                   pop      rbx
000000014203edca  c3                   ret      
