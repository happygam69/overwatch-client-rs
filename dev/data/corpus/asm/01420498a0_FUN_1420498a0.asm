; 0x1420498a0..0x14204a0e8 linear .pdata disassembly
00000001420498a0  48895c2420           mov      qword ptr [rsp + 0x20], rbx
00000001420498a5  55                   push     rbp
00000001420498a6  4154                 push     r12
00000001420498a8  4155                 push     r13
00000001420498aa  4156                 push     r14
00000001420498ac  4157                 push     r15
00000001420498ae  488dac2400deffff     lea      rbp, [rsp - 0x2200]
00000001420498b6  b800230000           mov      eax, 0x2300
00000001420498bb  e820a46700           call     0x1426c3ce0
00000001420498c0  482be0               sub      rsp, rax
00000001420498c3  488b0576c6a701       mov      rax, qword ptr [rip + 0x1a7c676]
00000001420498ca  4833c4               xor      rax, rsp
00000001420498cd  488985e0210000       mov      qword ptr [rbp + 0x21e0], rax
00000001420498d4  4c8b6908             mov      r13, qword ptr [rcx + 8]
00000001420498d8  4c8d4c2440           lea      r9, [rsp + 0x40]
00000001420498dd  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
00000001420498e7  4c8d442444           lea      r8, [rsp + 0x44]
00000001420498ec  4c03e8               add      r13, rax
00000001420498ef  488d542478           lea      rdx, [rsp + 0x78]
00000001420498f4  49c1cd22             ror      r13, 0x22
00000001420498f8  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000142049902  4c33e8               xor      r13, rax
0000000142049905  4c8bf9               mov      r15, rcx
0000000142049908  488d4c2470           lea      rcx, [rsp + 0x70]
000000014204990d  49c1cd2b             ror      r13, 0x2b
0000000142049911  e86a86fbff           call     0x142001f80
0000000142049916  448b442440           mov      r8d, dword ptr [rsp + 0x40]
000000014204991b  8b4c2444             mov      ecx, dword ptr [rsp + 0x44]
000000014204991f  4b8b94c510010000     mov      rdx, qword ptr [r13 + r8*8 + 0x110]
0000000142049927  488bda               mov      rbx, rdx
000000014204992a  4823542478           and      rdx, qword ptr [rsp + 0x78]
000000014204992f  48235c2470           and      rbx, qword ptr [rsp + 0x70]
0000000142049934  488bc2               mov      rax, rdx
0000000142049937  48d1e8               shr      rax, 1
000000014204993a  48d3eb               shr      rbx, cl
000000014204993d  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142049947  4823c1               and      rax, rcx
000000014204994a  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142049954  482bd0               sub      rdx, rax
0000000142049957  488bc2               mov      rax, rdx
000000014204995a  4823d1               and      rdx, rcx
000000014204995d  48c1e802             shr      rax, 2
0000000142049961  4823c1               and      rax, rcx
0000000142049964  4803c2               add      rax, rdx
0000000142049967  488bc8               mov      rcx, rax
000000014204996a  48c1e904             shr      rcx, 4
000000014204996e  4803c8               add      rcx, rax
0000000142049971  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204997b  4823c8               and      rcx, rax
000000014204997e  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142049988  480fafc8             imul     rcx, rax
000000014204998c  430fb6842830010000   movzx    eax, byte ptr [r8 + r13 + 0x130]
0000000142049995  48c1e938             shr      rcx, 0x38
0000000142049999  4803c8               add      rcx, rax
000000014204999c  498b8580000000       mov      rax, qword ptr [r13 + 0x80]
00000001420499a3  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
00000001420499a7  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
00000001420499b1  48c1ca38             ror      rdx, 0x38
00000001420499b5  488d4c2438           lea      rcx, [rsp + 0x38]
00000001420499ba  4803d0               add      rdx, rax
00000001420499bd  488b05d4fbb201       mov      rax, qword ptr [rip + 0x1b2fbd4]
00000001420499c4  48339098010000       xor      rdx, qword ptr [rax + 0x198]
00000001420499cb  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
00000001420499d5  4833d0               xor      rdx, rax
00000001420499d8  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
00000001420499e2  482bd0               sub      rdx, rax
00000001420499e5  0fb60507e77f01       movzx    eax, byte ptr [rip + 0x17fe707]
00000001420499ec  4833d0               xor      rdx, rax
00000001420499ef  4889542438           mov      qword ptr [rsp + 0x38], rdx
00000001420499f4  e8479a4ffe           call     0x140543440
00000001420499f9  0f1f8000000000       nop      dword ptr [rax]
0000000142049a00  780f                 js       0x142049a11
0000000142049a02  c0f300               sal      bl, 0
0000000142049a05  791b                 jns      0x142049a22
0000000142049a07  90                   nop      
0000000142049a08  90                   nop      
0000000142049a09  c6c002               mov      al, 2
0000000142049a0c  57                   push     rdi
0000000142049a0d  c6c003               mov      al, 3
0000000142049a10  e878280000           call     0x14204c28d
0000000142049a15  0f31                 rdtsc    
0000000142049a17  80c6ee               add      dh, 0xee
0000000142049a1a  77e0                 ja       0x1420499fc
0000000142049a1c  c6c340               mov      bl, 0x40
0000000142049a1f  81c7b0907916         add      edi, 0x167990b0
0000000142049a25  0f849b140000         je       0x14204aec6
0000000142049a2b  e889f60100           call     0x1420690b9
0000000142049a30  c6c51e               mov      ch, 0x1e
0000000142049a33  6820b93bf4           push     -0xbc446e0
0000000142049a38  1a933e488b44         sbb      dl, byte ptr [rbx + 0x448b483e]
0000000142049a3e  2438                 and      al, 0x38
0000000142049a40  f7db                 neg      ebx
0000000142049a42  4c8bf0               mov      r14, rax
0000000142049a45  48c1e815             shr      rax, 0x15
0000000142049a49  49c1e62b             shl      r14, 0x2b
0000000142049a4d  4c0bf0               or       r14, rax
0000000142049a50  4863c3               movsxd   rax, ebx
0000000142049a53  498b5d28             mov      rbx, qword ptr [r13 + 0x28]
0000000142049a57  4c23f0               and      r14, rax
0000000142049a5a  4c897590             mov      qword ptr [rbp - 0x70], r14
0000000142049a5e  498b8650020000       mov      rax, qword ptr [r14 + 0x250]
0000000142049a65  4533f6               xor      r14d, r14d
0000000142049a68  48894598             mov      qword ptr [rbp - 0x68], rax
0000000142049a6c  458be6               mov      r12d, r14d
0000000142049a6f  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000142049a79  482bd8               sub      rbx, rax
0000000142049a7c  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000142049a86  4833d8               xor      rbx, rax
0000000142049a89  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000142049a93  482bd8               sub      rbx, rax
0000000142049a96  48895db0             mov      qword ptr [rbp - 0x50], rbx
0000000142049a9a  4539b7c0000000       cmp      dword ptr [r15 + 0xc0], r14d
0000000142049aa1  0f8e19060000         jle      0x14204a0c0
0000000142049aa7  4889b42438230000     mov      qword ptr [rsp + 0x2338], rsi
0000000142049aaf  418bf6               mov      esi, r14d
0000000142049ab2  4889bc2440230000     mov      qword ptr [rsp + 0x2340], rdi
0000000142049aba  488d3df78b1801       lea      rdi, [rip + 0x1188bf7]
0000000142049ac1  0f29b424f0220000     movaps   xmmword ptr [rsp + 0x22f0], xmm6
0000000142049ac9  660f6f359f312d01     movdqa   xmm6, xmmword ptr [rip + 0x12d319f]
0000000142049ad1  488d8d30010000       lea      rcx, [rbp + 0x130]
0000000142049ad8  e873a1aeff           call     0x141b33c50
0000000142049add  488d053c99fd00       lea      rax, [rip + 0xfd993c]
0000000142049ae4  48c745f0ffffffff     mov      qword ptr [rbp - 0x10], 0xffffffffffffffff
0000000142049aec  488945d0             mov      qword ptr [rbp - 0x30], rax
0000000142049af0  488d4dd0             lea      rcx, [rbp - 0x30]
0000000142049af4  488d058538f300       lea      rax, [rip + 0xf33885]
0000000142049afb  48c74500ffffffff     mov      qword ptr [rbp], 0xffffffffffffffff
0000000142049b03  488945d8             mov      qword ptr [rbp - 0x28], rax
0000000142049b07  488d054a39f300       lea      rax, [rip + 0xf3394a]
0000000142049b0e  48894570             mov      qword ptr [rbp + 0x70], rax
0000000142049b12  48c74510ffffffff     mov      qword ptr [rbp + 0x10], 0xffffffffffffffff
0000000142049b1a  48c74520ffffffff     mov      qword ptr [rbp + 0x20], 0xffffffffffffffff
0000000142049b22  48c74530ffffffff     mov      qword ptr [rbp + 0x30], 0xffffffffffffffff
0000000142049b2a  48c74540ffffffff     mov      qword ptr [rbp + 0x40], 0xffffffffffffffff
0000000142049b32  48c74550ffffffff     mov      qword ptr [rbp + 0x50], 0xffffffffffffffff
0000000142049b3a  48c74560ffffffff     mov      qword ptr [rbp + 0x60], 0xffffffffffffffff
0000000142049b42  4c89b588000000       mov      qword ptr [rbp + 0x88], r14
0000000142049b49  f30f7fb598000000     movdqu   xmmword ptr [rbp + 0x98], xmm6
0000000142049b51  e84a3229ff           call     0x1412dcda0
0000000142049b56  498b8fb8000000       mov      rcx, qword ptr [r15 + 0xb8]
0000000142049b5d  488b040e             mov      rax, qword ptr [rsi + rcx]
0000000142049b61  48894538             mov      qword ptr [rbp + 0x38], rax
0000000142049b65  488b440e08           mov      rax, qword ptr [rsi + rcx + 8]
0000000142049b6a  48894568             mov      qword ptr [rbp + 0x68], rax
0000000142049b6e  0fb6052be61302       movzx    eax, byte ptr [rip + 0x213e62b]
0000000142049b75  c685e400000001       mov      byte ptr [rbp + 0xe4], 1
0000000142049b7c  3885b8010000         cmp      byte ptr [rbp + 0x1b8], al
0000000142049b82  7520                 jne      0x142049ba4
0000000142049b84  488d45d0             lea      rax, [rbp - 0x30]
0000000142049b88  c685b801000004       mov      byte ptr [rbp + 0x1b8], 4
0000000142049b8f  b204                 mov      dl, 4
0000000142049b91  488985c0010000       mov      qword ptr [rbp + 0x1c0], rax
0000000142049b98  488d8d30010000       lea      rcx, [rbp + 0x130]
0000000142049b9f  e8dc7ec1ff           call     0x141c61a80
0000000142049ba4  488d4db8             lea      rcx, [rbp - 0x48]
0000000142049ba8  48897db8             mov      qword ptr [rbp - 0x48], rdi
0000000142049bac  48c745c0ffffffff     mov      qword ptr [rbp - 0x40], 0xffffffffffffffff
0000000142049bb4  e8a72f29ff           call     0x1412dcb60
0000000142049bb9  498b87b8000000       mov      rax, qword ptr [r15 + 0xb8]
0000000142049bc0  488b4c0610           mov      rcx, qword ptr [rsi + rax + 0x10]
0000000142049bc5  0fb605d4e51302       movzx    eax, byte ptr [rip + 0x213e5d4]
0000000142049bcc  48894dc8             mov      qword ptr [rbp - 0x38], rcx
0000000142049bd0  3885d8030000         cmp      byte ptr [rbp + 0x3d8], al
0000000142049bd6  7520                 jne      0x142049bf8
0000000142049bd8  488d45b8             lea      rax, [rbp - 0x48]
0000000142049bdc  c685d803000015       mov      byte ptr [rbp + 0x3d8], 0x15
0000000142049be3  b215                 mov      dl, 0x15
0000000142049be5  488985e0030000       mov      qword ptr [rbp + 0x3e0], rax
0000000142049bec  488d8d30010000       lea      rcx, [rbp + 0x130]
0000000142049bf3  e8887ec1ff           call     0x141c61a80
0000000142049bf8  4c8d8530010000       lea      r8, [rbp + 0x130]
0000000142049bff  488bcb               mov      rcx, rbx
0000000142049c02  488d15dfe41302       lea      rdx, [rip + 0x213e4df]
0000000142049c09  e8b280c0ff           call     0x141c51cc0
0000000142049c0e  488bf8               mov      rdi, rax
0000000142049c11  4885c0               test     rax, rax
0000000142049c14  755e                 jne      0x142049c74
0000000142049c16  4883bd9800000001     cmp      qword ptr [rbp + 0x98], 1
0000000142049c1e  0f85f9030000         jne      0x14204a01d
0000000142049c24  488b9d90000000       mov      rbx, qword ptr [rbp + 0x90]
0000000142049c2b  4885db               test     rbx, rbx
0000000142049c2e  0f84dd030000         je       0x14204a011
0000000142049c34  488b13               mov      rdx, qword ptr [rbx]
0000000142049c37  4885d2               test     rdx, rdx
0000000142049c3a  741b                 je       0x142049c57
0000000142049c3c  39430c               cmp      dword ptr [rbx + 0xc], eax
0000000142049c3f  7c16                 jl       0x142049c57
0000000142049c41  488d0dd0809b01       lea      rcx, [rip + 0x19b80d0]
0000000142049c48  e843e552fe           call     0x140578190
0000000142049c4d  81630c00000080       and      dword ptr [rbx + 0xc], 0x80000000
0000000142049c54  4c8933               mov      qword ptr [rbx], r14
0000000142049c57  ba10000000           mov      edx, 0x10
0000000142049c5c  44897308             mov      dword ptr [rbx + 8], r14d
0000000142049c60  488bcb               mov      rcx, rbx
0000000142049c63  e82863b6ff           call     0x141baff90
0000000142049c68  4c89b598000000       mov      qword ptr [rbp + 0x98], r14
0000000142049c6f  e9a9030000           jmp      0x14204a01d
0000000142049c74  4c8d4c2448           lea      r9, [rsp + 0x48]
0000000142049c79  4c8d44244c           lea      r8, [rsp + 0x4c]
0000000142049c7e  488d5588             lea      rdx, [rbp - 0x78]
0000000142049c82  488d4d80             lea      rcx, [rbp - 0x80]
0000000142049c86  e8f582fbff           call     0x142001f80
0000000142049c8b  448b442448           mov      r8d, dword ptr [rsp + 0x48]
0000000142049c90  8b4c244c             mov      ecx, dword ptr [rsp + 0x4c]
0000000142049c94  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
0000000142049c9c  4c8bf2               mov      r14, rdx
0000000142049c9f  48235588             and      rdx, qword ptr [rbp - 0x78]
0000000142049ca3  4c237580             and      r14, qword ptr [rbp - 0x80]
0000000142049ca7  488bc2               mov      rax, rdx
0000000142049caa  48d1e8               shr      rax, 1
0000000142049cad  49d3ee               shr      r14, cl
0000000142049cb0  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142049cba  4823c1               and      rax, rcx
0000000142049cbd  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142049cc7  482bd0               sub      rdx, rax
0000000142049cca  488bc2               mov      rax, rdx
0000000142049ccd  4823d1               and      rdx, rcx
0000000142049cd0  48c1e802             shr      rax, 2
0000000142049cd4  4823c1               and      rax, rcx
0000000142049cd7  4803c2               add      rax, rdx
0000000142049cda  488bc8               mov      rcx, rax
0000000142049cdd  48c1e904             shr      rcx, 4
0000000142049ce1  4803c8               add      rcx, rax
0000000142049ce4  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142049cee  4823c8               and      rcx, rax
0000000142049cf1  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142049cfb  480fafc8             imul     rcx, rax
0000000142049cff  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
0000000142049d08  48c1e938             shr      rcx, 0x38
0000000142049d0c  4803c8               add      rcx, rax
0000000142049d0f  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
0000000142049d16  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142049d1a  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142049d24  48c1ca38             ror      rdx, 0x38
0000000142049d28  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142049d2d  4803d0               add      rdx, rax
0000000142049d30  488b0561f8b201       mov      rax, qword ptr [rip + 0x1b2f861]
0000000142049d37  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142049d3e  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142049d48  4833d0               xor      rdx, rax
0000000142049d4b  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142049d55  482bd0               sub      rdx, rax
0000000142049d58  0fb60594e37f01       movzx    eax, byte ptr [rip + 0x17fe394]
0000000142049d5f  4833d0               xor      rdx, rax
0000000142049d62  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000142049d67  e8d4964ffe           call     0x140543440
0000000142049d6c  0f1f4000             nop      dword ptr [rax]
0000000142049d70  761a                 jbe      0x142049d8c
0000000142049d72  86ed                 xchg     ch, ch
0000000142049d74  770f                 ja       0x142049d85
0000000142049d76  90                   nop      
0000000142049d77  90                   nop      
0000000142049d78  81ef07f43747         sub      edi, 0x4737f407
0000000142049d7e  81c08fe5b2ae         add      eax, 0xaeb2e58f
0000000142049d84  e877240100           call     0x14205c200
0000000142049d89  c7c568eb1dbe         mov      ebp, 0xbe1deb68
0000000142049d8f  e802470000           call     0x14204e496
0000000142049d94  6aff                 push     -1
0000000142049d96  c7c2a86e43a4         mov      edx, 0xa4436ea8
0000000142049d9c  c6c3d5               mov      bl, 0xd5
0000000142049d9f  e836450100           call     0x14205e2da
0000000142049da4  c0ad010c100003       shr      byte ptr [rbp + 0x100c01], 3
0000000142049dab  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142049db0  41f7de               neg      r14d
0000000142049db3  488bd8               mov      rbx, rax
0000000142049db6  48c1e815             shr      rax, 0x15
0000000142049dba  48c1e32b             shl      rbx, 0x2b
0000000142049dbe  480bd8               or       rbx, rax
0000000142049dc1  4963c6               movsxd   rax, r14d
0000000142049dc4  4c8b7590             mov      r14, qword ptr [rbp - 0x70]
0000000142049dc8  4823d8               and      rbx, rax
0000000142049dcb  48b80000001000100000 movabs   rax, 0x100010000000
0000000142049dd5  488bcb               mov      rcx, rbx
0000000142049dd8  49858630020000       test     qword ptr [r14 + 0x230], rax
0000000142049ddf  0f95c2               setne    dl
0000000142049de2  e86964fbff           call     0x142000250
0000000142049de7  488b4d98             mov      rcx, qword ptr [rbp - 0x68]
0000000142049deb  488bd7               mov      rdx, rdi
0000000142049dee  e87d45feff           call     0x14202e370
0000000142049df3  4d8b87b8000000       mov      r8, qword ptr [r15 + 0xb8]
0000000142049dfa  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142049dff  48894c2428           mov      qword ptr [rsp + 0x28], rcx
0000000142049e04  488bcb               mov      rcx, rbx
0000000142049e07  4963c4               movsxd   rax, r12d
0000000142049e0a  f3420f10440640       movss    xmm0, dword ptr [rsi + r8 + 0x40]
0000000142049e11  4d8d4820             lea      r9, [r8 + 0x20]
0000000142049e15  0fc6c000             shufps   xmm0, xmm0, 0
0000000142049e19  488d1480             lea      rdx, [rax + rax*4]
0000000142049e1d  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142049e22  48c1e204             shl      rdx, 4
0000000142049e26  498d4030             lea      rax, [r8 + 0x30]
0000000142049e2a  4803c2               add      rax, rdx
0000000142049e2d  4c03ca               add      r9, rdx
0000000142049e30  498bd6               mov      rdx, r14
0000000142049e33  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142049e38  4533c0               xor      r8d, r8d
0000000142049e3b  e8d0fafaff           call     0x141ff9910
0000000142049e40  498b8fb8000000       mov      rcx, qword ptr [r15 + 0xb8]
0000000142049e47  4c8d4c2450           lea      r9, [rsp + 0x50]
0000000142049e4c  8b8734010000         mov      eax, dword ptr [rdi + 0x134]
0000000142049e52  4c8d442438           lea      r8, [rsp + 0x38]
0000000142049e57  488d55a8             lea      rdx, [rbp - 0x58]
0000000142049e5b  89440e44             mov      dword ptr [rsi + rcx + 0x44], eax
0000000142049e5f  488d4da0             lea      rcx, [rbp - 0x60]
0000000142049e63  e828ebfcff           call     0x142018990
0000000142049e68  448b442450           mov      r8d, dword ptr [rsp + 0x50]
0000000142049e6d  8b4c2438             mov      ecx, dword ptr [rsp + 0x38]
0000000142049e71  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
0000000142049e79  488bda               mov      rbx, rdx
0000000142049e7c  482355a8             and      rdx, qword ptr [rbp - 0x58]
0000000142049e80  48235da0             and      rbx, qword ptr [rbp - 0x60]
0000000142049e84  488bc2               mov      rax, rdx
0000000142049e87  48d1e8               shr      rax, 1
0000000142049e8a  48d3eb               shr      rbx, cl
0000000142049e8d  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142049e97  4823c1               and      rax, rcx
0000000142049e9a  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142049ea4  482bd0               sub      rdx, rax
0000000142049ea7  488bc2               mov      rax, rdx
0000000142049eaa  4823d1               and      rdx, rcx
0000000142049ead  48c1e802             shr      rax, 2
0000000142049eb1  4823c1               and      rax, rcx
0000000142049eb4  4803c2               add      rax, rdx
0000000142049eb7  488bc8               mov      rcx, rax
0000000142049eba  48c1e904             shr      rcx, 4
0000000142049ebe  4803c8               add      rcx, rax
0000000142049ec1  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142049ecb  4823c8               and      rcx, rax
0000000142049ece  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142049ed8  480fafc8             imul     rcx, rax
0000000142049edc  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
0000000142049ee5  48c1e938             shr      rcx, 0x38
0000000142049ee9  4803c8               add      rcx, rax
0000000142049eec  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
0000000142049ef3  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142049ef7  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142049f01  48c1ca38             ror      rdx, 0x38
0000000142049f05  4803d0               add      rdx, rax
0000000142049f08  488b0589f6b201       mov      rax, qword ptr [rip + 0x1b2f689]
0000000142049f0f  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142049f16  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142049f20  4833d0               xor      rdx, rax
0000000142049f23  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142049f2d  482bd0               sub      rdx, rax
0000000142049f30  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142049f35  0fb605b7e17f01       movzx    eax, byte ptr [rip + 0x17fe1b7]
0000000142049f3c  4833d0               xor      rdx, rax
0000000142049f3f  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000142049f44  e8f7944ffe           call     0x140543440
0000000142049f49  0f1f8000000000       nop      dword ptr [rax]
0000000142049f50  7228                 jb       0x142049f7a
0000000142049f52  8ac0                 mov      al, al
0000000142049f54  7328                 jae      0x142049f7e
0000000142049f56  90                   nop      
0000000142049f57  90                   nop      
0000000142049f58  6690                 nop      
0000000142049f5a  56                   push     rsi
0000000142049f5b  e8732d0100           call     0x14205ccd3
0000000142049f60  e8e5440100           call     0x14205e44a
0000000142049f65  e8ebac0000           call     0x142054c55
0000000142049f6a  80c3aa               add      bl, 0xaa
0000000142049f6d  81e8721a201b         sub      eax, 0x1b201a72
0000000142049f73  80c033               add      al, 0x33
0000000142049f76  c7c18e2772f3         mov      ecx, 0xf372278e
0000000142049f7c  81c773dc944d         add      edi, 0x4d94dc73
0000000142049f82  0f84da940000         je       0x142053462
0000000142049f88  a1a8b8488b442430f7   movabs   eax, dword ptr [0xf73024448b48b8a8]
0000000142049f91  db410f               fild     dword ptr [rcx + 0xf]
0000000142049f94  104518               adc      byte ptr [rbp + 0x18], al
0000000142049f97  488bc8               mov      rcx, rax
0000000142049f9a  48c1e815             shr      rax, 0x15
0000000142049f9e  48c1e12b             shl      rcx, 0x2b
0000000142049fa2  480bc8               or       rcx, rax
0000000142049fa5  4863c3               movsxd   rax, ebx
0000000142049fa8  4823c8               and      rcx, rax
0000000142049fab  0f1181b8020000       movups   xmmword ptr [rcx + 0x2b8], xmm0
0000000142049fb2  4883bd9800000001     cmp      qword ptr [rbp + 0x98], 1
0000000142049fba  755e                 jne      0x14204a01a
0000000142049fbc  488b9d90000000       mov      rbx, qword ptr [rbp + 0x90]
0000000142049fc3  4885db               test     rbx, rbx
0000000142049fc6  7446                 je       0x14204a00e
0000000142049fc8  488b13               mov      rdx, qword ptr [rbx]
0000000142049fcb  4885d2               test     rdx, rdx
0000000142049fce  7421                 je       0x142049ff1
0000000142049fd0  837b0c00             cmp      dword ptr [rbx + 0xc], 0
0000000142049fd4  7c1b                 jl       0x142049ff1
0000000142049fd6  488d0d3b7d9b01       lea      rcx, [rip + 0x19b7d3b]
0000000142049fdd  e8aee152fe           call     0x140578190
0000000142049fe2  4533f6               xor      r14d, r14d
0000000142049fe5  81630c00000080       and      dword ptr [rbx + 0xc], 0x80000000
0000000142049fec  4c8933               mov      qword ptr [rbx], r14
0000000142049fef  eb03                 jmp      0x142049ff4
0000000142049ff1  4533f6               xor      r14d, r14d
0000000142049ff4  ba10000000           mov      edx, 0x10
0000000142049ff9  44897308             mov      dword ptr [rbx + 8], r14d
0000000142049ffd  488bcb               mov      rcx, rbx
000000014204a000  e88b5fb6ff           call     0x141baff90
000000014204a005  4c89b598000000       mov      qword ptr [rbp + 0x98], r14
000000014204a00c  eb0f                 jmp      0x14204a01d
000000014204a00e  4533f6               xor      r14d, r14d
000000014204a011  4c89b598000000       mov      qword ptr [rbp + 0x98], r14
000000014204a018  eb03                 jmp      0x14204a01d
000000014204a01a  4533f6               xor      r14d, r14d
000000014204a01d  4883bd8800000001     cmp      qword ptr [rbp + 0x88], 1
000000014204a025  7548                 jne      0x14204a06f
000000014204a027  488b9d80000000       mov      rbx, qword ptr [rbp + 0x80]
000000014204a02e  4885db               test     rbx, rbx
000000014204a031  7435                 je       0x14204a068
000000014204a033  488b13               mov      rdx, qword ptr [rbx]
000000014204a036  4885d2               test     rdx, rdx
000000014204a039  741c                 je       0x14204a057
000000014204a03b  837b0c00             cmp      dword ptr [rbx + 0xc], 0
000000014204a03f  7c16                 jl       0x14204a057
000000014204a041  488d0dd07c9b01       lea      rcx, [rip + 0x19b7cd0]
000000014204a048  e843e152fe           call     0x140578190
000000014204a04d  4c8933               mov      qword ptr [rbx], r14
000000014204a050  81630c00000080       and      dword ptr [rbx + 0xc], 0x80000000
000000014204a057  ba10000000           mov      edx, 0x10
000000014204a05c  44897308             mov      dword ptr [rbx + 8], r14d
000000014204a060  488bcb               mov      rcx, rbx
000000014204a063  e8285fb6ff           call     0x141baff90
000000014204a068  4c89b588000000       mov      qword ptr [rbp + 0x88], r14
000000014204a06f  488d058a98f300       lea      rax, [rip + 0xf3988a]
000000014204a076  488d8d30010000       lea      rcx, [rbp + 0x130]
000000014204a07d  48898530010000       mov      qword ptr [rbp + 0x130], rax
000000014204a084  e8a779c1ff           call     0x141c61a30
000000014204a089  488b5db0             mov      rbx, qword ptr [rbp - 0x50]
000000014204a08d  488d3d24861801       lea      rdi, [rip + 0x1188624]
000000014204a094  41ffc4               inc      r12d
000000014204a097  4883c650             add      rsi, 0x50
000000014204a09b  453ba7c0000000       cmp      r12d, dword ptr [r15 + 0xc0]
000000014204a0a2  0f8c29faffff         jl       0x142049ad1
000000014204a0a8  0f28b424f0220000     movaps   xmm6, xmmword ptr [rsp + 0x22f0]
000000014204a0b0  488bbc2440230000     mov      rdi, qword ptr [rsp + 0x2340]
000000014204a0b8  488bb42438230000     mov      rsi, qword ptr [rsp + 0x2338]
000000014204a0c0  488b8de0210000       mov      rcx, qword ptr [rbp + 0x21e0]
000000014204a0c7  4833cc               xor      rcx, rsp
000000014204a0ca  e8719c6700           call     0x1426c3d40
000000014204a0cf  488b9c2448230000     mov      rbx, qword ptr [rsp + 0x2348]
000000014204a0d7  4881c400230000       add      rsp, 0x2300
000000014204a0de  415f                 pop      r15
000000014204a0e0  415e                 pop      r14
000000014204a0e2  415d                 pop      r13
000000014204a0e4  415c                 pop      r12
000000014204a0e6  5d                   pop      rbp
000000014204a0e7  c3                   ret      
