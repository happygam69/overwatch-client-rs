; 0x142cc04f0..0x142cc09a7 linear .pdata disassembly
0000000142cc04f0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cc04f5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142cc04fa  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cc04ff  4156                 push     r14
0000000142cc0501  4883ec20             sub      rsp, 0x20
0000000142cc0505  33ed                 xor      ebp, ebp
0000000142cc0507  4c8db178030000       lea      r14, [rcx + 0x378]
0000000142cc050e  488bf9               mov      rdi, rcx
0000000142cc0511  8bdd                 mov      ebx, ebp
0000000142cc0513  39a988030000         cmp      dword ptr [rcx + 0x388], ebp
0000000142cc0519  7e34                 jle      0x142cc054f
0000000142cc051b  4889742430           mov      qword ptr [rsp + 0x30], rsi
0000000142cc0520  8bf5                 mov      esi, ebp
0000000142cc0522  498b06               mov      rax, qword ptr [r14]
0000000142cc0525  391c30               cmp      dword ptr [rax + rsi], ebx
0000000142cc0528  7512                 jne      0x142cc053c
0000000142cc052a  4863cb               movsxd   rcx, ebx
0000000142cc052d  488bd7               mov      rdx, rdi
0000000142cc0530  48c1e106             shl      rcx, 6
0000000142cc0534  4803c8               add      rcx, rax
0000000142cc0537  e8f4a30300           call     0x142cfa930
0000000142cc053c  ffc3                 inc      ebx
0000000142cc053e  4883c640             add      rsi, 0x40
0000000142cc0542  3b9f88030000         cmp      ebx, dword ptr [rdi + 0x388]
0000000142cc0548  7cd8                 jl       0x142cc0522
0000000142cc054a  488b742430           mov      rsi, qword ptr [rsp + 0x30]
0000000142cc054f  488b8fa0040000       mov      rcx, qword ptr [rdi + 0x4a0]
0000000142cc0556  e8a5d9feff           call     0x142cadf00
0000000142cc055b  488b8fb8040000       mov      rcx, qword ptr [rdi + 0x4b8]
0000000142cc0562  e899d9feff           call     0x142cadf00
0000000142cc0567  488b8f30010000       mov      rcx, qword ptr [rdi + 0x130]
0000000142cc056e  e88dd9feff           call     0x142cadf00
0000000142cc0573  488b8f20010000       mov      rcx, qword ptr [rdi + 0x120]
0000000142cc057a  e881d9feff           call     0x142cadf00
0000000142cc057f  488b8f40010000       mov      rcx, qword ptr [rdi + 0x140]
0000000142cc0586  e875d9feff           call     0x142cadf00
0000000142cc058b  488b8f50010000       mov      rcx, qword ptr [rdi + 0x150]
0000000142cc0592  e869d9feff           call     0x142cadf00
0000000142cc0597  488b8f88020000       mov      rcx, qword ptr [rdi + 0x288]
0000000142cc059e  e85dd9feff           call     0x142cadf00
0000000142cc05a3  4889af88020000       mov      qword ptr [rdi + 0x288], rbp
0000000142cc05aa  4889af90020000       mov      qword ptr [rdi + 0x290], rbp
0000000142cc05b1  89af98020000         mov      dword ptr [rdi + 0x298], ebp
0000000142cc05b7  c7879c020000ffffffff mov      dword ptr [rdi + 0x29c], 0xffffffff
0000000142cc05c1  488b8fa0020000       mov      rcx, qword ptr [rdi + 0x2a0]
0000000142cc05c8  e833d9feff           call     0x142cadf00
0000000142cc05cd  4889afa0020000       mov      qword ptr [rdi + 0x2a0], rbp
0000000142cc05d4  4889afa8020000       mov      qword ptr [rdi + 0x2a8], rbp
0000000142cc05db  89afb0020000         mov      dword ptr [rdi + 0x2b0], ebp
0000000142cc05e1  c787b4020000ffffffff mov      dword ptr [rdi + 0x2b4], 0xffffffff
0000000142cc05eb  488b8fb8020000       mov      rcx, qword ptr [rdi + 0x2b8]
0000000142cc05f2  e809d9feff           call     0x142cadf00
0000000142cc05f7  4889afb8020000       mov      qword ptr [rdi + 0x2b8], rbp
0000000142cc05fe  4889afc0020000       mov      qword ptr [rdi + 0x2c0], rbp
0000000142cc0605  89afc8020000         mov      dword ptr [rdi + 0x2c8], ebp
0000000142cc060b  c787cc020000ffffffff mov      dword ptr [rdi + 0x2cc], 0xffffffff
0000000142cc0615  488b8fd0020000       mov      rcx, qword ptr [rdi + 0x2d0]
0000000142cc061c  e8dfd8feff           call     0x142cadf00
0000000142cc0621  4889afd0020000       mov      qword ptr [rdi + 0x2d0], rbp
0000000142cc0628  4889afd8020000       mov      qword ptr [rdi + 0x2d8], rbp
0000000142cc062f  89afe0020000         mov      dword ptr [rdi + 0x2e0], ebp
0000000142cc0635  c787e4020000ffffffff mov      dword ptr [rdi + 0x2e4], 0xffffffff
0000000142cc063f  488b8fe8020000       mov      rcx, qword ptr [rdi + 0x2e8]
0000000142cc0646  e8b5d8feff           call     0x142cadf00
0000000142cc064b  4889afe8020000       mov      qword ptr [rdi + 0x2e8], rbp
0000000142cc0652  4889aff0020000       mov      qword ptr [rdi + 0x2f0], rbp
0000000142cc0659  89aff8020000         mov      dword ptr [rdi + 0x2f8], ebp
0000000142cc065f  c787fc020000ffffffff mov      dword ptr [rdi + 0x2fc], 0xffffffff
0000000142cc0669  488b8f00030000       mov      rcx, qword ptr [rdi + 0x300]
0000000142cc0670  e88bd8feff           call     0x142cadf00
0000000142cc0675  4889af00030000       mov      qword ptr [rdi + 0x300], rbp
0000000142cc067c  4889af08030000       mov      qword ptr [rdi + 0x308], rbp
0000000142cc0683  89af10030000         mov      dword ptr [rdi + 0x310], ebp
0000000142cc0689  c78714030000ffffffff mov      dword ptr [rdi + 0x314], 0xffffffff
0000000142cc0693  488b8f18030000       mov      rcx, qword ptr [rdi + 0x318]
0000000142cc069a  e861d8feff           call     0x142cadf00
0000000142cc069f  4889af18030000       mov      qword ptr [rdi + 0x318], rbp
0000000142cc06a6  4889af20030000       mov      qword ptr [rdi + 0x320], rbp
0000000142cc06ad  89af28030000         mov      dword ptr [rdi + 0x328], ebp
0000000142cc06b3  c7872c030000ffffffff mov      dword ptr [rdi + 0x32c], 0xffffffff
0000000142cc06bd  488b8f30030000       mov      rcx, qword ptr [rdi + 0x330]
0000000142cc06c4  e837d8feff           call     0x142cadf00
0000000142cc06c9  4889af30030000       mov      qword ptr [rdi + 0x330], rbp
0000000142cc06d0  4889af38030000       mov      qword ptr [rdi + 0x338], rbp
0000000142cc06d7  89af40030000         mov      dword ptr [rdi + 0x340], ebp
0000000142cc06dd  c78744030000ffffffff mov      dword ptr [rdi + 0x344], 0xffffffff
0000000142cc06e7  488b8f80010000       mov      rcx, qword ptr [rdi + 0x180]
0000000142cc06ee  e80dd8feff           call     0x142cadf00
0000000142cc06f3  4889af80010000       mov      qword ptr [rdi + 0x180], rbp
0000000142cc06fa  488b8f90030000       mov      rcx, qword ptr [rdi + 0x390]
0000000142cc0701  e8fad7feff           call     0x142cadf00
0000000142cc0706  4889af90030000       mov      qword ptr [rdi + 0x390], rbp
0000000142cc070d  4889af98030000       mov      qword ptr [rdi + 0x398], rbp
0000000142cc0714  89afa0030000         mov      dword ptr [rdi + 0x3a0], ebp
0000000142cc071a  c787a4030000ffffffff mov      dword ptr [rdi + 0x3a4], 0xffffffff
0000000142cc0724  488b8fa8030000       mov      rcx, qword ptr [rdi + 0x3a8]
0000000142cc072b  e8d0d7feff           call     0x142cadf00
0000000142cc0730  4889afa8030000       mov      qword ptr [rdi + 0x3a8], rbp
0000000142cc0737  4889afb0030000       mov      qword ptr [rdi + 0x3b0], rbp
0000000142cc073e  89afb8030000         mov      dword ptr [rdi + 0x3b8], ebp
0000000142cc0744  c787bc030000ffffffff mov      dword ptr [rdi + 0x3bc], 0xffffffff
0000000142cc074e  488b8fc0030000       mov      rcx, qword ptr [rdi + 0x3c0]
0000000142cc0755  e8a6d7feff           call     0x142cadf00
0000000142cc075a  4889afc0030000       mov      qword ptr [rdi + 0x3c0], rbp
0000000142cc0761  4889afc8030000       mov      qword ptr [rdi + 0x3c8], rbp
0000000142cc0768  89afd0030000         mov      dword ptr [rdi + 0x3d0], ebp
0000000142cc076e  c787d4030000ffffffff mov      dword ptr [rdi + 0x3d4], 0xffffffff
0000000142cc0778  488b8fd8030000       mov      rcx, qword ptr [rdi + 0x3d8]
0000000142cc077f  e87cd7feff           call     0x142cadf00
0000000142cc0784  4889afd8030000       mov      qword ptr [rdi + 0x3d8], rbp
0000000142cc078b  4889afe0030000       mov      qword ptr [rdi + 0x3e0], rbp
0000000142cc0792  89afe8030000         mov      dword ptr [rdi + 0x3e8], ebp
0000000142cc0798  c787ec030000ffffffff mov      dword ptr [rdi + 0x3ec], 0xffffffff
0000000142cc07a2  488b8ff0030000       mov      rcx, qword ptr [rdi + 0x3f0]
0000000142cc07a9  e852d7feff           call     0x142cadf00
0000000142cc07ae  4889aff0030000       mov      qword ptr [rdi + 0x3f0], rbp
0000000142cc07b5  4889aff8030000       mov      qword ptr [rdi + 0x3f8], rbp
0000000142cc07bc  89af00040000         mov      dword ptr [rdi + 0x400], ebp
0000000142cc07c2  c78704040000ffffffff mov      dword ptr [rdi + 0x404], 0xffffffff
0000000142cc07cc  488b8f08040000       mov      rcx, qword ptr [rdi + 0x408]
0000000142cc07d3  e828d7feff           call     0x142cadf00
0000000142cc07d8  4889af08040000       mov      qword ptr [rdi + 0x408], rbp
0000000142cc07df  4889af10040000       mov      qword ptr [rdi + 0x410], rbp
0000000142cc07e6  89af18040000         mov      dword ptr [rdi + 0x418], ebp
0000000142cc07ec  c7871c040000ffffffff mov      dword ptr [rdi + 0x41c], 0xffffffff
0000000142cc07f6  488b8f20040000       mov      rcx, qword ptr [rdi + 0x420]
0000000142cc07fd  e8fed6feff           call     0x142cadf00
0000000142cc0802  4889af20040000       mov      qword ptr [rdi + 0x420], rbp
0000000142cc0809  4889af28040000       mov      qword ptr [rdi + 0x428], rbp
0000000142cc0810  89af30040000         mov      dword ptr [rdi + 0x430], ebp
0000000142cc0816  c78734040000ffffffff mov      dword ptr [rdi + 0x434], 0xffffffff
0000000142cc0820  488b8f38040000       mov      rcx, qword ptr [rdi + 0x438]
0000000142cc0827  e8d4d6feff           call     0x142cadf00
0000000142cc082c  4889af38040000       mov      qword ptr [rdi + 0x438], rbp
0000000142cc0833  4889af40040000       mov      qword ptr [rdi + 0x440], rbp
0000000142cc083a  89af48040000         mov      dword ptr [rdi + 0x448], ebp
0000000142cc0840  c7874c040000ffffffff mov      dword ptr [rdi + 0x44c], 0xffffffff
0000000142cc084a  488b8f50040000       mov      rcx, qword ptr [rdi + 0x450]
0000000142cc0851  e8aad6feff           call     0x142cadf00
0000000142cc0856  4889af50040000       mov      qword ptr [rdi + 0x450], rbp
0000000142cc085d  4889af58040000       mov      qword ptr [rdi + 0x458], rbp
0000000142cc0864  89af60040000         mov      dword ptr [rdi + 0x460], ebp
0000000142cc086a  c78764040000ffffffff mov      dword ptr [rdi + 0x464], 0xffffffff
0000000142cc0874  488b8f68040000       mov      rcx, qword ptr [rdi + 0x468]
0000000142cc087b  e880d6feff           call     0x142cadf00
0000000142cc0880  4889af68040000       mov      qword ptr [rdi + 0x468], rbp
0000000142cc0887  4889af70040000       mov      qword ptr [rdi + 0x470], rbp
0000000142cc088e  89af78040000         mov      dword ptr [rdi + 0x478], ebp
0000000142cc0894  c7877c040000ffffffff mov      dword ptr [rdi + 0x47c], 0xffffffff
0000000142cc089e  488b8f48030000       mov      rcx, qword ptr [rdi + 0x348]
0000000142cc08a5  e856d6feff           call     0x142cadf00
0000000142cc08aa  4889af48030000       mov      qword ptr [rdi + 0x348], rbp
0000000142cc08b1  4889af50030000       mov      qword ptr [rdi + 0x350], rbp
0000000142cc08b8  89af58030000         mov      dword ptr [rdi + 0x358], ebp
0000000142cc08be  c7875c030000ffffffff mov      dword ptr [rdi + 0x35c], 0xffffffff
0000000142cc08c8  488b8f60030000       mov      rcx, qword ptr [rdi + 0x360]
0000000142cc08cf  e82cd6feff           call     0x142cadf00
0000000142cc08d4  4889af60030000       mov      qword ptr [rdi + 0x360], rbp
0000000142cc08db  4889af68030000       mov      qword ptr [rdi + 0x368], rbp
0000000142cc08e2  89af70030000         mov      dword ptr [rdi + 0x370], ebp
0000000142cc08e8  c78774030000ffffffff mov      dword ptr [rdi + 0x374], 0xffffffff
0000000142cc08f2  498b0e               mov      rcx, qword ptr [r14]
0000000142cc08f5  e806d6feff           call     0x142cadf00
0000000142cc08fa  488d8fb0010000       lea      rcx, [rdi + 0x1b0]
0000000142cc0901  49892e               mov      qword ptr [r14], rbp
0000000142cc0904  49896e08             mov      qword ptr [r14 + 8], rbp
0000000142cc0908  41896e10             mov      dword ptr [r14 + 0x10], ebp
0000000142cc090c  41c74614ffffffff     mov      dword ptr [r14 + 0x14], 0xffffffff
0000000142cc0914  e8f7280300           call     0x142cf3210
0000000142cc0919  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000142cc0920  e85bd90200           call     0x142cee280
0000000142cc0925  488d4f08             lea      rcx, [rdi + 8]
0000000142cc0929  e8b2d40200           call     0x142cedde0
0000000142cc092e  488d8fb8000000       lea      rcx, [rdi + 0xb8]
0000000142cc0935  e806c80300           call     0x142cfd140
0000000142cc093a  488d8fd8000000       lea      rcx, [rdi + 0xd8]
0000000142cc0941  e8fac70300           call     0x142cfd140
0000000142cc0946  488d8ff8000000       lea      rcx, [rdi + 0xf8]
0000000142cc094d  e8eec70300           call     0x142cfd140
0000000142cc0952  488b8f80040000       mov      rcx, qword ptr [rdi + 0x480]
0000000142cc0959  e8a2d5feff           call     0x142cadf00
0000000142cc095e  4889af80040000       mov      qword ptr [rdi + 0x480], rbp
0000000142cc0965  4889af88040000       mov      qword ptr [rdi + 0x488], rbp
0000000142cc096c  488b8f90040000       mov      rcx, qword ptr [rdi + 0x490]
0000000142cc0973  e888d5feff           call     0x142cadf00
0000000142cc0978  488d8f18010000       lea      rcx, [rdi + 0x118]
0000000142cc097f  4889af90040000       mov      qword ptr [rdi + 0x490], rbp
0000000142cc0986  4889af98040000       mov      qword ptr [rdi + 0x498], rbp
0000000142cc098d  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000142cc0992  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142cc0997  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000142cc099c  4883c420             add      rsp, 0x20
0000000142cc09a0  415e                 pop      r14
0000000142cc09a2  e9799a87fd           jmp      0x14053a420
