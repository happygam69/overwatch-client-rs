; 0x14204af40..0x14204b4ad linear .pdata disassembly
000000014204af40  48895c2418           mov      qword ptr [rsp + 0x18], rbx
000000014204af45  4889742420           mov      qword ptr [rsp + 0x20], rsi
000000014204af4a  55                   push     rbp
000000014204af4b  57                   push     rdi
000000014204af4c  4155                 push     r13
000000014204af4e  4156                 push     r14
000000014204af50  4157                 push     r15
000000014204af52  488dac2480feffff     lea      rbp, [rsp - 0x180]
000000014204af5a  4881ec80020000       sub      rsp, 0x280
000000014204af61  488b05d8afa701       mov      rax, qword ptr [rip + 0x1a7afd8]
000000014204af68  4833c4               xor      rax, rsp
000000014204af6b  48898570010000       mov      qword ptr [rbp + 0x170], rax
000000014204af72  488b7908             mov      rdi, qword ptr [rcx + 8]
000000014204af76  4c8d4c2428           lea      r9, [rsp + 0x28]
000000014204af7b  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204af85  4c8d44242c           lea      r8, [rsp + 0x2c]
000000014204af8a  4803f8               add      rdi, rax
000000014204af8d  488d542448           lea      rdx, [rsp + 0x48]
000000014204af92  48c1cf22             ror      rdi, 0x22
000000014204af96  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204afa0  4833f8               xor      rdi, rax
000000014204afa3  488bd9               mov      rbx, rcx
000000014204afa6  488d4c2440           lea      rcx, [rsp + 0x40]
000000014204afab  48c1cf2b             ror      rdi, 0x2b
000000014204afaf  e8cc6ffbff           call     0x142001f80
000000014204afb4  448b442428           mov      r8d, dword ptr [rsp + 0x28]
000000014204afb9  49bd3333333333333333 movabs   r13, 0x3333333333333333
000000014204afc3  8b4c242c             mov      ecx, dword ptr [rsp + 0x2c]
000000014204afc7  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
000000014204afcf  4c8bf2               mov      r14, rdx
000000014204afd2  4823542448           and      rdx, qword ptr [rsp + 0x48]
000000014204afd7  4c23742440           and      r14, qword ptr [rsp + 0x40]
000000014204afdc  488bc2               mov      rax, rdx
000000014204afdf  48d1e8               shr      rax, 1
000000014204afe2  49d3ee               shr      r14, cl
000000014204afe5  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204afef  4823c1               and      rax, rcx
000000014204aff2  482bd0               sub      rdx, rax
000000014204aff5  488bc2               mov      rax, rdx
000000014204aff8  4923d5               and      rdx, r13
000000014204affb  48c1e802             shr      rax, 2
000000014204afff  4923c5               and      rax, r13
000000014204b002  4803c2               add      rax, rdx
000000014204b005  488bc8               mov      rcx, rax
000000014204b008  48c1e904             shr      rcx, 4
000000014204b00c  4803c8               add      rcx, rax
000000014204b00f  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204b019  4823c8               and      rcx, rax
000000014204b01c  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204b026  480fafc8             imul     rcx, rax
000000014204b02a  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
000000014204b033  48c1e938             shr      rcx, 0x38
000000014204b037  4803c8               add      rcx, rax
000000014204b03a  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014204b041  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204b045  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204b04f  48c1ca38             ror      rdx, 0x38
000000014204b053  488d4c2420           lea      rcx, [rsp + 0x20]
000000014204b058  4803d0               add      rdx, rax
000000014204b05b  488b0536e5b201       mov      rax, qword ptr [rip + 0x1b2e536]
000000014204b062  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204b069  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204b073  4833d0               xor      rdx, rax
000000014204b076  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204b080  482bd0               sub      rdx, rax
000000014204b083  0fb60569d07f01       movzx    eax, byte ptr [rip + 0x17fd069]
000000014204b08a  4833d0               xor      rdx, rax
000000014204b08d  4889542420           mov      qword ptr [rsp + 0x20], rdx
000000014204b092  e8a9834ffe           call     0x140543440
000000014204b097  660f1f840000000000   nop      word ptr [rax + rax]
000000014204b0a0  7932                 jns      0x14204b0d4
000000014204b0a2  c0ed00               shr      ch, 0
000000014204b0a5  780b                 js       0x14204b0b2
000000014204b0a7  90                   nop      
000000014204b0a8  90                   nop      
000000014204b0a9  81c032782d0d         add      eax, 0xd2d7832
000000014204b0af  f6de                 neg      dh
000000014204b0b1  e878f80000           call     0x14205a92e
000000014204b0b6  80eb49               sub      bl, 0x49
000000014204b0b9  58                   pop      rax
000000014204b0ba  0f8a08130100         jp       0x14205c3c8
000000014204b0c0  70a6                 jo       0x14204b068
000000014204b0c2  81eddedde2b0         sub      ebp, 0xb0e2ddde
000000014204b0c8  83c13a               add      ecx, 0x3a
000000014204b0cb  80c7a1               add      bh, 0xa1
000000014204b0ce  f6de                 neg      dh
000000014204b0d0  81eac57f7905         sub      edx, 0x5797fc5
000000014204b0d6  4b81a640c4488b44242041 and      qword ptr [r14 - 0x74b73bc0], 0x41202444
000000014204b0e1  f7de                 neg      esi
000000014204b0e3  488bf0               mov      rsi, rax
000000014204b0e6  48c1e815             shr      rax, 0x15
000000014204b0ea  48c1e62b             shl      rsi, 0x2b
000000014204b0ee  480bf0               or       rsi, rax
000000014204b0f1  4963c6               movsxd   rax, r14d
000000014204b0f4  4823f0               and      rsi, rax
000000014204b0f7  4c8bbe50020000       mov      r15, qword ptr [rsi + 0x250]
000000014204b0fe  4d85ff               test     r15, r15
000000014204b101  0f847b030000         je       0x14204b482
000000014204b107  488b4340             mov      rax, qword ptr [rbx + 0x40]
000000014204b10b  4c89a424b8020000     mov      qword ptr [rsp + 0x2b8], r12
000000014204b113  4533e4               xor      r12d, r12d
000000014204b116  4885c0               test     rax, rax
000000014204b119  741a                 je       0x14204b135
000000014204b11b  488b4b38             mov      rcx, qword ptr [rbx + 0x38]
000000014204b11f  48894b40             mov      qword ptr [rbx + 0x40], rcx
000000014204b123  48894338             mov      qword ptr [rbx + 0x38], rax
000000014204b127  4885c9               test     rcx, rcx
000000014204b12a  7409                 je       0x14204b135
000000014204b12c  e89fa0adff           call     0x141b251d0
000000014204b131  4c896340             mov      qword ptr [rbx + 0x40], r12
000000014204b135  488b4b38             mov      rcx, qword ptr [rbx + 0x38]
000000014204b139  4885c9               test     rcx, rcx
000000014204b13c  0f8430020000         je       0x14204b372
000000014204b142  833d1333100202       cmp      dword ptr [rip + 0x2103313], 2
000000014204b149  0f8423020000         je       0x14204b372
000000014204b14f  44386329             cmp      byte ptr [rbx + 0x29], r12b
000000014204b153  0f8519020000         jne      0x14204b372
000000014204b159  488b5330             mov      rdx, qword ptr [rbx + 0x30]
000000014204b15d  4533c9               xor      r9d, r9d
000000014204b160  4533c0               xor      r8d, r8d
000000014204b163  e8781fb1ff           call     0x141b5d0e0
000000014204b168  488b4b38             mov      rcx, qword ptr [rbx + 0x38]
000000014204b16c  488bf8               mov      rdi, rax
000000014204b16f  4885c9               test     rcx, rcx
000000014204b172  7405                 je       0x14204b179
000000014204b174  e857a0adff           call     0x141b251d0
000000014204b179  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
000000014204b183  48897b38             mov      qword ptr [rbx + 0x38], rdi
000000014204b187  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
000000014204b191  48030df03d9601       add      rcx, qword ptr [rip + 0x1963df0]
000000014204b198  4833c8               xor      rcx, rax
000000014204b19b  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
000000014204b1a5  4803c8               add      rcx, rax
000000014204b1a8  0f84c4010000         je       0x14204b372
000000014204b1ae  488b01               mov      rax, qword ptr [rcx]
000000014204b1b1  ff5068               call     qword ptr [rax + 0x68]
000000014204b1b4  84c0                 test     al, al
000000014204b1b6  0f85b6010000         jne      0x14204b372
000000014204b1bc  4c8b4b38             mov      r9, qword ptr [rbx + 0x38]
000000014204b1c0  4d85c9               test     r9, r9
000000014204b1c3  0f84a9010000         je       0x14204b372
000000014204b1c9  4c8d83e0000000       lea      r8, [rbx + 0xe0]
000000014204b1d0  488d93d8000000       lea      rdx, [rbx + 0xd8]
000000014204b1d7  488d8bdc000000       lea      rcx, [rbx + 0xdc]
000000014204b1de  e86deaacff           call     0x141b19c50
000000014204b1e3  488b7b08             mov      rdi, qword ptr [rbx + 8]
000000014204b1e7  4c8d4c2430           lea      r9, [rsp + 0x30]
000000014204b1ec  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204b1f6  4c8d442420           lea      r8, [rsp + 0x20]
000000014204b1fb  4803f8               add      rdi, rax
000000014204b1fe  488d542458           lea      rdx, [rsp + 0x58]
000000014204b203  48c1cf22             ror      rdi, 0x22
000000014204b207  488d4c2450           lea      rcx, [rsp + 0x50]
000000014204b20c  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204b216  4833f8               xor      rdi, rax
000000014204b219  48c1cf2b             ror      rdi, 0x2b
000000014204b21d  e85e6dfbff           call     0x142001f80
000000014204b222  8b542430             mov      edx, dword ptr [rsp + 0x30]
000000014204b226  49b85555555555555555 movabs   r8, 0x5555555555555555
000000014204b230  8b4c2420             mov      ecx, dword ptr [rsp + 0x20]
000000014204b234  4c8b742450           mov      r14, qword ptr [rsp + 0x50]
000000014204b239  488b84d710010000     mov      rax, qword ptr [rdi + rdx*8 + 0x110]
000000014204b241  4c23f0               and      r14, rax
000000014204b244  49d3ee               shr      r14, cl
000000014204b247  488b4c2458           mov      rcx, qword ptr [rsp + 0x58]
000000014204b24c  4823c8               and      rcx, rax
000000014204b24f  488bc1               mov      rax, rcx
000000014204b252  48d1e8               shr      rax, 1
000000014204b255  4923c0               and      rax, r8
000000014204b258  482bc8               sub      rcx, rax
000000014204b25b  488bc1               mov      rax, rcx
000000014204b25e  4923cd               and      rcx, r13
000000014204b261  48c1e802             shr      rax, 2
000000014204b265  4923c5               and      rax, r13
000000014204b268  4803c1               add      rax, rcx
000000014204b26b  488bc8               mov      rcx, rax
000000014204b26e  48c1e904             shr      rcx, 4
000000014204b272  4803c8               add      rcx, rax
000000014204b275  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204b27f  4823c8               and      rcx, rax
000000014204b282  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204b28c  480fafc8             imul     rcx, rax
000000014204b290  0fb6843a30010000     movzx    eax, byte ptr [rdx + rdi + 0x130]
000000014204b298  48c1e938             shr      rcx, 0x38
000000014204b29c  4803c8               add      rcx, rax
000000014204b29f  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014204b2a6  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204b2aa  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204b2b4  48c1ca38             ror      rdx, 0x38
000000014204b2b8  488d4c2438           lea      rcx, [rsp + 0x38]
000000014204b2bd  4803d0               add      rdx, rax
000000014204b2c0  488b05d1e2b201       mov      rax, qword ptr [rip + 0x1b2e2d1]
000000014204b2c7  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204b2ce  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204b2d8  4833d0               xor      rdx, rax
000000014204b2db  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204b2e5  482bd0               sub      rdx, rax
000000014204b2e8  0fb60504ce7f01       movzx    eax, byte ptr [rip + 0x17fce04]
000000014204b2ef  4833d0               xor      rdx, rax
000000014204b2f2  4889542438           mov      qword ptr [rsp + 0x38], rdx
000000014204b2f7  e844814ffe           call     0x140543440
000000014204b2fc  0f1f4000             nop      dword ptr [rax]
000000014204b300  85d1                 test     ecx, edx
000000014204b302  c0f100               sal      cl, 0
000000014204b305  7313                 jae      0x14204b31a
000000014204b307  6690                 nop      
000000014204b309  6690                 nop      
000000014204b30b  e884a50000           call     0x142055894
000000014204b310  80c0ce               add      al, 0xce
000000014204b313  81c588dac44a         add      ebp, 0x4ac4da88
000000014204b319  e873140000           call     0x14204c791
000000014204b31e  80efbc               sub      bh, 0xbc
000000014204b321  81eba787f307         sub      ebx, 0x7f387a7
000000014204b327  c6c5ee               mov      ch, 0xee
000000014204b32a  55                   push     rbp
000000014204b32b  80c5cb               add      ch, 0xcb
000000014204b32e  5c                   pop      rsp
000000014204b32f  e873090100           call     0x14205bca7
000000014204b334  83861d0f0245df       add      dword ptr [rsi + 0x45020f1d], -0x21
000000014204b33b  ff8338010000         inc      dword ptr [rbx + 0x138]
000000014204b341  41f7de               neg      r14d
000000014204b344  488b442438           mov      rax, qword ptr [rsp + 0x38]
000000014204b349  488bc8               mov      rcx, rax
000000014204b34c  48c1e815             shr      rax, 0x15
000000014204b350  48c1e12b             shl      rcx, 0x2b
000000014204b354  480bc8               or       rcx, rax
000000014204b357  4963c6               movsxd   rax, r14d
000000014204b35a  4823c8               and      rcx, rax
000000014204b35d  488bd1               mov      rdx, rcx
000000014204b360  ff81e4010000         inc      dword ptr [rcx + 0x1e4]
000000014204b366  488b8958020000       mov      rcx, qword ptr [rcx + 0x258]
000000014204b36d  e84ef1e2ff           call     0x141e7a4c0
000000014204b372  488d442470           lea      rax, [rsp + 0x70]
000000014204b377  4489642468           mov      dword ptr [rsp + 0x68], r12d
000000014204b37c  4533c9               xor      r9d, r9d
000000014204b37f  4889442460           mov      qword ptr [rsp + 0x60], rax
000000014204b384  4533c0               xor      r8d, r8d
000000014204b387  c744246cff000080     mov      dword ptr [rsp + 0x6c], 0x800000ff
000000014204b38f  488d542460           lea      rdx, [rsp + 0x60]
000000014204b394  488bcb               mov      rcx, rbx
000000014204b397  e814010000           call     0x14204b4b0
000000014204b39c  4c396338             cmp      qword ptr [rbx + 0x38], r12
000000014204b3a0  7452                 je       0x14204b3f4
000000014204b3a2  41f6875404000002     test     byte ptr [r15 + 0x454], 2
000000014204b3aa  7448                 je       0x14204b3f4
000000014204b3ac  8b8bb4000000         mov      ecx, dword ptr [rbx + 0xb4]
000000014204b3b2  8bc1                 mov      eax, ecx
000000014204b3b4  c1e006               shl      eax, 6
000000014204b3b7  8d14cdaf010000       lea      edx, [rcx*8 + 0x1af]
000000014204b3be  83e2f0               and      edx, 0xfffffff0
000000014204b3c1  03d0                 add      edx, eax
000000014204b3c3  4c39a398000000       cmp      qword ptr [rbx + 0x98], r12
000000014204b3ca  7402                 je       0x14204b3ce
000000014204b3cc  03d0                 add      edx, eax
000000014204b3ce  41b002               mov      r8b, 2
000000014204b3d1  488bce               mov      rcx, rsi
000000014204b3d4  e86748fbff           call     0x141fffc40
000000014204b3d9  ff8338010000         inc      dword ptr [rbx + 0x138]
000000014204b3df  488bd6               mov      rdx, rsi
000000014204b3e2  ff86e4010000         inc      dword ptr [rsi + 0x1e4]
000000014204b3e8  488b8e58020000       mov      rcx, qword ptr [rsi + 0x258]
000000014204b3ef  e8ccf0e2ff           call     0x141e7a4c0
000000014204b3f4  ff8338010000         inc      dword ptr [rbx + 0x138]
000000014204b3fa  488bd6               mov      rdx, rsi
000000014204b3fd  488b8e58020000       mov      rcx, qword ptr [rsi + 0x258]
000000014204b404  ff86e4010000         inc      dword ptr [rsi + 0x1e4]
000000014204b40a  e8b1f0e2ff           call     0x141e7a4c0
000000014204b40f  f6864802000004       test     byte ptr [rsi + 0x248], 4
000000014204b416  7417                 je       0x14204b42f
000000014204b418  ba02000000           mov      edx, 2
000000014204b41d  488bce               mov      rcx, rsi
000000014204b420  e8cb91faff           call     0x141ff45f0
000000014204b425  488bcb               mov      rcx, rbx
000000014204b428  e8c3ecffff           call     0x14204a0f0
000000014204b42d  eb20                 jmp      0x14204b44f
000000014204b42f  488bd6               mov      rdx, rsi
000000014204b432  488bcb               mov      rcx, rbx
000000014204b435  e896dfffff           call     0x1420493d0
000000014204b43a  44386329             cmp      byte ptr [rbx + 0x29], r12b
000000014204b43e  488d542460           lea      rdx, [rsp + 0x60]
000000014204b443  488bcb               mov      rcx, rbx
000000014204b446  490f45d4             cmovne   rdx, r12
000000014204b44a  e811f2ffff           call     0x14204a660
000000014204b44f  488bd6               mov      rdx, rsi
000000014204b452  488bcb               mov      rcx, rbx
000000014204b455  e8960b0000           call     0x14204bff0
000000014204b45a  488b542460           mov      rdx, qword ptr [rsp + 0x60]
000000014204b45f  4c8ba424b8020000     mov      r12, qword ptr [rsp + 0x2b8]
000000014204b467  4885d2               test     rdx, rdx
000000014204b46a  7416                 je       0x14204b482
000000014204b46c  f744246c00000080     test     dword ptr [rsp + 0x6c], 0x80000000
000000014204b474  750c                 jne      0x14204b482
000000014204b476  488d0d9b689b01       lea      rcx, [rip + 0x19b689b]
000000014204b47d  e80ecd52fe           call     0x140578190
000000014204b482  488b8d70010000       mov      rcx, qword ptr [rbp + 0x170]
000000014204b489  4833cc               xor      rcx, rsp
000000014204b48c  e8af886700           call     0x1426c3d40
000000014204b491  4c8d9c2480020000     lea      r11, [rsp + 0x280]
000000014204b499  498b5b40             mov      rbx, qword ptr [r11 + 0x40]
000000014204b49d  498b7348             mov      rsi, qword ptr [r11 + 0x48]
000000014204b4a1  498be3               mov      rsp, r11
000000014204b4a4  415f                 pop      r15
000000014204b4a6  415e                 pop      r14
000000014204b4a8  415d                 pop      r13
000000014204b4aa  5f                   pop      rdi
000000014204b4ab  5d                   pop      rbp
000000014204b4ac  c3                   ret      
