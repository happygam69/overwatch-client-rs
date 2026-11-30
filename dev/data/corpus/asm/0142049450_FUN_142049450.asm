; 0x142049450..0x142049894 linear .pdata disassembly
0000000142049450  4c8bdc               mov      r11, rsp
0000000142049453  49895310             mov      qword ptr [r11 + 0x10], rdx
0000000142049457  53                   push     rbx
0000000142049458  56                   push     rsi
0000000142049459  57                   push     rdi
000000014204945a  4154                 push     r12
000000014204945c  4155                 push     r13
000000014204945e  4156                 push     r14
0000000142049460  4157                 push     r15
0000000142049462  4883ec50             sub      rsp, 0x50
0000000142049466  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014204946a  4d8d4b08             lea      r9, [r11 + 8]
000000014204946e  833de74f100202       cmp      dword ptr [rip + 0x2104fe7], 2
0000000142049475  4d8d4318             lea      r8, [r11 + 0x18]
0000000142049479  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000142049483  4c8be2               mov      r12, rdx
0000000142049486  410f94c7             sete     r15b
000000014204948a  498d53b0             lea      rdx, [r11 - 0x50]
000000014204948e  4803d8               add      rbx, rax
0000000142049491  4c8bf1               mov      r14, rcx
0000000142049494  48c1cb22             ror      rbx, 0x22
0000000142049498  498d4ba8             lea      rcx, [r11 - 0x58]
000000014204949c  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
00000001420494a6  4833d8               xor      rbx, rax
00000001420494a9  48c1cb2b             ror      rbx, 0x2b
00000001420494ad  e8ce8afbff           call     0x142001f80
00000001420494b2  448b842490000000     mov      r8d, dword ptr [rsp + 0x90]
00000001420494ba  8b8c24a0000000       mov      ecx, dword ptr [rsp + 0xa0]
00000001420494c1  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
00000001420494c9  488bfa               mov      rdi, rdx
00000001420494cc  4823542438           and      rdx, qword ptr [rsp + 0x38]
00000001420494d1  48237c2430           and      rdi, qword ptr [rsp + 0x30]
00000001420494d6  488bc2               mov      rax, rdx
00000001420494d9  48d1e8               shr      rax, 1
00000001420494dc  48d3ef               shr      rdi, cl
00000001420494df  48b95555555555555555 movabs   rcx, 0x5555555555555555
00000001420494e9  4823c1               and      rax, rcx
00000001420494ec  48b93333333333333333 movabs   rcx, 0x3333333333333333
00000001420494f6  482bd0               sub      rdx, rax
00000001420494f9  488bc2               mov      rax, rdx
00000001420494fc  4823d1               and      rdx, rcx
00000001420494ff  48c1e802             shr      rax, 2
0000000142049503  4823c1               and      rax, rcx
0000000142049506  4803c2               add      rax, rdx
0000000142049509  488bc8               mov      rcx, rax
000000014204950c  48c1e904             shr      rcx, 4
0000000142049510  4803c8               add      rcx, rax
0000000142049513  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204951d  4823c8               and      rcx, rax
0000000142049520  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204952a  480fafc8             imul     rcx, rax
000000014204952e  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000142049537  48c1e938             shr      rcx, 0x38
000000014204953b  4803c8               add      rcx, rax
000000014204953e  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142049545  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142049549  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142049553  48c1ca38             ror      rdx, 0x38
0000000142049557  488d8c24a8000000     lea      rcx, [rsp + 0xa8]
000000014204955f  4803d0               add      rdx, rax
0000000142049562  488b052f00b301       mov      rax, qword ptr [rip + 0x1b3002f]
0000000142049569  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142049570  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204957a  4833d0               xor      rdx, rax
000000014204957d  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142049587  482bd0               sub      rdx, rax
000000014204958a  0fb60562eb7f01       movzx    eax, byte ptr [rip + 0x17feb62]
0000000142049591  4833d0               xor      rdx, rax
0000000142049594  48899424a8000000     mov      qword ptr [rsp + 0xa8], rdx
000000014204959c  e89f9e4ffe           call     0x140543440
00000001420495a1  762e                 jbe      0x1420495d1
00000001420495a3  86d2                 xchg     dl, dl
00000001420495a5  770a                 ja       0x1420495b1
00000001420495a7  90                   nop      
00000001420495a8  90                   nop      
00000001420495a9  58                   pop      rax
00000001420495aa  83c06c               add      eax, 0x6c
00000001420495ad  81c76009770c         add      edi, 0xc770960
00000001420495b3  80c2d7               add      dl, 0xd7
00000001420495b6  5b                   pop      rbx
00000001420495b7  54                   push     rsp
00000001420495b8  80c605               add      dh, 5
00000001420495bb  c7c6bd43771b         mov      esi, 0x1b7743bd
00000001420495c1  81c61829d619         add      esi, 0x19d62918
00000001420495c7  0f8a14ca0100         jp       0x142065fe1
00000001420495cd  6a0e                 push     0xe
00000001420495cf  0f8f76060000         jg       0x142049c4b
00000001420495d5  f6b43a3b76014b       div      byte ptr [rdx + rdi + 0x4b01763b]
00000001420495dc  488b8424a8000000     mov      rax, qword ptr [rsp + 0xa8]
00000001420495e4  f7df                 neg      edi
00000001420495e6  4c8be8               mov      r13, rax
00000001420495e9  33f6                 xor      esi, esi
00000001420495eb  48c1e815             shr      rax, 0x15
00000001420495ef  48ba0000000000000001 movabs   rdx, 0x100000000000000
00000001420495f9  49c1e52b             shl      r13, 0x2b
00000001420495fd  4c0be8               or       r13, rax
0000000142049600  4863c7               movsxd   rax, edi
0000000142049603  4c23e8               and      r13, rax
0000000142049606  498d4620             lea      rax, [r14 + 0x20]
000000014204960a  4d85f6               test     r14, r14
000000014204960d  498bcd               mov      rcx, r13
0000000142049610  480f44c6             cmove    rax, rsi
0000000142049614  49898568020000       mov      qword ptr [r13 + 0x268], rax
000000014204961b  e8400dfbff           call     0x141ffa360
0000000142049620  48ba0000000000000200 movabs   rdx, 0x2000000000000
000000014204962a  498bcd               mov      rcx, r13
000000014204962d  e80e88fbff           call     0x142001e40
0000000142049632  41834e7060           or       dword ptr [r14 + 0x70], 0x60
0000000142049637  4584ff               test     r15b, r15b
000000014204963a  7404                 je       0x142049640
000000014204963c  32c0                 xor      al, al
000000014204963e  eb0b                 jmp      0x14204964b
0000000142049640  e85b2aaeff           call     0x141b2c0a0
0000000142049645  83f803               cmp      eax, 3
0000000142049648  0f9cc0               setl     al
000000014204964b  41884629             mov      byte ptr [r14 + 0x29], al
000000014204964f  b205                 mov      dl, 5
0000000142049651  498b0424             mov      rax, qword ptr [r12]
0000000142049655  498bcc               mov      rcx, r12
0000000142049658  ff5010               call     qword ptr [rax + 0x10]
000000014204965b  488bf8               mov      rdi, rax
000000014204965e  488b5808             mov      rbx, qword ptr [rax + 8]
0000000142049662  4885db               test     rbx, rbx
0000000142049665  0f84f5010000         je       0x142049860
000000014204966b  488b0b               mov      rcx, qword ptr [rbx]
000000014204966e  488d15ebdddf01       lea      rdx, [rip + 0x1dfddeb]
0000000142049675  48896c2448           mov      qword ptr [rsp + 0x48], rbp
000000014204967a  4c8b4110             mov      r8, qword ptr [rcx + 0x10]
000000014204967e  488bcb               mov      rcx, rbx
0000000142049681  41ffd0               call     r8
0000000142049684  488b7f18             mov      rdi, qword ptr [rdi + 0x18]
0000000142049688  84c0                 test     al, al
000000014204968a  488bee               mov      rbp, rsi
000000014204968d  480f45eb             cmovne   rbp, rbx
0000000142049691  488b5d10             mov      rbx, qword ptr [rbp + 0x10]
0000000142049695  4885db               test     rbx, rbx
0000000142049698  7469                 je       0x142049703
000000014204969a  4584ff               test     r15b, r15b
000000014204969d  7543                 jne      0x1420496e2
000000014204969f  8b4f18               mov      ecx, dword ptr [rdi + 0x18]
00000001420496a2  85c9                 test     ecx, ecx
00000001420496a4  7438                 je       0x1420496de
00000001420496a6  83e901               sub      ecx, 1
00000001420496a9  742c                 je       0x1420496d7
00000001420496ab  83e901               sub      ecx, 1
00000001420496ae  7416                 je       0x1420496c6
00000001420496b0  83f901               cmp      ecx, 1
00000001420496b3  752d                 jne      0x1420496e2
00000001420496b5  e8e629aeff           call     0x141b2c0a0
00000001420496ba  83f802               cmp      eax, 2
00000001420496bd  0f9cc0               setl     al
00000001420496c0  41884629             mov      byte ptr [r14 + 0x29], al
00000001420496c4  eb1c                 jmp      0x1420496e2
00000001420496c6  e8d529aeff           call     0x141b2c0a0
00000001420496cb  83f803               cmp      eax, 3
00000001420496ce  0f9cc0               setl     al
00000001420496d1  41884629             mov      byte ptr [r14 + 0x29], al
00000001420496d5  eb0b                 jmp      0x1420496e2
00000001420496d7  41c6462901           mov      byte ptr [r14 + 0x29], 1
00000001420496dc  eb04                 jmp      0x1420496e2
00000001420496de  41887629             mov      byte ptr [r14 + 0x29], sil
00000001420496e2  498b0424             mov      rax, qword ptr [r12]
00000001420496e6  498bcc               mov      rcx, r12
00000001420496e9  ff5028               call     qword ptr [rax + 0x28]
00000001420496ec  4533c9               xor      r9d, r9d
00000001420496ef  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001420496f4  440fb6c0             movzx    r8d, al
00000001420496f8  488bd3               mov      rdx, rbx
00000001420496fb  498bce               mov      rcx, r14
00000001420496fe  e86de9ffff           call     0x142048070
0000000142049703  0fb64528             movzx    eax, byte ptr [rbp + 0x28]
0000000142049707  41884628             mov      byte ptr [r14 + 0x28], al
000000014204970b  4584ff               test     r15b, r15b
000000014204970e  7467                 je       0x142049777
0000000142049710  84c0                 test     al, al
0000000142049712  0f8543010000         jne      0x14204985b
0000000142049718  488b4f08             mov      rcx, qword ptr [rdi + 8]
000000014204971c  48837f1001           cmp      qword ptr [rdi + 0x10], 1
0000000142049721  488d4108             lea      rax, [rcx + 8]
0000000142049725  480f45c1             cmovne   rax, rcx
0000000142049729  498d8ec8000000       lea      rcx, [r14 + 0xc8]
0000000142049730  486318               movsxd   rbx, dword ptr [rax]
0000000142049733  8bd3                 mov      edx, ebx
0000000142049735  e866f19bfe           call     0x140a088a0
000000014204973a  85db                 test     ebx, ebx
000000014204973c  0f8e19010000         jle      0x14204985b
0000000142049742  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000142049746  48837f1001           cmp      qword ptr [rdi + 0x10], 1
000000014204974b  488d4108             lea      rax, [rcx + 8]
000000014204974f  480f45c8             cmovne   rcx, rax
0000000142049753  488b01               mov      rax, qword ptr [rcx]
0000000142049756  0fb70c70             movzx    ecx, word ptr [rax + rsi*2]
000000014204975a  498b86c8000000       mov      rax, qword ptr [r14 + 0xc8]
0000000142049761  81c9000000c0         or       ecx, 0xc0000000
0000000142049767  890cb0               mov      dword ptr [rax + rsi*4], ecx
000000014204976a  48ffc6               inc      rsi
000000014204976d  483bf3               cmp      rsi, rbx
0000000142049770  7cd0                 jl       0x142049742
0000000142049772  e9e4000000           jmp      0x14204985b
0000000142049777  84c0                 test     al, al
0000000142049779  750d                 jne      0x142049788
000000014204977b  40383557341002       cmp      byte ptr [rip + 0x2103457], sil
0000000142049782  0f84d3000000         je       0x14204985b
0000000142049788  488b4518             mov      rax, qword ptr [rbp + 0x18]
000000014204978c  498d8eb8000000       lea      rcx, [r14 + 0xb8]
0000000142049793  48837d2001           cmp      qword ptr [rbp + 0x20], 1
0000000142049798  488d5008             lea      rdx, [rax + 8]
000000014204979c  480f45d0             cmovne   rdx, rax
00000001420497a0  8b12                 mov      edx, dword ptr [rdx]
00000001420497a2  e8c9e7ffff           call     0x142047f70
00000001420497a7  448bfe               mov      r15d, esi
00000001420497aa  488bfe               mov      rdi, rsi
00000001420497ad  0f1f00               nop      dword ptr [rax]
00000001420497b0  488b5d18             mov      rbx, qword ptr [rbp + 0x18]
00000001420497b4  488b4d20             mov      rcx, qword ptr [rbp + 0x20]
00000001420497b8  4883f901             cmp      rcx, 1
00000001420497bc  488d5308             lea      rdx, [rbx + 8]
00000001420497c0  488bc2               mov      rax, rdx
00000001420497c3  480f45c3             cmovne   rax, rbx
00000001420497c7  443b38               cmp      r15d, dword ptr [rax]
00000001420497ca  0f8d83000000         jge      0x142049853
00000001420497d0  4883f901             cmp      rcx, 1
00000001420497d4  498d8eb8000000       lea      rcx, [r14 + 0xb8]
00000001420497db  480f45da             cmovne   rbx, rdx
00000001420497df  488b1b               mov      rbx, qword ptr [rbx]
00000001420497e2  e8e9d3ffff           call     0x142046bd0
00000001420497e7  488b4c3b18           mov      rcx, qword ptr [rbx + rdi + 0x18]
00000001420497ec  488bd0               mov      rdx, rax
00000001420497ef  41ffc7               inc      r15d
00000001420497f2  488908               mov      qword ptr [rax], rcx
00000001420497f5  488b4c3b08           mov      rcx, qword ptr [rbx + rdi + 8]
00000001420497fa  48894808             mov      qword ptr [rax + 8], rcx
00000001420497fe  488b4c3b28           mov      rcx, qword ptr [rbx + rdi + 0x28]
0000000142049803  48894810             mov      qword ptr [rax + 0x10], rcx
0000000142049807  8b4c3b30             mov      ecx, dword ptr [rbx + rdi + 0x30]
000000014204980b  894820               mov      dword ptr [rax + 0x20], ecx
000000014204980e  8b4c3b34             mov      ecx, dword ptr [rbx + rdi + 0x34]
0000000142049812  894824               mov      dword ptr [rax + 0x24], ecx
0000000142049815  8b4c3b38             mov      ecx, dword ptr [rbx + rdi + 0x38]
0000000142049819  894828               mov      dword ptr [rax + 0x28], ecx
000000014204981c  8b4c3b3c             mov      ecx, dword ptr [rbx + rdi + 0x3c]
0000000142049820  89482c               mov      dword ptr [rax + 0x2c], ecx
0000000142049823  8b443b40             mov      eax, dword ptr [rbx + rdi + 0x40]
0000000142049827  894230               mov      dword ptr [rdx + 0x30], eax
000000014204982a  8b443b44             mov      eax, dword ptr [rbx + rdi + 0x44]
000000014204982e  894234               mov      dword ptr [rdx + 0x34], eax
0000000142049831  8b443b48             mov      eax, dword ptr [rbx + rdi + 0x48]
0000000142049835  894238               mov      dword ptr [rdx + 0x38], eax
0000000142049838  89723c               mov      dword ptr [rdx + 0x3c], esi
000000014204983b  8b443b4c             mov      eax, dword ptr [rbx + rdi + 0x4c]
000000014204983f  894240               mov      dword ptr [rdx + 0x40], eax
0000000142049842  0fb6443b50           movzx    eax, byte ptr [rbx + rdi + 0x50]
0000000142049847  4883c758             add      rdi, 0x58
000000014204984b  884248               mov      byte ptr [rdx + 0x48], al
000000014204984e  e95dffffff           jmp      0x1420497b0
0000000142049853  4c8ba42498000000     mov      r12, qword ptr [rsp + 0x98]
000000014204985b  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000142049860  48ba0000000000200000 movabs   rdx, 0x200000000000
000000014204986a  498bcd               mov      rcx, r13
000000014204986d  e85e2958fe           call     0x1405cc1d0
0000000142049872  498bcd               mov      rcx, r13
0000000142049875  e8a665fbff           call     0x141fffe20
000000014204987a  498bd4               mov      rdx, r12
000000014204987d  498bce               mov      rcx, r14
0000000142049880  4883c450             add      rsp, 0x50
0000000142049884  415f                 pop      r15
0000000142049886  415e                 pop      r14
0000000142049888  415d                 pop      r13
000000014204988a  415c                 pop      r12
000000014204988c  5f                   pop      rdi
000000014204988d  5e                   pop      rsi
000000014204988e  5b                   pop      rbx
000000014204988f  e90ccdadff           jmp      0x141b265a0
