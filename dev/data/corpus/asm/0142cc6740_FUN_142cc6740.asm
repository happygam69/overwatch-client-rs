; 0x142cc6740..0x142cc773b linear .pdata disassembly
0000000142cc6740  488bc4               mov      rax, rsp
0000000142cc6743  48895810             mov      qword ptr [rax + 0x10], rbx
0000000142cc6747  48897018             mov      qword ptr [rax + 0x18], rsi
0000000142cc674b  55                   push     rbp
0000000142cc674c  57                   push     rdi
0000000142cc674d  4155                 push     r13
0000000142cc674f  4156                 push     r14
0000000142cc6751  4157                 push     r15
0000000142cc6753  488da818f5ffff       lea      rbp, [rax - 0xae8]
0000000142cc675a  4881ecc00b0000       sub      rsp, 0xbc0
0000000142cc6761  0f2970c8             movaps   xmmword ptr [rax - 0x38], xmm6
0000000142cc6765  0f2978b8             movaps   xmmword ptr [rax - 0x48], xmm7
0000000142cc6769  440f2940a8           movaps   xmmword ptr [rax - 0x58], xmm8
0000000142cc676e  440f294898           movaps   xmmword ptr [rax - 0x68], xmm9
0000000142cc6773  440f295088           movaps   xmmword ptr [rax - 0x78], xmm10
0000000142cc6778  440f299878ffffff     movaps   xmmword ptr [rax - 0x88], xmm11
0000000142cc6780  440f29a068ffffff     movaps   xmmword ptr [rax - 0x98], xmm12
0000000142cc6788  440f29a858ffffff     movaps   xmmword ptr [rax - 0xa8], xmm13
0000000142cc6790  440f29b048ffffff     movaps   xmmword ptr [rax - 0xb8], xmm14
0000000142cc6798  440f29b838ffffff     movaps   xmmword ptr [rax - 0xc8], xmm15
0000000142cc67a0  488b0599f7df00       mov      rax, qword ptr [rip + 0xdff799]
0000000142cc67a7  4833c4               xor      rax, rsp
0000000142cc67aa  488985100a0000       mov      qword ptr [rbp + 0xa10], rax
0000000142cc67b1  0f105a50             movups   xmm3, xmmword ptr [rdx + 0x50]
0000000142cc67b5  4c8bea               mov      r13, rdx
0000000142cc67b8  0f282d81e33d00       movaps   xmm5, xmmword ptr [rip + 0x3de381]
0000000142cc67bf  0f28d3               movaps   xmm2, xmm3
0000000142cc67c2  0f104210             movups   xmm0, xmmword ptr [rdx + 0x10]
0000000142cc67c6  4c8bd1               mov      r10, rcx
0000000142cc67c9  660f6f351fe43d00     movdqa   xmm6, xmmword ptr [rip + 0x3de41f]
0000000142cc67d1  0f58d3               addps    xmm2, xmm3
0000000142cc67d4  440f1022             movups   xmm12, xmmword ptr [rdx]
0000000142cc67d8  440f106a20           movups   xmm13, xmmword ptr [rdx + 0x20]
0000000142cc67dd  440f105a40           movups   xmm11, xmmword ptr [rdx + 0x40]
0000000142cc67e2  0f28cb               movaps   xmm1, xmm3
0000000142cc67e5  0f59ca               mulps    xmm1, xmm2
0000000142cc67e8  0f28e6               movaps   xmm4, xmm6
0000000142cc67eb  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cc67f0  0f104230             movups   xmm0, xmmword ptr [rdx + 0x30]
0000000142cc67f4  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cc67f9  0f28c1               movaps   xmm0, xmm1
0000000142cc67fc  0fc6c1c1             shufps   xmm0, xmm1, 0xc1
0000000142cc6800  0f54c5               andps    xmm0, xmm5
0000000142cc6803  0fc6c9da             shufps   xmm1, xmm1, 0xda
0000000142cc6807  0f5ce0               subps    xmm4, xmm0
0000000142cc680a  0f54cd               andps    xmm1, xmm5
0000000142cc680d  0f28c2               movaps   xmm0, xmm2
0000000142cc6810  0fc6c2e6             shufps   xmm0, xmm2, 0xe6
0000000142cc6814  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc6818  0f5ce1               subps    xmm4, xmm1
0000000142cc681b  0f28cb               movaps   xmm1, xmm3
0000000142cc681e  0fc6cbd0             shufps   xmm1, xmm3, 0xd0
0000000142cc6822  0f59c8               mulps    xmm1, xmm0
0000000142cc6825  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142cc6829  0f59da               mulps    xmm3, xmm2
0000000142cc682c  440f28c4             movaps   xmm8, xmm4
0000000142cc6830  440f28cc             movaps   xmm9, xmm4
0000000142cc6834  0f28fb               movaps   xmm7, xmm3
0000000142cc6837  0f58f9               addps    xmm7, xmm1
0000000142cc683a  0f5ccb               subps    xmm1, xmm3
0000000142cc683d  0f105a70             movups   xmm3, xmmword ptr [rdx + 0x70]
0000000142cc6841  0f28d3               movaps   xmm2, xmm3
0000000142cc6844  0f58d3               addps    xmm2, xmm3
0000000142cc6847  0f28c7               movaps   xmm0, xmm7
0000000142cc684a  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cc684e  0fc6f9a0             shufps   xmm7, xmm1, 0xa0
0000000142cc6852  0f28cb               movaps   xmm1, xmm3
0000000142cc6855  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cc6859  0f59ca               mulps    xmm1, xmm2
0000000142cc685c  440fc6c04c           shufps   xmm8, xmm0, 0x4c
0000000142cc6861  440fc6c8ed           shufps   xmm9, xmm0, 0xed
0000000142cc6866  0fc6ff88             shufps   xmm7, xmm7, 0x88
0000000142cc686a  0f28c1               movaps   xmm0, xmm1
0000000142cc686d  0fc6fce4             shufps   xmm7, xmm4, 0xe4
0000000142cc6871  0fc6c1c1             shufps   xmm0, xmm1, 0xc1
0000000142cc6875  0f54c5               andps    xmm0, xmm5
0000000142cc6878  0fc6c9da             shufps   xmm1, xmm1, 0xda
0000000142cc687c  0f54cd               andps    xmm1, xmm5
0000000142cc687f  450fc6c078           shufps   xmm8, xmm8, 0x78
0000000142cc6884  0f5cf0               subps    xmm6, xmm0
0000000142cc6887  450fc6c972           shufps   xmm9, xmm9, 0x72
0000000142cc688c  0f28c2               movaps   xmm0, xmm2
0000000142cc688f  0fc6c2e6             shufps   xmm0, xmm2, 0xe6
0000000142cc6893  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc6897  0f5cf1               subps    xmm6, xmm1
0000000142cc689a  0f28cb               movaps   xmm1, xmm3
0000000142cc689d  0fc6cbd0             shufps   xmm1, xmm3, 0xd0
0000000142cc68a1  0f59c8               mulps    xmm1, xmm0
0000000142cc68a4  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142cc68a8  0f59da               mulps    xmm3, xmm2
0000000142cc68ab  0f28ee               movaps   xmm5, xmm6
0000000142cc68ae  440f28d6             movaps   xmm10, xmm6
0000000142cc68b2  0f28e3               movaps   xmm4, xmm3
0000000142cc68b5  0f58e1               addps    xmm4, xmm1
0000000142cc68b8  0f5ccb               subps    xmm1, xmm3
0000000142cc68bb  0f28c4               movaps   xmm0, xmm4
0000000142cc68be  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cc68c2  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cc68c6  0fc6e84c             shufps   xmm5, xmm0, 0x4c
0000000142cc68ca  440fc6d0ed           shufps   xmm10, xmm0, 0xed
0000000142cc68cf  0fc6e1a0             shufps   xmm4, xmm1, 0xa0
0000000142cc68d3  0fc6ed78             shufps   xmm5, xmm5, 0x78
0000000142cc68d7  450fc6d272           shufps   xmm10, xmm10, 0x72
0000000142cc68dc  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142cc68e0  8b7208               mov      esi, dword ptr [rdx + 8]
0000000142cc68e3  664d0f7ee8           movq     r8, xmm13
0000000142cc68e8  0fc6e6e4             shufps   xmm4, xmm6, 0xe4
0000000142cc68ec  0f107260             movups   xmm6, xmmword ptr [rdx + 0x60]
0000000142cc68f0  410f1008             movups   xmm1, xmmword ptr [r8]
0000000142cc68f4  440f28f1             movaps   xmm14, xmm1
0000000142cc68f8  0f28c1               movaps   xmm0, xmm1
0000000142cc68fb  440fc6f100           shufps   xmm14, xmm1, 0
0000000142cc6900  440f59f5             mulps    xmm14, xmm5
0000000142cc6904  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc6908  410f59c2             mulps    xmm0, xmm10
0000000142cc690c  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cc6910  440f58f6             addps    xmm14, xmm6
0000000142cc6914  0f59cc               mulps    xmm1, xmm4
0000000142cc6917  440f58f0             addps    xmm14, xmm0
0000000142cc691b  440f58f1             addps    xmm14, xmm1
0000000142cc691f  85f6                 test     esi, esi
0000000142cc6921  7e59                 jle      0x142cc697c
0000000142cc6923  488d8d10060000       lea      rcx, [rbp + 0x610]
0000000142cc692a  664c0f7ee2           movq     rdx, xmm12
0000000142cc692f  482bd1               sub      rdx, rcx
0000000142cc6932  488d8510060000       lea      rax, [rbp + 0x610]
0000000142cc6939  8bce                 mov      ecx, esi
0000000142cc693b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cc6940  0f100c02             movups   xmm1, xmmword ptr [rdx + rax]
0000000142cc6944  0f28d1               movaps   xmm2, xmm1
0000000142cc6947  0f28c1               movaps   xmm0, xmm1
0000000142cc694a  0fc6d100             shufps   xmm2, xmm1, 0
0000000142cc694e  410f59d0             mulps    xmm2, xmm8
0000000142cc6952  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc6956  410f59c1             mulps    xmm0, xmm9
0000000142cc695a  410f58d3             addps    xmm2, xmm11
0000000142cc695e  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cc6962  0f59cf               mulps    xmm1, xmm7
0000000142cc6965  0f58d0               addps    xmm2, xmm0
0000000142cc6968  0f58d1               addps    xmm2, xmm1
0000000142cc696b  410f5cd6             subps    xmm2, xmm14
0000000142cc696f  0f1110               movups   xmmword ptr [rax], xmm2
0000000142cc6972  4883c010             add      rax, 0x10
0000000142cc6976  4883e901             sub      rcx, 1
0000000142cc697a  75c4                 jne      0x142cc6940
0000000142cc697c  0f281d7de02b00       movaps   xmm3, xmmword ptr [rip + 0x2be07d]
0000000142cc6983  66410f73dd08         psrldq   xmm13, 8
0000000142cc6989  440f28e3             movaps   xmm12, xmm3
0000000142cc698d  66440f7eef           movd     edi, xmm13
0000000142cc6992  0f299d10020000       movaps   xmmword ptr [rbp + 0x210], xmm3
0000000142cc6999  83ff01               cmp      edi, 1
0000000142cc699c  7e66                 jle      0x142cc6a04
0000000142cc699e  488d8520020000       lea      rax, [rbp + 0x220]
0000000142cc69a5  4c2bc0               sub      r8, rax
0000000142cc69a8  488d8d20020000       lea      rcx, [rbp + 0x220]
0000000142cc69af  8d57ff               lea      edx, [rdi - 1]
0000000142cc69b2  0f1f4000             nop      dword ptr [rax]
0000000142cc69b6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cc69c0  410f104c0810         movups   xmm1, xmmword ptr [r8 + rcx + 0x10]
0000000142cc69c6  0f28d1               movaps   xmm2, xmm1
0000000142cc69c9  0f28c1               movaps   xmm0, xmm1
0000000142cc69cc  0fc6d100             shufps   xmm2, xmm1, 0
0000000142cc69d0  0f59d5               mulps    xmm2, xmm5
0000000142cc69d3  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc69d7  410f59c2             mulps    xmm0, xmm10
0000000142cc69db  0f58d6               addps    xmm2, xmm6
0000000142cc69de  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cc69e2  0f59cc               mulps    xmm1, xmm4
0000000142cc69e5  0f58d0               addps    xmm2, xmm0
0000000142cc69e8  0f58d1               addps    xmm2, xmm1
0000000142cc69eb  410f5cd6             subps    xmm2, xmm14
0000000142cc69ef  0f1111               movups   xmmword ptr [rcx], xmm2
0000000142cc69f2  4883c110             add      rcx, 0x10
0000000142cc69f6  4883ea01             sub      rdx, 1
0000000142cc69fa  75c4                 jne      0x142cc69c0
0000000142cc69fc  440f28a510020000     movaps   xmm12, xmmword ptr [rbp + 0x210]
0000000142cc6a04  4180bd84000000ff     cmp      byte ptr [r13 + 0x84], 0xff
0000000142cc6a0c  bb02000000           mov      ebx, 2
0000000142cc6a11  750d                 jne      0x142cc6a20
0000000142cc6a13  33c9                 xor      ecx, ecx
0000000142cc6a15  898de0010000         mov      dword ptr [rbp + 0x1e0], ecx
0000000142cc6a1b  e9aa000000           jmp      0x142cc6aca
0000000142cc6a20  4180bd85000000ff     cmp      byte ptr [r13 + 0x85], 0xff
0000000142cc6a28  750c                 jne      0x142cc6a36
0000000142cc6a2a  c785e001000001000000 mov      dword ptr [rbp + 0x1e0], 1
0000000142cc6a34  eb30                 jmp      0x142cc6a66
0000000142cc6a36  4180bd86000000ff     cmp      byte ptr [r13 + 0x86], 0xff
0000000142cc6a3e  7508                 jne      0x142cc6a48
0000000142cc6a40  899de0010000         mov      dword ptr [rbp + 0x1e0], ebx
0000000142cc6a46  eb1e                 jmp      0x142cc6a66
0000000142cc6a48  4180bd87000000ff     cmp      byte ptr [r13 + 0x87], 0xff
0000000142cc6a50  c785e001000003000000 mov      dword ptr [rbp + 0x1e0], 3
0000000142cc6a5a  740a                 je       0x142cc6a66
0000000142cc6a5c  c785e001000004000000 mov      dword ptr [rbp + 0x1e0], 4
0000000142cc6a66  4533c9               xor      r9d, r9d
0000000142cc6a69  488d95e4000000       lea      rdx, [rbp + 0xe4]
0000000142cc6a70  4d8d8588000000       lea      r8, [r13 + 0x88]
0000000142cc6a77  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cc6a80  410fb608             movzx    ecx, byte ptr [r8]
0000000142cc6a84  41ffc1               inc      r9d
0000000142cc6a87  410fb640fc           movzx    eax, byte ptr [r8 - 4]
0000000142cc6a8c  49ffc0               inc      r8
0000000142cc6a8f  8942fc               mov      dword ptr [rdx - 4], eax
0000000142cc6a92  4803c0               add      rax, rax
0000000142cc6a95  890a                 mov      dword ptr [rdx], ecx
0000000142cc6a97  0f108cc510060000     movups   xmm1, xmmword ptr [rbp + rax*8 + 0x610]
0000000142cc6a9f  8bc1                 mov      eax, ecx
0000000142cc6aa1  4803c0               add      rax, rax
0000000142cc6aa4  0f114acc             movups   xmmword ptr [rdx - 0x34], xmm1
0000000142cc6aa8  0f1084c510020000     movups   xmm0, xmmword ptr [rbp + rax*8 + 0x210]
0000000142cc6ab0  0f1142dc             movups   xmmword ptr [rdx - 0x24], xmm0
0000000142cc6ab4  0f5cc1               subps    xmm0, xmm1
0000000142cc6ab7  0f1142bc             movups   xmmword ptr [rdx - 0x44], xmm0
0000000142cc6abb  4883c250             add      rdx, 0x50
0000000142cc6abf  8b8de0010000         mov      ecx, dword ptr [rbp + 0x1e0]
0000000142cc6ac5  443bc9               cmp      r9d, ecx
0000000142cc6ac8  7cb6                 jl       0x142cc6a80
0000000142cc6aca  440f28ad10060000     movaps   xmm13, xmmword ptr [rbp + 0x610]
0000000142cc6ad2  0f28b5f0000000       movaps   xmm6, xmmword ptr [rbp + 0xf0]
0000000142cc6ad9  0f28ada0000000       movaps   xmm5, xmmword ptr [rbp + 0xa0]
0000000142cc6ae0  83f901               cmp      ecx, 1
0000000142cc6ae3  0f8ec7000000         jle      0x142cc6bb0
0000000142cc6ae9  f3410f109580000000   movss    xmm2, dword ptr [r13 + 0x80]
0000000142cc6af2  8bd1                 mov      edx, ecx
0000000142cc6af4  2bd3                 sub      edx, ebx
0000000142cc6af6  746f                 je       0x142cc6b67
0000000142cc6af8  83ea01               sub      edx, 1
0000000142cc6afb  7440                 je       0x142cc6b3d
0000000142cc6afd  83fa01               cmp      edx, 1
0000000142cc6b00  0f8584000000         jne      0x142cc6b8a
0000000142cc6b06  0f288d40010000       movaps   xmm1, xmmword ptr [rbp + 0x140]
0000000142cc6b0d  0f28de               movaps   xmm3, xmm6
0000000142cc6b10  0f5cdd               subps    xmm3, xmm5
0000000142cc6b13  0f5ccd               subps    xmm1, xmm5
0000000142cc6b16  0f28c1               movaps   xmm0, xmm1
0000000142cc6b19  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cc6b1d  0f59c3               mulps    xmm0, xmm3
0000000142cc6b20  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc6b24  0f59d9               mulps    xmm3, xmm1
0000000142cc6b27  0f5cd8               subps    xmm3, xmm0
0000000142cc6b2a  0f288590010000       movaps   xmm0, xmmword ptr [rbp + 0x190]
0000000142cc6b31  0f5cc5               subps    xmm0, xmm5
0000000142cc6b34  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc6b38  0f59d8               mulps    xmm3, xmm0
0000000142cc6b3b  eb33                 jmp      0x142cc6b70
0000000142cc6b3d  0f288d40010000       movaps   xmm1, xmmword ptr [rbp + 0x140]
0000000142cc6b44  0f28de               movaps   xmm3, xmm6
0000000142cc6b47  0f5cdd               subps    xmm3, xmm5
0000000142cc6b4a  0f5ccd               subps    xmm1, xmm5
0000000142cc6b4d  0f28c1               movaps   xmm0, xmm1
0000000142cc6b50  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cc6b54  0f59c3               mulps    xmm0, xmm3
0000000142cc6b57  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc6b5b  0f59d9               mulps    xmm3, xmm1
0000000142cc6b5e  0f5cd8               subps    xmm3, xmm0
0000000142cc6b61  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc6b65  eb06                 jmp      0x142cc6b6d
0000000142cc6b67  0f28de               movaps   xmm3, xmm6
0000000142cc6b6a  0f5cdd               subps    xmm3, xmm5
0000000142cc6b6d  0f59db               mulps    xmm3, xmm3
0000000142cc6b70  0f28cb               movaps   xmm1, xmm3
0000000142cc6b73  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc6b77  f30f58d9             addss    xmm3, xmm1
0000000142cc6b7b  0f28c1               movaps   xmm0, xmm1
0000000142cc6b7e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc6b82  f30f58d8             addss    xmm3, xmm0
0000000142cc6b86  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc6b8a  0f28c2               movaps   xmm0, xmm2
0000000142cc6b8d  f30f590543172c00     mulss    xmm0, dword ptr [rip + 0x2c1743]
0000000142cc6b95  0f2fd8               comiss   xmm3, xmm0
0000000142cc6b98  721a                 jb       0x142cc6bb4
0000000142cc6b9a  f30f591596df2b00     mulss    xmm2, dword ptr [rip + 0x2bdf96]
0000000142cc6ba2  0f2fd3               comiss   xmm2, xmm3
0000000142cc6ba5  720d                 jb       0x142cc6bb4
0000000142cc6ba7  0f2f1dd2ab2b00       comiss   xmm3, dword ptr [rip + 0x2babd2]
0000000142cc6bae  7204                 jb       0x142cc6bb4
0000000142cc6bb0  85c9                 test     ecx, ecx
0000000142cc6bb2  7535                 jne      0x142cc6be9
0000000142cc6bb4  410f28ec             movaps   xmm5, xmm12
0000000142cc6bb8  48c785e000000000000000 mov      qword ptr [rbp + 0xe0], 0
0000000142cc6bc3  410f5ced             subps    xmm5, xmm13
0000000142cc6bc7  440f29adb0000000     movaps   xmmword ptr [rbp + 0xb0], xmm13
0000000142cc6bcf  b901000000           mov      ecx, 1
0000000142cc6bd4  440f29a5c0000000     movaps   xmmword ptr [rbp + 0xc0], xmm12
0000000142cc6bdc  898de0010000         mov      dword ptr [rbp + 0x1e0], ecx
0000000142cc6be2  0f29ada0000000       movaps   xmmword ptr [rbp + 0xa0], xmm5
0000000142cc6be9  41c7425400000000     mov      dword ptr [r10 + 0x54], 0
0000000142cc6bf1  488d442450           lea      rax, [rsp + 0x50]
0000000142cc6bf6  0f280503de2b00       movaps   xmm0, xmmword ptr [rip + 0x2bde03]
0000000142cc6bfd  488d95a0000000       lea      rdx, [rbp + 0xa0]
0000000142cc6c04  410f114220           movups   xmmword ptr [r10 + 0x20], xmm0
0000000142cc6c09  4c8bc3               mov      r8, rbx
0000000142cc6c0c  0f1f4000             nop      dword ptr [rax]
0000000142cc6c10  488d8080000000       lea      rax, [rax + 0x80]
0000000142cc6c17  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cc6c1a  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000142cc6c1e  488d9280000000       lea      rdx, [rdx + 0x80]
0000000142cc6c25  0f114080             movups   xmmword ptr [rax - 0x80], xmm0
0000000142cc6c29  0f1042a0             movups   xmm0, xmmword ptr [rdx - 0x60]
0000000142cc6c2d  0f114890             movups   xmmword ptr [rax - 0x70], xmm1
0000000142cc6c31  0f104ab0             movups   xmm1, xmmword ptr [rdx - 0x50]
0000000142cc6c35  0f1140a0             movups   xmmword ptr [rax - 0x60], xmm0
0000000142cc6c39  0f1042c0             movups   xmm0, xmmword ptr [rdx - 0x40]
0000000142cc6c3d  0f1148b0             movups   xmmword ptr [rax - 0x50], xmm1
0000000142cc6c41  0f104ad0             movups   xmm1, xmmword ptr [rdx - 0x30]
0000000142cc6c45  0f1140c0             movups   xmmword ptr [rax - 0x40], xmm0
0000000142cc6c49  0f1042e0             movups   xmm0, xmmword ptr [rdx - 0x20]
0000000142cc6c4d  0f1148d0             movups   xmmword ptr [rax - 0x30], xmm1
0000000142cc6c51  0f104af0             movups   xmm1, xmmword ptr [rdx - 0x10]
0000000142cc6c55  0f1140e0             movups   xmmword ptr [rax - 0x20], xmm0
0000000142cc6c59  0f1148f0             movups   xmmword ptr [rax - 0x10], xmm1
0000000142cc6c5d  4983e801             sub      r8, 1
0000000142cc6c61  75ad                 jne      0x142cc6c10
0000000142cc6c63  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cc6c66  4533ff               xor      r15d, r15d
0000000142cc6c69  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000142cc6c6d  440f28154b609200     movaps   xmm10, xmmword ptr [rip + 0x92604b]
0000000142cc6c75  66440f6f1d22ab2b00   movdqa   xmm11, xmmword ptr [rip + 0x2bab22]
0000000142cc6c7e  f3440f103d919b4400   movss    xmm15, dword ptr [rip + 0x449b91]
0000000142cc6c87  0f285c2420           movaps   xmm3, xmmword ptr [rsp + 0x20]
0000000142cc6c8c  0f1100               movups   xmmword ptr [rax], xmm0
0000000142cc6c8f  0f104220             movups   xmm0, xmmword ptr [rdx + 0x20]
0000000142cc6c93  0f114810             movups   xmmword ptr [rax + 0x10], xmm1
0000000142cc6c97  0f104a30             movups   xmm1, xmmword ptr [rdx + 0x30]
0000000142cc6c9b  0f114020             movups   xmmword ptr [rax + 0x20], xmm0
0000000142cc6c9f  0f104240             movups   xmm0, xmmword ptr [rdx + 0x40]
0000000142cc6ca3  0f114830             movups   xmmword ptr [rax + 0x30], xmm1
0000000142cc6ca7  0f114040             movups   xmmword ptr [rax + 0x40], xmm0
0000000142cc6cab  85c9                 test     ecx, ecx
0000000142cc6cad  7e35                 jle      0x142cc6ce4
0000000142cc6caf  488d95e4000000       lea      rdx, [rbp + 0xe4]
0000000142cc6cb6  448bc9               mov      r9d, ecx
0000000142cc6cb9  4533c0               xor      r8d, r8d
0000000142cc6cbc  0f1f4000             nop      dword ptr [rax]
0000000142cc6cc0  8b42fc               mov      eax, dword ptr [rdx - 4]
0000000142cc6cc3  488d5250             lea      rdx, [rdx + 0x50]
0000000142cc6cc7  42898405f0010000     mov      dword ptr [rbp + r8 + 0x1f0], eax
0000000142cc6ccf  4d8d4004             lea      r8, [r8 + 4]
0000000142cc6cd3  8b42b0               mov      eax, dword ptr [rdx - 0x50]
0000000142cc6cd6  42898405fc010000     mov      dword ptr [rbp + r8 + 0x1fc], eax
0000000142cc6cde  4983e901             sub      r9, 1
0000000142cc6ce2  75dc                 jne      0x142cc6cc0
0000000142cc6ce4  8bd1                 mov      edx, ecx
0000000142cc6ce6  4c63f1               movsxd   r14, ecx
0000000142cc6ce9  83ea01               sub      edx, 1
0000000142cc6cec  0f8496020000         je       0x142cc6f88
0000000142cc6cf2  83ea01               sub      edx, 1
0000000142cc6cf5  7467                 je       0x142cc6d5e
0000000142cc6cf7  83ea01               sub      edx, 1
0000000142cc6cfa  742c                 je       0x142cc6d28
0000000142cc6cfc  83fa01               cmp      edx, 1
0000000142cc6cff  7414                 je       0x142cc6d15
0000000142cc6d01  0f283df8dc2b00       movaps   xmm7, xmmword ptr [rip + 0x2bdcf8]
0000000142cc6d08  0f28df               movaps   xmm3, xmm7
0000000142cc6d0b  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000142cc6d10  e986020000           jmp      0x142cc6f9b
0000000142cc6d15  488d95a0000000       lea      rdx, [rbp + 0xa0]
0000000142cc6d1c  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cc6d21  e81a0a0000           call     0x142cc7740
0000000142cc6d26  eb11                 jmp      0x142cc6d39
0000000142cc6d28  488d95a0000000       lea      rdx, [rbp + 0xa0]
0000000142cc6d2f  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cc6d34  e847200000           call     0x142cc8d80
0000000142cc6d39  8b8de0010000         mov      ecx, dword ptr [rbp + 0x1e0]
0000000142cc6d3f  0f28b5f0000000       movaps   xmm6, xmmword ptr [rbp + 0xf0]
0000000142cc6d46  0f28ada0000000       movaps   xmm5, xmmword ptr [rbp + 0xa0]
0000000142cc6d4d  0f283dacdc2b00       movaps   xmm7, xmmword ptr [rip + 0x2bdcac]
0000000142cc6d54  0f285c2420           movaps   xmm3, xmmword ptr [rsp + 0x20]
0000000142cc6d59  e9a9010000           jmp      0x142cc6f07
0000000142cc6d5e  0f283d9bdc2b00       movaps   xmm7, xmmword ptr [rip + 0x2bdc9b]
0000000142cc6d65  440f28c6             movaps   xmm8, xmm6
0000000142cc6d69  440f5cc5             subps    xmm8, xmm5
0000000142cc6d6d  0f28d5               movaps   xmm2, xmm5
0000000142cc6d70  410f59d0             mulps    xmm2, xmm8
0000000142cc6d74  0f28ca               movaps   xmm1, xmm2
0000000142cc6d77  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc6d7b  f30f58d1             addss    xmm2, xmm1
0000000142cc6d7f  0f28c1               movaps   xmm0, xmm1
0000000142cc6d82  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc6d86  f30f58d0             addss    xmm2, xmm0
0000000142cc6d8a  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc6d8e  410f57d3             xorps    xmm2, xmm11
0000000142cc6d92  0f28c2               movaps   xmm0, xmm2
0000000142cc6d95  0fc2c702             cmpleps  xmm0, xmm7
0000000142cc6d99  0f50c0               movmskps eax, xmm0
0000000142cc6d9c  83f80f               cmp      eax, 0xf
0000000142cc6d9f  7528                 jne      0x142cc6dc9
0000000142cc6da1  0f2805783f3a00       movaps   xmm0, xmmword ptr [rip + 0x3a3f78]
0000000142cc6da8  b901000000           mov      ecx, 1
0000000142cc6dad  410f28db             movaps   xmm3, xmm11
0000000142cc6db1  0f2985d0000000       movaps   xmmword ptr [rbp + 0xd0], xmm0
0000000142cc6db8  898de0010000         mov      dword ptr [rbp + 0x1e0], ecx
0000000142cc6dbe  0f57dd               xorps    xmm3, xmm5
0000000142cc6dc1  0fb6c1               movzx    eax, cl
0000000142cc6dc4  e939010000           jmp      0x142cc6f02
0000000142cc6dc9  410f28e0             movaps   xmm4, xmm8
0000000142cc6dcd  0f59e6               mulps    xmm4, xmm6
0000000142cc6dd0  0f28cc               movaps   xmm1, xmm4
0000000142cc6dd3  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cc6dd7  f30f58e1             addss    xmm4, xmm1
0000000142cc6ddb  0f28c1               movaps   xmm0, xmm1
0000000142cc6dde  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc6de2  f30f58e0             addss    xmm4, xmm0
0000000142cc6de6  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cc6dea  0f28c4               movaps   xmm0, xmm4
0000000142cc6ded  0fc2c702             cmpleps  xmm0, xmm7
0000000142cc6df1  0f50c0               movmskps eax, xmm0
0000000142cc6df4  83f80f               cmp      eax, 0xf
0000000142cc6df7  7566                 jne      0x142cc6e5f
0000000142cc6df9  0f288500010000       movaps   xmm0, xmmword ptr [rbp + 0x100]
0000000142cc6e00  b901000000           mov      ecx, 1
0000000142cc6e05  440f2805133f3a00     movaps   xmm8, xmmword ptr [rip + 0x3a3f13]
0000000142cc6e0d  410f28db             movaps   xmm3, xmm11
0000000142cc6e11  0f288d10010000       movaps   xmm1, xmmword ptr [rbp + 0x110]
0000000142cc6e18  0f28ee               movaps   xmm5, xmm6
0000000142cc6e1b  0f2985b0000000       movaps   xmmword ptr [rbp + 0xb0], xmm0
0000000142cc6e22  0f57de               xorps    xmm3, xmm6
0000000142cc6e25  0f288530010000       movaps   xmm0, xmmword ptr [rbp + 0x130]
0000000142cc6e2c  0fb6c1               movzx    eax, cl
0000000142cc6e2f  0f2985e0000000       movaps   xmmword ptr [rbp + 0xe0], xmm0
0000000142cc6e36  440f298520010000     movaps   xmmword ptr [rbp + 0x120], xmm8
0000000142cc6e3e  898de0010000         mov      dword ptr [rbp + 0x1e0], ecx
0000000142cc6e44  0f29b5a0000000       movaps   xmmword ptr [rbp + 0xa0], xmm6
0000000142cc6e4b  0f298dc0000000       movaps   xmmword ptr [rbp + 0xc0], xmm1
0000000142cc6e52  440f2985d0000000     movaps   xmmword ptr [rbp + 0xd0], xmm8
0000000142cc6e5a  e9a3000000           jmp      0x142cc6f02
0000000142cc6e5f  440f28cc             movaps   xmm9, xmm4
0000000142cc6e63  440f58ca             addps    xmm9, xmm2
0000000142cc6e67  410f28c1             movaps   xmm0, xmm9
0000000142cc6e6b  0fc2c702             cmpleps  xmm0, xmm7
0000000142cc6e6f  0f50c0               movmskps eax, xmm0
0000000142cc6e72  83f80f               cmp      eax, 0xf
0000000142cc6e75  7507                 jne      0x142cc6e7e
0000000142cc6e77  32c0                 xor      al, al
0000000142cc6e79  e989000000           jmp      0x142cc6f07
0000000142cc6e7e  660f6f056a3c2b00     movdqa   xmm0, xmmword ptr [rip + 0x2b3c6a]
0000000142cc6e86  0f28de               movaps   xmm3, xmm6
0000000142cc6e89  660f6f0d9fa16c00     movdqa   xmm1, xmmword ptr [rip + 0x6ca19f]
0000000142cc6e91  0f58dd               addps    xmm3, xmm5
0000000142cc6e94  410f54c1             andps    xmm0, xmm9
0000000142cc6e98  899de0010000         mov      dword ptr [rbp + 0x1e0], ebx
0000000142cc6e9e  0fc2c801             cmpltps  xmm1, xmm0
0000000142cc6ea2  660f6f0546f42d00     movdqa   xmm0, xmmword ptr [rip + 0x2df446]
0000000142cc6eaa  8bcb                 mov      ecx, ebx
0000000142cc6eac  410f5ec1             divps    xmm0, xmm9
0000000142cc6eb0  b001                 mov      al, 1
0000000142cc6eb2  0f54c1               andps    xmm0, xmm1
0000000142cc6eb5  0f55cf               andnps   xmm1, xmm7
0000000142cc6eb8  0f56c1               orps     xmm0, xmm1
0000000142cc6ebb  410f28c8             movaps   xmm1, xmm8
0000000142cc6ebf  0f59e0               mulps    xmm4, xmm0
0000000142cc6ec2  0f59d0               mulps    xmm2, xmm0
0000000142cc6ec5  0f28c3               movaps   xmm0, xmm3
0000000142cc6ec8  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cc6ecc  410f59c0             mulps    xmm0, xmm8
0000000142cc6ed0  410fc6c8c9           shufps   xmm1, xmm8, 0xc9
0000000142cc6ed5  0f59d9               mulps    xmm3, xmm1
0000000142cc6ed8  0f29a5d0000000       movaps   xmmword ptr [rbp + 0xd0], xmm4
0000000142cc6edf  0f299520010000       movaps   xmmword ptr [rbp + 0x120], xmm2
0000000142cc6ee6  0f5cd8               subps    xmm3, xmm0
0000000142cc6ee9  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc6eed  0f28c3               movaps   xmm0, xmm3
0000000142cc6ef0  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cc6ef4  0f59d9               mulps    xmm3, xmm1
0000000142cc6ef7  410f59c0             mulps    xmm0, xmm8
0000000142cc6efb  0f5cd8               subps    xmm3, xmm0
0000000142cc6efe  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc6f02  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
0000000142cc6f07  84c0                 test     al, al
0000000142cc6f09  0f858c000000         jne      0x142cc6f9b
0000000142cc6f0f  41c7425406000000     mov      dword ptr [r10 + 0x54], 6
0000000142cc6f17  488d85a0000000       lea      rax, [rbp + 0xa0]
0000000142cc6f1e  488d4c2450           lea      rcx, [rsp + 0x50]
0000000142cc6f23  0f1f4000             nop      dword ptr [rax]
0000000142cc6f27  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cc6f30  488d8080000000       lea      rax, [rax + 0x80]
0000000142cc6f37  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000142cc6f3a  0f104910             movups   xmm1, xmmword ptr [rcx + 0x10]
0000000142cc6f3e  488d8980000000       lea      rcx, [rcx + 0x80]
0000000142cc6f45  0f114080             movups   xmmword ptr [rax - 0x80], xmm0
0000000142cc6f49  0f1041a0             movups   xmm0, xmmword ptr [rcx - 0x60]
0000000142cc6f4d  0f114890             movups   xmmword ptr [rax - 0x70], xmm1
0000000142cc6f51  0f1049b0             movups   xmm1, xmmword ptr [rcx - 0x50]
0000000142cc6f55  0f1140a0             movups   xmmword ptr [rax - 0x60], xmm0
0000000142cc6f59  0f1041c0             movups   xmm0, xmmword ptr [rcx - 0x40]
0000000142cc6f5d  0f1148b0             movups   xmmword ptr [rax - 0x50], xmm1
0000000142cc6f61  0f1049d0             movups   xmm1, xmmword ptr [rcx - 0x30]
0000000142cc6f65  0f1140c0             movups   xmmword ptr [rax - 0x40], xmm0
0000000142cc6f69  0f1041e0             movups   xmm0, xmmword ptr [rcx - 0x20]
0000000142cc6f6d  0f1148d0             movups   xmmword ptr [rax - 0x30], xmm1
0000000142cc6f71  0f1049f0             movups   xmm1, xmmword ptr [rcx - 0x10]
0000000142cc6f75  0f1140e0             movups   xmmword ptr [rax - 0x20], xmm0
0000000142cc6f79  0f1148f0             movups   xmmword ptr [rax - 0x10], xmm1
0000000142cc6f7d  4883eb01             sub      rbx, 1
0000000142cc6f81  75ad                 jne      0x142cc6f30
0000000142cc6f83  e9cb030000           jmp      0x142cc7353
0000000142cc6f88  0f283d71da2b00       movaps   xmm7, xmmword ptr [rip + 0x2bda71]
0000000142cc6f8f  410f28db             movaps   xmm3, xmm11
0000000142cc6f93  0f57dd               xorps    xmm3, xmm5
0000000142cc6f96  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
0000000142cc6f9b  440f288d70010000     movaps   xmm9, xmmword ptr [rbp + 0x170]
0000000142cc6fa3  8bd1                 mov      edx, ecx
0000000142cc6fa5  83ea01               sub      edx, 1
0000000142cc6fa8  0f848c000000         je       0x142cc703a
0000000142cc6fae  83ea01               sub      edx, 1
0000000142cc6fb1  746e                 je       0x142cc7021
0000000142cc6fb3  83ea01               sub      edx, 1
0000000142cc6fb6  7442                 je       0x142cc6ffa
0000000142cc6fb8  83fa01               cmp      edx, 1
0000000142cc6fbb  7405                 je       0x142cc6fc2
0000000142cc6fbd  0f28e7               movaps   xmm4, xmm7
0000000142cc6fc0  eb7b                 jmp      0x142cc703d
0000000142cc6fc2  0f28a520010000       movaps   xmm4, xmmword ptr [rbp + 0x120]
0000000142cc6fc9  410f28c9             movaps   xmm1, xmm9
0000000142cc6fcd  0f2885d0000000       movaps   xmm0, xmmword ptr [rbp + 0xd0]
0000000142cc6fd4  0f598d40010000       mulps    xmm1, xmmword ptr [rbp + 0x140]
0000000142cc6fdb  0f59e6               mulps    xmm4, xmm6
0000000142cc6fde  0f59c5               mulps    xmm0, xmm5
0000000142cc6fe1  0f58e0               addps    xmm4, xmm0
0000000142cc6fe4  0f2885c0010000       movaps   xmm0, xmmword ptr [rbp + 0x1c0]
0000000142cc6feb  0f598590010000       mulps    xmm0, xmmword ptr [rbp + 0x190]
0000000142cc6ff2  0f58e1               addps    xmm4, xmm1
0000000142cc6ff5  0f58e0               addps    xmm4, xmm0
0000000142cc6ff8  eb43                 jmp      0x142cc703d
0000000142cc6ffa  0f28a520010000       movaps   xmm4, xmmword ptr [rbp + 0x120]
0000000142cc7001  410f28c9             movaps   xmm1, xmm9
0000000142cc7005  0f2885d0000000       movaps   xmm0, xmmword ptr [rbp + 0xd0]
0000000142cc700c  0f598d40010000       mulps    xmm1, xmmword ptr [rbp + 0x140]
0000000142cc7013  0f59e6               mulps    xmm4, xmm6
0000000142cc7016  0f59c5               mulps    xmm0, xmm5
0000000142cc7019  0f58e0               addps    xmm4, xmm0
0000000142cc701c  0f58e1               addps    xmm4, xmm1
0000000142cc701f  eb1c                 jmp      0x142cc703d
0000000142cc7021  0f28a520010000       movaps   xmm4, xmmword ptr [rbp + 0x120]
0000000142cc7028  0f2885d0000000       movaps   xmm0, xmmword ptr [rbp + 0xd0]
0000000142cc702f  0f59e6               mulps    xmm4, xmm6
0000000142cc7032  0f59c5               mulps    xmm0, xmm5
0000000142cc7035  0f58e0               addps    xmm4, xmm0
0000000142cc7038  eb03                 jmp      0x142cc703d
0000000142cc703a  0f28e5               movaps   xmm4, xmm5
0000000142cc703d  0f59e4               mulps    xmm4, xmm4
0000000142cc7040  0f28cc               movaps   xmm1, xmm4
0000000142cc7043  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cc7047  f30f58e1             addss    xmm4, xmm1
0000000142cc704b  0f28c1               movaps   xmm0, xmm1
0000000142cc704e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7052  f30f58e0             addss    xmm4, xmm0
0000000142cc7056  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cc705a  440fc2d402           cmpleps  xmm10, xmm4
0000000142cc705f  410f50c2             movmskps eax, xmm10
0000000142cc7063  83f80f               cmp      eax, 0xf
0000000142cc7066  0f8479020000         je       0x142cc72e5
0000000142cc706c  83f904               cmp      ecx, 4
0000000142cc706f  0f845e020000         je       0x142cc72d3
0000000142cc7075  0f28d3               movaps   xmm2, xmm3
0000000142cc7078  0f59d3               mulps    xmm2, xmm3
0000000142cc707b  0f28ca               movaps   xmm1, xmm2
0000000142cc707e  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7082  f30f58d1             addss    xmm2, xmm1
0000000142cc7086  0f28c1               movaps   xmm0, xmm1
0000000142cc7089  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc708d  f30f58d0             addss    xmm2, xmm0
0000000142cc7091  410f2fd7             comiss   xmm2, xmm15
0000000142cc7095  0f8626020000         jbe      0x142cc72c1
0000000142cc709b  4863c1               movsxd   rax, ecx
0000000142cc709e  410f28f3             movaps   xmm6, xmm11
0000000142cc70a2  0f57f3               xorps    xmm6, xmm3
0000000142cc70a5  4533c9               xor      r9d, r9d
0000000142cc70a8  b901000000           mov      ecx, 1
0000000142cc70ad  410f117220           movups   xmmword ptr [r10 + 0x20], xmm6
0000000142cc70b2  0f282d47d92b00       movaps   xmm5, xmmword ptr [rip + 0x2bd947]
0000000142cc70b9  4c8d0480             lea      r8, [rax + rax*4]
0000000142cc70bd  4d03c0               add      r8, r8
0000000142cc70c0  3bf1                 cmp      esi, ecx
0000000142cc70c2  7e4f                 jle      0x142cc7113
0000000142cc70c4  488d9520060000       lea      rdx, [rbp + 0x620]
0000000142cc70cb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cc70d0  0f1012               movups   xmm2, xmmword ptr [rdx]
0000000142cc70d3  410f5cd5             subps    xmm2, xmm13
0000000142cc70d7  0f59d6               mulps    xmm2, xmm6
0000000142cc70da  0f28ca               movaps   xmm1, xmm2
0000000142cc70dd  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc70e1  f30f58d1             addss    xmm2, xmm1
0000000142cc70e5  0f28c1               movaps   xmm0, xmm1
0000000142cc70e8  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc70ec  f30f58d0             addss    xmm2, xmm0
0000000142cc70f0  0f28c5               movaps   xmm0, xmm5
0000000142cc70f3  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc70f7  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc70fb  0f50c0               movmskps eax, xmm0
0000000142cc70fe  83f80f               cmp      eax, 0xf
0000000142cc7101  7506                 jne      0x142cc7109
0000000142cc7103  0f28ea               movaps   xmm5, xmm2
0000000142cc7106  448bc9               mov      r9d, ecx
0000000142cc7109  ffc1                 inc      ecx
0000000142cc710b  4883c210             add      rdx, 0x10
0000000142cc710f  3bce                 cmp      ecx, esi
0000000142cc7111  7cbd                 jl       0x142cc70d0
0000000142cc7113  46898cc5e0000000     mov      dword ptr [rbp + r8*8 + 0xe0], r9d
0000000142cc711b  b901000000           mov      ecx, 1
0000000142cc7120  0f282dd9d82b00       movaps   xmm5, xmmword ptr [rip + 0x2bd8d9]
0000000142cc7127  4533c9               xor      r9d, r9d
0000000142cc712a  3bf9                 cmp      edi, ecx
0000000142cc712c  7e55                 jle      0x142cc7183
0000000142cc712e  488d9520020000       lea      rdx, [rbp + 0x220]
0000000142cc7135  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cc7140  0f1012               movups   xmm2, xmmword ptr [rdx]
0000000142cc7143  410f5cd4             subps    xmm2, xmm12
0000000142cc7147  0f59d3               mulps    xmm2, xmm3
0000000142cc714a  0f28ca               movaps   xmm1, xmm2
0000000142cc714d  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7151  f30f58d1             addss    xmm2, xmm1
0000000142cc7155  0f28c1               movaps   xmm0, xmm1
0000000142cc7158  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc715c  f30f58d0             addss    xmm2, xmm0
0000000142cc7160  0f28c5               movaps   xmm0, xmm5
0000000142cc7163  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc7167  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc716b  0f50c0               movmskps eax, xmm0
0000000142cc716e  83f80f               cmp      eax, 0xf
0000000142cc7171  7506                 jne      0x142cc7179
0000000142cc7173  0f28ea               movaps   xmm5, xmm2
0000000142cc7176  448bc9               mov      r9d, ecx
0000000142cc7179  ffc1                 inc      ecx
0000000142cc717b  4883c210             add      rdx, 0x10
0000000142cc717f  3bcf                 cmp      ecx, edi
0000000142cc7181  7cbd                 jl       0x142cc7140
0000000142cc7183  4a6394c5e0000000     movsxd   rdx, dword ptr [rbp + r8*8 + 0xe0]
0000000142cc718b  41ffc7               inc      r15d
0000000142cc718e  488bc2               mov      rax, rdx
0000000142cc7191  46898cc5e4000000     mov      dword ptr [rbp + r8*8 + 0xe4], r9d
0000000142cc7199  4803c0               add      rax, rax
0000000142cc719c  33c9                 xor      ecx, ecx
0000000142cc719e  0f108cc510060000     movups   xmm1, xmmword ptr [rbp + rax*8 + 0x610]
0000000142cc71a6  4963c1               movsxd   rax, r9d
0000000142cc71a9  4803c0               add      rax, rax
0000000142cc71ac  420f118cc5b0000000   movups   xmmword ptr [rbp + r8*8 + 0xb0], xmm1
0000000142cc71b5  0f1084c510020000     movups   xmm0, xmmword ptr [rbp + rax*8 + 0x210]
0000000142cc71bd  420f1184c5c0000000   movups   xmmword ptr [rbp + r8*8 + 0xc0], xmm0
0000000142cc71c6  0f5cc1               subps    xmm0, xmm1
0000000142cc71c9  420f1184c5a0000000   movups   xmmword ptr [rbp + r8*8 + 0xa0], xmm0
0000000142cc71d2  4585f6               test     r14d, r14d
0000000142cc71d5  7e1f                 jle      0x142cc71f6
0000000142cc71d7  3b948df0010000       cmp      edx, dword ptr [rbp + rcx*4 + 0x1f0]
0000000142cc71de  750e                 jne      0x142cc71ee
0000000142cc71e0  443b8c8d00020000     cmp      r9d, dword ptr [rbp + rcx*4 + 0x200]
0000000142cc71e8  0f84b8000000         je       0x142cc72a6
0000000142cc71ee  48ffc1               inc      rcx
0000000142cc71f1  493bce               cmp      rcx, r14
0000000142cc71f4  7ce1                 jl       0x142cc71d7
0000000142cc71f6  4183ff14             cmp      r15d, 0x14
0000000142cc71fa  0f84af000000         je       0x142cc72af
0000000142cc7200  488d442450           lea      rax, [rsp + 0x50]
0000000142cc7205  488bd3               mov      rdx, rbx
0000000142cc7208  488d8da0000000       lea      rcx, [rbp + 0xa0]
0000000142cc720f  90                   nop      
0000000142cc7210  488d8080000000       lea      rax, [rax + 0x80]
0000000142cc7217  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000142cc721a  0f104910             movups   xmm1, xmmword ptr [rcx + 0x10]
0000000142cc721e  488d8980000000       lea      rcx, [rcx + 0x80]
0000000142cc7225  0f114080             movups   xmmword ptr [rax - 0x80], xmm0
0000000142cc7229  0f1041a0             movups   xmm0, xmmword ptr [rcx - 0x60]
0000000142cc722d  0f114890             movups   xmmword ptr [rax - 0x70], xmm1
0000000142cc7231  0f1049b0             movups   xmm1, xmmword ptr [rcx - 0x50]
0000000142cc7235  0f1140a0             movups   xmmword ptr [rax - 0x60], xmm0
0000000142cc7239  0f1041c0             movups   xmm0, xmmword ptr [rcx - 0x40]
0000000142cc723d  0f1148b0             movups   xmmword ptr [rax - 0x50], xmm1
0000000142cc7241  0f1049d0             movups   xmm1, xmmword ptr [rcx - 0x30]
0000000142cc7245  0f1140c0             movups   xmmword ptr [rax - 0x40], xmm0
0000000142cc7249  0f1041e0             movups   xmm0, xmmword ptr [rcx - 0x20]
0000000142cc724d  0f1148d0             movups   xmmword ptr [rax - 0x30], xmm1
0000000142cc7251  0f1049f0             movups   xmm1, xmmword ptr [rcx - 0x10]
0000000142cc7255  0f1140e0             movups   xmmword ptr [rax - 0x20], xmm0
0000000142cc7259  0f1148f0             movups   xmmword ptr [rax - 0x10], xmm1
0000000142cc725d  4883ea01             sub      rdx, 1
0000000142cc7261  75ad                 jne      0x142cc7210
0000000142cc7263  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000142cc7266  0f104910             movups   xmm1, xmmword ptr [rcx + 0x10]
0000000142cc726a  0f28b5f0000000       movaps   xmm6, xmmword ptr [rbp + 0xf0]
0000000142cc7271  440f28d4             movaps   xmm10, xmm4
0000000142cc7275  0f28ada0000000       movaps   xmm5, xmmword ptr [rbp + 0xa0]
0000000142cc727c  0f1100               movups   xmmword ptr [rax], xmm0
0000000142cc727f  0f104120             movups   xmm0, xmmword ptr [rcx + 0x20]
0000000142cc7283  0f114810             movups   xmmword ptr [rax + 0x10], xmm1
0000000142cc7287  0f104930             movups   xmm1, xmmword ptr [rcx + 0x30]
0000000142cc728b  0f114020             movups   xmmword ptr [rax + 0x20], xmm0
0000000142cc728f  0f104140             movups   xmm0, xmmword ptr [rcx + 0x40]
0000000142cc7293  8b8de0010000         mov      ecx, dword ptr [rbp + 0x1e0]
0000000142cc7299  ffc1                 inc      ecx
0000000142cc729b  898de0010000         mov      dword ptr [rbp + 0x1e0], ecx
0000000142cc72a1  e9fdf9ffff           jmp      0x142cc6ca3
0000000142cc72a6  41895a54             mov      dword ptr [r10 + 0x54], ebx
0000000142cc72aa  e9ca000000           jmp      0x142cc7379
0000000142cc72af  41c7425400000000     mov      dword ptr [r10 + 0x54], 0
0000000142cc72b7  410f117220           movups   xmmword ptr [r10 + 0x20], xmm6
0000000142cc72bc  e9b8000000           jmp      0x142cc7379
0000000142cc72c1  410f117a20           movups   xmmword ptr [r10 + 0x20], xmm7
0000000142cc72c6  41c7425403000000     mov      dword ptr [r10 + 0x54], 3
0000000142cc72ce  e9c2000000           jmp      0x142cc7395
0000000142cc72d3  410f117a20           movups   xmmword ptr [r10 + 0x20], xmm7
0000000142cc72d8  41c7425404000000     mov      dword ptr [r10 + 0x54], 4
0000000142cc72e0  e9b0000000           jmp      0x142cc7395
0000000142cc72e5  41c7425405000000     mov      dword ptr [r10 + 0x54], 5
0000000142cc72ed  488d85a0000000       lea      rax, [rbp + 0xa0]
0000000142cc72f4  488d4c2450           lea      rcx, [rsp + 0x50]
0000000142cc72f9  0f1f8000000000       nop      dword ptr [rax]
0000000142cc7300  488d8080000000       lea      rax, [rax + 0x80]
0000000142cc7307  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000142cc730a  0f104910             movups   xmm1, xmmword ptr [rcx + 0x10]
0000000142cc730e  488d8980000000       lea      rcx, [rcx + 0x80]
0000000142cc7315  0f114080             movups   xmmword ptr [rax - 0x80], xmm0
0000000142cc7319  0f1041a0             movups   xmm0, xmmword ptr [rcx - 0x60]
0000000142cc731d  0f114890             movups   xmmword ptr [rax - 0x70], xmm1
0000000142cc7321  0f1049b0             movups   xmm1, xmmword ptr [rcx - 0x50]
0000000142cc7325  0f1140a0             movups   xmmword ptr [rax - 0x60], xmm0
0000000142cc7329  0f1041c0             movups   xmm0, xmmword ptr [rcx - 0x40]
0000000142cc732d  0f1148b0             movups   xmmword ptr [rax - 0x50], xmm1
0000000142cc7331  0f1049d0             movups   xmm1, xmmword ptr [rcx - 0x30]
0000000142cc7335  0f1140c0             movups   xmmword ptr [rax - 0x40], xmm0
0000000142cc7339  0f1041e0             movups   xmm0, xmmword ptr [rcx - 0x20]
0000000142cc733d  0f1148d0             movups   xmmword ptr [rax - 0x30], xmm1
0000000142cc7341  0f1049f0             movups   xmm1, xmmword ptr [rcx - 0x10]
0000000142cc7345  0f1140e0             movups   xmmword ptr [rax - 0x20], xmm0
0000000142cc7349  0f1148f0             movups   xmmword ptr [rax - 0x10], xmm1
0000000142cc734d  4883eb01             sub      rbx, 1
0000000142cc7351  75ad                 jne      0x142cc7300
0000000142cc7353  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000142cc7356  0f104910             movups   xmm1, xmmword ptr [rcx + 0x10]
0000000142cc735a  0f1100               movups   xmmword ptr [rax], xmm0
0000000142cc735d  0f104120             movups   xmm0, xmmword ptr [rcx + 0x20]
0000000142cc7361  0f114810             movups   xmmword ptr [rax + 0x10], xmm1
0000000142cc7365  0f104930             movups   xmm1, xmmword ptr [rcx + 0x30]
0000000142cc7369  0f114020             movups   xmmword ptr [rax + 0x20], xmm0
0000000142cc736d  0f104140             movups   xmm0, xmmword ptr [rcx + 0x40]
0000000142cc7371  0f114830             movups   xmmword ptr [rax + 0x30], xmm1
0000000142cc7375  0f114040             movups   xmmword ptr [rax + 0x40], xmm0
0000000142cc7379  0f28ada0000000       movaps   xmm5, xmmword ptr [rbp + 0xa0]
0000000142cc7380  0f28b5f0000000       movaps   xmm6, xmmword ptr [rbp + 0xf0]
0000000142cc7387  440f288d70010000     movaps   xmm9, xmmword ptr [rbp + 0x170]
0000000142cc738f  8b8de0010000         mov      ecx, dword ptr [rbp + 0x1e0]
0000000142cc7395  8bd1                 mov      edx, ecx
0000000142cc7397  83ea01               sub      edx, 1
0000000142cc739a  0f8437010000         je       0x142cc74d7
0000000142cc73a0  83ea01               sub      edx, 1
0000000142cc73a3  0f84f2000000         je       0x142cc749b
0000000142cc73a9  83ea01               sub      edx, 1
0000000142cc73ac  0f8491000000         je       0x142cc7443
0000000142cc73b2  83fa01               cmp      edx, 1
0000000142cc73b5  740f                 je       0x142cc73c6
0000000142cc73b7  0f281d42d62b00       movaps   xmm3, xmmword ptr [rip + 0x2bd642]
0000000142cc73be  0f28e3               movaps   xmm4, xmm3
0000000142cc73c1  e91f010000           jmp      0x142cc74e5
0000000142cc73c6  0f28bdd0000000       movaps   xmm7, xmmword ptr [rbp + 0xd0]
0000000142cc73cd  0f289d00010000       movaps   xmm3, xmmword ptr [rbp + 0x100]
0000000142cc73d4  0f28c7               movaps   xmm0, xmm7
0000000142cc73d7  0f5985b0000000       mulps    xmm0, xmmword ptr [rbp + 0xb0]
0000000142cc73de  0f599d20010000       mulps    xmm3, xmmword ptr [rbp + 0x120]
0000000142cc73e5  0f288d50010000       movaps   xmm1, xmmword ptr [rbp + 0x150]
0000000142cc73ec  0f28a510010000       movaps   xmm4, xmmword ptr [rbp + 0x110]
0000000142cc73f3  0f59a520010000       mulps    xmm4, xmmword ptr [rbp + 0x120]
0000000142cc73fa  0f59bdc0000000       mulps    xmm7, xmmword ptr [rbp + 0xc0]
0000000142cc7401  0f58d8               addps    xmm3, xmm0
0000000142cc7404  0f2885a0010000       movaps   xmm0, xmmword ptr [rbp + 0x1a0]
0000000142cc740b  0f5985c0010000       mulps    xmm0, xmmword ptr [rbp + 0x1c0]
0000000142cc7412  410f59c9             mulps    xmm1, xmm9
0000000142cc7416  0f58e7               addps    xmm4, xmm7
0000000142cc7419  0f58d9               addps    xmm3, xmm1
0000000142cc741c  0f288db0010000       movaps   xmm1, xmmword ptr [rbp + 0x1b0]
0000000142cc7423  0f598dc0010000       mulps    xmm1, xmmword ptr [rbp + 0x1c0]
0000000142cc742a  0f58d8               addps    xmm3, xmm0
0000000142cc742d  0f288560010000       movaps   xmm0, xmmword ptr [rbp + 0x160]
0000000142cc7434  410f59c1             mulps    xmm0, xmm9
0000000142cc7438  0f58e0               addps    xmm4, xmm0
0000000142cc743b  0f58e1               addps    xmm4, xmm1
0000000142cc743e  e9a2000000           jmp      0x142cc74e5
0000000142cc7443  0f28bdd0000000       movaps   xmm7, xmmword ptr [rbp + 0xd0]
0000000142cc744a  0f289d00010000       movaps   xmm3, xmmword ptr [rbp + 0x100]
0000000142cc7451  0f28c7               movaps   xmm0, xmm7
0000000142cc7454  0f5985b0000000       mulps    xmm0, xmmword ptr [rbp + 0xb0]
0000000142cc745b  0f599d20010000       mulps    xmm3, xmmword ptr [rbp + 0x120]
0000000142cc7462  0f28a510010000       movaps   xmm4, xmmword ptr [rbp + 0x110]
0000000142cc7469  0f59a520010000       mulps    xmm4, xmmword ptr [rbp + 0x120]
0000000142cc7470  0f59bdc0000000       mulps    xmm7, xmmword ptr [rbp + 0xc0]
0000000142cc7477  0f58d8               addps    xmm3, xmm0
0000000142cc747a  0f288560010000       movaps   xmm0, xmmword ptr [rbp + 0x160]
0000000142cc7481  0f288d50010000       movaps   xmm1, xmmword ptr [rbp + 0x150]
0000000142cc7488  410f59c1             mulps    xmm0, xmm9
0000000142cc748c  410f59c9             mulps    xmm1, xmm9
0000000142cc7490  0f58e7               addps    xmm4, xmm7
0000000142cc7493  0f58e0               addps    xmm4, xmm0
0000000142cc7496  0f58d9               addps    xmm3, xmm1
0000000142cc7499  eb4a                 jmp      0x142cc74e5
0000000142cc749b  0f28bdd0000000       movaps   xmm7, xmmword ptr [rbp + 0xd0]
0000000142cc74a2  0f289d00010000       movaps   xmm3, xmmword ptr [rbp + 0x100]
0000000142cc74a9  0f28c7               movaps   xmm0, xmm7
0000000142cc74ac  0f28a510010000       movaps   xmm4, xmmword ptr [rbp + 0x110]
0000000142cc74b3  0f5985b0000000       mulps    xmm0, xmmword ptr [rbp + 0xb0]
0000000142cc74ba  0f599d20010000       mulps    xmm3, xmmword ptr [rbp + 0x120]
0000000142cc74c1  0f59a520010000       mulps    xmm4, xmmword ptr [rbp + 0x120]
0000000142cc74c8  0f59bdc0000000       mulps    xmm7, xmmword ptr [rbp + 0xc0]
0000000142cc74cf  0f58d8               addps    xmm3, xmm0
0000000142cc74d2  0f58e7               addps    xmm4, xmm7
0000000142cc74d5  eb0e                 jmp      0x142cc74e5
0000000142cc74d7  0f289db0000000       movaps   xmm3, xmmword ptr [rbp + 0xb0]
0000000142cc74de  0f28a5c0000000       movaps   xmm4, xmmword ptr [rbp + 0xc0]
0000000142cc74e5  0f28d4               movaps   xmm2, xmm4
0000000142cc74e8  410f58e6             addps    xmm4, xmm14
0000000142cc74ec  0f5cd3               subps    xmm2, xmm3
0000000142cc74ef  410f58de             addps    xmm3, xmm14
0000000142cc74f3  0f59d2               mulps    xmm2, xmm2
0000000142cc74f6  0f28ca               movaps   xmm1, xmm2
0000000142cc74f9  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc74fd  f30f58d1             addss    xmm2, xmm1
0000000142cc7501  0f28c1               movaps   xmm0, xmm1
0000000142cc7504  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7508  f30f58d0             addss    xmm2, xmm0
0000000142cc750c  f30f51d2             sqrtss   xmm2, xmm2
0000000142cc7510  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc7514  410f115240           movups   xmmword ptr [r10 + 0x40], xmm2
0000000142cc7519  410f111a             movups   xmmword ptr [r10], xmm3
0000000142cc751d  410f116210           movups   xmmword ptr [r10 + 0x10], xmm4
0000000142cc7522  45897a50             mov      dword ptr [r10 + 0x50], r15d
0000000142cc7526  41c74234ffffffff     mov      dword ptr [r10 + 0x34], 0xffffffff
0000000142cc752e  85c9                 test     ecx, ecx
0000000142cc7530  7e2c                 jle      0x142cc755e
0000000142cc7532  498d5238             lea      rdx, [r10 + 0x38]
0000000142cc7536  448bc9               mov      r9d, ecx
0000000142cc7539  4c8d85e4000000       lea      r8, [rbp + 0xe4]
0000000142cc7540  410fb640fc           movzx    eax, byte ptr [r8 - 4]
0000000142cc7545  4d8d4050             lea      r8, [r8 + 0x50]
0000000142cc7549  8842fc               mov      byte ptr [rdx - 4], al
0000000142cc754c  488d5201             lea      rdx, [rdx + 1]
0000000142cc7550  410fb640b0           movzx    eax, byte ptr [r8 - 0x50]
0000000142cc7555  8842ff               mov      byte ptr [rdx - 1], al
0000000142cc7558  4983e901             sub      r9, 1
0000000142cc755c  75e2                 jne      0x142cc7540
0000000142cc755e  0f28159bd42b00       movaps   xmm2, xmmword ptr [rip + 0x2bd49b]
0000000142cc7565  83e902               sub      ecx, 2
0000000142cc7568  746f                 je       0x142cc75d9
0000000142cc756a  83e901               sub      ecx, 1
0000000142cc756d  7440                 je       0x142cc75af
0000000142cc756f  83f901               cmp      ecx, 1
0000000142cc7572  0f8584000000         jne      0x142cc75fc
0000000142cc7578  0f288d40010000       movaps   xmm1, xmmword ptr [rbp + 0x140]
0000000142cc757f  0f28d6               movaps   xmm2, xmm6
0000000142cc7582  0f5cd5               subps    xmm2, xmm5
0000000142cc7585  0f5ccd               subps    xmm1, xmm5
0000000142cc7588  0f28c1               movaps   xmm0, xmm1
0000000142cc758b  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cc758f  0f59c2               mulps    xmm0, xmm2
0000000142cc7592  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc7596  0f59d1               mulps    xmm2, xmm1
0000000142cc7599  0f5cd0               subps    xmm2, xmm0
0000000142cc759c  0f288590010000       movaps   xmm0, xmmword ptr [rbp + 0x190]
0000000142cc75a3  0f5cc5               subps    xmm0, xmm5
0000000142cc75a6  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc75aa  0f59d0               mulps    xmm2, xmm0
0000000142cc75ad  eb33                 jmp      0x142cc75e2
0000000142cc75af  0f288d40010000       movaps   xmm1, xmmword ptr [rbp + 0x140]
0000000142cc75b6  0f28d6               movaps   xmm2, xmm6
0000000142cc75b9  0f5cd5               subps    xmm2, xmm5
0000000142cc75bc  0f5ccd               subps    xmm1, xmm5
0000000142cc75bf  0f28c1               movaps   xmm0, xmm1
0000000142cc75c2  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cc75c6  0f59c2               mulps    xmm0, xmm2
0000000142cc75c9  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc75cd  0f59d1               mulps    xmm2, xmm1
0000000142cc75d0  0f5cd0               subps    xmm2, xmm0
0000000142cc75d3  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc75d7  eb06                 jmp      0x142cc75df
0000000142cc75d9  0f28d6               movaps   xmm2, xmm6
0000000142cc75dc  0f5cd5               subps    xmm2, xmm5
0000000142cc75df  0f59d2               mulps    xmm2, xmm2
0000000142cc75e2  0f28ca               movaps   xmm1, xmm2
0000000142cc75e5  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc75e9  f30f58d1             addss    xmm2, xmm1
0000000142cc75ed  0f28c1               movaps   xmm0, xmm1
0000000142cc75f0  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc75f4  f30f58d0             addss    xmm2, xmm0
0000000142cc75f8  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc75fc  410f105a20           movups   xmm3, xmmword ptr [r10 + 0x20]
0000000142cc7601  f3410f115230         movss    dword ptr [r10 + 0x30], xmm2
0000000142cc7607  0f28d3               movaps   xmm2, xmm3
0000000142cc760a  0f59d3               mulps    xmm2, xmm3
0000000142cc760d  0f28ca               movaps   xmm1, xmm2
0000000142cc7610  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7614  f30f58d1             addss    xmm2, xmm1
0000000142cc7618  0f28c1               movaps   xmm0, xmm1
0000000142cc761b  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc761f  f30f58d0             addss    xmm2, xmm0
0000000142cc7623  410f2fd7             comiss   xmm2, xmm15
0000000142cc7627  7625                 jbe      0x142cc764e
0000000142cc7629  f30f100db3342b00     movss    xmm1, dword ptr [rip + 0x2b34b3]
0000000142cc7631  f30f51d2             sqrtss   xmm2, xmm2
0000000142cc7635  f30f5eca             divss    xmm1, xmm2
0000000142cc7639  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cc763d  0f59cb               mulps    xmm1, xmm3
0000000142cc7640  410f114a20           movups   xmmword ptr [r10 + 0x20], xmm1
0000000142cc7645  0f2825b4d32b00       movaps   xmm4, xmmword ptr [rip + 0x2bd3b4]
0000000142cc764c  eb16                 jmp      0x142cc7664
0000000142cc764e  0f2805abd32b00       movaps   xmm0, xmmword ptr [rip + 0x2bd3ab]
0000000142cc7655  410f114220           movups   xmmword ptr [r10 + 0x20], xmm0
0000000142cc765a  0f28259fd32b00       movaps   xmm4, xmmword ptr [rip + 0x2bd39f]
0000000142cc7661  0f28cc               movaps   xmm1, xmm4
0000000142cc7664  4180bd8c00000000     cmp      byte ptr [r13 + 0x8c], 0
0000000142cc766c  746a                 je       0x142cc76d8
0000000142cc766e  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000142cc7673  0f286c2440           movaps   xmm5, xmmword ptr [rsp + 0x40]
0000000142cc7678  0f28de               movaps   xmm3, xmm6
0000000142cc767b  410f105240           movups   xmm2, xmmword ptr [r10 + 0x40]
0000000142cc7680  0f58dd               addps    xmm3, xmm5
0000000142cc7683  0f28c3               movaps   xmm0, xmm3
0000000142cc7686  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc768a  0f50c0               movmskps eax, xmm0
0000000142cc768d  83f80f               cmp      eax, 0xf
0000000142cc7690  7538                 jne      0x142cc76ca
0000000142cc7692  0f280517569200       movaps   xmm0, xmmword ptr [rip + 0x925617]
0000000142cc7699  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc769d  0f50c0               movmskps eax, xmm0
0000000142cc76a0  83f80f               cmp      eax, 0xf
0000000142cc76a3  7525                 jne      0x142cc76ca
0000000142cc76a5  0f5cd3               subps    xmm2, xmm3
0000000142cc76a8  0f59e9               mulps    xmm5, xmm1
0000000142cc76ab  0f59f1               mulps    xmm6, xmm1
0000000142cc76ae  410f115240           movups   xmmword ptr [r10 + 0x40], xmm2
0000000142cc76b3  410f582a             addps    xmm5, xmmword ptr [r10]
0000000142cc76b7  410f112a             movups   xmmword ptr [r10], xmm5
0000000142cc76bb  410f104210           movups   xmm0, xmmword ptr [r10 + 0x10]
0000000142cc76c0  0f5cc6               subps    xmm0, xmm6
0000000142cc76c3  410f114210           movups   xmmword ptr [r10 + 0x10], xmm0
0000000142cc76c8  eb0e                 jmp      0x142cc76d8
0000000142cc76ca  410f104210           movups   xmm0, xmmword ptr [r10 + 0x10]
0000000142cc76cf  410f1102             movups   xmmword ptr [r10], xmm0
0000000142cc76d3  410f116240           movups   xmmword ptr [r10 + 0x40], xmm4
0000000142cc76d8  488b8d100a0000       mov      rcx, qword ptr [rbp + 0xa10]
0000000142cc76df  4833cc               xor      rcx, rsp
0000000142cc76e2  e859c69fff           call     0x1426c3d40
0000000142cc76e7  4c8d9c24c00b0000     lea      r11, [rsp + 0xbc0]
0000000142cc76ef  498b5b38             mov      rbx, qword ptr [r11 + 0x38]
0000000142cc76f3  498b7340             mov      rsi, qword ptr [r11 + 0x40]
0000000142cc76f7  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cc76fc  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cc7701  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cc7706  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cc770b  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cc7710  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142cc7715  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142cc771a  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142cc771f  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142cc7727  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
0000000142cc772f  498be3               mov      rsp, r11
0000000142cc7732  415f                 pop      r15
0000000142cc7734  415e                 pop      r14
0000000142cc7736  415d                 pop      r13
0000000142cc7738  5f                   pop      rdi
0000000142cc7739  5d                   pop      rbp
0000000142cc773a  c3                   ret      
