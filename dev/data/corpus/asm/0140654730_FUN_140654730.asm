; 0x140654730..0x140654c50 linear .pdata disassembly
0000000140654730  48894c2408           mov      qword ptr [rsp + 8], rcx
0000000140654735  53                   push     rbx
0000000140654736  55                   push     rbp
0000000140654737  57                   push     rdi
0000000140654738  4154                 push     r12
000000014065473a  4155                 push     r13
000000014065473c  4156                 push     r14
000000014065473e  4157                 push     r15
0000000140654740  4881ec80000000       sub      rsp, 0x80
0000000140654747  488b5108             mov      rdx, qword ptr [rcx + 8]
000000014065474b  488be9               mov      rbp, rcx
000000014065474e  48bb1e6d2e7b32952b62 movabs   rbx, 0x622b95327b2e6d1e
0000000140654758  488d4c2440           lea      rcx, [rsp + 0x40]
000000014065475d  4803d3               add      rdx, rbx
0000000140654760  48bf8144e4d078acc0d6 movabs   rdi, 0xd6c0ac78d0e44481
000000014065476a  4833d7               xor      rdx, rdi
000000014065476d  e8eee3ffff           call     0x140652b60
0000000140654772  488b4d08             mov      rcx, qword ptr [rbp + 8]
0000000140654776  4803cb               add      rcx, rbx
0000000140654779  4833cf               xor      rcx, rdi
000000014065477c  e86f64efff           call     0x14054abf0
0000000140654781  4c8d8424d0000000     lea      r8, [rsp + 0xd0]
0000000140654789  488d542424           lea      rdx, [rsp + 0x24]
000000014065478e  4c8d6050             lea      r12, [rax + 0x50]
0000000140654792  498bcc               mov      rcx, r12
0000000140654795  e806d06100           call     0x140c717a0
000000014065479a  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
000000014065479f  33ff                 xor      edi, edi
00000001406547a1  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
00000001406547a6  4533ed               xor      r13d, r13d
00000001406547a9  0fb6c8               movzx    ecx, al
00000001406547ac  888424c8000000       mov      byte ptr [rsp + 0xc8], al
00000001406547b3  897c2420             mov      dword ptr [rsp + 0x20], edi
00000001406547b7  49b8a9ff70a0157139ba movabs   r8, 0xba397115a070ffa9
00000001406547c1  49b9891a91c7a9aa9440 movabs   r9, 0x4094aaa9c7911a89
00000001406547cb  4489ac24d8000000     mov      dword ptr [rsp + 0xd8], r13d
00000001406547d3  49ba38dd47fa90a91911 movabs   r10, 0x1119a990fa47dd38
00000001406547dd  4c897c2430           mov      qword ptr [rsp + 0x30], r15
00000001406547e2  4c89742438           mov      qword ptr [rsp + 0x38], r14
00000001406547e7  41397f08             cmp      dword ptr [r15 + 8], edi
00000001406547eb  7523                 jne      0x140654810
00000001406547ed  41397e08             cmp      dword ptr [r14 + 8], edi
00000001406547f1  0f8446040000         je       0x140654c3d
00000001406547f7  498b06               mov      rax, qword ptr [r14]
00000001406547fa  41bd01000000         mov      r13d, 1
0000000140654800  4489ac24d8000000     mov      dword ptr [rsp + 0xd8], r13d
0000000140654808  488b18               mov      rbx, qword ptr [rax]
000000014065480b  e9fa000000           jmp      0x14065490a
0000000140654810  498b07               mov      rax, qword ptr [r15]
0000000140654813  bf01000000           mov      edi, 1
0000000140654818  897c2420             mov      dword ptr [rsp + 0x20], edi
000000014065481c  488b10               mov      rdx, qword ptr [rax]
000000014065481f  4933d0               xor      rdx, r8
0000000140654822  4903d1               add      rdx, r9
0000000140654825  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140654830  f8                   clc      
0000000140654831  7314                 jae      0x140654847
0000000140654833  0f8cceff0100         jl       0x140674807
0000000140654839  80ebca               sub      bl, 0xca
000000014065483c  81c7bc8a730c         add      edi, 0xc738abc
0000000140654842  83c1e2               add      ecx, -0x1e
0000000140654845  0f8873f70100         js       0x140673fbe
000000014065484b  53                   push     rbx
000000014065484c  0f84731c0000         je       0x1406564c5
0000000140654852  59                   pop      rcx
0000000140654853  81eaf10d8a0f         sub      edx, 0xf8a0df1
0000000140654859  6a7c                 push     0x7c
000000014065485b  80c00a               add      al, 0xa
000000014065485e  0f8082270100         jo       0x140666fe6
0000000140654864  793e                 jns      0x1406548a4
0000000140654866  4b69ac60e5020fb605583e1f imul     rbp, qword ptr [r8 + r12*2 - 0x49f0fd1b], 0x1f3e5805
0000000140654872  03488b               add      ecx, dword ptr [rax - 0x75]
0000000140654875  ca48c1               retf     0xc148
0000000140654878  e138                 loope    0x1406548b2
000000014065487a  48c1ea08             shr      rdx, 8
000000014065487e  480bca               or       rcx, rdx
0000000140654881  4903ca               add      rcx, r10
0000000140654884  4833c8               xor      rcx, rax
0000000140654887  48894c2428           mov      qword ptr [rsp + 0x28], rcx
000000014065488c  488d4c2428           lea      rcx, [rsp + 0x28]
0000000140654891  e81aeceeff           call     0x1405434b0
0000000140654896  488b442428           mov      rax, qword ptr [rsp + 0x28]
000000014065489b  488bd8               mov      rbx, rax
000000014065489e  48c1e021             shl      rax, 0x21
00000001406548a2  48c1eb1f             shr      rbx, 0x1f
00000001406548a6  480bd8               or       rbx, rax
00000001406548a9  0f1f8000000000       nop      dword ptr [rax]
00000001406548b0  81fc000b0000         cmp      esp, 0xb00
00000001406548b6  7703                 ja       0x1406548bb
00000001406548b8  83ecf9               sub      esp, -7
00000001406548bb  7508                 jne      0x1406548c5
00000001406548bd  7406                 je       0x1406548c5
00000001406548bf  e800000000           call     0x1406548c4
00000001406548c4  c3                   ret      
00000001406548c5  50                   push     rax
00000001406548c6  ebff                 jmp      0x1406548c7
00000001406548c8  c05880e7             rcr      byte ptr [rax - 0x80], 0xe7
00000001406548cc  ff710b               push     qword ptr [rcx + 0xb]
00000001406548cf  90                   nop      
00000001406548d0  90                   nop      
00000001406548d1  6690                 nop      
00000001406548d3  80eaff               sub      dl, 0xff
00000001406548d6  f6dd                 neg      ch
00000001406548d8  0f8271080000         jb       0x14065514f
00000001406548de  e871130000           call     0x140655c54
00000001406548e3  e871f90100           call     0x140674259
00000001406548e8  80ebca               sub      bl, 0xca
00000001406548eb  81c0d26ef3c6         add      eax, 0xc6f36ed2
00000001406548f1  30a996488b05         xor      byte ptr [rcx + 0x58b4896], ch
00000001406548f7  9d                   popfq    
00000001406548f8  4c52                 push     rdx
00000001406548fa  030f                 add      ecx, dword ptr [rdi]
00000001406548fc  b68c                 mov      dh, 0x8c
00000001406548fe  24c8                 and      al, 0xc8
0000000140654900  0000                 add      byte ptr [rax], al
0000000140654902  004833               add      byte ptr [rax + 0x33], cl
0000000140654905  98                   cwde     
0000000140654906  ac                   lodsb    al, byte ptr [rsi]
0000000140654907  0000                 add      byte ptr [rax], al
0000000140654909  004885               add      byte ptr [rax - 0x7b], cl
000000014065490c  db0f                 fisttp   dword ptr [rdi]
000000014065490e  842a                 test     byte ptr [rdx], ch
0000000140654910  0300                 add      eax, dword ptr [rax]
0000000140654912  004889               add      byte ptr [rax - 0x77], cl
0000000140654915  7424                 je       0x14065493b
0000000140654917  780f                 js       0x140654928
0000000140654919  29742460             sub      dword ptr [rsp + 0x60], esi
000000014065491d  f30f10353bc59202     movss    xmm6, dword ptr [rip + 0x292c53b]
0000000140654925  837d5400             cmp      dword ptr [rbp + 0x54], 0
0000000140654929  0f84f8020000         je       0x140654c27
000000014065492f  84c9                 test     cl, cl
0000000140654931  0f8486010000         je       0x140654abd
0000000140654937  498bcc               mov      rcx, r12
000000014065493a  e811195900           call     0x140be6250
000000014065493f  8b7c2424             mov      edi, dword ptr [rsp + 0x24]
0000000140654943  0fb7ab14120000       movzx    ebp, word ptr [rbx + 0x1214]
000000014065494a  440fb7b316120000     movzx    r14d, word ptr [rbx + 0x1216]
0000000140654952  3bbc24d0000000       cmp      edi, dword ptr [rsp + 0xd0]
0000000140654959  0f8704010000         ja       0x140654a63
000000014065495f  4533ed               xor      r13d, r13d
0000000140654962  498bcc               mov      rcx, r12
0000000140654965  e856105900           call     0x140be59c0
000000014065496a  f3410f588424a0000000 addss    xmm0, dword ptr [r12 + 0xa0]
0000000140654974  f30f59c6             mulss    xmm0, xmm6
0000000140654978  f3440f2cd0           cvttss2si r10d, xmm0
000000014065497d  83ff02               cmp      edi, 2
0000000140654980  7650                 jbe      0x1406549d2
0000000140654982  8d47ff               lea      eax, [rdi - 1]
0000000140654985  83e001               and      eax, 1
0000000140654988  448b8c83f0110000     mov      r9d, dword ptr [rbx + rax*4 + 0x11f0]
0000000140654990  8bc7                 mov      eax, edi
0000000140654992  83e001               and      eax, 1
0000000140654995  418bd1               mov      edx, r9d
0000000140654998  339483f0110000       xor      edx, dword ptr [rbx + rax*4 + 0x11f0]
000000014065499f  4123d1               and      edx, r9d
00000001406549a2  742e                 je       0x1406549d2
00000001406549a4  448b831c120000       mov      r8d, dword ptr [rbx + 0x121c]
00000001406549ab  418bc8               mov      ecx, r8d
00000001406549ae  4133c9               xor      ecx, r9d
00000001406549b1  418bc0               mov      eax, r8d
00000001406549b4  f7d0                 not      eax
00000001406549b6  23c8                 and      ecx, eax
00000001406549b8  23ca                 and      ecx, edx
00000001406549ba  7416                 je       0x1406549d2
00000001406549bc  44382ddd803703       cmp      byte ptr [rip + 0x33780dd], r13b
00000001406549c3  7403                 je       0x1406549c8
00000001406549c5  83e1fe               and      ecx, 0xfffffffe
00000001406549c8  440bc1               or       r8d, ecx
00000001406549cb  4489831c120000       mov      dword ptr [rbx + 0x121c], r8d
00000001406549d2  44382d9f803703       cmp      byte ptr [rip + 0x337809f], r13b
00000001406549d9  744b                 je       0x140654a26
00000001406549db  3bbc24d0000000       cmp      edi, dword ptr [rsp + 0xd0]
00000001406549e2  7433                 je       0x140654a17
00000001406549e4  448b83b8120000       mov      r8d, dword ptr [rbx + 0x12b8]
00000001406549eb  418bcd               mov      ecx, r13d
00000001406549ee  498bd5               mov      rdx, r13
00000001406549f1  4585c0               test     r8d, r8d
00000001406549f4  7e21                 jle      0x140654a17
00000001406549f6  4c8b8bb0120000       mov      r9, qword ptr [rbx + 0x12b0]
00000001406549fd  498d4104             lea      rax, [r9 + 4]
0000000140654a01  3938                 cmp      dword ptr [rax], edi
0000000140654a03  0f84e2000000         je       0x140654aeb
0000000140654a09  ffc1                 inc      ecx
0000000140654a0b  48ffc2               inc      rdx
0000000140654a0e  4883c008             add      rax, 8
0000000140654a12  413bc8               cmp      ecx, r8d
0000000140654a15  7cea                 jl       0x140654a01
0000000140654a17  6689ab14120000       mov      word ptr [rbx + 0x1214], bp
0000000140654a1e  664489b316120000     mov      word ptr [rbx + 0x1216], r14w
0000000140654a26  450fb7ca             movzx    r9d, r10w
0000000140654a2a  488d9310120000       lea      rdx, [rbx + 0x1210]
0000000140654a31  448bc7               mov      r8d, edi
0000000140654a34  488d8b300e0000       lea      rcx, [rbx + 0xe30]
0000000140654a3b  e870e55b00           call     0x140c12fb0
0000000140654a40  ffc7                 inc      edi
0000000140654a42  4488ab20120000       mov      byte ptr [rbx + 0x1220], r13b
0000000140654a49  3bbc24d0000000       cmp      edi, dword ptr [rsp + 0xd0]
0000000140654a50  0f860cffffff         jbe      0x140654962
0000000140654a56  448bac24d8000000     mov      r13d, dword ptr [rsp + 0xd8]
0000000140654a5e  4c8b7c2430           mov      r15, qword ptr [rsp + 0x30]
0000000140654a63  33ff                 xor      edi, edi
0000000140654a65  c7831612000000000000 mov      dword ptr [rbx + 0x1216], 0
0000000140654a6f  488d9324120000       lea      rdx, [rbx + 0x1224]
0000000140654a76  89bb1c120000         mov      dword ptr [rbx + 0x121c], edi
0000000140654a7c  488d8b10120000       lea      rcx, [rbx + 0x1210]
0000000140654a83  6689bb14120000       mov      word ptr [rbx + 0x1214], di
0000000140654a8a  6689bb1a120000       mov      word ptr [rbx + 0x121a], di
0000000140654a91  66c783201200000001   mov      word ptr [rbx + 0x1220], 0x100
0000000140654a9a  e831eb5b00           call     0x140c135d0
0000000140654a9f  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
0000000140654aa4  488bac24c0000000     mov      rbp, qword ptr [rsp + 0xc0]
0000000140654aac  4088bb20120000       mov      byte ptr [rbx + 0x1220], dil
0000000140654ab3  89bbb8120000         mov      dword ptr [rbx + 0x12b8], edi
0000000140654ab9  8b7c2420             mov      edi, dword ptr [rsp + 0x20]
0000000140654abd  413b7f08             cmp      edi, dword ptr [r15 + 8]
0000000140654ac1  7546                 jne      0x140654b09
0000000140654ac3  453b6e08             cmp      r13d, dword ptr [r14 + 8]
0000000140654ac7  0f8466010000         je       0x140654c33
0000000140654acd  4963c5               movsxd   rax, r13d
0000000140654ad0  488bc8               mov      rcx, rax
0000000140654ad3  448d6801             lea      r13d, [rax + 1]
0000000140654ad7  498b06               mov      rax, qword ptr [r14]
0000000140654ada  4489ac24d8000000     mov      dword ptr [rsp + 0xd8], r13d
0000000140654ae2  488b1cc8             mov      rbx, qword ptr [rax + rcx*8]
0000000140654ae6  e92a010000           jmp      0x140654c15
0000000140654aeb  410fb704d1           movzx    eax, word ptr [r9 + rdx*8]
0000000140654af0  66898314120000       mov      word ptr [rbx + 0x1214], ax
0000000140654af7  410fb744d102         movzx    eax, word ptr [r9 + rdx*8 + 2]
0000000140654afd  66898316120000       mov      word ptr [rbx + 0x1216], ax
0000000140654b04  e91dffffff           jmp      0x140654a26
0000000140654b09  4863c7               movsxd   rax, edi
0000000140654b0c  488bc8               mov      rcx, rax
0000000140654b0f  8d7801               lea      edi, [rax + 1]
0000000140654b12  498b07               mov      rax, qword ptr [r15]
0000000140654b15  897c2420             mov      dword ptr [rsp + 0x20], edi
0000000140654b19  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140654b1d  48b8a9ff70a0157139ba movabs   rax, 0xba397115a070ffa9
0000000140654b27  4833d0               xor      rdx, rax
0000000140654b2a  48b8891a91c7a9aa9440 movabs   rax, 0x4094aaa9c7911a89
0000000140654b34  4803d0               add      rdx, rax
0000000140654b37  660f1f840000000000   nop      word ptr [rax + rax]
0000000140654b40  7417                 je       0x140654b59
0000000140654b42  86d2                 xchg     dl, dl
0000000140654b44  7510                 jne      0x140654b56
0000000140654b46  90                   nop      
0000000140654b47  90                   nop      
0000000140654b48  80e839               sub      al, 0x39
0000000140654b4b  5f                   pop      rdi
0000000140654b4c  c6c570               mov      ch, 0x70
0000000140654b4f  c6c78e               mov      bh, 0x8e
0000000140654b52  c7c643947524         mov      esi, 0x24759443
0000000140654b58  e8eb210100           call     0x140666d48
0000000140654b5d  f6da                 neg      dl
0000000140654b5f  7c8a                 jl       0x140654aeb
0000000140654b61  80e81a               sub      al, 0x1a
0000000140654b64  e86c280100           call     0x1406673d5
0000000140654b69  5d                   pop      rbp
0000000140654b6a  0f31                 rdtsc    
0000000140654b6c  e8ef2d0100           call     0x140667960
0000000140654b71  c6c0b5               mov      al, 0xb5
0000000140654b74  81c3e150ceb2         add      ebx, 0xb2ce50e1
0000000140654b7a  01a1488bca48         add      dword ptr [rcx + 0x48ca8b48], esp
0000000140654b80  b838dd47fa           mov      eax, 0xfa47dd38
0000000140654b85  90                   nop      
0000000140654b86  a9191148c1           test     eax, 0xc1481119
0000000140654b8b  e138                 loope    0x140654bc5
0000000140654b8d  48c1ea08             shr      rdx, 8
0000000140654b91  480bca               or       rcx, rdx
0000000140654b94  4803c8               add      rcx, rax
0000000140654b97  0fb6052d3b1f03       movzx    eax, byte ptr [rip + 0x31f3b2d]
0000000140654b9e  4833c8               xor      rcx, rax
0000000140654ba1  48894c2428           mov      qword ptr [rsp + 0x28], rcx
0000000140654ba6  488d4c2428           lea      rcx, [rsp + 0x28]
0000000140654bab  e800e9eeff           call     0x1405434b0
0000000140654bb0  488b442428           mov      rax, qword ptr [rsp + 0x28]
0000000140654bb5  488bd8               mov      rbx, rax
0000000140654bb8  48c1e021             shl      rax, 0x21
0000000140654bbc  48c1eb1f             shr      rbx, 0x1f
0000000140654bc0  480bd8               or       rbx, rax
0000000140654bc3  80e7ff               and      bh, 0xff
0000000140654bc6  86ed                 xchg     ch, ch
0000000140654bc8  7338                 jae      0x140654c02
0000000140654bca  90                   nop      
0000000140654bcb  90                   nop      
0000000140654bcc  f6d9                 neg      cl
0000000140654bce  80c700               add      bh, 0
0000000140654bd1  83c694               add      esi, -0x6c
0000000140654bd4  c6c7e1               mov      bh, 0xe1
0000000140654bd7  81c0732ca0f7         add      eax, 0xf7a02c73
0000000140654bdd  c7c7a53a618b         mov      edi, 0x8b613aa5
0000000140654be3  c6c134               mov      cl, 0x34
0000000140654be6  0f89085e0100         jns      0x14066a9f4
0000000140654bec  0f87cdb10000         ja       0x14065fdbf
0000000140654bf2  83c21f               add      edx, 0x1f
0000000140654bf5  81e954ea8692         sub      ecx, 0x9286ea54
0000000140654bfb  83c0eb               add      eax, -0x15
0000000140654bfe  81c383c473d5         add      ebx, 0xd573c483
0000000140654c04  119e08488b05         adc      dword ptr [rsi + 0x58b4808], ebx
0000000140654c0a  8a4952               mov      cl, byte ptr [rcx + 0x52]
0000000140654c0d  034833               add      ecx, dword ptr [rax + 0x33]
0000000140654c10  98                   cwde     
0000000140654c11  ac                   lodsb    al, byte ptr [rsi]
0000000140654c12  0000                 add      byte ptr [rax], al
0000000140654c14  004885               add      byte ptr [rax - 0x7b], cl
0000000140654c17  db                   .byte    0xdb
0000000140654c18  7419                 je       0x140654c33
0000000140654c1a  0fb68c24c8000000     movzx    ecx, byte ptr [rsp + 0xc8]
0000000140654c22  e9fefcffff           jmp      0x140654925
0000000140654c27  488d8b300e0000       lea      rcx, [rbx + 0xe30]
0000000140654c2e  e8fde95b00           call     0x140c13630
0000000140654c33  488b742478           mov      rsi, qword ptr [rsp + 0x78]
0000000140654c38  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000140654c3d  4881c480000000       add      rsp, 0x80
0000000140654c44  415f                 pop      r15
0000000140654c46  415e                 pop      r14
0000000140654c48  415d                 pop      r13
0000000140654c4a  415c                 pop      r12
0000000140654c4c  5f                   pop      rdi
0000000140654c4d  5d                   pop      rbp
0000000140654c4e  5b                   pop      rbx
0000000140654c4f  c3                   ret      
