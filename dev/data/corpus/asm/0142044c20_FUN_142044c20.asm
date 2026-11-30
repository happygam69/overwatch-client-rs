; 0x142044c20..0x142045307 linear .pdata disassembly
0000000142044c20  4889542410           mov      qword ptr [rsp + 0x10], rdx
0000000142044c25  53                   push     rbx
0000000142044c26  55                   push     rbp
0000000142044c27  56                   push     rsi
0000000142044c28  57                   push     rdi
0000000142044c29  4154                 push     r12
0000000142044c2b  4157                 push     r15
0000000142044c2d  4883ec58             sub      rsp, 0x58
0000000142044c31  fe02                 inc      byte ptr [rdx]
0000000142044c33  4532ff               xor      r15b, r15b
0000000142044c36  440fb66203           movzx    r12d, byte ptr [rdx + 3]
0000000142044c3b  488bfa               mov      rdi, rdx
0000000142044c3e  410fb6c4             movzx    eax, r12b
0000000142044c42  4488bc2490000000     mov      byte ptr [rsp + 0x90], r15b
0000000142044c4a  0c02                 or       al, 2
0000000142044c4c  4488bc24a0000000     mov      byte ptr [rsp + 0xa0], r15b
0000000142044c54  4183e402             and      r12d, 2
0000000142044c58  884203               mov      byte ptr [rdx + 3], al
0000000142044c5b  4489a424a8000000     mov      dword ptr [rsp + 0xa8], r12d
0000000142044c63  488bf1               mov      rsi, rcx
0000000142044c66  bb01000000           mov      ebx, 1
0000000142044c6b  0f1f440000           nop      dword ptr [rax + rax]
0000000142044c70  8b4650               mov      eax, dword ptr [rsi + 0x50]
0000000142044c73  90                   nop      
0000000142044c74  a9000c0000           test     eax, 0xc00
0000000142044c79  7568                 jne      0x142044ce3
0000000142044c7b  8d8800100000         lea      ecx, [rax + 0x1000]
0000000142044c81  f00fb14e50           lock cmpxchg dword ptr [rsi + 0x50], ecx
0000000142044c86  75e8                 jne      0x142044c70
0000000142044c88  33ed                 xor      ebp, ebp
0000000142044c8a  448bd5               mov      r10d, ebp
0000000142044c8d  40386f01             cmp      byte ptr [rdi + 1], bpl
0000000142044c91  0f86a9000000         jbe      0x142044d40
0000000142044c97  660f1f840000000000   nop      word ptr [rax + rax]
0000000142044ca0  458bc2               mov      r8d, r10d
0000000142044ca3  410fb6443854         movzx    eax, byte ptr [r8 + rdi + 0x54]
0000000142044ca9  84c0                 test     al, al
0000000142044cab  7404                 je       0x142044cb1
0000000142044cad  3a07                 cmp      al, byte ptr [rdi]
0000000142044caf  7677                 jbe      0x142044d28
0000000142044cb1  486386b8000000       movsxd   rax, dword ptr [rsi + 0xb8]
0000000142044cb8  488bd5               mov      rdx, rbp
0000000142044cbb  468b4c8704           mov      r9d, dword ptr [rdi + r8*4 + 4]
0000000142044cc0  85c0                 test     eax, eax
0000000142044cc2  7e64                 jle      0x142044d28
0000000142044cc4  488bc8               mov      rcx, rax
0000000142044cc7  488b86b0000000       mov      rax, qword ptr [rsi + 0xb0]
0000000142044cce  6690                 nop      
0000000142044cd0  443908               cmp      dword ptr [rax], r9d
0000000142044cd3  7428                 je       0x142044cfd
0000000142044cd5  48ffc2               inc      rdx
0000000142044cd8  4883c004             add      rax, 4
0000000142044cdc  483bd1               cmp      rdx, rcx
0000000142044cdf  7cef                 jl       0x142044cd0
0000000142044ce1  eb45                 jmp      0x142044d28
0000000142044ce3  83fb10               cmp      ebx, 0x10
0000000142044ce6  7704                 ja       0x142044cec
0000000142044ce8  03db                 add      ebx, ebx
0000000142044cea  eb84                 jmp      0x142044c70
0000000142044cec  33c9                 xor      ecx, ecx
0000000142044cee  bb01000000           mov      ebx, 1
0000000142044cf3  e8483cc0ff           call     0x141c48940
0000000142044cf8  e973ffffff           jmp      0x142044c70
0000000142044cfd  488b4660             mov      rax, qword ptr [rsi + 0x60]
0000000142044d01  498d480f             lea      rcx, [r8 + 0xf]
0000000142044d05  4803d2               add      rdx, rdx
0000000142044d08  4803c9               add      rcx, rcx
0000000142044d0b  0f2804d0             movaps   xmm0, xmmword ptr [rax + rdx*8]
0000000142044d0f  660f7f04cf           movdqa   xmmword ptr [rdi + rcx*8], xmm0
0000000142044d14  41c644384402         mov      byte ptr [r8 + rdi + 0x44], 2
0000000142044d1a  0fb607               movzx    eax, byte ptr [rdi]
0000000142044d1d  4188443854           mov      byte ptr [r8 + rdi + 0x54], al
0000000142044d22  fe4702               inc      byte ptr [rdi + 2]
0000000142044d25  41fec7               inc      r15b
0000000142044d28  0fb64701             movzx    eax, byte ptr [rdi + 1]
0000000142044d2c  41ffc2               inc      r10d
0000000142044d2f  443bd0               cmp      r10d, eax
0000000142044d32  0f8268ffffff         jb       0x142044ca0
0000000142044d38  4488bc2490000000     mov      byte ptr [rsp + 0x90], r15b
0000000142044d40  f081465000f0ffff     lock add dword ptr [rsi + 0x50], 0xfffff000
0000000142044d48  bb01000000           mov      ebx, 1
0000000142044d4d  0f1f00               nop      dword ptr [rax]
0000000142044d50  8b8630010000         mov      eax, dword ptr [rsi + 0x130]
0000000142044d56  90                   nop      
0000000142044d57  a9000c0000           test     eax, 0xc00
0000000142044d5c  7564                 jne      0x142044dc2
0000000142044d5e  8d8800100000         lea      ecx, [rax + 0x1000]
0000000142044d64  f00fb18e30010000     lock cmpxchg dword ptr [rsi + 0x130], ecx
0000000142044d6c  75e2                 jne      0x142044d50
0000000142044d6e  448bcd               mov      r9d, ebp
0000000142044d71  40386f01             cmp      byte ptr [rdi + 1], bpl
0000000142044d75  0f86c1000000         jbe      0x142044e3c
0000000142044d7b  0f1f440000           nop      dword ptr [rax + rax]
0000000142044d80  418bd1               mov      edx, r9d
0000000142044d83  0fb6443a54           movzx    eax, byte ptr [rdx + rdi + 0x54]
0000000142044d88  84c0                 test     al, al
0000000142044d8a  7408                 je       0x142044d94
0000000142044d8c  3a07                 cmp      al, byte ptr [rdi]
0000000142044d8e  0f8690000000         jbe      0x142044e24
0000000142044d94  48638698010000       movsxd   rax, dword ptr [rsi + 0x198]
0000000142044d9b  4c8bc5               mov      r8, rbp
0000000142044d9e  8b549704             mov      edx, dword ptr [rdi + rdx*4 + 4]
0000000142044da2  85c0                 test     eax, eax
0000000142044da4  7e7e                 jle      0x142044e24
0000000142044da6  488bc8               mov      rcx, rax
0000000142044da9  488b8690010000       mov      rax, qword ptr [rsi + 0x190]
0000000142044db0  3910                 cmp      dword ptr [rax], edx
0000000142044db2  7428                 je       0x142044ddc
0000000142044db4  49ffc0               inc      r8
0000000142044db7  4883c004             add      rax, 4
0000000142044dbb  4c3bc1               cmp      r8, rcx
0000000142044dbe  7cf0                 jl       0x142044db0
0000000142044dc0  eb62                 jmp      0x142044e24
0000000142044dc2  83fb10               cmp      ebx, 0x10
0000000142044dc5  7704                 ja       0x142044dcb
0000000142044dc7  03db                 add      ebx, ebx
0000000142044dc9  eb85                 jmp      0x142044d50
0000000142044dcb  33c9                 xor      ecx, ecx
0000000142044dcd  bb01000000           mov      ebx, 1
0000000142044dd2  e8693bc0ff           call     0x141c48940
0000000142044dd7  e974ffffff           jmp      0x142044d50
0000000142044ddc  488b8640010000       mov      rax, qword ptr [rsi + 0x140]
0000000142044de3  498bd0               mov      rdx, r8
0000000142044de6  4803d2               add      rdx, rdx
0000000142044de9  418bc9               mov      ecx, r9d
0000000142044dec  4883c10f             add      rcx, 0xf
0000000142044df0  4803c9               add      rcx, rcx
0000000142044df3  0f2804d0             movaps   xmm0, xmmword ptr [rax + rdx*8]
0000000142044df7  660f7f04cf           movdqa   xmmword ptr [rdi + rcx*8], xmm0
0000000142044dfc  488b86b0010000       mov      rax, qword ptr [rsi + 0x1b0]
0000000142044e03  410fb60c00           movzx    ecx, byte ptr [r8 + rax]
0000000142044e08  80f905               cmp      cl, 5
0000000142044e0b  7717                 ja       0x142044e24
0000000142044e0d  418bc1               mov      eax, r9d
0000000142044e10  884c3844             mov      byte ptr [rax + rdi + 0x44], cl
0000000142044e14  0fb607               movzx    eax, byte ptr [rdi]
0000000142044e17  418bc9               mov      ecx, r9d
0000000142044e1a  88443954             mov      byte ptr [rcx + rdi + 0x54], al
0000000142044e1e  fe4702               inc      byte ptr [rdi + 2]
0000000142044e21  41fec7               inc      r15b
0000000142044e24  0fb64701             movzx    eax, byte ptr [rdi + 1]
0000000142044e28  41ffc1               inc      r9d
0000000142044e2b  443bc8               cmp      r9d, eax
0000000142044e2e  0f824cffffff         jb       0x142044d80
0000000142044e34  4488bc2490000000     mov      byte ptr [rsp + 0x90], r15b
0000000142044e3c  f081863001000000f0ffff lock add dword ptr [rsi + 0x130], 0xfffff000
0000000142044e47  0fb64701             movzx    eax, byte ptr [rdi + 1]
0000000142044e4b  3a4702               cmp      al, byte ptr [rdi + 2]
0000000142044e4e  0f8672040000         jbe      0x1420452c6
0000000142044e54  4c8b5608             mov      r10, qword ptr [rsi + 8]
0000000142044e58  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000142044e62  4c03d1               add      r10, rcx
0000000142044e65  4c896c2450           mov      qword ptr [rsp + 0x50], r13
0000000142044e6a  49c1ca22             ror      r10, 0x22
0000000142044e6e  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000142044e78  4c33d1               xor      r10, rcx
0000000142044e7b  4c89742448           mov      qword ptr [rsp + 0x48], r14
0000000142044e80  49c1ca2b             ror      r10, 0x2b
0000000142044e84  448bed               mov      r13d, ebp
0000000142044e87  4c89542430           mov      qword ptr [rsp + 0x30], r10
0000000142044e8c  448bf5               mov      r14d, ebp
0000000142044e8f  84c0                 test     al, al
0000000142044e91  0f8460010000         je       0x142044ff7
0000000142044e97  660f1f840000000000   nop      word ptr [rax + rax]
0000000142044ea0  418bde               mov      ebx, r14d
0000000142044ea3  0fb6443b54           movzx    eax, byte ptr [rbx + rdi + 0x54]
0000000142044ea8  84c0                 test     al, al
0000000142044eaa  7404                 je       0x142044eb0
0000000142044eac  3a07                 cmp      al, byte ptr [rdi]
0000000142044eae  7656                 jbe      0x142044f06
0000000142044eb0  4c8b05f19b1502       mov      r8, qword ptr [rip + 0x2159bf1]
0000000142044eb7  4c8d7b0f             lea      r15, [rbx + 0xf]
0000000142044ebb  49c1e704             shl      r15, 4
0000000142044ebf  4c8d24df             lea      r12, [rdi + rbx*8]
0000000142044ec3  8b5c9f04             mov      ebx, dword ptr [rdi + rbx*4 + 4]
0000000142044ec7  4c03ff               add      r15, rdi
0000000142044eca  8bcd                 mov      ecx, ebp
0000000142044ecc  413918               cmp      dword ptr [r8], ebx
0000000142044ecf  771a                 ja       0x142044eeb
0000000142044ed1  418b00               mov      eax, dword ptr [r8]
0000000142044ed4  488bd5               mov      rdx, rbp
0000000142044ed7  3bc3                 cmp      eax, ebx
0000000142044ed9  0f84cd010000         je       0x1420450ac
0000000142044edf  ffc1                 inc      ecx
0000000142044ee1  8bd1                 mov      edx, ecx
0000000142044ee3  418b0488             mov      eax, dword ptr [r8 + rcx*4]
0000000142044ee7  3bc3                 cmp      eax, ebx
0000000142044ee9  76ee                 jbe      0x142044ed9
0000000142044eeb  ba06000000           mov      edx, 6
0000000142044ef0  4c8b542430           mov      r10, qword ptr [rsp + 0x30]
0000000142044ef5  418bc6               mov      eax, r14d
0000000142044ef8  88543844             mov      byte ptr [rax + rdi + 0x44], dl
0000000142044efc  80fa06               cmp      dl, 6
0000000142044eff  7403                 je       0x142044f04
0000000142044f01  41ffc5               inc      r13d
0000000142044f04  33ed                 xor      ebp, ebp
0000000142044f06  0fb64701             movzx    eax, byte ptr [rdi + 1]
0000000142044f0a  41ffc6               inc      r14d
0000000142044f0d  443bf0               cmp      r14d, eax
0000000142044f10  728e                 jb       0x142044ea0
0000000142044f12  4585ed               test     r13d, r13d
0000000142044f15  0f84cb000000         je       0x142044fe6
0000000142044f1b  bb01000000           mov      ebx, 1
0000000142044f20  bf00040000           mov      edi, 0x400
0000000142044f25  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142044f30  8b8630010000         mov      eax, dword ptr [rsi + 0x130]
0000000142044f36  90                   nop      
0000000142044f37  a900f4ffff           test     eax, 0xfffff400
0000000142044f3c  0f85f1010000         jne      0x142045133
0000000142044f42  f00fb1be30010000     lock cmpxchg dword ptr [rsi + 0x130], edi
0000000142044f4a  0f85f4010000         jne      0x142045144
0000000142044f50  488bbc2498000000     mov      rdi, qword ptr [rsp + 0x98]
0000000142044f58  8bdd                 mov      ebx, ebp
0000000142044f5a  807f0100             cmp      byte ptr [rdi + 1], 0
0000000142044f5e  767e                 jbe      0x142044fde
0000000142044f60  440fb6bc2490000000   movzx    r15d, byte ptr [rsp + 0x90]
0000000142044f69  0f1f8000000000       nop      dword ptr [rax]
0000000142044f70  8beb                 mov      ebp, ebx
0000000142044f72  0fb6442f54           movzx    eax, byte ptr [rdi + rbp + 0x54]
0000000142044f77  84c0                 test     al, al
0000000142044f79  7404                 je       0x142044f7f
0000000142044f7b  3a07                 cmp      al, byte ptr [rdi]
0000000142044f7d  764b                 jbe      0x142044fca
0000000142044f7f  0fb6442f44           movzx    eax, byte ptr [rdi + rbp + 0x44]
0000000142044f84  3c06                 cmp      al, 6
0000000142044f86  7442                 je       0x142044fca
0000000142044f88  8b54af04             mov      edx, dword ptr [rdi + rbp*4 + 4]
0000000142044f8c  4c8d450f             lea      r8, [rbp + 0xf]
0000000142044f90  49c1e004             shl      r8, 4
0000000142044f94  488d8e30010000       lea      rcx, [rsi + 0x130]
0000000142044f9b  448bc8               mov      r9d, eax
0000000142044f9e  c644242801           mov      byte ptr [rsp + 0x28], 1
0000000142044fa3  488b44ef68           mov      rax, qword ptr [rdi + rbp*8 + 0x68]
0000000142044fa8  4c03c7               add      r8, rdi
0000000142044fab  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142044fb0  e85bc7ffff           call     0x142041710
0000000142044fb5  0fb607               movzx    eax, byte ptr [rdi]
0000000142044fb8  88442f54             mov      byte ptr [rdi + rbp + 0x54], al
0000000142044fbc  fe4702               inc      byte ptr [rdi + 2]
0000000142044fbf  41fec7               inc      r15b
0000000142044fc2  c68424a000000001     mov      byte ptr [rsp + 0xa0], 1
0000000142044fca  0fb64701             movzx    eax, byte ptr [rdi + 1]
0000000142044fce  ffc3                 inc      ebx
0000000142044fd0  3bd8                 cmp      ebx, eax
0000000142044fd2  729c                 jb       0x142044f70
0000000142044fd4  4488bc2490000000     mov      byte ptr [rsp + 0x90], r15b
0000000142044fdc  33ed                 xor      ebp, ebp
0000000142044fde  8bc5                 mov      eax, ebp
0000000142044fe0  878630010000         xchg     dword ptr [rsi + 0x130], eax
0000000142044fe6  448ba424a8000000     mov      r12d, dword ptr [rsp + 0xa8]
0000000142044fee  440fb6bc2490000000   movzx    r15d, byte ptr [rsp + 0x90]
0000000142044ff7  0fb64701             movzx    eax, byte ptr [rdi + 1]
0000000142044ffb  4c8b6c2450           mov      r13, qword ptr [rsp + 0x50]
0000000142045000  384702               cmp      byte ptr [rdi + 2], al
0000000142045003  0f8396020000         jae      0x14204529f
0000000142045009  488bd7               mov      rdx, rdi
000000014204500c  488bce               mov      rcx, rsi
000000014204500f  e8dcf5ffff           call     0x1420445f0
0000000142045014  bb01000000           mov      ebx, 1
0000000142045019  0f1f8000000000       nop      dword ptr [rax]
0000000142045020  8b8610020000         mov      eax, dword ptr [rsi + 0x210]
0000000142045026  90                   nop      
0000000142045027  a9000c0000           test     eax, 0xc00
000000014204502c  0f852f010000         jne      0x142045161
0000000142045032  8d8800100000         lea      ecx, [rax + 0x1000]
0000000142045038  f00fb18e10020000     lock cmpxchg dword ptr [rsi + 0x210], ecx
0000000142045040  75de                 jne      0x142045020
0000000142045042  807f0100             cmp      byte ptr [rdi + 1], 0
0000000142045046  448bc5               mov      r8d, ebp
0000000142045049  0f866c010000         jbe      0x1420451bb
000000014204504f  90                   nop      
0000000142045050  458bc8               mov      r9d, r8d
0000000142045053  410fb6443954         movzx    eax, byte ptr [r9 + rdi + 0x54]
0000000142045059  84c0                 test     al, al
000000014204505b  7408                 je       0x142045065
000000014204505d  3a07                 cmp      al, byte ptr [rdi]
000000014204505f  0f8646010000         jbe      0x1420451ab
0000000142045065  41807c394404         cmp      byte ptr [r9 + rdi + 0x44], 4
000000014204506b  0f823a010000         jb       0x1420451ab
0000000142045071  48638678020000       movsxd   rax, dword ptr [rsi + 0x278]
0000000142045078  488bd5               mov      rdx, rbp
000000014204507b  468b4c8f04           mov      r9d, dword ptr [rdi + r9*4 + 4]
0000000142045080  85c0                 test     eax, eax
0000000142045082  0f8e23010000         jle      0x1420451ab
0000000142045088  488bc8               mov      rcx, rax
000000014204508b  488b8670020000       mov      rax, qword ptr [rsi + 0x270]
0000000142045092  443908               cmp      dword ptr [rax], r9d
0000000142045095  0f84e3000000         je       0x14204517e
000000014204509b  48ffc2               inc      rdx
000000014204509e  4883c004             add      rax, 4
00000001420450a2  483bd1               cmp      rdx, rcx
00000001420450a5  7ceb                 jl       0x142045092
00000001420450a7  e9ff000000           jmp      0x1420451ab
00000001420450ac  488b05fd991502       mov      rax, qword ptr [rip + 0x21599fd]
00000001420450b3  0fb62c02             movzx    ebp, byte ptr [rdx + rax]
00000001420450b7  4022aeb0050000       and      bpl, byte ptr [rsi + 0x5b0]
00000001420450be  40f6c501             test     bpl, 1
00000001420450c2  7433                 je       0x1420450f7
00000001420450c4  488b0dcd991502       mov      rcx, qword ptr [rip + 0x21599cd]
00000001420450cb  4d8bcf               mov      r9, r15
00000001420450ce  448bc3               mov      r8d, ebx
00000001420450d1  498bd2               mov      rdx, r10
00000001420450d4  488b01               mov      rax, qword ptr [rcx]
00000001420450d7  ff5008               call     qword ptr [rax + 8]
00000001420450da  8bd0                 mov      edx, eax
00000001420450dc  83f803               cmp      eax, 3
00000001420450df  7f11                 jg       0x1420450f2
00000001420450e1  488b0db0991502       mov      rcx, qword ptr [rip + 0x21599b0]
00000001420450e8  49894c2468           mov      qword ptr [r12 + 0x68], rcx
00000001420450ed  e9fefdffff           jmp      0x142044ef0
00000001420450f2  4c8b542430           mov      r10, qword ptr [rsp + 0x30]
00000001420450f7  40f6c502             test     bpl, 2
00000001420450fb  0f84eafdffff         je       0x142044eeb
0000000142045101  488b0d98991502       mov      rcx, qword ptr [rip + 0x2159998]
0000000142045108  4d8bcf               mov      r9, r15
000000014204510b  448bc3               mov      r8d, ebx
000000014204510e  498bd2               mov      rdx, r10
0000000142045111  488b01               mov      rax, qword ptr [rcx]
0000000142045114  ff5008               call     qword ptr [rax + 8]
0000000142045117  8bd0                 mov      edx, eax
0000000142045119  83f803               cmp      eax, 3
000000014204511c  0f8fc9fdffff         jg       0x142044eeb
0000000142045122  488b0577991502       mov      rax, qword ptr [rip + 0x2159977]
0000000142045129  4989442468           mov      qword ptr [r12 + 0x68], rax
000000014204512e  e9bdfdffff           jmp      0x142044ef0
0000000142045133  0fbae00b             bt       eax, 0xb
0000000142045137  720b                 jb       0x142045144
0000000142045139  f0818e3001000000080000 lock or  dword ptr [rsi + 0x130], 0x800
0000000142045144  83fb10               cmp      ebx, 0x10
0000000142045147  7707                 ja       0x142045150
0000000142045149  03db                 add      ebx, ebx
000000014204514b  e9e0fdffff           jmp      0x142044f30
0000000142045150  33c9                 xor      ecx, ecx
0000000142045152  bb01000000           mov      ebx, 1
0000000142045157  e8e437c0ff           call     0x141c48940
000000014204515c  e9cffdffff           jmp      0x142044f30
0000000142045161  83fb10               cmp      ebx, 0x10
0000000142045164  7707                 ja       0x14204516d
0000000142045166  03db                 add      ebx, ebx
0000000142045168  e9b3feffff           jmp      0x142045020
000000014204516d  33c9                 xor      ecx, ecx
000000014204516f  bb01000000           mov      ebx, 1
0000000142045174  e8c737c0ff           call     0x141c48940
0000000142045179  e9a2feffff           jmp      0x142045020
000000014204517e  488b8620020000       mov      rax, qword ptr [rsi + 0x220]
0000000142045185  4803d2               add      rdx, rdx
0000000142045188  418bc8               mov      ecx, r8d
000000014204518b  4883c10f             add      rcx, 0xf
000000014204518f  4803c9               add      rcx, rcx
0000000142045192  0f2804d0             movaps   xmm0, xmmword ptr [rax + rdx*8]
0000000142045196  418bc0               mov      eax, r8d
0000000142045199  660f7f04cf           movdqa   xmmword ptr [rdi + rcx*8], xmm0
000000014204519e  c644384403           mov      byte ptr [rax + rdi + 0x44], 3
00000001420451a3  418bc0               mov      eax, r8d
00000001420451a6  48896cc768           mov      qword ptr [rdi + rax*8 + 0x68], rbp
00000001420451ab  0fb64701             movzx    eax, byte ptr [rdi + 1]
00000001420451af  41ffc0               inc      r8d
00000001420451b2  443bc0               cmp      r8d, eax
00000001420451b5  0f8295feffff         jb       0x142045050
00000001420451bb  f081861002000000f0ffff lock add dword ptr [rsi + 0x210], 0xfffff000
00000001420451c6  4585e4               test     r12d, r12d
00000001420451c9  753c                 jne      0x142045207
00000001420451cb  8bdd                 mov      ebx, ebp
00000001420451cd  44386701             cmp      byte ptr [rdi + 1], r12b
00000001420451d1  7634                 jbe      0x142045207
00000001420451d3  8bd3                 mov      edx, ebx
00000001420451d5  0fb6441754           movzx    eax, byte ptr [rdi + rdx + 0x54]
00000001420451da  84c0                 test     al, al
00000001420451dc  7404                 je       0x1420451e2
00000001420451de  3a07                 cmp      al, byte ptr [rdi]
00000001420451e0  761b                 jbe      0x1420451fd
00000001420451e2  807c174404           cmp      byte ptr [rdi + rdx + 0x44], 4
00000001420451e7  7214                 jb       0x1420451fd
00000001420451e9  488d4a0f             lea      rcx, [rdx + 0xf]
00000001420451ed  8b549704             mov      edx, dword ptr [rdi + rdx*4 + 4]
00000001420451f1  48c1e104             shl      rcx, 4
00000001420451f5  4803cf               add      rcx, rdi
00000001420451f8  e833eac9ff           call     0x141ce3c30
00000001420451fd  0fb64701             movzx    eax, byte ptr [rdi + 1]
0000000142045201  ffc3                 inc      ebx
0000000142045203  3bd8                 cmp      ebx, eax
0000000142045205  72cc                 jb       0x1420451d3
0000000142045207  bb01000000           mov      ebx, 1
000000014204520c  41be00040000         mov      r14d, 0x400
0000000142045212  8b8630010000         mov      eax, dword ptr [rsi + 0x130]
0000000142045218  90                   nop      
0000000142045219  a900f4ffff           test     eax, 0xfffff400
000000014204521e  0f85b5000000         jne      0x1420452d9
0000000142045224  f0440fb1b630010000   lock cmpxchg dword ptr [rsi + 0x130], r14d
000000014204522d  0f85b7000000         jne      0x1420452ea
0000000142045233  807f0100             cmp      byte ptr [rdi + 1], 0
0000000142045237  8bdd                 mov      ebx, ebp
0000000142045239  765e                 jbe      0x142045299
000000014204523b  0f1f440000           nop      dword ptr [rax + rax]
0000000142045240  8bd3                 mov      edx, ebx
0000000142045242  0fb6441754           movzx    eax, byte ptr [rdi + rdx + 0x54]
0000000142045247  84c0                 test     al, al
0000000142045249  7404                 je       0x14204524f
000000014204524b  3a07                 cmp      al, byte ptr [rdi]
000000014204524d  763e                 jbe      0x14204528d
000000014204524f  0fb6441744           movzx    eax, byte ptr [rdi + rdx + 0x44]
0000000142045254  3c04                 cmp      al, 4
0000000142045256  7435                 je       0x14204528d
0000000142045258  4c8d420f             lea      r8, [rdx + 0xf]
000000014204525c  c644242800           mov      byte ptr [rsp + 0x28], 0
0000000142045261  49c1e004             shl      r8, 4
0000000142045265  488d8e30010000       lea      rcx, [rsi + 0x130]
000000014204526c  448bc8               mov      r9d, eax
000000014204526f  4c03c7               add      r8, rdi
0000000142045272  488b44d768           mov      rax, qword ptr [rdi + rdx*8 + 0x68]
0000000142045277  8b549704             mov      edx, dword ptr [rdi + rdx*4 + 4]
000000014204527b  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142045280  e88bc4ffff           call     0x142041710
0000000142045285  c68424a000000001     mov      byte ptr [rsp + 0xa0], 1
000000014204528d  0fb64701             movzx    eax, byte ptr [rdi + 1]
0000000142045291  ffc3                 inc      ebx
0000000142045293  3bd8                 cmp      ebx, eax
0000000142045295  72a9                 jb       0x142045240
0000000142045297  33ed                 xor      ebp, ebp
0000000142045299  87ae30010000         xchg     dword ptr [rsi + 0x130], ebp
000000014204529f  80bc24a000000000     cmp      byte ptr [rsp + 0xa0], 0
00000001420452a7  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
00000001420452ac  7418                 je       0x1420452c6
00000001420452ae  488b5618             mov      rdx, qword ptr [rsi + 0x18]
00000001420452b2  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
00000001420452b9  4885c9               test     rcx, rcx
00000001420452bc  7408                 je       0x1420452c6
00000001420452be  4c8bc6               mov      r8, rsi
00000001420452c1  e84ae0feff           call     0x142033310
00000001420452c6  44287f02             sub      byte ptr [rdi + 2], r15b
00000001420452ca  fe0f                 dec      byte ptr [rdi]
00000001420452cc  4883c458             add      rsp, 0x58
00000001420452d0  415f                 pop      r15
00000001420452d2  415c                 pop      r12
00000001420452d4  5f                   pop      rdi
00000001420452d5  5e                   pop      rsi
00000001420452d6  5d                   pop      rbp
00000001420452d7  5b                   pop      rbx
00000001420452d8  c3                   ret      
00000001420452d9  0fbae00b             bt       eax, 0xb
00000001420452dd  720b                 jb       0x1420452ea
00000001420452df  f0818e3001000000080000 lock or  dword ptr [rsi + 0x130], 0x800
00000001420452ea  83fb10               cmp      ebx, 0x10
00000001420452ed  7707                 ja       0x1420452f6
00000001420452ef  03db                 add      ebx, ebx
00000001420452f1  e91cffffff           jmp      0x142045212
00000001420452f6  33c9                 xor      ecx, ecx
00000001420452f8  bb01000000           mov      ebx, 1
00000001420452fd  e83e36c0ff           call     0x141c48940
0000000142045302  e90bffffff           jmp      0x142045212
