; 0x142cf5670..0x142cf5758 linear .pdata disassembly
0000000142cf5670  4885c9               test     rcx, rcx
0000000142cf5673  0f84de000000         je       0x142cf5757
0000000142cf5679  53                   push     rbx
0000000142cf567a  4883ec20             sub      rsp, 0x20
0000000142cf567e  0f280d0bdc3800       movaps   xmm1, xmmword ptr [rip + 0x38dc0b]
0000000142cf5685  488bd9               mov      rbx, rcx
0000000142cf5688  0f101a               movups   xmm3, xmmword ptr [rdx]
0000000142cf568b  0f28c3               movaps   xmm0, xmm3
0000000142cf568e  0f54c1               andps    xmm0, xmm1
0000000142cf5691  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf5695  0f50c0               movmskps eax, xmm0
0000000142cf5698  a807                 test     al, 7
0000000142cf569a  0f85b2000000         jne      0x142cf5752
0000000142cf56a0  0f105210             movups   xmm2, xmmword ptr [rdx + 0x10]
0000000142cf56a4  0f28c2               movaps   xmm0, xmm2
0000000142cf56a7  0f54c1               andps    xmm0, xmm1
0000000142cf56aa  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf56ae  0f50c0               movmskps eax, xmm0
0000000142cf56b1  a807                 test     al, 7
0000000142cf56b3  0f8599000000         jne      0x142cf5752
0000000142cf56b9  f30f104220           movss    xmm0, dword ptr [rdx + 0x20]
0000000142cf56be  f30f11442430         movss    dword ptr [rsp + 0x30], xmm0
0000000142cf56c4  8b442430             mov      eax, dword ptr [rsp + 0x30]
0000000142cf56c8  250000807f           and      eax, 0x7f800000
0000000142cf56cd  3d0000807f           cmp      eax, 0x7f800000
0000000142cf56d2  747e                 je       0x142cf5752
0000000142cf56d4  0f2f0539fa2800       comiss   xmm0, dword ptr [rip + 0x28fa39]
0000000142cf56db  7275                 jb       0x142cf5752
0000000142cf56dd  0f5cd3               subps    xmm2, xmm3
0000000142cf56e0  0f59d2               mulps    xmm2, xmm2
0000000142cf56e3  0f28ca               movaps   xmm1, xmm2
0000000142cf56e6  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf56ea  f30f58d1             addss    xmm2, xmm1
0000000142cf56ee  0f28c1               movaps   xmm0, xmm1
0000000142cf56f1  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf56f5  f30f58d0             addss    xmm2, xmm0
0000000142cf56f9  0f2f1518b14100       comiss   xmm2, dword ptr [rip + 0x41b118]
0000000142cf5700  7650                 jbe      0x142cf5752
0000000142cf5702  83793400             cmp      dword ptr [rcx + 0x34], 0
0000000142cf5706  0f119960050000       movups   xmmword ptr [rcx + 0x560], xmm3
0000000142cf570d  48897c2438           mov      qword ptr [rsp + 0x38], rdi
0000000142cf5712  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000142cf5716  0f118970050000       movups   xmmword ptr [rcx + 0x570], xmm1
0000000142cf571d  0f104220             movups   xmm0, xmmword ptr [rdx + 0x20]
0000000142cf5721  0f118180050000       movups   xmmword ptr [rcx + 0x580], xmm0
0000000142cf5728  7423                 je       0x142cf574d
0000000142cf572a  488b4928             mov      rcx, qword ptr [rcx + 0x28]
0000000142cf572e  488b09               mov      rcx, qword ptr [rcx]
0000000142cf5731  e8ea4ffcff           call     0x142cba720
0000000142cf5736  3c01                 cmp      al, 1
0000000142cf5738  7513                 jne      0x142cf574d
0000000142cf573a  488b4b28             mov      rcx, qword ptr [rbx + 0x28]
0000000142cf573e  488d9360050000       lea      rdx, [rbx + 0x560]
0000000142cf5745  488b09               mov      rcx, qword ptr [rcx]
0000000142cf5748  e8735cfcff           call     0x142cbb3c0
0000000142cf574d  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142cf5752  4883c420             add      rsp, 0x20
0000000142cf5756  5b                   pop      rbx
0000000142cf5757  c3                   ret      
