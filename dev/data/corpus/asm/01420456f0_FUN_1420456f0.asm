; 0x1420456f0..0x142046517 linear .pdata disassembly
00000001420456f0  4889542410           mov      qword ptr [rsp + 0x10], rdx
00000001420456f5  53                   push     rbx
00000001420456f6  4157                 push     r15
00000001420456f8  4883ec78             sub      rsp, 0x78
00000001420456fc  4c8bc2               mov      r8, rdx
00000001420456ff  488bd9               mov      rbx, rcx
0000000142045702  488b5118             mov      rdx, qword ptr [rcx + 0x18]
0000000142045706  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
000000014204570d  4885c9               test     rcx, rcx
0000000142045710  7410                 je       0x142045722
0000000142045712  4c8bc3               mov      r8, rbx
0000000142045715  e8f6dbfeff           call     0x142033310
000000014204571a  4c8b842498000000     mov      r8, qword ptr [rsp + 0x98]
0000000142045722  48896c2470           mov      qword ptr [rsp + 0x70], rbp
0000000142045727  33c9                 xor      ecx, ecx
0000000142045729  4889742468           mov      qword ptr [rsp + 0x68], rsi
000000014204572e  48897c2460           mov      qword ptr [rsp + 0x60], rdi
0000000142045733  4c89642458           mov      qword ptr [rsp + 0x58], r12
0000000142045738  4c896c2450           mov      qword ptr [rsp + 0x50], r13
000000014204573d  4c89742448           mov      qword ptr [rsp + 0x48], r14
0000000142045742  898c2490000000       mov      dword ptr [rsp + 0x90], ecx
0000000142045749  398bf8020000         cmp      dword ptr [rbx + 0x2f8], ecx
000000014204574f  0f8e2e0c0000         jle      0x142046383
0000000142045755  33d2                 xor      edx, edx
0000000142045757  4889542430           mov      qword ptr [rsp + 0x30], rdx
000000014204575c  0f1f4000             nop      dword ptr [rax]
0000000142045760  488b83f0020000       mov      rax, qword ptr [rbx + 0x2f0]
0000000142045767  488b1402             mov      rdx, qword ptr [rdx + rax]
000000014204576b  4889542428           mov      qword ptr [rsp + 0x28], rdx
0000000142045770  4d85c0               test     r8, r8
0000000142045773  7415                 je       0x14204578a
0000000142045775  488b82a8000000       mov      rax, qword ptr [rdx + 0xa8]
000000014204577c  4885c0               test     rax, rax
000000014204577f  7409                 je       0x14204578a
0000000142045781  493bc0               cmp      rax, r8
0000000142045784  0f85d60b0000         jne      0x142046360
000000014204578a  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142045791  8be8                 mov      ebp, eax
0000000142045793  4883ed01             sub      rbp, 1
0000000142045797  4889ac24a8000000     mov      qword ptr [rsp + 0xa8], rbp
000000014204579f  448d68ff             lea      r13d, [rax - 1]
00000001420457a3  0f88d1050000         js       0x142045d7a
00000001420457a9  488d85a0000000       lea      rax, [rbp + 0xa0]
00000001420457b0  4c8be5               mov      r12, rbp
00000001420457b3  4803c2               add      rax, rdx
00000001420457b6  49c1e404             shl      r12, 4
00000001420457ba  4c8d7520             lea      r14, [rbp + 0x20]
00000001420457be  48898424a0000000     mov      qword ptr [rsp + 0xa0], rax
00000001420457c6  4e8d34b2             lea      r14, [rdx + r14*4]
00000001420457ca  4c03e2               add      r12, rdx
00000001420457cd  4c89742420           mov      qword ptr [rsp + 0x20], r14
00000001420457d2  458b3e               mov      r15d, dword ptr [r14]
00000001420457d5  418bcf               mov      ecx, r15d
00000001420457d8  e823fbc9ff           call     0x141ce5300
00000001420457dd  4885c0               test     rax, rax
00000001420457e0  0f840a040000         je       0x142045bf0
00000001420457e6  80781400             cmp      byte ptr [rax + 0x14], 0
00000001420457ea  0f8400040000         je       0x142045bf0
00000001420457f0  48638378020000       movsxd   rax, dword ptr [rbx + 0x278]
00000001420457f7  33c9                 xor      ecx, ecx
00000001420457f9  85c0                 test     eax, eax
00000001420457fb  7e1b                 jle      0x142045818
00000001420457fd  488bd0               mov      rdx, rax
0000000142045800  488b8370020000       mov      rax, qword ptr [rbx + 0x270]
0000000142045807  443938               cmp      dword ptr [rax], r15d
000000014204580a  745f                 je       0x14204586b
000000014204580c  48ffc1               inc      rcx
000000014204580f  4883c004             add      rax, 4
0000000142045813  483bca               cmp      rcx, rdx
0000000142045816  7cef                 jl       0x142045807
0000000142045818  8b8b2c020000         mov      ecx, dword ptr [rbx + 0x22c]
000000014204581e  8bb328020000         mov      esi, dword ptr [rbx + 0x228]
0000000142045824  03c9                 add      ecx, ecx
0000000142045826  d1f9                 sar      ecx, 1
0000000142045828  ffc6                 inc      esi
000000014204582a  3bf1                 cmp      esi, ecx
000000014204582c  0f8eca000000         jle      0x1420458fc
0000000142045832  85c9                 test     ecx, ecx
0000000142045834  740d                 je       0x142045843
0000000142045836  8bc1                 mov      eax, ecx
0000000142045838  d1f8                 sar      eax, 1
000000014204583a  03c8                 add      ecx, eax
000000014204583c  3bce                 cmp      ecx, esi
000000014204583e  0f4cce               cmovl    ecx, esi
0000000142045841  8bf1                 mov      esi, ecx
0000000142045843  8bd6                 mov      edx, esi
0000000142045845  488d0dccc49b01       lea      rcx, [rip + 0x19bc4cc]
000000014204584c  c1e204               shl      edx, 4
000000014204584f  41b801000000         mov      r8d, 1
0000000142045855  e836dcbdff           call     0x141c23490
000000014204585a  33ff                 xor      edi, edi
000000014204585c  488bc8               mov      rcx, rax
000000014204585f  4885c0               test     rax, rax
0000000142045862  0f45fe               cmovne   edi, esi
0000000142045865  741c                 je       0x142045883
0000000142045867  33f6                 xor      esi, esi
0000000142045869  eb38                 jmp      0x1420458a3
000000014204586b  488b8320020000       mov      rax, qword ptr [rbx + 0x220]
0000000142045872  4803c9               add      rcx, rcx
0000000142045875  410f100424           movups   xmm0, xmmword ptr [r12]
000000014204587a  0f2904c8             movaps   xmmword ptr [rax + rcx*8], xmm0
000000014204587e  e96d030000           jmp      0x142045bf0
0000000142045883  8b832c020000         mov      eax, dword ptr [rbx + 0x22c]
0000000142045889  8bf0                 mov      esi, eax
000000014204588b  488b8b20020000       mov      rcx, qword ptr [rbx + 0x220]
0000000142045892  c1ee1f               shr      esi, 0x1f
0000000142045895  8d3c00               lea      edi, [rax + rax]
0000000142045898  d1ff                 sar      edi, 1
000000014204589a  4885c9               test     rcx, rcx
000000014204589d  0f847a000000         je       0x14204591d
00000001420458a3  8bab28020000         mov      ebp, dword ptr [rbx + 0x228]
00000001420458a9  3bfd                 cmp      edi, ebp
00000001420458ab  488b9320020000       mov      rdx, qword ptr [rbx + 0x220]
00000001420458b2  0f4cef               cmovl    ebp, edi
00000001420458b5  4c63c5               movsxd   r8, ebp
00000001420458b8  49c1e004             shl      r8, 4
00000001420458bc  e8ef89eb00           call     0x142efe2b0
00000001420458c1  83bb2c02000000       cmp      dword ptr [rbx + 0x22c], 0
00000001420458c8  4c8bf0               mov      r14, rax
00000001420458cb  7c13                 jl       0x1420458e0
00000001420458cd  488b9320020000       mov      rdx, qword ptr [rbx + 0x220]
00000001420458d4  488d0d3dc49b01       lea      rcx, [rip + 0x19bc43d]
00000001420458db  e8b02853fe           call     0x140578190
00000001420458e0  0fbaf71f             btr      edi, 0x1f
00000001420458e4  c1e61f               shl      esi, 0x1f
00000001420458e7  0bfe                 or       edi, esi
00000001420458e9  4c89b320020000       mov      qword ptr [rbx + 0x220], r14
00000001420458f0  89bb2c020000         mov      dword ptr [rbx + 0x22c], edi
00000001420458f6  89ab28020000         mov      dword ptr [rbx + 0x228], ebp
00000001420458fc  48638b28020000       movsxd   rcx, dword ptr [rbx + 0x228]
0000000142045903  410f280424           movaps   xmm0, xmmword ptr [r12]
0000000142045908  4803c9               add      rcx, rcx
000000014204590b  488b8320020000       mov      rax, qword ptr [rbx + 0x220]
0000000142045912  660f7f04c8           movdqa   xmmword ptr [rax + rcx*8], xmm0
0000000142045917  ff8328020000         inc      dword ptr [rbx + 0x228]
000000014204591d  8b8b7c020000         mov      ecx, dword ptr [rbx + 0x27c]
0000000142045923  8bb378020000         mov      esi, dword ptr [rbx + 0x278]
0000000142045929  03c9                 add      ecx, ecx
000000014204592b  d1f9                 sar      ecx, 1
000000014204592d  ffc6                 inc      esi
000000014204592f  3bf1                 cmp      esi, ecx
0000000142045931  0f8eb0000000         jle      0x1420459e7
0000000142045937  85c9                 test     ecx, ecx
0000000142045939  740d                 je       0x142045948
000000014204593b  8bc1                 mov      eax, ecx
000000014204593d  d1f8                 sar      eax, 1
000000014204593f  03c8                 add      ecx, eax
0000000142045941  3bce                 cmp      ecx, esi
0000000142045943  0f4cce               cmovl    ecx, esi
0000000142045946  8bf1                 mov      esi, ecx
0000000142045948  8d14b500000000       lea      edx, [rsi*4]
000000014204594f  41b801000000         mov      r8d, 1
0000000142045955  488d0dbcc39b01       lea      rcx, [rip + 0x19bc3bc]
000000014204595c  e82fdbbdff           call     0x141c23490
0000000142045961  33ff                 xor      edi, edi
0000000142045963  488bc8               mov      rcx, rax
0000000142045966  4885c0               test     rax, rax
0000000142045969  0f45fe               cmovne   edi, esi
000000014204596c  7404                 je       0x142045972
000000014204596e  33f6                 xor      esi, esi
0000000142045970  eb1c                 jmp      0x14204598e
0000000142045972  8b837c020000         mov      eax, dword ptr [rbx + 0x27c]
0000000142045978  8bf0                 mov      esi, eax
000000014204597a  488b8b70020000       mov      rcx, qword ptr [rbx + 0x270]
0000000142045981  c1ee1f               shr      esi, 0x1f
0000000142045984  8d3c00               lea      edi, [rax + rax]
0000000142045987  d1ff                 sar      edi, 1
0000000142045989  4885c9               test     rcx, rcx
000000014204598c  7471                 je       0x1420459ff
000000014204598e  8bab78020000         mov      ebp, dword ptr [rbx + 0x278]
0000000142045994  3bfd                 cmp      edi, ebp
0000000142045996  488b9370020000       mov      rdx, qword ptr [rbx + 0x270]
000000014204599d  0f4cef               cmovl    ebp, edi
00000001420459a0  4c63c5               movsxd   r8, ebp
00000001420459a3  49c1e002             shl      r8, 2
00000001420459a7  e80489eb00           call     0x142efe2b0
00000001420459ac  83bb7c02000000       cmp      dword ptr [rbx + 0x27c], 0
00000001420459b3  4c8bf0               mov      r14, rax
00000001420459b6  7c13                 jl       0x1420459cb
00000001420459b8  488b9370020000       mov      rdx, qword ptr [rbx + 0x270]
00000001420459bf  488d0d52c39b01       lea      rcx, [rip + 0x19bc352]
00000001420459c6  e8c52753fe           call     0x140578190
00000001420459cb  0fbaf71f             btr      edi, 0x1f
00000001420459cf  c1e61f               shl      esi, 0x1f
00000001420459d2  0bfe                 or       edi, esi
00000001420459d4  4c89b370020000       mov      qword ptr [rbx + 0x270], r14
00000001420459db  89bb7c020000         mov      dword ptr [rbx + 0x27c], edi
00000001420459e1  89ab78020000         mov      dword ptr [rbx + 0x278], ebp
00000001420459e7  48638b78020000       movsxd   rcx, dword ptr [rbx + 0x278]
00000001420459ee  488b8370020000       mov      rax, qword ptr [rbx + 0x270]
00000001420459f5  44893c88             mov      dword ptr [rax + rcx*4], r15d
00000001420459f9  ff8378020000         inc      dword ptr [rbx + 0x278]
00000001420459ff  8b8b9c020000         mov      ecx, dword ptr [rbx + 0x29c]
0000000142045a05  8bb398020000         mov      esi, dword ptr [rbx + 0x298]
0000000142045a0b  03c9                 add      ecx, ecx
0000000142045a0d  d1f9                 sar      ecx, 1
0000000142045a0f  ffc6                 inc      esi
0000000142045a11  3bf1                 cmp      esi, ecx
0000000142045a13  0f8ea7000000         jle      0x142045ac0
0000000142045a19  85c9                 test     ecx, ecx
0000000142045a1b  740d                 je       0x142045a2a
0000000142045a1d  8bc1                 mov      eax, ecx
0000000142045a1f  d1f8                 sar      eax, 1
0000000142045a21  03c8                 add      ecx, eax
0000000142045a23  3bce                 cmp      ecx, esi
0000000142045a25  0f4cce               cmovl    ecx, esi
0000000142045a28  8bf1                 mov      esi, ecx
0000000142045a2a  41b801000000         mov      r8d, 1
0000000142045a30  488d0de1c29b01       lea      rcx, [rip + 0x19bc2e1]
0000000142045a37  8bd6                 mov      edx, esi
0000000142045a39  e852dabdff           call     0x141c23490
0000000142045a3e  33ff                 xor      edi, edi
0000000142045a40  488bc8               mov      rcx, rax
0000000142045a43  4885c0               test     rax, rax
0000000142045a46  0f45fe               cmovne   edi, esi
0000000142045a49  7404                 je       0x142045a4f
0000000142045a4b  33f6                 xor      esi, esi
0000000142045a4d  eb1c                 jmp      0x142045a6b
0000000142045a4f  8b839c020000         mov      eax, dword ptr [rbx + 0x29c]
0000000142045a55  8bf0                 mov      esi, eax
0000000142045a57  488b8b90020000       mov      rcx, qword ptr [rbx + 0x290]
0000000142045a5e  c1ee1f               shr      esi, 0x1f
0000000142045a61  8d3c00               lea      edi, [rax + rax]
0000000142045a64  d1ff                 sar      edi, 1
0000000142045a66  4885c9               test     rcx, rcx
0000000142045a69  746d                 je       0x142045ad8
0000000142045a6b  8bab98020000         mov      ebp, dword ptr [rbx + 0x298]
0000000142045a71  3bfd                 cmp      edi, ebp
0000000142045a73  488b9390020000       mov      rdx, qword ptr [rbx + 0x290]
0000000142045a7a  0f4cef               cmovl    ebp, edi
0000000142045a7d  4c63c5               movsxd   r8, ebp
0000000142045a80  e82b88eb00           call     0x142efe2b0
0000000142045a85  83bb9c02000000       cmp      dword ptr [rbx + 0x29c], 0
0000000142045a8c  4c8bf0               mov      r14, rax
0000000142045a8f  7c13                 jl       0x142045aa4
0000000142045a91  488b9390020000       mov      rdx, qword ptr [rbx + 0x290]
0000000142045a98  488d0d79c29b01       lea      rcx, [rip + 0x19bc279]
0000000142045a9f  e8ec2653fe           call     0x140578190
0000000142045aa4  0fbaf71f             btr      edi, 0x1f
0000000142045aa8  c1e61f               shl      esi, 0x1f
0000000142045aab  0bfe                 or       edi, esi
0000000142045aad  4c89b390020000       mov      qword ptr [rbx + 0x290], r14
0000000142045ab4  89bb9c020000         mov      dword ptr [rbx + 0x29c], edi
0000000142045aba  89ab98020000         mov      dword ptr [rbx + 0x298], ebp
0000000142045ac0  48638b98020000       movsxd   rcx, dword ptr [rbx + 0x298]
0000000142045ac7  488b8390020000       mov      rax, qword ptr [rbx + 0x290]
0000000142045ace  c6040105             mov      byte ptr [rcx + rax], 5
0000000142045ad2  ff8398020000         inc      dword ptr [rbx + 0x298]
0000000142045ad8  8b93b0020000         mov      edx, dword ptr [rbx + 0x2b0]
0000000142045ade  488d8ba8020000       lea      rcx, [rbx + 0x2a8]
0000000142045ae5  ffc2                 inc      edx
0000000142045ae7  e8342651fe           call     0x140558120
0000000142045aec  84c0                 test     al, al
0000000142045aee  741c                 je       0x142045b0c
0000000142045af0  48638bb0020000       movsxd   rcx, dword ptr [rbx + 0x2b0]
0000000142045af7  488b83a8020000       mov      rax, qword ptr [rbx + 0x2a8]
0000000142045afe  48c704c800000000     mov      qword ptr [rax + rcx*8], 0
0000000142045b06  ff83b0020000         inc      dword ptr [rbx + 0x2b0]
0000000142045b0c  8b8be4020000         mov      ecx, dword ptr [rbx + 0x2e4]
0000000142045b12  8bb3e0020000         mov      esi, dword ptr [rbx + 0x2e0]
0000000142045b18  03c9                 add      ecx, ecx
0000000142045b1a  d1f9                 sar      ecx, 1
0000000142045b1c  ffc6                 inc      esi
0000000142045b1e  3bf1                 cmp      esi, ecx
0000000142045b20  0f8ea5000000         jle      0x142045bcb
0000000142045b26  85c9                 test     ecx, ecx
0000000142045b28  740d                 je       0x142045b37
0000000142045b2a  8bc1                 mov      eax, ecx
0000000142045b2c  d1f8                 sar      eax, 1
0000000142045b2e  03c8                 add      ecx, eax
0000000142045b30  3bce                 cmp      ecx, esi
0000000142045b32  0f4cce               cmovl    ecx, esi
0000000142045b35  8bf1                 mov      esi, ecx
0000000142045b37  41b801000000         mov      r8d, 1
0000000142045b3d  488d0dd4c19b01       lea      rcx, [rip + 0x19bc1d4]
0000000142045b44  8bd6                 mov      edx, esi
0000000142045b46  e845d9bdff           call     0x141c23490
0000000142045b4b  33ff                 xor      edi, edi
0000000142045b4d  4885c0               test     rax, rax
0000000142045b50  0f45fe               cmovne   edi, esi
0000000142045b53  7404                 je       0x142045b59
0000000142045b55  33f6                 xor      esi, esi
0000000142045b57  eb1a                 jmp      0x142045b73
0000000142045b59  8bb3e4020000         mov      esi, dword ptr [rbx + 0x2e4]
0000000142045b5f  488b83d8020000       mov      rax, qword ptr [rbx + 0x2d8]
0000000142045b66  8d3c36               lea      edi, [rsi + rsi]
0000000142045b69  c1ee1f               shr      esi, 0x1f
0000000142045b6c  d1ff                 sar      edi, 1
0000000142045b6e  4885c0               test     rax, rax
0000000142045b71  7470                 je       0x142045be3
0000000142045b73  8babe0020000         mov      ebp, dword ptr [rbx + 0x2e0]
0000000142045b79  488bc8               mov      rcx, rax
0000000142045b7c  488b93d8020000       mov      rdx, qword ptr [rbx + 0x2d8]
0000000142045b83  3bfd                 cmp      edi, ebp
0000000142045b85  0f4cef               cmovl    ebp, edi
0000000142045b88  4c63c5               movsxd   r8, ebp
0000000142045b8b  e82087eb00           call     0x142efe2b0
0000000142045b90  83bbe402000000       cmp      dword ptr [rbx + 0x2e4], 0
0000000142045b97  4c8bf0               mov      r14, rax
0000000142045b9a  7c13                 jl       0x142045baf
0000000142045b9c  488b93d8020000       mov      rdx, qword ptr [rbx + 0x2d8]
0000000142045ba3  488d0d6ec19b01       lea      rcx, [rip + 0x19bc16e]
0000000142045baa  e8e12553fe           call     0x140578190
0000000142045baf  0fbaf71f             btr      edi, 0x1f
0000000142045bb3  c1e61f               shl      esi, 0x1f
0000000142045bb6  0bfe                 or       edi, esi
0000000142045bb8  4c89b3d8020000       mov      qword ptr [rbx + 0x2d8], r14
0000000142045bbf  89bbe4020000         mov      dword ptr [rbx + 0x2e4], edi
0000000142045bc5  89abe0020000         mov      dword ptr [rbx + 0x2e0], ebp
0000000142045bcb  48638be0020000       movsxd   rcx, dword ptr [rbx + 0x2e0]
0000000142045bd2  488b83d8020000       mov      rax, qword ptr [rbx + 0x2d8]
0000000142045bd9  c6040100             mov      byte ptr [rcx + rax], 0
0000000142045bdd  ff83e0020000         inc      dword ptr [rbx + 0x2e0]
0000000142045be3  488bac24a8000000     mov      rbp, qword ptr [rsp + 0xa8]
0000000142045beb  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
0000000142045bf0  488d8310030000       lea      rax, [rbx + 0x310]
0000000142045bf7  4c8bc8               mov      r9, rax
0000000142045bfa  4885c0               test     rax, rax
0000000142045bfd  0f84a2000000         je       0x142045ca5
0000000142045c03  418bff               mov      edi, r15d
0000000142045c06  83e70f               and      edi, 0xf
0000000142045c09  0f1f8000000000       nop      dword ptr [rax]
0000000142045c10  410fb68c3980020000   movzx    ecx, byte ptr [r9 + rdi + 0x280]
0000000142045c19  4533c0               xor      r8d, r8d
0000000142045c1c  4533db               xor      r11d, r11d
0000000142045c1f  84c9                 test     cl, cl
0000000142045c21  7472                 je       0x142045c95
0000000142045c23  488d34fd00000000     lea      rsi, [rdi*8]
0000000142045c2b  498d14b1             lea      rdx, [r9 + rsi*4]
0000000142045c2f  90                   nop      
0000000142045c30  0fb6c1               movzx    eax, cl
0000000142045c33  44393a               cmp      dword ptr [rdx], r15d
0000000142045c36  7548                 jne      0x142045c80
0000000142045c38  440fb6d1             movzx    r10d, cl
0000000142045c3c  418d42ff             lea      eax, [r10 - 1]
0000000142045c40  443bc0               cmp      r8d, eax
0000000142045c43  7d2a                 jge      0x142045c6f
0000000142045c45  4a8d0416             lea      rax, [rsi + r10]
0000000142045c49  418b4481fc           mov      eax, dword ptr [r9 + rax*4 - 4]
0000000142045c4e  4b8d0c0b             lea      rcx, [r11 + r9]
0000000142045c52  8902                 mov      dword ptr [rdx], eax
0000000142045c54  410fb6843980020000   movzx    eax, byte ptr [r9 + rdi + 0x280]
0000000142045c5d  4903c1               add      rax, r9
0000000142045c60  0fb684f8ff010000     movzx    eax, byte ptr [rax + rdi*8 + 0x1ff]
0000000142045c68  8884f900020000       mov      byte ptr [rcx + rdi*8 + 0x200], al
0000000142045c6f  41fe8c3980020000     dec      byte ptr [r9 + rdi + 0x280]
0000000142045c77  410fb6843980020000   movzx    eax, byte ptr [r9 + rdi + 0x280]
0000000142045c80  0fb6c8               movzx    ecx, al
0000000142045c83  41ffc0               inc      r8d
0000000142045c86  0fb6c0               movzx    eax, al
0000000142045c89  49ffc3               inc      r11
0000000142045c8c  4883c204             add      rdx, 4
0000000142045c90  443bc0               cmp      r8d, eax
0000000142045c93  7c9b                 jl       0x142045c30
0000000142045c95  4d8b8990020000       mov      r9, qword ptr [r9 + 0x290]
0000000142045c9c  4d85c9               test     r9, r9
0000000142045c9f  0f856bffffff         jne      0x142045c10
0000000142045ca5  488b542428           mov      rdx, qword ptr [rsp + 0x28]
0000000142045caa  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142045cb1  443be8               cmp      r13d, eax
0000000142045cb4  734e                 jae      0x142045d04
0000000142045cb6  fec8                 dec      al
0000000142045cb8  0fb6c8               movzx    ecx, al
0000000142045cbb  888ab0000000         mov      byte ptr [rdx + 0xb0], cl
0000000142045cc1  443be9               cmp      r13d, ecx
0000000142045cc4  0f8484000000         je       0x142045d4e
0000000142045cca  8bc1                 mov      eax, ecx
0000000142045ccc  4803c0               add      rax, rax
0000000142045ccf  0f1004c2             movups   xmm0, xmmword ptr [rdx + rax*8]
0000000142045cd3  410f110424           movups   xmmword ptr [r12], xmm0
0000000142045cd8  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142045cdf  8b8c8280000000       mov      ecx, dword ptr [rdx + rax*4 + 0x80]
0000000142045ce6  41890e               mov      dword ptr [r14], ecx
0000000142045ce9  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142045cf0  0fb68c10a0000000     movzx    ecx, byte ptr [rax + rdx + 0xa0]
0000000142045cf8  488b8424a0000000     mov      rax, qword ptr [rsp + 0xa0]
0000000142045d00  8808                 mov      byte ptr [rax], cl
0000000142045d02  eb4a                 jmp      0x142045d4e
0000000142045d04  0fb682b1000000       movzx    eax, byte ptr [rdx + 0xb1]
0000000142045d0b  443be8               cmp      r13d, eax
0000000142045d0e  723e                 jb       0x142045d4e
0000000142045d10  7436                 je       0x142045d48
0000000142045d12  4803c0               add      rax, rax
0000000142045d15  0f1004c2             movups   xmm0, xmmword ptr [rdx + rax*8]
0000000142045d19  410f110424           movups   xmmword ptr [r12], xmm0
0000000142045d1e  0fb682b1000000       movzx    eax, byte ptr [rdx + 0xb1]
0000000142045d25  8b8c8280000000       mov      ecx, dword ptr [rdx + rax*4 + 0x80]
0000000142045d2c  41890e               mov      dword ptr [r14], ecx
0000000142045d2f  0fb682b1000000       movzx    eax, byte ptr [rdx + 0xb1]
0000000142045d36  0fb68c10a0000000     movzx    ecx, byte ptr [rax + rdx + 0xa0]
0000000142045d3e  488b8424a0000000     mov      rax, qword ptr [rsp + 0xa0]
0000000142045d46  8808                 mov      byte ptr [rax], cl
0000000142045d48  fe82b1000000         inc      byte ptr [rdx + 0xb1]
0000000142045d4e  48ff8c24a0000000     dec      qword ptr [rsp + 0xa0]
0000000142045d56  48ffcd               dec      rbp
0000000142045d59  4983ee04             sub      r14, 4
0000000142045d5d  4889ac24a8000000     mov      qword ptr [rsp + 0xa8], rbp
0000000142045d65  41ffcd               dec      r13d
0000000142045d68  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000142045d6d  4983ec10             sub      r12, 0x10
0000000142045d71  4885ed               test     rbp, rbp
0000000142045d74  0f8958faffff         jns      0x1420457d2
0000000142045d7a  440fb6a2b1000000     movzx    r12d, byte ptr [rdx + 0xb1]
0000000142045d82  4183fc08             cmp      r12d, 8
0000000142045d86  0f83ba050000         jae      0x142046346
0000000142045d8c  4d8db424a0000000     lea      r14, [r12 + 0xa0]
0000000142045d94  458bec               mov      r13d, r12d
0000000142045d97  4c03f2               add      r14, rdx
0000000142045d9a  49c1e504             shl      r13, 4
0000000142045d9e  498d6c2420           lea      rbp, [r12 + 0x20]
0000000142045da3  4c89b424a8000000     mov      qword ptr [rsp + 0xa8], r14
0000000142045dab  488d2caa             lea      rbp, [rdx + rbp*4]
0000000142045daf  4c03ea               add      r13, rdx
0000000142045db2  4889ac24a0000000     mov      qword ptr [rsp + 0xa0], rbp
0000000142045dba  660f1f440000         nop      word ptr [rax + rax]
0000000142045dc0  41803e02             cmp      byte ptr [r14], 2
0000000142045dc4  448b7d00             mov      r15d, dword ptr [rbp]
0000000142045dc8  0f8450050000         je       0x14204631e
0000000142045dce  418bcf               mov      ecx, r15d
0000000142045dd1  e82af5c9ff           call     0x141ce5300
0000000142045dd6  4885c0               test     rax, rax
0000000142045dd9  0f84f9030000         je       0x1420461d8
0000000142045ddf  80781400             cmp      byte ptr [rax + 0x14], 0
0000000142045de3  0f84ef030000         je       0x1420461d8
0000000142045de9  48638378020000       movsxd   rax, dword ptr [rbx + 0x278]
0000000142045df0  33c9                 xor      ecx, ecx
0000000142045df2  85c0                 test     eax, eax
0000000142045df4  7e1b                 jle      0x142045e11
0000000142045df6  488bd0               mov      rdx, rax
0000000142045df9  488b8370020000       mov      rax, qword ptr [rbx + 0x270]
0000000142045e00  443938               cmp      dword ptr [rax], r15d
0000000142045e03  745c                 je       0x142045e61
0000000142045e05  48ffc1               inc      rcx
0000000142045e08  4883c004             add      rax, 4
0000000142045e0c  483bca               cmp      rcx, rdx
0000000142045e0f  7cef                 jl       0x142045e00
0000000142045e11  8b8b2c020000         mov      ecx, dword ptr [rbx + 0x22c]
0000000142045e17  8bb328020000         mov      esi, dword ptr [rbx + 0x228]
0000000142045e1d  03c9                 add      ecx, ecx
0000000142045e1f  d1f9                 sar      ecx, 1
0000000142045e21  ffc6                 inc      esi
0000000142045e23  3bf1                 cmp      esi, ecx
0000000142045e25  0f8ec4000000         jle      0x142045eef
0000000142045e2b  85c9                 test     ecx, ecx
0000000142045e2d  740d                 je       0x142045e3c
0000000142045e2f  8bc1                 mov      eax, ecx
0000000142045e31  d1f8                 sar      eax, 1
0000000142045e33  03c8                 add      ecx, eax
0000000142045e35  3bce                 cmp      ecx, esi
0000000142045e37  0f4cce               cmovl    ecx, esi
0000000142045e3a  8bf1                 mov      esi, ecx
0000000142045e3c  8bd6                 mov      edx, esi
0000000142045e3e  488d0dd3be9b01       lea      rcx, [rip + 0x19bbed3]
0000000142045e45  c1e204               shl      edx, 4
0000000142045e48  41b801000000         mov      r8d, 1
0000000142045e4e  e83dd6bdff           call     0x141c23490
0000000142045e53  33ff                 xor      edi, edi
0000000142045e55  4885c0               test     rax, rax
0000000142045e58  0f45fe               cmovne   edi, esi
0000000142045e5b  741c                 je       0x142045e79
0000000142045e5d  33f6                 xor      esi, esi
0000000142045e5f  eb32                 jmp      0x142045e93
0000000142045e61  488b8320020000       mov      rax, qword ptr [rbx + 0x220]
0000000142045e68  4803c9               add      rcx, rcx
0000000142045e6b  410f104500           movups   xmm0, xmmword ptr [r13]
0000000142045e70  0f2904c8             movaps   xmmword ptr [rax + rcx*8], xmm0
0000000142045e74  e95f030000           jmp      0x1420461d8
0000000142045e79  8bb32c020000         mov      esi, dword ptr [rbx + 0x22c]
0000000142045e7f  488b8320020000       mov      rax, qword ptr [rbx + 0x220]
0000000142045e86  8d3c36               lea      edi, [rsi + rsi]
0000000142045e89  c1ee1f               shr      esi, 0x1f
0000000142045e8c  d1ff                 sar      edi, 1
0000000142045e8e  4885c0               test     rax, rax
0000000142045e91  747d                 je       0x142045f10
0000000142045e93  8bab28020000         mov      ebp, dword ptr [rbx + 0x228]
0000000142045e99  488bc8               mov      rcx, rax
0000000142045e9c  488b9320020000       mov      rdx, qword ptr [rbx + 0x220]
0000000142045ea3  3bfd                 cmp      edi, ebp
0000000142045ea5  0f4cef               cmovl    ebp, edi
0000000142045ea8  4c63c5               movsxd   r8, ebp
0000000142045eab  49c1e004             shl      r8, 4
0000000142045eaf  e8fc83eb00           call     0x142efe2b0
0000000142045eb4  83bb2c02000000       cmp      dword ptr [rbx + 0x22c], 0
0000000142045ebb  4c8bf0               mov      r14, rax
0000000142045ebe  7c13                 jl       0x142045ed3
0000000142045ec0  488b9320020000       mov      rdx, qword ptr [rbx + 0x220]
0000000142045ec7  488d0d4abe9b01       lea      rcx, [rip + 0x19bbe4a]
0000000142045ece  e8bd2253fe           call     0x140578190
0000000142045ed3  0fbaf71f             btr      edi, 0x1f
0000000142045ed7  c1e61f               shl      esi, 0x1f
0000000142045eda  0bfe                 or       edi, esi
0000000142045edc  4c89b320020000       mov      qword ptr [rbx + 0x220], r14
0000000142045ee3  89bb2c020000         mov      dword ptr [rbx + 0x22c], edi
0000000142045ee9  89ab28020000         mov      dword ptr [rbx + 0x228], ebp
0000000142045eef  48638b28020000       movsxd   rcx, dword ptr [rbx + 0x228]
0000000142045ef6  410f284500           movaps   xmm0, xmmword ptr [r13]
0000000142045efb  4803c9               add      rcx, rcx
0000000142045efe  488b8320020000       mov      rax, qword ptr [rbx + 0x220]
0000000142045f05  660f7f04c8           movdqa   xmmword ptr [rax + rcx*8], xmm0
0000000142045f0a  ff8328020000         inc      dword ptr [rbx + 0x228]
0000000142045f10  8b8b7c020000         mov      ecx, dword ptr [rbx + 0x27c]
0000000142045f16  8bb378020000         mov      esi, dword ptr [rbx + 0x278]
0000000142045f1c  03c9                 add      ecx, ecx
0000000142045f1e  d1f9                 sar      ecx, 1
0000000142045f20  ffc6                 inc      esi
0000000142045f22  3bf1                 cmp      esi, ecx
0000000142045f24  0f8eae000000         jle      0x142045fd8
0000000142045f2a  85c9                 test     ecx, ecx
0000000142045f2c  740d                 je       0x142045f3b
0000000142045f2e  8bc1                 mov      eax, ecx
0000000142045f30  d1f8                 sar      eax, 1
0000000142045f32  03c8                 add      ecx, eax
0000000142045f34  3bce                 cmp      ecx, esi
0000000142045f36  0f4cce               cmovl    ecx, esi
0000000142045f39  8bf1                 mov      esi, ecx
0000000142045f3b  8d14b500000000       lea      edx, [rsi*4]
0000000142045f42  41b801000000         mov      r8d, 1
0000000142045f48  488d0dc9bd9b01       lea      rcx, [rip + 0x19bbdc9]
0000000142045f4f  e83cd5bdff           call     0x141c23490
0000000142045f54  33ff                 xor      edi, edi
0000000142045f56  4885c0               test     rax, rax
0000000142045f59  0f45fe               cmovne   edi, esi
0000000142045f5c  7404                 je       0x142045f62
0000000142045f5e  33f6                 xor      esi, esi
0000000142045f60  eb1a                 jmp      0x142045f7c
0000000142045f62  8bb37c020000         mov      esi, dword ptr [rbx + 0x27c]
0000000142045f68  488b8370020000       mov      rax, qword ptr [rbx + 0x270]
0000000142045f6f  8d3c36               lea      edi, [rsi + rsi]
0000000142045f72  c1ee1f               shr      esi, 0x1f
0000000142045f75  d1ff                 sar      edi, 1
0000000142045f77  4885c0               test     rax, rax
0000000142045f7a  7474                 je       0x142045ff0
0000000142045f7c  8bab78020000         mov      ebp, dword ptr [rbx + 0x278]
0000000142045f82  488bc8               mov      rcx, rax
0000000142045f85  488b9370020000       mov      rdx, qword ptr [rbx + 0x270]
0000000142045f8c  3bfd                 cmp      edi, ebp
0000000142045f8e  0f4cef               cmovl    ebp, edi
0000000142045f91  4c63c5               movsxd   r8, ebp
0000000142045f94  49c1e002             shl      r8, 2
0000000142045f98  e81383eb00           call     0x142efe2b0
0000000142045f9d  83bb7c02000000       cmp      dword ptr [rbx + 0x27c], 0
0000000142045fa4  4c8bf0               mov      r14, rax
0000000142045fa7  7c13                 jl       0x142045fbc
0000000142045fa9  488b9370020000       mov      rdx, qword ptr [rbx + 0x270]
0000000142045fb0  488d0d61bd9b01       lea      rcx, [rip + 0x19bbd61]
0000000142045fb7  e8d42153fe           call     0x140578190
0000000142045fbc  0fbaf71f             btr      edi, 0x1f
0000000142045fc0  c1e61f               shl      esi, 0x1f
0000000142045fc3  0bfe                 or       edi, esi
0000000142045fc5  4c89b370020000       mov      qword ptr [rbx + 0x270], r14
0000000142045fcc  89bb7c020000         mov      dword ptr [rbx + 0x27c], edi
0000000142045fd2  89ab78020000         mov      dword ptr [rbx + 0x278], ebp
0000000142045fd8  48638b78020000       movsxd   rcx, dword ptr [rbx + 0x278]
0000000142045fdf  488b8370020000       mov      rax, qword ptr [rbx + 0x270]
0000000142045fe6  44893c88             mov      dword ptr [rax + rcx*4], r15d
0000000142045fea  ff8378020000         inc      dword ptr [rbx + 0x278]
0000000142045ff0  8b8b9c020000         mov      ecx, dword ptr [rbx + 0x29c]
0000000142045ff6  8bb398020000         mov      esi, dword ptr [rbx + 0x298]
0000000142045ffc  03c9                 add      ecx, ecx
0000000142045ffe  d1f9                 sar      ecx, 1
0000000142046000  ffc6                 inc      esi
0000000142046002  3bf1                 cmp      esi, ecx
0000000142046004  0f8ea5000000         jle      0x1420460af
000000014204600a  85c9                 test     ecx, ecx
000000014204600c  740d                 je       0x14204601b
000000014204600e  8bc1                 mov      eax, ecx
0000000142046010  d1f8                 sar      eax, 1
0000000142046012  03c8                 add      ecx, eax
0000000142046014  3bce                 cmp      ecx, esi
0000000142046016  0f4cce               cmovl    ecx, esi
0000000142046019  8bf1                 mov      esi, ecx
000000014204601b  41b801000000         mov      r8d, 1
0000000142046021  488d0df0bc9b01       lea      rcx, [rip + 0x19bbcf0]
0000000142046028  8bd6                 mov      edx, esi
000000014204602a  e861d4bdff           call     0x141c23490
000000014204602f  33ff                 xor      edi, edi
0000000142046031  4885c0               test     rax, rax
0000000142046034  0f45fe               cmovne   edi, esi
0000000142046037  7404                 je       0x14204603d
0000000142046039  33f6                 xor      esi, esi
000000014204603b  eb1a                 jmp      0x142046057
000000014204603d  8bb39c020000         mov      esi, dword ptr [rbx + 0x29c]
0000000142046043  488b8390020000       mov      rax, qword ptr [rbx + 0x290]
000000014204604a  8d3c36               lea      edi, [rsi + rsi]
000000014204604d  c1ee1f               shr      esi, 0x1f
0000000142046050  d1ff                 sar      edi, 1
0000000142046052  4885c0               test     rax, rax
0000000142046055  7470                 je       0x1420460c7
0000000142046057  8bab98020000         mov      ebp, dword ptr [rbx + 0x298]
000000014204605d  488bc8               mov      rcx, rax
0000000142046060  488b9390020000       mov      rdx, qword ptr [rbx + 0x290]
0000000142046067  3bfd                 cmp      edi, ebp
0000000142046069  0f4cef               cmovl    ebp, edi
000000014204606c  4c63c5               movsxd   r8, ebp
000000014204606f  e83c82eb00           call     0x142efe2b0
0000000142046074  83bb9c02000000       cmp      dword ptr [rbx + 0x29c], 0
000000014204607b  4c8bf0               mov      r14, rax
000000014204607e  7c13                 jl       0x142046093
0000000142046080  488b9390020000       mov      rdx, qword ptr [rbx + 0x290]
0000000142046087  488d0d8abc9b01       lea      rcx, [rip + 0x19bbc8a]
000000014204608e  e8fd2053fe           call     0x140578190
0000000142046093  0fbaf71f             btr      edi, 0x1f
0000000142046097  c1e61f               shl      esi, 0x1f
000000014204609a  0bfe                 or       edi, esi
000000014204609c  4c89b390020000       mov      qword ptr [rbx + 0x290], r14
00000001420460a3  89bb9c020000         mov      dword ptr [rbx + 0x29c], edi
00000001420460a9  89ab98020000         mov      dword ptr [rbx + 0x298], ebp
00000001420460af  48638b98020000       movsxd   rcx, dword ptr [rbx + 0x298]
00000001420460b6  488b8390020000       mov      rax, qword ptr [rbx + 0x290]
00000001420460bd  c6040105             mov      byte ptr [rcx + rax], 5
00000001420460c1  ff8398020000         inc      dword ptr [rbx + 0x298]
00000001420460c7  488dbba8020000       lea      rdi, [rbx + 0x2a8]
00000001420460ce  8b5708               mov      edx, dword ptr [rdi + 8]
00000001420460d1  488bcf               mov      rcx, rdi
00000001420460d4  ffc2                 inc      edx
00000001420460d6  e8452051fe           call     0x140558120
00000001420460db  84c0                 test     al, al
00000001420460dd  7412                 je       0x1420460f1
00000001420460df  48634f08             movsxd   rcx, dword ptr [rdi + 8]
00000001420460e3  488b07               mov      rax, qword ptr [rdi]
00000001420460e6  48c704c800000000     mov      qword ptr [rax + rcx*8], 0
00000001420460ee  ff4708               inc      dword ptr [rdi + 8]
00000001420460f1  8b8be4020000         mov      ecx, dword ptr [rbx + 0x2e4]
00000001420460f7  8bb3e0020000         mov      esi, dword ptr [rbx + 0x2e0]
00000001420460fd  03c9                 add      ecx, ecx
00000001420460ff  d1f9                 sar      ecx, 1
0000000142046101  ffc6                 inc      esi
0000000142046103  3bf1                 cmp      esi, ecx
0000000142046105  0f8ea5000000         jle      0x1420461b0
000000014204610b  85c9                 test     ecx, ecx
000000014204610d  740d                 je       0x14204611c
000000014204610f  8bc1                 mov      eax, ecx
0000000142046111  d1f8                 sar      eax, 1
0000000142046113  03c8                 add      ecx, eax
0000000142046115  3bce                 cmp      ecx, esi
0000000142046117  0f4cce               cmovl    ecx, esi
000000014204611a  8bf1                 mov      esi, ecx
000000014204611c  41b801000000         mov      r8d, 1
0000000142046122  488d0defbb9b01       lea      rcx, [rip + 0x19bbbef]
0000000142046129  8bd6                 mov      edx, esi
000000014204612b  e860d3bdff           call     0x141c23490
0000000142046130  33ff                 xor      edi, edi
0000000142046132  4885c0               test     rax, rax
0000000142046135  0f45fe               cmovne   edi, esi
0000000142046138  7404                 je       0x14204613e
000000014204613a  33f6                 xor      esi, esi
000000014204613c  eb1a                 jmp      0x142046158
000000014204613e  8bb3e4020000         mov      esi, dword ptr [rbx + 0x2e4]
0000000142046144  488b83d8020000       mov      rax, qword ptr [rbx + 0x2d8]
000000014204614b  8d3c36               lea      edi, [rsi + rsi]
000000014204614e  c1ee1f               shr      esi, 0x1f
0000000142046151  d1ff                 sar      edi, 1
0000000142046153  4885c0               test     rax, rax
0000000142046156  7470                 je       0x1420461c8
0000000142046158  8babe0020000         mov      ebp, dword ptr [rbx + 0x2e0]
000000014204615e  488bc8               mov      rcx, rax
0000000142046161  488b93d8020000       mov      rdx, qword ptr [rbx + 0x2d8]
0000000142046168  3bfd                 cmp      edi, ebp
000000014204616a  0f4cef               cmovl    ebp, edi
000000014204616d  4c63c5               movsxd   r8, ebp
0000000142046170  e83b81eb00           call     0x142efe2b0
0000000142046175  83bbe402000000       cmp      dword ptr [rbx + 0x2e4], 0
000000014204617c  4c8bf0               mov      r14, rax
000000014204617f  7c13                 jl       0x142046194
0000000142046181  488b93d8020000       mov      rdx, qword ptr [rbx + 0x2d8]
0000000142046188  488d0d89bb9b01       lea      rcx, [rip + 0x19bbb89]
000000014204618f  e8fc1f53fe           call     0x140578190
0000000142046194  0fbaf71f             btr      edi, 0x1f
0000000142046198  c1e61f               shl      esi, 0x1f
000000014204619b  0bfe                 or       edi, esi
000000014204619d  4c89b3d8020000       mov      qword ptr [rbx + 0x2d8], r14
00000001420461a4  89bbe4020000         mov      dword ptr [rbx + 0x2e4], edi
00000001420461aa  89abe0020000         mov      dword ptr [rbx + 0x2e0], ebp
00000001420461b0  48638be0020000       movsxd   rcx, dword ptr [rbx + 0x2e0]
00000001420461b7  488b83d8020000       mov      rax, qword ptr [rbx + 0x2d8]
00000001420461be  c6040100             mov      byte ptr [rcx + rax], 0
00000001420461c2  ff83e0020000         inc      dword ptr [rbx + 0x2e0]
00000001420461c8  488bac24a0000000     mov      rbp, qword ptr [rsp + 0xa0]
00000001420461d0  4c8bb424a8000000     mov      r14, qword ptr [rsp + 0xa8]
00000001420461d8  4c8d9310030000       lea      r10, [rbx + 0x310]
00000001420461df  4d85d2               test     r10, r10
00000001420461e2  0f849f000000         je       0x142046287
00000001420461e8  418bff               mov      edi, r15d
00000001420461eb  83e70f               and      edi, 0xf
00000001420461ee  6690                 nop      
00000001420461f0  420fb6941780020000   movzx    edx, byte ptr [rdi + r10 + 0x280]
00000001420461f9  4533c9               xor      r9d, r9d
00000001420461fc  4533db               xor      r11d, r11d
00000001420461ff  84d2                 test     dl, dl
0000000142046201  7474                 je       0x142046277
0000000142046203  488d34fd00000000     lea      rsi, [rdi*8]
000000014204620b  4d8d04b2             lea      r8, [r10 + rsi*4]
000000014204620f  90                   nop      
0000000142046210  0fb6c2               movzx    eax, dl
0000000142046213  453938               cmp      dword ptr [r8], r15d
0000000142046216  754a                 jne      0x142046262
0000000142046218  0fb6ca               movzx    ecx, dl
000000014204621b  8d41ff               lea      eax, [rcx - 1]
000000014204621e  443bc8               cmp      r9d, eax
0000000142046221  7d2e                 jge      0x142046251
0000000142046223  488d040e             lea      rax, [rsi + rcx]
0000000142046227  418b4482fc           mov      eax, dword ptr [r10 + rax*4 - 4]
000000014204622c  418900               mov      dword ptr [r8], eax
000000014204622f  488d04fd00020000     lea      rax, [rdi*8 + 0x200]
0000000142046237  420fb6941780020000   movzx    edx, byte ptr [rdi + r10 + 0x280]
0000000142046240  498d0c03             lea      rcx, [r11 + rax]
0000000142046244  4803d0               add      rdx, rax
0000000142046247  420fb64412ff         movzx    eax, byte ptr [rdx + r10 - 1]
000000014204624d  42880411             mov      byte ptr [rcx + r10], al
0000000142046251  42fe8c1780020000     dec      byte ptr [rdi + r10 + 0x280]
0000000142046259  420fb6841780020000   movzx    eax, byte ptr [rdi + r10 + 0x280]
0000000142046262  41ffc1               inc      r9d
0000000142046265  0fb6c8               movzx    ecx, al
0000000142046268  49ffc3               inc      r11
000000014204626b  4983c004             add      r8, 4
000000014204626f  0fb6d0               movzx    edx, al
0000000142046272  443bc9               cmp      r9d, ecx
0000000142046275  7c99                 jl       0x142046210
0000000142046277  4d8b9290020000       mov      r10, qword ptr [r10 + 0x290]
000000014204627e  4d85d2               test     r10, r10
0000000142046281  0f8569ffffff         jne      0x1420461f0
0000000142046287  488b542428           mov      rdx, qword ptr [rsp + 0x28]
000000014204628c  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142046293  443be0               cmp      r12d, eax
0000000142046296  7343                 jae      0x1420462db
0000000142046298  fec8                 dec      al
000000014204629a  0fb6c8               movzx    ecx, al
000000014204629d  888ab0000000         mov      byte ptr [rdx + 0xb0], cl
00000001420462a3  443be1               cmp      r12d, ecx
00000001420462a6  7476                 je       0x14204631e
00000001420462a8  8bc1                 mov      eax, ecx
00000001420462aa  4803c0               add      rax, rax
00000001420462ad  0f1004c2             movups   xmm0, xmmword ptr [rdx + rax*8]
00000001420462b1  410f114500           movups   xmmword ptr [r13], xmm0
00000001420462b6  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
00000001420462bd  8b8c8280000000       mov      ecx, dword ptr [rdx + rax*4 + 0x80]
00000001420462c4  894d00               mov      dword ptr [rbp], ecx
00000001420462c7  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
00000001420462ce  0fb68c10a0000000     movzx    ecx, byte ptr [rax + rdx + 0xa0]
00000001420462d6  41880e               mov      byte ptr [r14], cl
00000001420462d9  eb43                 jmp      0x14204631e
00000001420462db  0fb682b1000000       movzx    eax, byte ptr [rdx + 0xb1]
00000001420462e2  443be0               cmp      r12d, eax
00000001420462e5  7237                 jb       0x14204631e
00000001420462e7  742f                 je       0x142046318
00000001420462e9  4803c0               add      rax, rax
00000001420462ec  0f1004c2             movups   xmm0, xmmword ptr [rdx + rax*8]
00000001420462f0  410f114500           movups   xmmword ptr [r13], xmm0
00000001420462f5  0fb682b1000000       movzx    eax, byte ptr [rdx + 0xb1]
00000001420462fc  8b8c8280000000       mov      ecx, dword ptr [rdx + rax*4 + 0x80]
0000000142046303  894d00               mov      dword ptr [rbp], ecx
0000000142046306  0fb682b1000000       movzx    eax, byte ptr [rdx + 0xb1]
000000014204630d  0fb68c10a0000000     movzx    ecx, byte ptr [rax + rdx + 0xa0]
0000000142046315  41880e               mov      byte ptr [r14], cl
0000000142046318  fe82b1000000         inc      byte ptr [rdx + 0xb1]
000000014204631e  4883c504             add      rbp, 4
0000000142046322  49ffc6               inc      r14
0000000142046325  41ffc4               inc      r12d
0000000142046328  4889ac24a0000000     mov      qword ptr [rsp + 0xa0], rbp
0000000142046330  4983c510             add      r13, 0x10
0000000142046334  4c89b424a8000000     mov      qword ptr [rsp + 0xa8], r14
000000014204633c  4183fc08             cmp      r12d, 8
0000000142046340  0f827afaffff         jb       0x142045dc0
0000000142046346  8b8c2490000000       mov      ecx, dword ptr [rsp + 0x90]
000000014204634d  4c8b842498000000     mov      r8, qword ptr [rsp + 0x98]
0000000142046355  48c782a800000000000000 mov      qword ptr [rdx + 0xa8], 0
0000000142046360  488b542430           mov      rdx, qword ptr [rsp + 0x30]
0000000142046365  ffc1                 inc      ecx
0000000142046367  4883c208             add      rdx, 8
000000014204636b  898c2490000000       mov      dword ptr [rsp + 0x90], ecx
0000000142046372  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000142046377  3b8bf8020000         cmp      ecx, dword ptr [rbx + 0x2f8]
000000014204637d  0f8cddf3ffff         jl       0x142045760
0000000142046383  488b4318             mov      rax, qword ptr [rbx + 0x18]
0000000142046387  4c8bb8a8020000       mov      r15, qword ptr [rax + 0x2a8]
000000014204638e  4c89bc24a0000000     mov      qword ptr [rsp + 0xa0], r15
0000000142046396  4d85ff               test     r15, r15
0000000142046399  0f84e0000000         je       0x14204647f
000000014204639f  8b0d83311e02         mov      ecx, dword ptr [rip + 0x21e3183]
00000001420463a5  48ba1dbe86fb3331be74 movabs   rdx, 0x74be3133fb86be1d
00000001420463af  65488b042558000000   mov      rax, qword ptr gs:[0x58]
00000001420463b8  41bd54000000         mov      r13d, 0x54
00000001420463be  4c8d24c8             lea      r12, [rax + rcx*8]
00000001420463c2  48b9ee0bfad39bd6b73c movabs   rcx, 0x3cb7d69bd3fa0bee
00000001420463cc  0f1f4000             nop      dword ptr [rax]
00000001420463d0  498bbf60020000       mov      rdi, qword ptr [r15 + 0x260]
00000001420463d7  482bf9               sub      rdi, rcx
00000001420463da  4833fa               xor      rdi, rdx
00000001420463dd  48c1cf05             ror      rdi, 5
00000001420463e1  4885ff               test     rdi, rdi
00000001420463e4  0f847d000000         je       0x142046467
00000001420463ea  bb01000000           mov      ebx, 1
00000001420463ef  41bf10000000         mov      r15d, 0x10
00000001420463f5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142046400  8b7720               mov      esi, dword ptr [rdi + 0x20]
0000000142046403  90                   nop      
0000000142046404  f7c600f03f00         test     esi, 0x3ff000
000000014204640a  0f8595000000         jne      0x1420464a5
0000000142046410  8d8e00004000         lea      ecx, [rsi + 0x400000]
0000000142046416  8bc6                 mov      eax, esi
0000000142046418  f00fb14f20           lock cmpxchg dword ptr [rdi + 0x20], ecx
000000014204641d  75e1                 jne      0x142046400
000000014204641f  48634730             movsxd   rax, dword ptr [rdi + 0x30]
0000000142046423  4c8bbc24a0000000     mov      r15, qword ptr [rsp + 0xa0]
000000014204642b  85c0                 test     eax, eax
000000014204642d  741c                 je       0x14204644b
000000014204642f  488b4f28             mov      rcx, qword ptr [rdi + 0x28]
0000000142046433  488bd0               mov      rdx, rax
0000000142046436  488d4738             lea      rax, [rdi + 0x38]
000000014204643a  483944d1f8           cmp      qword ptr [rcx + rdx*8 - 8], rax
000000014204643f  750a                 jne      0x14204644b
0000000142046441  33d2                 xor      edx, edx
0000000142046443  488bcf               mov      rcx, rdi
0000000142046446  e8a5f2ffff           call     0x1420456f0
000000014204644b  f08147200000c0ff     lock add dword ptr [rdi + 0x20], 0xffc00000
0000000142046453  48b9ee0bfad39bd6b73c movabs   rcx, 0x3cb7d69bd3fa0bee
000000014204645d  48ba1dbe86fb3331be74 movabs   rdx, 0x74be3133fb86be1d
0000000142046467  4d8bbfa0020000       mov      r15, qword ptr [r15 + 0x2a0]
000000014204646e  4c89bc24a0000000     mov      qword ptr [rsp + 0xa0], r15
0000000142046476  4d85ff               test     r15, r15
0000000142046479  0f8551ffffff         jne      0x1420463d0
000000014204647f  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
0000000142046484  4c8b6c2450           mov      r13, qword ptr [rsp + 0x50]
0000000142046489  4c8b642458           mov      r12, qword ptr [rsp + 0x58]
000000014204648e  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
0000000142046493  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000142046498  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
000000014204649d  4883c478             add      rsp, 0x78
00000001420464a1  415f                 pop      r15
00000001420464a3  5b                   pop      rbx
00000001420464a4  c3                   ret      
00000001420464a5  4d8b3424             mov      r14, qword ptr [r12]
00000001420464a9  418bed               mov      ebp, r13d
00000001420464ac  4903ee               add      rbp, r14
00000001420464af  807d0000             cmp      byte ptr [rbp], 0
00000001420464b3  7505                 jne      0x1420464ba
00000001420464b5  e87adb6700           call     0x1426c4034
00000001420464ba  418bc7               mov      eax, r15d
00000001420464bd  4c03f0               add      r14, rax
00000001420464c0  41833e00             cmp      dword ptr [r14], 0
00000001420464c4  7410                 je       0x1420464d6
00000001420464c6  807d0000             cmp      byte ptr [rbp], 0
00000001420464ca  7505                 jne      0x1420464d1
00000001420464cc  e863db6700           call     0x1426c4034
00000001420464d1  418b06               mov      eax, dword ptr [r14]
00000001420464d4  eb05                 jmp      0x1420464db
00000001420464d6  e87524c0ff           call     0x141c48950
00000001420464db  8bce                 mov      ecx, esi
00000001420464dd  81e1ff030000         and      ecx, 0x3ff
00000001420464e3  3bc1                 cmp      eax, ecx
00000001420464e5  7513                 jne      0x1420464fa
00000001420464e7  8d8e00004000         lea      ecx, [rsi + 0x400000]
00000001420464ed  8bc6                 mov      eax, esi
00000001420464ef  f00fb14f20           lock cmpxchg dword ptr [rdi + 0x20], ecx
00000001420464f4  0f8425ffffff         je       0x14204641f
00000001420464fa  83fb10               cmp      ebx, 0x10
00000001420464fd  7707                 ja       0x142046506
00000001420464ff  03db                 add      ebx, ebx
0000000142046501  e9fafeffff           jmp      0x142046400
0000000142046506  33c9                 xor      ecx, ecx
0000000142046508  bb01000000           mov      ebx, 1
000000014204650d  e82e24c0ff           call     0x141c48940
0000000142046512  e9e9feffff           jmp      0x142046400
