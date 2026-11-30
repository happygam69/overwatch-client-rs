; 0x1424fa540..0x1424faa07 linear .pdata disassembly
00000001424fa540  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424fa545  4c894c2420           mov      qword ptr [rsp + 0x20], r9
00000001424fa54a  4c89442418           mov      qword ptr [rsp + 0x18], r8
00000001424fa54f  4889542410           mov      qword ptr [rsp + 0x10], rdx
00000001424fa554  55                   push     rbp
00000001424fa555  56                   push     rsi
00000001424fa556  57                   push     rdi
00000001424fa557  4154                 push     r12
00000001424fa559  4155                 push     r13
00000001424fa55b  4156                 push     r14
00000001424fa55d  4157                 push     r15
00000001424fa55f  4883ec60             sub      rsp, 0x60
00000001424fa563  488bf9               mov      rdi, rcx
00000001424fa566  4d8bf1               mov      r14, r9
00000001424fa569  488b8c24c0000000     mov      rcx, qword ptr [rsp + 0xc0]
00000001424fa571  c60100               mov      byte ptr [rcx], 0
00000001424fa574  498b4010             mov      rax, qword ptr [r8 + 0x10]
00000001424fa578  4d8b6108             mov      r12, qword ptr [r9 + 8]
00000001424fa57c  4c89642440           mov      qword ptr [rsp + 0x40], r12
00000001424fa581  4c8b7818             mov      r15, qword ptr [rax + 0x18]
00000001424fa585  4c897c2438           mov      qword ptr [rsp + 0x38], r15
00000001424fa58a  660f1f440000         nop      word ptr [rax + rax]
00000001424fa590  488b6f30             mov      rbp, qword ptr [rdi + 0x30]
00000001424fa594  4883c510             add      rbp, 0x10
00000001424fa598  488bcd               mov      rcx, rbp
00000001424fa59b  48896c2430           mov      qword ptr [rsp + 0x30], rbp
00000001424fa5a0  e87ba61900           call     0x142694c20
00000001424fa5a5  4c8b5730             mov      r10, qword ptr [rdi + 0x30]
00000001424fa5a9  33db                 xor      ebx, ebx
00000001424fa5ab  458b4e20             mov      r9d, dword ptr [r14 + 0x20]
00000001424fa5af  4533c0               xor      r8d, r8d
00000001424fa5b2  45034e10             add      r9d, dword ptr [r14 + 0x10]
00000001424fa5b6  4532ed               xor      r13b, r13b
00000001424fa5b9  33d2                 xor      edx, edx
00000001424fa5bb  458b5a08             mov      r11d, dword ptr [r10 + 8]
00000001424fa5bf  4585db               test     r11d, r11d
00000001424fa5c2  746a                 je       0x1424fa62e
00000001424fa5c4  498b7228             mov      rsi, qword ptr [r10 + 0x28]
00000001424fa5c8  0f1f840000000000     nop      dword ptr [rax + rax]
00000001424fa5d0  8bc2                 mov      eax, edx
00000001424fa5d2  486bc070             imul     rax, rax, 0x70
00000001424fa5d6  4803c6               add      rax, rsi
00000001424fa5d9  4438682d             cmp      byte ptr [rax + 0x2d], r13b
00000001424fa5dd  7518                 jne      0x1424fa5f7
00000001424fa5df  4c397808             cmp      qword ptr [rax + 8], r15
00000001424fa5e3  7512                 jne      0x1424fa5f7
00000001424fa5e5  4c396010             cmp      qword ptr [rax + 0x10], r12
00000001424fa5e9  750c                 jne      0x1424fa5f7
00000001424fa5eb  44394828             cmp      dword ptr [rax + 0x28], r9d
00000001424fa5ef  732d                 jae      0x1424fa61e
00000001424fa5f1  4438682e             cmp      byte ptr [rax + 0x2e], r13b
00000001424fa5f5  7527                 jne      0x1424fa61e
00000001424fa5f7  4438682e             cmp      byte ptr [rax + 0x2e], r13b
00000001424fa5fb  7518                 jne      0x1424fa615
00000001424fa5fd  498b4a20             mov      rcx, qword ptr [r10 + 0x20]
00000001424fa601  482b4820             sub      rcx, qword ptr [rax + 0x20]
00000001424fa605  493bc8               cmp      rcx, r8
00000001424fa608  7705                 ja       0x1424fa60f
00000001424fa60a  4885db               test     rbx, rbx
00000001424fa60d  7506                 jne      0x1424fa615
00000001424fa60f  4c8bc1               mov      r8, rcx
00000001424fa612  488bd8               mov      rbx, rax
00000001424fa615  ffc2                 inc      edx
00000001424fa617  413bd3               cmp      edx, r11d
00000001424fa61a  72b4                 jb       0x1424fa5d0
00000001424fa61c  eb0b                 jmp      0x1424fa629
00000001424fa61e  4438682e             cmp      byte ptr [rax + 0x2e], r13b
00000001424fa622  488bd8               mov      rbx, rax
00000001424fa625  410f94c5             sete     r13b
00000001424fa629  4885db               test     rbx, rbx
00000001424fa62c  7524                 jne      0x1424fa652
00000001424fa62e  488bcd               mov      rcx, rbp
00000001424fa631  e81aa61900           call     0x142694c50
00000001424fa636  807f1000             cmp      byte ptr [rdi + 0x10], 0
00000001424fa63a  0f85a2030000         jne      0x1424fa9e2
00000001424fa640  488b4f30             mov      rcx, qword ptr [rdi + 0x30]
00000001424fa644  4883c118             add      rcx, 0x18
00000001424fa648  e8f3341a00           call     0x14269db40
00000001424fa64d  e93effffff           jmp      0x1424fa590
00000001424fa652  498b4220             mov      rax, qword ptr [r10 + 0x20]
00000001424fa656  48ffc0               inc      rax
00000001424fa659  49894220             mov      qword ptr [r10 + 0x20], rax
00000001424fa65d  48894320             mov      qword ptr [rbx + 0x20], rax
00000001424fa661  4584ed               test     r13b, r13b
00000001424fa664  742b                 je       0x1424fa691
00000001424fa666  418b5620             mov      edx, dword ptr [r14 + 0x20]
00000001424fa66a  48035318             add      rdx, qword ptr [rbx + 0x18]
00000001424fa66e  458b4610             mov      r8d, dword ptr [r14 + 0x10]
00000001424fa672  498b0e               mov      rcx, qword ptr [r14]
00000001424fa675  e8363ca000           call     0x142efe2b0
00000001424fa67a  418b4610             mov      eax, dword ptr [r14 + 0x10]
00000001424fa67e  488bcd               mov      rcx, rbp
00000001424fa681  41894614             mov      dword ptr [r14 + 0x14], eax
00000001424fa685  e8c6a51900           call     0x142694c50
00000001424fa68a  b001                 mov      al, 1
00000001424fa68c  e95e030000           jmp      0x1424fa9ef
00000001424fa691  4c8bbc24b0000000     mov      r15, qword ptr [rsp + 0xb0]
00000001424fa699  49833f00             cmp      qword ptr [r15], 0
00000001424fa69d  750a                 jne      0x1424fa6a9
00000001424fa69f  33c9                 xor      ecx, ecx
00000001424fa6a1  e84addffff           call     0x1424f83f0
00000001424fa6a6  498907               mov      qword ptr [r15], rax
00000001424fa6a9  488d6f38             lea      rbp, [rdi + 0x38]
00000001424fa6ad  488bcd               mov      rcx, rbp
00000001424fa6b0  e86ba51900           call     0x142694c20
00000001424fa6b5  4d8b0f               mov      r9, qword ptr [r15]
00000001424fa6b8  48b9cd8c55edd7af51ff movabs   rcx, 0xff51afd7ed558ccd
00000001424fa6c2  498bc1               mov      rax, r9
00000001424fa6c5  48c1e821             shr      rax, 0x21
00000001424fa6c9  4933c1               xor      rax, r9
00000001424fa6cc  480fafc1             imul     rax, rcx
00000001424fa6d0  488bc8               mov      rcx, rax
00000001424fa6d3  48c1e921             shr      rcx, 0x21
00000001424fa6d7  4833c8               xor      rcx, rax
00000001424fa6da  48b853ec851afeb9cec4 movabs   rax, 0xc4ceb9fe1a85ec53
00000001424fa6e4  480fafc8             imul     rcx, rax
00000001424fa6e8  8b4768               mov      eax, dword ptr [rdi + 0x68]
00000001424fa6eb  4c8bd1               mov      r10, rcx
00000001424fa6ee  ffc8                 dec      eax
00000001424fa6f0  49c1ea21             shr      r10, 0x21
00000001424fa6f4  4433d1               xor      r10d, ecx
00000001424fa6f7  488b4f48             mov      rcx, qword ptr [rdi + 0x48]
00000001424fa6fb  4423d0               and      r10d, eax
00000001424fa6fe  4885c9               test     rcx, rcx
00000001424fa701  750c                 jne      0x1424fa70f
00000001424fa703  4c8d6f48             lea      r13, [rdi + 0x48]
00000001424fa707  488bf5               mov      rsi, rbp
00000001424fa70a  4c8bfd               mov      r15, rbp
00000001424fa70d  eb53                 jmp      0x1424fa762
00000001424fa70f  428b0c91             mov      ecx, dword ptr [rcx + r10*4]
00000001424fa713  83f9ff               cmp      ecx, -1
00000001424fa716  741f                 je       0x1424fa737
00000001424fa718  4c8b4750             mov      r8, qword ptr [rdi + 0x50]
00000001424fa71c  0f1f4000             nop      dword ptr [rax]
00000001424fa720  8bc1                 mov      eax, ecx
00000001424fa722  4803c0               add      rax, rax
00000001424fa725  4d390cc0             cmp      qword ptr [r8 + rax*8], r9
00000001424fa729  740c                 je       0x1424fa737
00000001424fa72b  488b4758             mov      rax, qword ptr [rdi + 0x58]
00000001424fa72f  8b0c88               mov      ecx, dword ptr [rax + rcx*4]
00000001424fa732  83f9ff               cmp      ecx, -1
00000001424fa735  75e9                 jne      0x1424fa720
00000001424fa737  488d6f38             lea      rbp, [rdi + 0x38]
00000001424fa73b  488d7738             lea      rsi, [rdi + 0x38]
00000001424fa73f  4c8d6f48             lea      r13, [rdi + 0x48]
00000001424fa743  83f9ff               cmp      ecx, -1
00000001424fa746  7416                 je       0x1424fa75e
00000001424fa748  488b4750             mov      rax, qword ptr [rdi + 0x50]
00000001424fa74c  4c8d6748             lea      r12, [rdi + 0x48]
00000001424fa750  4803c9               add      rcx, rcx
00000001424fa753  4c897cc808           mov      qword ptr [rax + rcx*8 + 8], r15
00000001424fa758  4c8d7f38             lea      r15, [rdi + 0x38]
00000001424fa75c  eb42                 jmp      0x1424fa7a0
00000001424fa75e  4c8d7f38             lea      r15, [rdi + 0x38]
00000001424fa762  418bd2               mov      edx, r10d
00000001424fa765  488d4f48             lea      rcx, [rdi + 0x48]
00000001424fa769  4c8d6748             lea      r12, [rdi + 0x48]
00000001424fa76d  e82e20f9ff           call     0x14248c7a0
00000001424fa772  488b8c24b0000000     mov      rcx, qword ptr [rsp + 0xb0]
00000001424fa77a  488b11               mov      rdx, qword ptr [rcx]
00000001424fa77d  488910               mov      qword ptr [rax], rdx
00000001424fa780  48894808             mov      qword ptr [rax + 8], rcx
00000001424fa784  8b5768               mov      edx, dword ptr [rdi + 0x68]
00000001424fa787  39576c               cmp      dword ptr [rdi + 0x6c], edx
00000001424fa78a  7614                 jbe      0x1424fa7a0
00000001424fa78c  03d2                 add      edx, edx
00000001424fa78e  488d4f48             lea      rcx, [rdi + 0x48]
00000001424fa792  e82921f9ff           call     0x14248c8c0
00000001424fa797  498bef               mov      rbp, r15
00000001424fa79a  498bf7               mov      rsi, r15
00000001424fa79d  4d8bec               mov      r13, r12
00000001424fa7a0  488bcd               mov      rcx, rbp
00000001424fa7a3  e8a8a41900           call     0x142694c50
00000001424fa7a8  488b8424b8000000     mov      rax, qword ptr [rsp + 0xb8]
00000001424fa7b0  488d4b38             lea      rcx, [rbx + 0x38]
00000001424fa7b4  4c8b8424b0000000     mov      r8, qword ptr [rsp + 0xb0]
00000001424fa7bc  488d542448           lea      rdx, [rsp + 0x48]
00000001424fa7c1  48895818             mov      qword ptr [rax + 0x18], rbx
00000001424fa7c5  e8c689e8ff           call     0x142383190
00000001424fa7ca  807b2e00             cmp      byte ptr [rbx + 0x2e], 0
00000001424fa7ce  0f85fc000000         jne      0x1424fa8d0
00000001424fa7d4  488b442440           mov      rax, qword ptr [rsp + 0x40]
00000001424fa7d9  488d4b68             lea      rcx, [rbx + 0x68]
00000001424fa7dd  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
00000001424fa7e2  4c897308             mov      qword ptr [rbx + 8], r14
00000001424fa7e6  48894310             mov      qword ptr [rbx + 0x10], rax
00000001424fa7ea  c7432800000000       mov      dword ptr [rbx + 0x28], 0
00000001424fa7f1  c6432c01             mov      byte ptr [rbx + 0x2c], 1
00000001424fa7f5  c6432e01             mov      byte ptr [rbx + 0x2e], 1
00000001424fa7f9  e8d2421a00           call     0x14269ead0
00000001424fa7fe  488b4f30             mov      rcx, qword ptr [rdi + 0x30]
00000001424fa802  4883c110             add      rcx, 0x10
00000001424fa806  e845a41900           call     0x142694c50
00000001424fa80b  4c8b4730             mov      r8, qword ptr [rdi + 0x30]
00000001424fa80f  488d8424b8000000     lea      rax, [rsp + 0xb8]
00000001424fa817  4c8b4b10             mov      r9, qword ptr [rbx + 0x10]
00000001424fa81b  488b5318             mov      rdx, qword ptr [rbx + 0x18]
00000001424fa81f  488b8c24a8000000     mov      rcx, qword ptr [rsp + 0xa8]
00000001424fa827  458b400c             mov      r8d, dword ptr [r8 + 0xc]
00000001424fa82b  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001424fa830  e83b3c1a00           call     0x14269e470
00000001424fa835  85c0                 test     eax, eax
00000001424fa837  752b                 jne      0x1424fa864
00000001424fa839  448b8424b8000000     mov      r8d, dword ptr [rsp + 0xb8]
00000001424fa841  4533c9               xor      r9d, r9d
00000001424fa844  488bd3               mov      rdx, rbx
00000001424fa847  488bcf               mov      rcx, rdi
00000001424fa84a  e8a1050000           call     0x1424fadf0
00000001424fa84f  488b4f30             mov      rcx, qword ptr [rdi + 0x30]
00000001424fa853  4883c110             add      rcx, 0x10
00000001424fa857  e8c4a31900           call     0x142694c20
00000001424fa85c  4c8bf5               mov      r14, rbp
00000001424fa85f  e9b6000000           jmp      0x1424fa91a
00000001424fa864  8bd0                 mov      edx, eax
00000001424fa866  498bce               mov      rcx, r14
00000001424fa869  e802160000           call     0x1424fbe70
00000001424fa86e  41b107               mov      r9b, 7
00000001424fa871  4533c0               xor      r8d, r8d
00000001424fa874  488bd3               mov      rdx, rbx
00000001424fa877  488bcf               mov      rcx, rdi
00000001424fa87a  e871050000           call     0x1424fadf0
00000001424fa87f  488bce               mov      rcx, rsi
00000001424fa882  e899a31900           call     0x142694c20
00000001424fa887  488b8c24b0000000     mov      rcx, qword ptr [rsp + 0xb0]
00000001424fa88f  488d9424b0000000     lea      rdx, [rsp + 0xb0]
00000001424fa897  488b01               mov      rax, qword ptr [rcx]
00000001424fa89a  498bcd               mov      rcx, r13
00000001424fa89d  48898424b0000000     mov      qword ptr [rsp + 0xb0], rax
00000001424fa8a5  e84669ffff           call     0x1424f11f0
00000001424fa8aa  807f1200             cmp      byte ptr [rdi + 0x12], 0
00000001424fa8ae  0f840d010000         je       0x1424fa9c1
00000001424fa8b4  837f6c00             cmp      dword ptr [rdi + 0x6c], 0
00000001424fa8b8  0f8503010000         jne      0x1424fa9c1
00000001424fa8be  488d4f40             lea      rcx, [rdi + 0x40]
00000001424fa8c2  c6471200             mov      byte ptr [rdi + 0x12], 0
00000001424fa8c6  e805321a00           call     0x14269dad0
00000001424fa8cb  e9f1000000           jmp      0x1424fa9c1
00000001424fa8d0  488b4f30             mov      rcx, qword ptr [rdi + 0x30]
00000001424fa8d4  4883c110             add      rcx, 0x10
00000001424fa8d8  e873a31900           call     0x142694c50
00000001424fa8dd  488b8424b8000000     mov      rax, qword ptr [rsp + 0xb8]
00000001424fa8e5  4c8bf5               mov      r14, rbp
00000001424fa8e8  48395818             cmp      qword ptr [rax + 0x18], rbx
00000001424fa8ec  7516                 jne      0x1424fa904
00000001424fa8ee  488d4b68             lea      rcx, [rbx + 0x68]
00000001424fa8f2  e849321a00           call     0x14269db40
00000001424fa8f7  488b8424b8000000     mov      rax, qword ptr [rsp + 0xb8]
00000001424fa8ff  4d8bf7               mov      r14, r15
00000001424fa902  eb03                 jmp      0x1424fa907
00000001424fa904  4c8bfe               mov      r15, rsi
00000001424fa907  80782400             cmp      byte ptr [rax + 0x24], 0
00000001424fa90b  756d                 jne      0x1424fa97a
00000001424fa90d  488b4f30             mov      rcx, qword ptr [rdi + 0x30]
00000001424fa911  4883c110             add      rcx, 0x10
00000001424fa915  e806a31900           call     0x142694c20
00000001424fa91a  488bcd               mov      rcx, rbp
00000001424fa91d  e8fea21900           call     0x142694c20
00000001424fa922  488b8c24b0000000     mov      rcx, qword ptr [rsp + 0xb0]
00000001424fa92a  488d9424b0000000     lea      rdx, [rsp + 0xb0]
00000001424fa932  488b01               mov      rax, qword ptr [rcx]
00000001424fa935  498bcc               mov      rcx, r12
00000001424fa938  48898424b0000000     mov      qword ptr [rsp + 0xb0], rax
00000001424fa940  e8ab68ffff           call     0x1424f11f0
00000001424fa945  807f1200             cmp      byte ptr [rdi + 0x12], 0
00000001424fa949  7416                 je       0x1424fa961
00000001424fa94b  837f6c00             cmp      dword ptr [rdi + 0x6c], 0
00000001424fa94f  498bee               mov      rbp, r14
00000001424fa952  750d                 jne      0x1424fa961
00000001424fa954  488d4f40             lea      rcx, [rdi + 0x40]
00000001424fa958  c6471200             mov      byte ptr [rdi + 0x12], 0
00000001424fa95c  e86f311a00           call     0x14269dad0
00000001424fa961  488bcd               mov      rcx, rbp
00000001424fa964  e8e7a21900           call     0x142694c50
00000001424fa969  488b6c2430           mov      rbp, qword ptr [rsp + 0x30]
00000001424fa96e  488bcd               mov      rcx, rbp
00000001424fa971  e8daa21900           call     0x142694c50
00000001424fa976  b001                 mov      al, 1
00000001424fa978  eb75                 jmp      0x1424fa9ef
00000001424fa97a  488bce               mov      rcx, rsi
00000001424fa97d  e89ea21900           call     0x142694c20
00000001424fa982  488b8c24b0000000     mov      rcx, qword ptr [rsp + 0xb0]
00000001424fa98a  488d9424b0000000     lea      rdx, [rsp + 0xb0]
00000001424fa992  488b01               mov      rax, qword ptr [rcx]
00000001424fa995  498bcd               mov      rcx, r13
00000001424fa998  48898424b0000000     mov      qword ptr [rsp + 0xb0], rax
00000001424fa9a0  e84b68ffff           call     0x1424f11f0
00000001424fa9a5  807f1200             cmp      byte ptr [rdi + 0x12], 0
00000001424fa9a9  7416                 je       0x1424fa9c1
00000001424fa9ab  837f6c00             cmp      dword ptr [rdi + 0x6c], 0
00000001424fa9af  7510                 jne      0x1424fa9c1
00000001424fa9b1  488d4f40             lea      rcx, [rdi + 0x40]
00000001424fa9b5  c6471200             mov      byte ptr [rdi + 0x12], 0
00000001424fa9b9  e812311a00           call     0x14269dad0
00000001424fa9be  498bf7               mov      rsi, r15
00000001424fa9c1  488bce               mov      rcx, rsi
00000001424fa9c4  e887a21900           call     0x142694c50
00000001424fa9c9  488b4f30             mov      rcx, qword ptr [rdi + 0x30]
00000001424fa9cd  4883c110             add      rcx, 0x10
00000001424fa9d1  e84aa21900           call     0x142694c20
00000001424fa9d6  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
00000001424fa9db  e870a21900           call     0x142694c50
00000001424fa9e0  eb0b                 jmp      0x1424fa9ed
00000001424fa9e2  488b8424c0000000     mov      rax, qword ptr [rsp + 0xc0]
00000001424fa9ea  c60001               mov      byte ptr [rax], 1
00000001424fa9ed  32c0                 xor      al, al
00000001424fa9ef  488b9c24a0000000     mov      rbx, qword ptr [rsp + 0xa0]
00000001424fa9f7  4883c460             add      rsp, 0x60
00000001424fa9fb  415f                 pop      r15
00000001424fa9fd  415e                 pop      r14
00000001424fa9ff  415d                 pop      r13
00000001424faa01  415c                 pop      r12
00000001424faa03  5f                   pop      rdi
00000001424faa04  5e                   pop      rsi
00000001424faa05  5d                   pop      rbp
00000001424faa06  c3                   ret      
