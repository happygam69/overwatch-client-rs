; 0x142047580..0x142047860 linear .pdata disassembly
0000000142047580  488bc4               mov      rax, rsp
0000000142047583  53                   push     rbx
0000000142047584  57                   push     rdi
0000000142047585  4883ec38             sub      rsp, 0x38
0000000142047589  48896808             mov      qword ptr [rax + 8], rbp
000000014204758d  488bfa               mov      rdi, rdx
0000000142047590  48897018             mov      qword ptr [rax + 0x18], rsi
0000000142047594  488bd9               mov      rbx, rcx
0000000142047597  4c896020             mov      qword ptr [rax + 0x20], r12
000000014204759b  4c8968e8             mov      qword ptr [rax - 0x18], r13
000000014204759f  4c8d2d5a8afbfd       lea      r13, [rip - 0x20475a6]
00000001420475a6  4c8970e0             mov      qword ptr [rax - 0x20], r14
00000001420475aa  4c8b35ef1fb301       mov      r14, qword ptr [rip + 0x1b31fef]
00000001420475b1  4c8978d8             mov      qword ptr [rax - 0x28], r15
00000001420475b5  4c8b3ddc1fb301       mov      r15, qword ptr [rip + 0x1b31fdc]
00000001420475bc  4d85f6               test     r14, r14
00000001420475bf  7509                 jne      0x1420475ca
00000001420475c1  c64010df             mov      byte ptr [rax + 0x10], 0xdf
00000001420475c5  e9ed000000           jmp      0x1420476b7
00000001420475ca  488b41e0             mov      rax, qword ptr [rcx - 0x20]
00000001420475ce  48b92db71a870a8d906b movabs   rcx, 0x6b908d0a871ab72d
00000001420475d8  482bc1               sub      rax, rcx
00000001420475db  48b948d0f431630a0f5e movabs   rcx, 0x5e0f0a6331f4d048
00000001420475e5  48c1c83d             ror      rax, 0x3d
00000001420475e9  4833c1               xor      rax, rcx
00000001420475ec  488d4c2458           lea      rcx, [rsp + 0x58]
00000001420475f1  4889442458           mov      qword ptr [rsp + 0x58], rax
00000001420475f6  e8a5294ffe           call     0x140539fa0
00000001420475fb  488b442458           mov      rax, qword ptr [rsp + 0x58]
0000000142047600  488d4c2458           lea      rcx, [rsp + 0x58]
0000000142047605  488be8               mov      rbp, rax
0000000142047608  48c1e80f             shr      rax, 0xf
000000014204760c  48c1e531             shl      rbp, 0x31
0000000142047610  480be8               or       rbp, rax
0000000142047613  48c1cd31             ror      rbp, 0x31
0000000142047617  48896c2458           mov      qword ptr [rsp + 0x58], rbp
000000014204761c  e84f294ffe           call     0x140539f70
0000000142047621  0fb635bc098001       movzx    esi, byte ptr [rip + 0x18009bc]
0000000142047628  48b92db71a870a8d906b movabs   rcx, 0x6b908d0a871ab72d
0000000142047632  4933b7c8000000       xor      rsi, qword ptr [r15 + 0xc8]
0000000142047639  4d8b6608             mov      r12, qword ptr [r14 + 8]
000000014204763d  488bc6               mov      rax, rsi
0000000142047640  4833442458           xor      rax, qword ptr [rsp + 0x58]
0000000142047645  48c1c803             ror      rax, 3
0000000142047649  4803c1               add      rax, rcx
000000014204764c  493bc4               cmp      rax, r12
000000014204764f  7232                 jb       0x142047683
0000000142047651  488d4c2458           lea      rcx, [rsp + 0x58]
0000000142047656  48896c2458           mov      qword ptr [rsp + 0x58], rbp
000000014204765b  e810294ffe           call     0x140539f70
0000000142047660  4833742458           xor      rsi, qword ptr [rsp + 0x58]
0000000142047665  48b82db71a870a8d906b movabs   rax, 0x6b908d0a871ab72d
000000014204766f  498b0e               mov      rcx, qword ptr [r14]
0000000142047672  48c1ce03             ror      rsi, 3
0000000142047676  4903cc               add      rcx, r12
0000000142047679  4803c6               add      rax, rsi
000000014204767c  483bc1               cmp      rax, rcx
000000014204767f  b0cf                 mov      al, 0xcf
0000000142047681  720d                 jb       0x142047690
0000000142047683  b0d1                 mov      al, 0xd1
0000000142047685  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142047690  c0c803               ror      al, 3
0000000142047693  0fb6d0               movzx    edx, al
0000000142047696  8bc2                 mov      eax, edx
0000000142047698  83e20f               and      edx, 0xf
000000014204769b  48c1e804             shr      rax, 4
000000014204769f  420fb68c2808aaf702   movzx    ecx, byte ptr [rax + r13 + 0x2f7aa08]
00000001420476a8  c0e104               shl      cl, 4
00000001420476ab  420a8c2a08aaf702     or       cl, byte ptr [rdx + r13 + 0x2f7aa08]
00000001420476b3  884c2458             mov      byte ptr [rsp + 0x58], cl
00000001420476b7  488d4c2458           lea      rcx, [rsp + 0x58]
00000001420476bc  e8ff284ffe           call     0x140539fc0
00000001420476c1  0fb6442458           movzx    eax, byte ptr [rsp + 0x58]
00000001420476c6  488d4c2458           lea      rcx, [rsp + 0x58]
00000001420476cb  88442458             mov      byte ptr [rsp + 0x58], al
00000001420476cf  e8bc284ffe           call     0x140539f90
00000001420476d4  0fb64c2458           movzx    ecx, byte ptr [rsp + 0x58]
00000001420476d9  8bc1                 mov      eax, ecx
00000001420476db  83e10f               and      ecx, 0xf
00000001420476de  48c1e804             shr      rax, 4
00000001420476e2  420fb6942818aaf702   movzx    edx, byte ptr [rax + r13 + 0x2f7aa18]
00000001420476eb  c0e204               shl      dl, 4
00000001420476ee  420a942918aaf702     or       dl, byte ptr [rcx + r13 + 0x2f7aa18]
00000001420476f6  32159f068001         xor      dl, byte ptr [rip + 0x180069f]
00000001420476fc  c0ca05               ror      dl, 5
00000001420476ff  80c269               add      dl, 0x69
0000000142047702  4132976b020000       xor      dl, byte ptr [r15 + 0x26b]
0000000142047709  80f2c8               xor      dl, 0xc8
000000014204770c  d0ca                 ror      dl, 1
000000014204770e  84d2                 test     dl, dl
0000000142047710  7505                 jne      0x142047717
0000000142047712  33c0                 xor      eax, eax
0000000142047714  0fb600               movzx    eax, byte ptr [rax]
0000000142047717  4532ed               xor      r13b, r13b
000000014204771a  f6874802000004       test     byte ptr [rdi + 0x248], 4
0000000142047721  0f85c1000000         jne      0x1420477e8
0000000142047727  8b4350               mov      eax, dword ptr [rbx + 0x50]
000000014204772a  448bf8               mov      r15d, eax
000000014204772d  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142047731  4183e704             and      r15d, 4
0000000142047735  448be0               mov      r12d, eax
0000000142047738  400f95c5             setne    bpl
000000014204773c  0fbaf011             btr      eax, 0x11
0000000142047740  4181e400000200       and      r12d, 0x20000
0000000142047747  894350               mov      dword ptr [rbx + 0x50], eax
000000014204774a  4885c9               test     rcx, rcx
000000014204774d  0f8484000000         je       0x1420477d7
0000000142047753  41b501               mov      r13b, 1
0000000142047756  e855bf78fe           call     0x1407d36b0
000000014204775b  4c8d7310             lea      r14, [rbx + 0x10]
000000014204775f  4585ff               test     r15d, r15d
0000000142047762  7516                 jne      0x14204777a
0000000142047764  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142047768  e8d3980800           call     0x1420d1040
000000014204776d  4c8d7310             lea      r14, [rbx + 0x10]
0000000142047771  84c0                 test     al, al
0000000142047773  7505                 jne      0x14204777a
0000000142047775  4032ed               xor      bpl, bpl
0000000142047778  eb04                 jmp      0x14204777e
000000014204777a  410fb6ed             movzx    ebp, r13b
000000014204777e  4c8d7b20             lea      r15, [rbx + 0x20]
0000000142047782  4585e4               test     r12d, r12d
0000000142047785  7416                 je       0x14204779d
0000000142047787  488b5310             mov      rdx, qword ptr [rbx + 0x10]
000000014204778b  4533c9               xor      r9d, r9d
000000014204778e  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
0000000142047792  4533c0               xor      r8d, r8d
0000000142047795  e84659b1ff           call     0x141b5d0e0
000000014204779a  498907               mov      qword ptr [r15], rax
000000014204779d  488b4b78             mov      rcx, qword ptr [rbx + 0x78]
00000001420477a1  488d9380000000       lea      rdx, [rbx + 0x80]
00000001420477a8  4885c9               test     rcx, rcx
00000001420477ab  740a                 je       0x1420477b7
00000001420477ad  488b02               mov      rax, qword ptr [rdx]
00000001420477b0  48894378             mov      qword ptr [rbx + 0x78], rax
00000001420477b4  48890a               mov      qword ptr [rdx], rcx
00000001420477b7  4c8b8388000000       mov      r8, qword ptr [rbx + 0x88]
00000001420477be  488b12               mov      rdx, qword ptr [rdx]
00000001420477c1  498b0e               mov      rcx, qword ptr [r14]
00000001420477c4  e857980800           call     0x1420d1020
00000001420477c9  49833f00             cmp      qword ptr [r15], 0
00000001420477cd  7408                 je       0x1420477d7
00000001420477cf  488bcf               mov      rcx, rdi
00000001420477d2  e84986fbff           call     0x141fffe20
00000001420477d7  4084ed               test     bpl, bpl
00000001420477da  740c                 je       0x1420477e8
00000001420477dc  488d4be0             lea      rcx, [rbx - 0x20]
00000001420477e0  488bd7               mov      rdx, rdi
00000001420477e3  e808480000           call     0x14204bff0
00000001420477e8  488b8f58020000       mov      rcx, qword ptr [rdi + 0x258]
00000001420477ef  488bd7               mov      rdx, rdi
00000001420477f2  ff87e4010000         inc      dword ptr [rdi + 0x1e4]
00000001420477f8  e8c32ce3ff           call     0x141e7a4c0
00000001420477fd  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000142047802  4584ed               test     r13b, r13b
0000000142047805  4c8b6c2430           mov      r13, qword ptr [rsp + 0x30]
000000014204780a  4c8b742428           mov      r14, qword ptr [rsp + 0x28]
000000014204780f  4c8b642468           mov      r12, qword ptr [rsp + 0x68]
0000000142047814  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142047819  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
000000014204781e  7437                 je       0x142047857
0000000142047820  48b80000000040000000 movabs   rax, 0x4000000000
000000014204782a  48858730020000       test     qword ptr [rdi + 0x230], rax
0000000142047831  7524                 jne      0x142047857
0000000142047833  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142047837  4885c9               test     rcx, rcx
000000014204783a  7412                 je       0x14204784e
000000014204783c  e8ff970800           call     0x1420d1040
0000000142047841  84c0                 test     al, al
0000000142047843  7512                 jne      0x142047857
0000000142047845  f7435000000200       test     dword ptr [rbx + 0x50], 0x20000
000000014204784c  7509                 jne      0x142047857
000000014204784e  32c0                 xor      al, al
0000000142047850  4883c438             add      rsp, 0x38
0000000142047854  5f                   pop      rdi
0000000142047855  5b                   pop      rbx
0000000142047856  c3                   ret      
0000000142047857  b001                 mov      al, 1
0000000142047859  4883c438             add      rsp, 0x38
000000014204785d  5f                   pop      rdi
000000014204785e  5b                   pop      rbx
000000014204785f  c3                   ret      
