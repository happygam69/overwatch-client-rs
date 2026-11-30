; 0x140ca9730..0x140ca9f33 linear .pdata disassembly
0000000140ca9730  4055                 push     rbp
0000000140ca9732  53                   push     rbx
0000000140ca9733  56                   push     rsi
0000000140ca9734  57                   push     rdi
0000000140ca9735  4154                 push     r12
0000000140ca9737  4155                 push     r13
0000000140ca9739  4156                 push     r14
0000000140ca973b  4157                 push     r15
0000000140ca973d  488bec               mov      rbp, rsp
0000000140ca9740  4883ec78             sub      rsp, 0x78
0000000140ca9744  488b02               mov      rax, qword ptr [rdx]
0000000140ca9747  4c8be2               mov      r12, rdx
0000000140ca974a  488bf1               mov      rsi, rcx
0000000140ca974d  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000140ca9752  b226                 mov      dl, 0x26
0000000140ca9754  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000140ca9759  498bcc               mov      rcx, r12
0000000140ca975c  ff5010               call     qword ptr [rax + 0x10]
0000000140ca975f  488d152ad20403       lea      rdx, [rip + 0x304d22a]
0000000140ca9766  4c8bf8               mov      r15, rax
0000000140ca9769  488b5808             mov      rbx, qword ptr [rax + 8]
0000000140ca976d  488bcb               mov      rcx, rbx
0000000140ca9770  4c8b03               mov      r8, qword ptr [rbx]
0000000140ca9773  41ff5010             call     qword ptr [r8 + 0x10]
0000000140ca9777  4533ed               xor      r13d, r13d
0000000140ca977a  c686771a000000       mov      byte ptr [rsi + 0x1a77], 0
0000000140ca9781  84c0                 test     al, al
0000000140ca9783  488dbe68020000       lea      rdi, [rsi + 0x268]
0000000140ca978a  488bcf               mov      rcx, rdi
0000000140ca978d  490f44dd             cmove    rbx, r13
0000000140ca9791  488bd3               mov      rdx, rbx
0000000140ca9794  e8e7aeffff           call     0x140ca4680
0000000140ca9799  f30f10477c           movss    xmm0, dword ptr [rdi + 0x7c]
0000000140ca979e  488d8ec8030000       lea      rcx, [rsi + 0x3c8]
0000000140ca97a5  f30f5905176b4602     mulss    xmm0, dword ptr [rip + 0x2466b17]
0000000140ca97ad  488bd7               mov      rdx, rdi
0000000140ca97b0  66c787300100000101   mov      word ptr [rdi + 0x130], 0x101
0000000140ca97b9  c787340100000000803f mov      dword ptr [rdi + 0x134], 0x3f800000
0000000140ca97c3  c787380100000000803f mov      dword ptr [rdi + 0x138], 0x3f800000
0000000140ca97cd  f30f588780000000     addss    xmm0, dword ptr [rdi + 0x80]
0000000140ca97d5  c7873c0100000000803f mov      dword ptr [rdi + 0x13c], 0x3f800000
0000000140ca97df  c787400100000000803f mov      dword ptr [rdi + 0x140], 0x3f800000
0000000140ca97e9  c7874801000000401cc6 mov      dword ptr [rdi + 0x148], 0xc61c4000
0000000140ca97f3  c7874c01000000401c46 mov      dword ptr [rdi + 0x14c], 0x461c4000
0000000140ca97fd  0f28d0               movaps   xmm2, xmm0
0000000140ca9800  c7875401000000401cc6 mov      dword ptr [rdi + 0x154], 0xc61c4000
0000000140ca980a  f30f104778           movss    xmm0, dword ptr [rdi + 0x78]
0000000140ca980f  f30f5fc2             maxss    xmm0, xmm2
0000000140ca9813  c7875801000000401c46 mov      dword ptr [rdi + 0x158], 0x461c4000
0000000140ca981d  f30f114778           movss    dword ptr [rdi + 0x78], xmm0
0000000140ca9822  f30f108788000000     movss    xmm0, dword ptr [rdi + 0x88]
0000000140ca982a  f30f5905926a4602     mulss    xmm0, dword ptr [rip + 0x2466a92]
0000000140ca9832  f30f58878c000000     addss    xmm0, dword ptr [rdi + 0x8c]
0000000140ca983a  0f28d0               movaps   xmm2, xmm0
0000000140ca983d  f30f108784000000     movss    xmm0, dword ptr [rdi + 0x84]
0000000140ca9845  f30f5fc2             maxss    xmm0, xmm2
0000000140ca9849  f30f118784000000     movss    dword ptr [rdi + 0x84], xmm0
0000000140ca9851  e82ab1ffff           call     0x140ca4980
0000000140ca9856  488d8e28050000       lea      rcx, [rsi + 0x528]
0000000140ca985d  488bd7               mov      rdx, rdi
0000000140ca9860  e81bb1ffff           call     0x140ca4980
0000000140ca9865  4489ae801a0000       mov      dword ptr [rsi + 0x1a80], r13d
0000000140ca986c  498bcc               mov      rcx, r12
0000000140ca986f  c786781a000001462a00 mov      dword ptr [rsi + 0x1a78], 0x2a4601
0000000140ca9879  c6867f1a000001       mov      byte ptr [rsi + 0x1a7f], 1
0000000140ca9880  c786881a000014000000 mov      dword ptr [rsi + 0x1a88], 0x14
0000000140ca988a  c786601a0000ffffffff mov      dword ptr [rsi + 0x1a60], 0xffffffff
0000000140ca9894  4488ae751a0000       mov      byte ptr [rsi + 0x1a75], r13b
0000000140ca989b  498b0424             mov      rax, qword ptr [r12]
0000000140ca989f  ff9088000000         call     qword ptr [rax + 0x88]
0000000140ca98a5  48b9be16000000000004 movabs   rcx, 0x4000000000016be
0000000140ca98af  483bc1               cmp      rax, rcx
0000000140ca98b2  7507                 jne      0x140ca98bb
0000000140ca98b4  c6867e1a000001       mov      byte ptr [rsi + 0x1a7e], 1
0000000140ca98bb  498b4710             mov      rax, qword ptr [r15 + 0x10]
0000000140ca98bf  4532f6               xor      r14b, r14b
0000000140ca98c2  0f57ff               xorps    xmm7, xmm7
0000000140ca98c5  0f57f6               xorps    xmm6, xmm6
0000000140ca98c8  bf01000000           mov      edi, 1
0000000140ca98cd  4885c0               test     rax, rax
0000000140ca98d0  7436                 je       0x140ca9908
0000000140ca98d2  0fb64804             movzx    ecx, byte ptr [rax + 4]
0000000140ca98d6  84c9                 test     cl, cl
0000000140ca98d8  7404                 je       0x140ca98de
0000000140ca98da  f30f1030             movss    xmm6, dword ptr [rax]
0000000140ca98de  0fb75006             movzx    edx, word ptr [rax + 6]
0000000140ca98e2  410f95c6             setne    r14b
0000000140ca98e6  6685d2               test     dx, dx
0000000140ca98e9  741d                 je       0x140ca9908
0000000140ca98eb  488d8ec0010000       lea      rcx, [rsi + 0x1c0]
0000000140ca98f2  6639517c             cmp      word ptr [rcx + 0x7c], dx
0000000140ca98f6  7410                 je       0x140ca9908
0000000140ca98f8  6689517c             mov      word ptr [rcx + 0x7c], dx
0000000140ca98fc  448bc7               mov      r8d, edi
0000000140ca98ff  400fb6d7             movzx    edx, dil
0000000140ca9903  e888a35101           call     0x1421c3c90
0000000140ca9908  488b5e08             mov      rbx, qword ptr [rsi + 8]
0000000140ca990c  4c8d4d48             lea      r9, [rbp + 0x48]
0000000140ca9910  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140ca991a  4c8d4550             lea      r8, [rbp + 0x50]
0000000140ca991e  4803d8               add      rbx, rax
0000000140ca9921  488d55a8             lea      rdx, [rbp - 0x58]
0000000140ca9925  48c1cb22             ror      rbx, 0x22
0000000140ca9929  488d4d60             lea      rcx, [rbp + 0x60]
0000000140ca992d  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140ca9937  4833d8               xor      rbx, rax
0000000140ca993a  48c1cb2b             ror      rbx, 0x2b
0000000140ca993e  e81d300000           call     0x140cac960
0000000140ca9943  8b5548               mov      edx, dword ptr [rbp + 0x48]
0000000140ca9946  49b85555555555555555 movabs   r8, 0x5555555555555555
0000000140ca9950  8b4d50               mov      ecx, dword ptr [rbp + 0x50]
0000000140ca9953  4c8b7d60             mov      r15, qword ptr [rbp + 0x60]
0000000140ca9957  488b84d310010000     mov      rax, qword ptr [rbx + rdx*8 + 0x110]
0000000140ca995f  4c23f8               and      r15, rax
0000000140ca9962  49d3ef               shr      r15, cl
0000000140ca9965  488b4da8             mov      rcx, qword ptr [rbp - 0x58]
0000000140ca9969  4823c8               and      rcx, rax
0000000140ca996c  488bc1               mov      rax, rcx
0000000140ca996f  48d1e8               shr      rax, 1
0000000140ca9972  4923c0               and      rax, r8
0000000140ca9975  49b83333333333333333 movabs   r8, 0x3333333333333333
0000000140ca997f  482bc8               sub      rcx, rax
0000000140ca9982  488bc1               mov      rax, rcx
0000000140ca9985  4923c8               and      rcx, r8
0000000140ca9988  48c1e802             shr      rax, 2
0000000140ca998c  4923c0               and      rax, r8
0000000140ca998f  4803c1               add      rax, rcx
0000000140ca9992  488bc8               mov      rcx, rax
0000000140ca9995  48c1e904             shr      rcx, 4
0000000140ca9999  4803c8               add      rcx, rax
0000000140ca999c  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140ca99a6  4823c8               and      rcx, rax
0000000140ca99a9  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140ca99b3  480fafc8             imul     rcx, rax
0000000140ca99b7  0fb6841a30010000     movzx    eax, byte ptr [rdx + rbx + 0x130]
0000000140ca99bf  48c1e938             shr      rcx, 0x38
0000000140ca99c3  4803c8               add      rcx, rax
0000000140ca99c6  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140ca99cd  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140ca99d1  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140ca99db  48c1ca38             ror      rdx, 0x38
0000000140ca99df  488d4d58             lea      rcx, [rbp + 0x58]
0000000140ca99e3  4803d0               add      rdx, rax
0000000140ca99e6  488b05abfbec02       mov      rax, qword ptr [rip + 0x2ecfbab]
0000000140ca99ed  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140ca99f4  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140ca99fe  4833d0               xor      rdx, rax
0000000140ca9a01  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140ca9a0b  482bd0               sub      rdx, rax
0000000140ca9a0e  0fb605dee6b902       movzx    eax, byte ptr [rip + 0x2b9e6de]
0000000140ca9a15  4833d0               xor      rdx, rax
0000000140ca9a18  48895558             mov      qword ptr [rbp + 0x58], rdx
0000000140ca9a1c  e81f9a89ff           call     0x140543440
0000000140ca9a21  751f                 jne      0x140ca9a42
0000000140ca9a23  8ac0                 mov      al, al
0000000140ca9a25  7427                 je       0x140ca9a4e
0000000140ca9a27  c6c66d               mov      dh, 0x6d
0000000140ca9a2a  f6db                 neg      bl
0000000140ca9a2c  80ebc7               sub      bl, 0xc7
0000000140ca9a2f  83c72c               add      edi, 0x2c
0000000140ca9a32  80c522               add      ch, 0x22
0000000140ca9a35  80c05f               add      al, 0x5f
0000000140ca9a38  c7c7a6907509         mov      edi, 0x97590a6
0000000140ca9a3e  c6c5bb               mov      ch, 0xbb
0000000140ca9a41  e875f70000           call     0x140cb91bb
0000000140ca9a46  e875130100           call     0x140cbadc0
0000000140ca9a4b  56                   push     rsi
0000000140ca9a4c  0f80740c0000         jo       0x140caa6c6
0000000140ca9a52  80e9b9               sub      cl, 0xb9
0000000140ca9a55  80c095               add      al, 0x95
0000000140ca9a58  4b6b9ee6488b4558     imul     rbx, qword ptr [r14 + 0x458b48e6], 0x58
0000000140ca9a60  41f7df               neg      r15d
0000000140ca9a63  488bc8               mov      rcx, rax
0000000140ca9a66  48c1e815             shr      rax, 0x15
0000000140ca9a6a  48c1e12b             shl      rcx, 0x2b
0000000140ca9a6e  480bc8               or       rcx, rax
0000000140ca9a71  4963c7               movsxd   rax, r15d
0000000140ca9a74  4823c8               and      rcx, rax
0000000140ca9a77  0f84ad000000         je       0x140ca9b2a
0000000140ca9a7d  488b4158             mov      rax, qword ptr [rcx + 0x58]
0000000140ca9a81  480fbae017           bt       rax, 0x17
0000000140ca9a86  7305                 jae      0x140ca9a8d
0000000140ca9a88  418bfd               mov      edi, r13d
0000000140ca9a8b  eb35                 jmp      0x140ca9ac2
0000000140ca9a8d  480fbae018           bt       rax, 0x18
0000000140ca9a92  722e                 jb       0x140ca9ac2
0000000140ca9a94  480fbae019           bt       rax, 0x19
0000000140ca9a99  7307                 jae      0x140ca9aa2
0000000140ca9a9b  bf02000000           mov      edi, 2
0000000140ca9aa0  eb20                 jmp      0x140ca9ac2
0000000140ca9aa2  480fbae01a           bt       rax, 0x1a
0000000140ca9aa7  7307                 jae      0x140ca9ab0
0000000140ca9aa9  bf03000000           mov      edi, 3
0000000140ca9aae  eb12                 jmp      0x140ca9ac2
0000000140ca9ab0  480fbae01b           bt       rax, 0x1b
0000000140ca9ab5  bfffffffff           mov      edi, 0xffffffff
0000000140ca9aba  b904000000           mov      ecx, 4
0000000140ca9abf  0f42f9               cmovb    edi, ecx
0000000140ca9ac2  48c1e81c             shr      rax, 0x1c
0000000140ca9ac6  49bf28a398471a42e201 movabs   r15, 0x1e2421a4798a328
0000000140ca9ad0  2401                 and      al, 1
0000000140ca9ad2  89be601a0000         mov      dword ptr [rsi + 0x1a60], edi
0000000140ca9ad8  8886751a0000         mov      byte ptr [rsi + 0x1a75], al
0000000140ca9ade  4c39aed81a0000       cmp      qword ptr [rsi + 0x1ad8], r13
0000000140ca9ae5  7432                 je       0x140ca9b19
0000000140ca9ae7  488b4e08             mov      rcx, qword ptr [rsi + 8]
0000000140ca9aeb  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140ca9af5  4903cf               add      rcx, r15
0000000140ca9af8  8bd7                 mov      edx, edi
0000000140ca9afa  48c1c922             ror      rcx, 0x22
0000000140ca9afe  4833c8               xor      rcx, rax
0000000140ca9b01  48c1c92b             ror      rcx, 0x2b
0000000140ca9b05  e8f6db0000           call     0x140cb7700
0000000140ca9b0a  488b8ed81a0000       mov      rcx, qword ptr [rsi + 0x1ad8]
0000000140ca9b11  0fb7d0               movzx    edx, ax
0000000140ca9b14  e887360102           call     0x142cbd1a0
0000000140ca9b19  808e101b000001       or       byte ptr [rsi + 0x1b10], 1
0000000140ca9b20  488bce               mov      rcx, rsi
0000000140ca9b23  e8a8680100           call     0x140cc03d0
0000000140ca9b28  eb0a                 jmp      0x140ca9b34
0000000140ca9b2a  49bf28a398471a42e201 movabs   r15, 0x1e2421a4798a328
0000000140ca9b34  488bce               mov      rcx, rsi
0000000140ca9b37  664489ae641a0000     mov      word ptr [rsi + 0x1a64], r13w
0000000140ca9b3f  e89c300100           call     0x140cbcbe0
0000000140ca9b44  488b5e08             mov      rbx, qword ptr [rsi + 8]
0000000140ca9b48  4c8d4d48             lea      r9, [rbp + 0x48]
0000000140ca9b4c  4903df               add      rbx, r15
0000000140ca9b4f  4c8d4550             lea      r8, [rbp + 0x50]
0000000140ca9b53  48c1cb22             ror      rbx, 0x22
0000000140ca9b57  488d55b8             lea      rdx, [rbp - 0x48]
0000000140ca9b5b  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140ca9b65  488d4db0             lea      rcx, [rbp - 0x50]
0000000140ca9b69  4833d8               xor      rbx, rax
0000000140ca9b6c  48c1cb2b             ror      rbx, 0x2b
0000000140ca9b70  e80b843501           call     0x142001f80
0000000140ca9b75  8b5548               mov      edx, dword ptr [rbp + 0x48]
0000000140ca9b78  49b85555555555555555 movabs   r8, 0x5555555555555555
0000000140ca9b82  8b4d50               mov      ecx, dword ptr [rbp + 0x50]
0000000140ca9b85  488b7db0             mov      rdi, qword ptr [rbp - 0x50]
0000000140ca9b89  488b84d310010000     mov      rax, qword ptr [rbx + rdx*8 + 0x110]
0000000140ca9b91  4823f8               and      rdi, rax
0000000140ca9b94  48d3ef               shr      rdi, cl
0000000140ca9b97  488b4db8             mov      rcx, qword ptr [rbp - 0x48]
0000000140ca9b9b  4823c8               and      rcx, rax
0000000140ca9b9e  488bc1               mov      rax, rcx
0000000140ca9ba1  48d1e8               shr      rax, 1
0000000140ca9ba4  4923c0               and      rax, r8
0000000140ca9ba7  49b83333333333333333 movabs   r8, 0x3333333333333333
0000000140ca9bb1  482bc8               sub      rcx, rax
0000000140ca9bb4  488bc1               mov      rax, rcx
0000000140ca9bb7  4923c8               and      rcx, r8
0000000140ca9bba  48c1e802             shr      rax, 2
0000000140ca9bbe  4923c0               and      rax, r8
0000000140ca9bc1  4803c1               add      rax, rcx
0000000140ca9bc4  488bc8               mov      rcx, rax
0000000140ca9bc7  48c1e904             shr      rcx, 4
0000000140ca9bcb  4803c8               add      rcx, rax
0000000140ca9bce  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140ca9bd8  4823c8               and      rcx, rax
0000000140ca9bdb  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140ca9be5  480fafc8             imul     rcx, rax
0000000140ca9be9  0fb6841a30010000     movzx    eax, byte ptr [rdx + rbx + 0x130]
0000000140ca9bf1  48c1e938             shr      rcx, 0x38
0000000140ca9bf5  4803c8               add      rcx, rax
0000000140ca9bf8  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140ca9bff  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140ca9c03  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140ca9c0d  48c1ca38             ror      rdx, 0x38
0000000140ca9c11  488d4d58             lea      rcx, [rbp + 0x58]
0000000140ca9c15  4803d0               add      rdx, rax
0000000140ca9c18  488b0579f9ec02       mov      rax, qword ptr [rip + 0x2ecf979]
0000000140ca9c1f  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140ca9c26  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140ca9c30  4833d0               xor      rdx, rax
0000000140ca9c33  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140ca9c3d  482bd0               sub      rdx, rax
0000000140ca9c40  0fb605ace4b902       movzx    eax, byte ptr [rip + 0x2b9e4ac]
0000000140ca9c47  4833d0               xor      rdx, rax
0000000140ca9c4a  48895558             mov      qword ptr [rbp + 0x58], rdx
0000000140ca9c4e  e8ed9789ff           call     0x140543440
0000000140ca9c53  7e0c                 jle      0x140ca9c61
0000000140ca9c55  c0ea00               shr      dl, 0
0000000140ca9c58  7f30                 jg       0x140ca9c8a
0000000140ca9c5a  687c2e82bf           push     -0x407dd184
0000000140ca9c5f  81c7907e1600         add      edi, 0x167e90
0000000140ca9c65  e8d07f0100           call     0x140cc1c3a
0000000140ca9c6a  81eea3c49b10         sub      esi, 0x109bc4a3
0000000140ca9c70  e88ca30100           call     0x140cc4001
0000000140ca9c75  f6d8                 neg      al
0000000140ca9c77  6a8f                 push     -0x71
0000000140ca9c79  e87e120100           call     0x140cbaefc
0000000140ca9c7e  83c0a7               add      eax, -0x59
0000000140ca9c81  f6da                 neg      dl
0000000140ca9c83  80c514               add      ch, 0x14
0000000140ca9c86  81c659537f02         add      esi, 0x27f5359
0000000140ca9c8c  3bb9488b4558         cmp      edi, dword ptr [rcx + 0x58458b48]
0000000140ca9c92  488d5620             lea      rdx, [rsi + 0x20]
0000000140ca9c96  4c8bf8               mov      r15, rax
0000000140ca9c99  f7df                 neg      edi
0000000140ca9c9b  48c1e815             shr      rax, 0x15
0000000140ca9c9f  49c1e72b             shl      r15, 0x2b
0000000140ca9ca3  4c0bf8               or       r15, rax
0000000140ca9ca6  4863c7               movsxd   rax, edi
0000000140ca9ca9  4c23f8               and      r15, rax
0000000140ca9cac  498b4718             mov      rax, qword ptr [r15 + 0x18]
0000000140ca9cb0  4885f6               test     rsi, rsi
0000000140ca9cb3  490f44d5             cmove    rdx, r13
0000000140ca9cb7  498d4f18             lea      rcx, [r15 + 0x18]
0000000140ca9cbb  ff10                 call     qword ptr [rax]
0000000140ca9cbd  f30f108e48040000     movss    xmm1, dword ptr [rsi + 0x448]
0000000140ca9cc5  4c8d4d58             lea      r9, [rbp + 0x58]
0000000140ca9cc9  f30f108654040000     movss    xmm0, dword ptr [rsi + 0x454]
0000000140ca9cd1  4c8d4560             lea      r8, [rbp + 0x60]
0000000140ca9cd5  f30f58864c040000     addss    xmm0, dword ptr [rsi + 0x44c]
0000000140ca9cdd  f30f588e40040000     addss    xmm1, dword ptr [rsi + 0x440]
0000000140ca9ce5  488b5e08             mov      rbx, qword ptr [rsi + 8]
0000000140ca9ce9  488d55c8             lea      rdx, [rbp - 0x38]
0000000140ca9ced  0f57e4               xorps    xmm4, xmm4
0000000140ca9cf0  488d4dc0             lea      rcx, [rbp - 0x40]
0000000140ca9cf4  f30f10e7             movss    xmm4, xmm7
0000000140ca9cf8  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140ca9d02  4803d8               add      rbx, rax
0000000140ca9d05  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140ca9d0f  0f28d9               movaps   xmm3, xmm1
0000000140ca9d12  48c1cb22             ror      rbx, 0x22
0000000140ca9d16  f30f5fd8             maxss    xmm3, xmm0
0000000140ca9d1a  4833d8               xor      rbx, rax
0000000140ca9d1d  0f57c0               xorps    xmm0, xmm0
0000000140ca9d20  48c1cb2b             ror      rbx, 0x2b
0000000140ca9d24  0f571d757a2d02       xorps    xmm3, xmmword ptr [rip + 0x22d7a75]
0000000140ca9d2b  f30f10c3             movss    xmm0, xmm3
0000000140ca9d2f  f30f5dc4             minss    xmm0, xmm4
0000000140ca9d33  f30f118688060000     movss    dword ptr [rsi + 0x688], xmm0
0000000140ca9d3b  f30f10866c040000     movss    xmm0, dword ptr [rsi + 0x46c]
0000000140ca9d43  f30f58c0             addss    xmm0, xmm0
0000000140ca9d47  f30f5fc4             maxss    xmm0, xmm4
0000000140ca9d4b  f30f11868c060000     movss    dword ptr [rsi + 0x68c], xmm0
0000000140ca9d53  e82816fdff           call     0x140c7b380
0000000140ca9d58  8b5558               mov      edx, dword ptr [rbp + 0x58]
0000000140ca9d5b  49b85555555555555555 movabs   r8, 0x5555555555555555
0000000140ca9d65  8b4d60               mov      ecx, dword ptr [rbp + 0x60]
0000000140ca9d68  488b7dc0             mov      rdi, qword ptr [rbp - 0x40]
0000000140ca9d6c  488b84d310010000     mov      rax, qword ptr [rbx + rdx*8 + 0x110]
0000000140ca9d74  4823f8               and      rdi, rax
0000000140ca9d77  48d3ef               shr      rdi, cl
0000000140ca9d7a  488b4dc8             mov      rcx, qword ptr [rbp - 0x38]
0000000140ca9d7e  4823c8               and      rcx, rax
0000000140ca9d81  488bc1               mov      rax, rcx
0000000140ca9d84  48d1e8               shr      rax, 1
0000000140ca9d87  4923c0               and      rax, r8
0000000140ca9d8a  49b83333333333333333 movabs   r8, 0x3333333333333333
0000000140ca9d94  482bc8               sub      rcx, rax
0000000140ca9d97  488bc1               mov      rax, rcx
0000000140ca9d9a  4923c8               and      rcx, r8
0000000140ca9d9d  48c1e802             shr      rax, 2
0000000140ca9da1  4923c0               and      rax, r8
0000000140ca9da4  4803c1               add      rax, rcx
0000000140ca9da7  488bc8               mov      rcx, rax
0000000140ca9daa  48c1e904             shr      rcx, 4
0000000140ca9dae  4803c8               add      rcx, rax
0000000140ca9db1  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140ca9dbb  4823c8               and      rcx, rax
0000000140ca9dbe  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140ca9dc8  480fafc8             imul     rcx, rax
0000000140ca9dcc  0fb6841a30010000     movzx    eax, byte ptr [rdx + rbx + 0x130]
0000000140ca9dd4  48c1e938             shr      rcx, 0x38
0000000140ca9dd8  4803c8               add      rcx, rax
0000000140ca9ddb  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140ca9de2  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140ca9de6  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140ca9df0  48c1ca38             ror      rdx, 0x38
0000000140ca9df4  4803d0               add      rdx, rax
0000000140ca9df7  488b059af7ec02       mov      rax, qword ptr [rip + 0x2ecf79a]
0000000140ca9dfe  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140ca9e05  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140ca9e0f  4833d0               xor      rdx, rax
0000000140ca9e12  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140ca9e1c  488d4da8             lea      rcx, [rbp - 0x58]
0000000140ca9e20  482bd0               sub      rdx, rax
0000000140ca9e23  0fb605c9e2b902       movzx    eax, byte ptr [rip + 0x2b9e2c9]
0000000140ca9e2a  4833d0               xor      rdx, rax
0000000140ca9e2d  488955a8             mov      qword ptr [rbp - 0x58], rdx
0000000140ca9e31  e80a9689ff           call     0x140543440
0000000140ca9e36  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140ca9e40  7521                 jne      0x140ca9e63
0000000140ca9e42  86e4                 xchg     ah, ah
0000000140ca9e44  7435                 je       0x140ca9e7b
0000000140ca9e46  90                   nop      
0000000140ca9e47  90                   nop      
0000000140ca9e48  6a1d                 push     0x1d
0000000140ca9e4a  81c090752c84         add      eax, 0x842c7590
0000000140ca9e50  e8539a0100           call     0x140cc38a8
0000000140ca9e55  81c1586222af         add      ecx, 0xaf226258
0000000140ca9e5b  80c568               add      ch, 0x68
0000000140ca9e5e  83c72b               add      edi, 0x2b
0000000140ca9e61  0f8775e70000         ja       0x140cb85dc
0000000140ca9e67  80ed23               sub      ch, 0x23
0000000140ca9e6a  80c5c1               add      ch, 0xc1
0000000140ca9e6d  0f31                 rdtsc    
0000000140ca9e6f  50                   push     rax
0000000140ca9e70  f6de                 neg      dh
0000000140ca9e72  5f                   pop      rdi
0000000140ca9e73  83c515               add      ebp, 0x15
0000000140ca9e76  6bafbe8257488b       imul     ebp, dword ptr [rdi + 0x485782be], -0x75
0000000140ca9e7d  45a8f7               test     al, 0xf7
0000000140ca9e80  df488b               fisttp   word ptr [rax - 0x75]
0000000140ca9e83  c848c1e8             enter    -0x3eb8, -0x18
0000000140ca9e87  1548c1e12b           adc      eax, 0x2be1c148
0000000140ca9e8c  480bc8               or       rcx, rax
0000000140ca9e8f  4863c7               movsxd   rax, edi
0000000140ca9e92  4823c8               and      rcx, rax
0000000140ca9e95  740d                 je       0x140ca9ea4
0000000140ca9e97  488b01               mov      rax, qword ptr [rcx]
0000000140ca9e9a  488d9688060000       lea      rdx, [rsi + 0x688]
0000000140ca9ea1  ff5078               call     qword ptr [rax + 0x78]
0000000140ca9ea4  4d39af50020000       cmp      qword ptr [r15 + 0x250], r13
0000000140ca9eab  744f                 je       0x140ca9efc
0000000140ca9ead  450fb6ce             movzx    r9d, r14b
0000000140ca9eb1  0f28d6               movaps   xmm2, xmm6
0000000140ca9eb4  498bd7               mov      rdx, r15
0000000140ca9eb7  488bce               mov      rcx, rsi
0000000140ca9eba  e8f1beffff           call     0x140ca5db0
0000000140ca9ebf  4438ae53060000       cmp      byte ptr [rsi + 0x653], r13b
0000000140ca9ec6  7434                 je       0x140ca9efc
0000000140ca9ec8  4438ae841a0000       cmp      byte ptr [rsi + 0x1a84], r13b
0000000140ca9ecf  742b                 je       0x140ca9efc
0000000140ca9ed1  f30f100d47f52d02     movss    xmm1, dword ptr [rip + 0x22df547]
0000000140ca9ed9  488bce               mov      rcx, rsi
0000000140ca9edc  f30f5f8ea4050000     maxss    xmm1, dword ptr [rsi + 0x5a4]
0000000140ca9ee4  f30f1096a0050000     movss    xmm2, dword ptr [rsi + 0x5a0]
0000000140ca9eec  0f28c1               movaps   xmm0, xmm1
0000000140ca9eef  f30f58c1             addss    xmm0, xmm1
0000000140ca9ef3  f30f5cd0             subss    xmm2, xmm0
0000000140ca9ef7  e8a4c2ffff           call     0x140ca61a0
0000000140ca9efc  818ed010000000000001 or       dword ptr [rsi + 0x10d0], 0x1000000
0000000140ca9f06  488bce               mov      rcx, rsi
0000000140ca9f09  e872f7ffff           call     0x140ca9680
0000000140ca9f0e  498bd4               mov      rdx, r12
0000000140ca9f11  488bce               mov      rcx, rsi
0000000140ca9f14  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000140ca9f19  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
0000000140ca9f1e  4883c478             add      rsp, 0x78
0000000140ca9f22  415f                 pop      r15
0000000140ca9f24  415e                 pop      r14
0000000140ca9f26  415d                 pop      r13
0000000140ca9f28  415c                 pop      r12
0000000140ca9f2a  5f                   pop      rdi
0000000140ca9f2b  5e                   pop      rsi
0000000140ca9f2c  5b                   pop      rbx
0000000140ca9f2d  5d                   pop      rbp
0000000140ca9f2e  e96dc6e700           jmp      0x141b265a0
