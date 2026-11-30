; 0x142cf38c0..0x142cf3f75 linear .pdata disassembly
0000000142cf38c0  488bc4               mov      rax, rsp
0000000142cf38c3  48895810             mov      qword ptr [rax + 0x10], rbx
0000000142cf38c7  48894808             mov      qword ptr [rax + 8], rcx
0000000142cf38cb  55                   push     rbp
0000000142cf38cc  56                   push     rsi
0000000142cf38cd  57                   push     rdi
0000000142cf38ce  4154                 push     r12
0000000142cf38d0  4155                 push     r13
0000000142cf38d2  4156                 push     r14
0000000142cf38d4  4157                 push     r15
0000000142cf38d6  4881ece0000000       sub      rsp, 0xe0
0000000142cf38dd  833901               cmp      dword ptr [rcx], 1
0000000142cf38e0  4c8bf2               mov      r14, rdx
0000000142cf38e3  48637134             movsxd   rsi, dword ptr [rcx + 0x34]
0000000142cf38e7  488bf9               mov      rdi, rcx
0000000142cf38ea  0f2970b8             movaps   xmmword ptr [rax - 0x48], xmm6
0000000142cf38ee  0f2978a8             movaps   xmmword ptr [rax - 0x58], xmm7
0000000142cf38f2  440f294098           movaps   xmmword ptr [rax - 0x68], xmm8
0000000142cf38f7  440f294888           movaps   xmmword ptr [rax - 0x78], xmm9
0000000142cf38fc  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000142cf3901  0f85d6020000         jne      0x142cf3bdd
0000000142cf3907  488b4910             mov      rcx, qword ptr [rcx + 0x10]
0000000142cf390b  e8600efcff           call     0x142cb4770
0000000142cf3910  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
0000000142cf3914  440f28c0             movaps   xmm8, xmm0
0000000142cf3918  e893fffbff           call     0x142cb38b0
0000000142cf391d  4885f6               test     rsi, rsi
0000000142cf3920  0f8e20060000         jle      0x142cf3f46
0000000142cf3926  66440f6f0d71de2800   movdqa   xmm9, xmmword ptr [rip + 0x28de71]
0000000142cf392f  33db                 xor      ebx, ebx
0000000142cf3931  48899c2438010000     mov      qword ptr [rsp + 0x138], rbx
0000000142cf3939  0f1f8000000000       nop      dword ptr [rax]
0000000142cf3940  488b6f28             mov      rbp, qword ptr [rdi + 0x28]
0000000142cf3944  488b6cdd00           mov      rbp, qword ptr [rbp + rbx*8]
0000000142cf3949  488bcd               mov      rcx, rbp
0000000142cf394c  4889ac2430010000     mov      qword ptr [rsp + 0x130], rbp
0000000142cf3954  e80764fcff           call     0x142cb9d60
0000000142cf3959  440fb7ac2434010000   movzx    r13d, word ptr [rsp + 0x134]
0000000142cf3962  488bf8               mov      rdi, rax
0000000142cf3965  48c1e830             shr      rax, 0x30
0000000142cf3969  3dffff0000           cmp      eax, 0xffff
0000000142cf396e  7515                 jne      0x142cf3985
0000000142cf3970  83ffff               cmp      edi, -1
0000000142cf3973  7510                 jne      0x142cf3985
0000000142cf3975  488bc7               mov      rax, rdi
0000000142cf3978  48c1e820             shr      rax, 0x20
0000000142cf397c  6685c0               test     ax, ax
0000000142cf397f  0f842d020000         je       0x142cf3bb2
0000000142cf3985  488bcf               mov      rcx, rdi
0000000142cf3988  e8a31dfdff           call     0x142cc5730
0000000142cf398d  488bcf               mov      rcx, rdi
0000000142cf3990  488bd8               mov      rbx, rax
0000000142cf3993  e8481efdff           call     0x142cc57e0
0000000142cf3998  488bf0               mov      rsi, rax
0000000142cf399b  488bc3               mov      rax, rbx
0000000142cf399e  48c1e830             shr      rax, 0x30
0000000142cf39a2  6639842436010000     cmp      word ptr [rsp + 0x136], ax
0000000142cf39aa  751e                 jne      0x142cf39ca
0000000142cf39ac  3beb                 cmp      ebp, ebx
0000000142cf39ae  751a                 jne      0x142cf39ca
0000000142cf39b0  488bc3               mov      rax, rbx
0000000142cf39b3  48c1e820             shr      rax, 0x20
0000000142cf39b7  66443be8             cmp      r13w, ax
0000000142cf39bb  750d                 jne      0x142cf39ca
0000000142cf39bd  410f28f9             movaps   xmm7, xmm9
0000000142cf39c1  0f573d58733700       xorps    xmm7, xmmword ptr [rip + 0x377358]
0000000142cf39c8  eb0a                 jmp      0x142cf39d4
0000000142cf39ca  0f283d4f733700       movaps   xmm7, xmmword ptr [rip + 0x37734f]
0000000142cf39d1  488bf3               mov      rsi, rbx
0000000142cf39d4  488bcf               mov      rcx, rdi
0000000142cf39d7  e8441ffdff           call     0x142cc5920
0000000142cf39dc  4533ff               xor      r15d, r15d
0000000142cf39df  448be0               mov      r12d, eax
0000000142cf39e2  85c0                 test     eax, eax
0000000142cf39e4  0f8eb8010000         jle      0x142cf3ba2
0000000142cf39ea  4c8d2d0f702800       lea      r13, [rip + 0x28700f]
0000000142cf39f1  418bd7               mov      edx, r15d
0000000142cf39f4  488bcf               mov      rcx, rdi
0000000142cf39f7  e8941efdff           call     0x142cc5890
0000000142cf39fc  41b801000000         mov      r8d, 1
0000000142cf3a02  0f28f7               movaps   xmm6, xmm7
0000000142cf3a05  4c8bc8               mov      r9, rax
0000000142cf3a08  480fbf88f6000000     movsx    rcx, word ptr [rax + 0xf6]
0000000142cf3a10  f30f105818           movss    xmm3, dword ptr [rax + 0x18]
0000000142cf3a15  0f59b0c0000000       mulps    xmm6, xmmword ptr [rax + 0xc0]
0000000142cf3a1c  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf3a20  493bc8               cmp      rcx, r8
0000000142cf3a23  0f8e92000000         jle      0x142cf3abb
0000000142cf3a29  4883f905             cmp      rcx, 5
0000000142cf3a2d  7c65                 jl       0x142cf3a94
0000000142cf3a2f  488d51fb             lea      rdx, [rcx - 5]
0000000142cf3a33  4883c078             add      rax, 0x78
0000000142cf3a37  48c1ea02             shr      rdx, 2
0000000142cf3a3b  48ffc2               inc      rdx
0000000142cf3a3e  4c8d049501000000     lea      r8, [rdx*4 + 1]
0000000142cf3a46  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf3a50  f30f1040d0           movss    xmm0, dword ptr [rax - 0x30]
0000000142cf3a55  f30f1008             movss    xmm1, dword ptr [rax]
0000000142cf3a59  488d80c0000000       lea      rax, [rax + 0xc0]
0000000142cf3a60  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf3a64  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cf3a68  0f5dd8               minps    xmm3, xmm0
0000000142cf3a6b  f30f108070ffffff     movss    xmm0, dword ptr [rax - 0x90]
0000000142cf3a73  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf3a77  0f5dd9               minps    xmm3, xmm1
0000000142cf3a7a  f30f1048a0           movss    xmm1, dword ptr [rax - 0x60]
0000000142cf3a7f  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cf3a83  0f5dd8               minps    xmm3, xmm0
0000000142cf3a86  0f5dd9               minps    xmm3, xmm1
0000000142cf3a89  4883ea01             sub      rdx, 1
0000000142cf3a8d  75c1                 jne      0x142cf3a50
0000000142cf3a8f  4c3bc1               cmp      r8, rcx
0000000142cf3a92  7d27                 jge      0x142cf3abb
0000000142cf3a94  4b8d1440             lea      rdx, [r8 + r8*2]
0000000142cf3a98  48c1e204             shl      rdx, 4
0000000142cf3a9c  4883c218             add      rdx, 0x18
0000000142cf3aa0  4903d1               add      rdx, r9
0000000142cf3aa3  492bc8               sub      rcx, r8
0000000142cf3aa6  f30f1002             movss    xmm0, dword ptr [rdx]
0000000142cf3aaa  488d5230             lea      rdx, [rdx + 0x30]
0000000142cf3aae  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf3ab2  0f5dd8               minps    xmm3, xmm0
0000000142cf3ab5  4883e901             sub      rcx, 1
0000000142cf3ab9  75eb                 jne      0x142cf3aa6
0000000142cf3abb  418b8e08020000       mov      ecx, dword ptr [r14 + 0x208]
0000000142cf3ac2  0f28d6               movaps   xmm2, xmm6
0000000142cf3ac5  410f59d0             mulps    xmm2, xmm8
0000000142cf3ac9  c744247000000000     mov      dword ptr [rsp + 0x70], 0
0000000142cf3ad1  0fc6f627             shufps   xmm6, xmm6, 0x27
0000000142cf3ad5  4889742474           mov      qword ptr [rsp + 0x74], rsi
0000000142cf3ada  66c744247c0000       mov      word ptr [rsp + 0x7c], 0
0000000142cf3ae1  0f28ca               movaps   xmm1, xmm2
0000000142cf3ae4  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf3ae8  f30f58d1             addss    xmm2, xmm1
0000000142cf3aec  0f28c1               movaps   xmm0, xmm1
0000000142cf3aef  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf3af3  f30f58d0             addss    xmm2, xmm0
0000000142cf3af7  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf3afb  0f5cd3               subps    xmm2, xmm3
0000000142cf3afe  f30f10f2             movss    xmm6, xmm2
0000000142cf3b02  0fc6f627             shufps   xmm6, xmm6, 0x27
0000000142cf3b06  41398e0c020000       cmp      dword ptr [r14 + 0x20c], ecx
0000000142cf3b0d  7557                 jne      0x142cf3b66
0000000142cf3b0f  8d0409               lea      eax, [rcx + rcx]
0000000142cf3b12  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cf3b17  c1e106               shl      ecx, 6
0000000142cf3b1a  4533c9               xor      r9d, r9d
0000000142cf3b1d  4d8bc5               mov      r8, r13
0000000142cf3b20  41898608020000       mov      dword ptr [r14 + 0x208], eax
0000000142cf3b27  ba10000000           mov      edx, 0x10
0000000142cf3b2c  e8afa3fbff           call     0x142cadee0
0000000142cf3b31  4d63860c020000       movsxd   r8, dword ptr [r14 + 0x20c]
0000000142cf3b38  488bc8               mov      rcx, rax
0000000142cf3b3b  498b9600020000       mov      rdx, qword ptr [r14 + 0x200]
0000000142cf3b42  488bd8               mov      rbx, rax
0000000142cf3b45  49c1e005             shl      r8, 5
0000000142cf3b49  e862a72000           call     0x142efe2b0
0000000142cf3b4e  498b8e00020000       mov      rcx, qword ptr [r14 + 0x200]
0000000142cf3b55  493bce               cmp      rcx, r14
0000000142cf3b58  7405                 je       0x142cf3b5f
0000000142cf3b5a  e8a1a3fbff           call     0x142cadf00
0000000142cf3b5f  49899e00020000       mov      qword ptr [r14 + 0x200], rbx
0000000142cf3b66  49638e0c020000       movsxd   rcx, dword ptr [r14 + 0x20c]
0000000142cf3b6d  41ffc7               inc      r15d
0000000142cf3b70  498b8600020000       mov      rax, qword ptr [r14 + 0x200]
0000000142cf3b77  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000142cf3b7c  48c1e105             shl      rcx, 5
0000000142cf3b80  0f113401             movups   xmmword ptr [rcx + rax], xmm6
0000000142cf3b84  0f11440110           movups   xmmword ptr [rcx + rax + 0x10], xmm0
0000000142cf3b89  41ff860c020000       inc      dword ptr [r14 + 0x20c]
0000000142cf3b90  453bfc               cmp      r15d, r12d
0000000142cf3b93  0f8c58feffff         jl       0x142cf39f1
0000000142cf3b99  440fb7ac2434010000   movzx    r13d, word ptr [rsp + 0x134]
0000000142cf3ba2  488bd7               mov      rdx, rdi
0000000142cf3ba5  488bcd               mov      rcx, rbp
0000000142cf3ba8  e8d365fcff           call     0x142cba180
0000000142cf3bad  e9b0fdffff           jmp      0x142cf3962
0000000142cf3bb2  488b9c2438010000     mov      rbx, qword ptr [rsp + 0x138]
0000000142cf3bba  488bbc2420010000     mov      rdi, qword ptr [rsp + 0x120]
0000000142cf3bc2  48ffc3               inc      rbx
0000000142cf3bc5  48899c2438010000     mov      qword ptr [rsp + 0x138], rbx
0000000142cf3bcd  483b5c2448           cmp      rbx, qword ptr [rsp + 0x48]
0000000142cf3bd2  0f8c68fdffff         jl       0x142cf3940
0000000142cf3bd8  e969030000           jmp      0x142cf3f46
0000000142cf3bdd  488b4908             mov      rcx, qword ptr [rcx + 8]
0000000142cf3be1  e80a14feff           call     0x142cd4ff0
0000000142cf3be6  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000142cf3bea  440f28c0             movaps   xmm8, xmm0
0000000142cf3bee  e87d15feff           call     0x142cd5170
0000000142cf3bf3  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000142cf3bf7  440fb7f8             movzx    r15d, ax
0000000142cf3bfb  6689842438010000     mov      word ptr [rsp + 0x138], ax
0000000142cf3c03  e86814feff           call     0x142cd5070
0000000142cf3c08  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000142cf3c0c  440fb7e0             movzx    r12d, ax
0000000142cf3c10  6689442430           mov      word ptr [rsp + 0x30], ax
0000000142cf3c15  e87611feff           call     0x142cd4d90
0000000142cf3c1a  4885f6               test     rsi, rsi
0000000142cf3c1d  0f8e23030000         jle      0x142cf3f46
0000000142cf3c23  66440f6f0d74db2800   movdqa   xmm9, xmmword ptr [rip + 0x28db74]
0000000142cf3c2c  33db                 xor      ebx, ebx
0000000142cf3c2e  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142cf3c33  488b6f28             mov      rbp, qword ptr [rdi + 0x28]
0000000142cf3c37  488b6cdd00           mov      rbp, qword ptr [rbp + rbx*8]
0000000142cf3c3c  488bcd               mov      rcx, rbp
0000000142cf3c3f  48896c2450           mov      qword ptr [rsp + 0x50], rbp
0000000142cf3c44  48896c2438           mov      qword ptr [rsp + 0x38], rbp
0000000142cf3c49  e81261fcff           call     0x142cb9d60
0000000142cf3c4e  488bf8               mov      rdi, rax
0000000142cf3c51  48c1e830             shr      rax, 0x30
0000000142cf3c55  3dffff0000           cmp      eax, 0xffff
0000000142cf3c5a  7515                 jne      0x142cf3c71
0000000142cf3c5c  83ffff               cmp      edi, -1
0000000142cf3c5f  7510                 jne      0x142cf3c71
0000000142cf3c61  488bc7               mov      rax, rdi
0000000142cf3c64  48c1e820             shr      rax, 0x20
0000000142cf3c68  6685c0               test     ax, ax
0000000142cf3c6b  0f84b5020000         je       0x142cf3f26
0000000142cf3c71  488bcf               mov      rcx, rdi
0000000142cf3c74  e8b71afdff           call     0x142cc5730
0000000142cf3c79  488bcf               mov      rcx, rdi
0000000142cf3c7c  488bd8               mov      rbx, rax
0000000142cf3c7f  e85c1bfdff           call     0x142cc57e0
0000000142cf3c84  488bf0               mov      rsi, rax
0000000142cf3c87  488bc3               mov      rax, rbx
0000000142cf3c8a  48c1e830             shr      rax, 0x30
0000000142cf3c8e  663944243e           cmp      word ptr [rsp + 0x3e], ax
0000000142cf3c93  751f                 jne      0x142cf3cb4
0000000142cf3c95  3beb                 cmp      ebp, ebx
0000000142cf3c97  751b                 jne      0x142cf3cb4
0000000142cf3c99  488bc3               mov      rax, rbx
0000000142cf3c9c  48c1e820             shr      rax, 0x20
0000000142cf3ca0  663944243c           cmp      word ptr [rsp + 0x3c], ax
0000000142cf3ca5  750d                 jne      0x142cf3cb4
0000000142cf3ca7  410f28f9             movaps   xmm7, xmm9
0000000142cf3cab  0f573d6e703700       xorps    xmm7, xmmword ptr [rip + 0x37706e]
0000000142cf3cb2  eb0a                 jmp      0x142cf3cbe
0000000142cf3cb4  0f283d65703700       movaps   xmm7, xmmword ptr [rip + 0x377065]
0000000142cf3cbb  488bf3               mov      rsi, rbx
0000000142cf3cbe  488bce               mov      rcx, rsi
0000000142cf3cc1  e85a67fcff           call     0x142cba420
0000000142cf3cc6  32db                 xor      bl, bl
0000000142cf3cc8  4532ed               xor      r13b, r13b
0000000142cf3ccb  889c2430010000       mov      byte ptr [rsp + 0x130], bl
0000000142cf3cd2  3c02                 cmp      al, 2
0000000142cf3cd4  754e                 jne      0x142cf3d24
0000000142cf3cd6  41b501               mov      r13b, 1
0000000142cf3cd9  664183ffff           cmp      r15w, -1
0000000142cf3cde  741e                 je       0x142cf3cfe
0000000142cf3ce0  488bce               mov      rcx, rsi
0000000142cf3ce3  e87866fcff           call     0x142cba360
0000000142cf3ce8  488bc8               mov      rcx, rax
0000000142cf3ceb  e88014feff           call     0x142cd5170
0000000142cf3cf0  66413bc7             cmp      ax, r15w
0000000142cf3cf4  0f94c3               sete     bl
0000000142cf3cf7  889c2430010000       mov      byte ptr [rsp + 0x130], bl
0000000142cf3cfe  488bce               mov      rcx, rsi
0000000142cf3d01  e85a66fcff           call     0x142cba360
0000000142cf3d06  488bc8               mov      rcx, rax
0000000142cf3d09  e86213feff           call     0x142cd5070
0000000142cf3d0e  66413bc4             cmp      ax, r12w
0000000142cf3d12  7d10                 jge      0x142cf3d24
0000000142cf3d14  488bd7               mov      rdx, rdi
0000000142cf3d17  488bcd               mov      rcx, rbp
0000000142cf3d1a  e86164fcff           call     0x142cba180
0000000142cf3d1f  e92affffff           jmp      0x142cf3c4e
0000000142cf3d24  488bcf               mov      rcx, rdi
0000000142cf3d27  e8f41bfdff           call     0x142cc5920
0000000142cf3d2c  4533ff               xor      r15d, r15d
0000000142cf3d2f  448be0               mov      r12d, eax
0000000142cf3d32  85c0                 test     eax, eax
0000000142cf3d34  0f8ecd010000         jle      0x142cf3f07
0000000142cf3d3a  488d2dbf6c2800       lea      rbp, [rip + 0x286cbf]
0000000142cf3d41  418bd7               mov      edx, r15d
0000000142cf3d44  488bcf               mov      rcx, rdi
0000000142cf3d47  e8441bfdff           call     0x142cc5890
0000000142cf3d4c  41b801000000         mov      r8d, 1
0000000142cf3d52  0f28f7               movaps   xmm6, xmm7
0000000142cf3d55  4c8bc8               mov      r9, rax
0000000142cf3d58  480fbf88f6000000     movsx    rcx, word ptr [rax + 0xf6]
0000000142cf3d60  f30f105818           movss    xmm3, dword ptr [rax + 0x18]
0000000142cf3d65  0f59b0c0000000       mulps    xmm6, xmmword ptr [rax + 0xc0]
0000000142cf3d6c  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf3d70  493bc8               cmp      rcx, r8
0000000142cf3d73  0f8e92000000         jle      0x142cf3e0b
0000000142cf3d79  4883f905             cmp      rcx, 5
0000000142cf3d7d  7c65                 jl       0x142cf3de4
0000000142cf3d7f  488d51fb             lea      rdx, [rcx - 5]
0000000142cf3d83  4883c078             add      rax, 0x78
0000000142cf3d87  48c1ea02             shr      rdx, 2
0000000142cf3d8b  48ffc2               inc      rdx
0000000142cf3d8e  4c8d049501000000     lea      r8, [rdx*4 + 1]
0000000142cf3d96  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf3da0  f30f1040d0           movss    xmm0, dword ptr [rax - 0x30]
0000000142cf3da5  f30f1008             movss    xmm1, dword ptr [rax]
0000000142cf3da9  488d80c0000000       lea      rax, [rax + 0xc0]
0000000142cf3db0  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf3db4  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cf3db8  0f5dd8               minps    xmm3, xmm0
0000000142cf3dbb  f30f108070ffffff     movss    xmm0, dword ptr [rax - 0x90]
0000000142cf3dc3  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf3dc7  0f5dd9               minps    xmm3, xmm1
0000000142cf3dca  f30f1048a0           movss    xmm1, dword ptr [rax - 0x60]
0000000142cf3dcf  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cf3dd3  0f5dd8               minps    xmm3, xmm0
0000000142cf3dd6  0f5dd9               minps    xmm3, xmm1
0000000142cf3dd9  4883ea01             sub      rdx, 1
0000000142cf3ddd  75c1                 jne      0x142cf3da0
0000000142cf3ddf  4c3bc1               cmp      r8, rcx
0000000142cf3de2  7d27                 jge      0x142cf3e0b
0000000142cf3de4  4b8d1440             lea      rdx, [r8 + r8*2]
0000000142cf3de8  48c1e204             shl      rdx, 4
0000000142cf3dec  4883c218             add      rdx, 0x18
0000000142cf3df0  4903d1               add      rdx, r9
0000000142cf3df3  492bc8               sub      rcx, r8
0000000142cf3df6  f30f1002             movss    xmm0, dword ptr [rdx]
0000000142cf3dfa  488d5230             lea      rdx, [rdx + 0x30]
0000000142cf3dfe  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf3e02  0f5dd8               minps    xmm3, xmm0
0000000142cf3e05  4883e901             sub      rcx, 1
0000000142cf3e09  75eb                 jne      0x142cf3df6
0000000142cf3e0b  418b8e08020000       mov      ecx, dword ptr [r14 + 0x208]
0000000142cf3e12  0f28d6               movaps   xmm2, xmm6
0000000142cf3e15  410f59d0             mulps    xmm2, xmm8
0000000142cf3e19  c784249000000000000000 mov      dword ptr [rsp + 0x90], 0
0000000142cf3e24  0fc6f627             shufps   xmm6, xmm6, 0x27
0000000142cf3e28  4889b42494000000     mov      qword ptr [rsp + 0x94], rsi
0000000142cf3e30  889c249c000000       mov      byte ptr [rsp + 0x9c], bl
0000000142cf3e37  0f28ca               movaps   xmm1, xmm2
0000000142cf3e3a  4488ac249d000000     mov      byte ptr [rsp + 0x9d], r13b
0000000142cf3e42  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf3e46  f30f58d1             addss    xmm2, xmm1
0000000142cf3e4a  0f28c1               movaps   xmm0, xmm1
0000000142cf3e4d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf3e51  f30f58d0             addss    xmm2, xmm0
0000000142cf3e55  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf3e59  0f5cd3               subps    xmm2, xmm3
0000000142cf3e5c  f30f10f2             movss    xmm6, xmm2
0000000142cf3e60  0fc6f627             shufps   xmm6, xmm6, 0x27
0000000142cf3e64  41398e0c020000       cmp      dword ptr [r14 + 0x20c], ecx
0000000142cf3e6b  755f                 jne      0x142cf3ecc
0000000142cf3e6d  8d0409               lea      eax, [rcx + rcx]
0000000142cf3e70  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cf3e75  c1e106               shl      ecx, 6
0000000142cf3e78  4533c9               xor      r9d, r9d
0000000142cf3e7b  4c8bc5               mov      r8, rbp
0000000142cf3e7e  41898608020000       mov      dword ptr [r14 + 0x208], eax
0000000142cf3e85  ba10000000           mov      edx, 0x10
0000000142cf3e8a  e851a0fbff           call     0x142cadee0
0000000142cf3e8f  4d63860c020000       movsxd   r8, dword ptr [r14 + 0x20c]
0000000142cf3e96  488bc8               mov      rcx, rax
0000000142cf3e99  498b9600020000       mov      rdx, qword ptr [r14 + 0x200]
0000000142cf3ea0  488bd8               mov      rbx, rax
0000000142cf3ea3  49c1e005             shl      r8, 5
0000000142cf3ea7  e804a42000           call     0x142efe2b0
0000000142cf3eac  498b8e00020000       mov      rcx, qword ptr [r14 + 0x200]
0000000142cf3eb3  493bce               cmp      rcx, r14
0000000142cf3eb6  7405                 je       0x142cf3ebd
0000000142cf3eb8  e843a0fbff           call     0x142cadf00
0000000142cf3ebd  49899e00020000       mov      qword ptr [r14 + 0x200], rbx
0000000142cf3ec4  0fb69c2430010000     movzx    ebx, byte ptr [rsp + 0x130]
0000000142cf3ecc  49638e0c020000       movsxd   rcx, dword ptr [r14 + 0x20c]
0000000142cf3ed3  41ffc7               inc      r15d
0000000142cf3ed6  498b8600020000       mov      rax, qword ptr [r14 + 0x200]
0000000142cf3edd  0f28842490000000     movaps   xmm0, xmmword ptr [rsp + 0x90]
0000000142cf3ee5  48c1e105             shl      rcx, 5
0000000142cf3ee9  0f113401             movups   xmmword ptr [rcx + rax], xmm6
0000000142cf3eed  0f11440110           movups   xmmword ptr [rcx + rax + 0x10], xmm0
0000000142cf3ef2  41ff860c020000       inc      dword ptr [r14 + 0x20c]
0000000142cf3ef9  453bfc               cmp      r15d, r12d
0000000142cf3efc  0f8c3ffeffff         jl       0x142cf3d41
0000000142cf3f02  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000142cf3f07  488bd7               mov      rdx, rdi
0000000142cf3f0a  488bcd               mov      rcx, rbp
0000000142cf3f0d  e86e62fcff           call     0x142cba180
0000000142cf3f12  440fb7bc2438010000   movzx    r15d, word ptr [rsp + 0x138]
0000000142cf3f1b  440fb7642430         movzx    r12d, word ptr [rsp + 0x30]
0000000142cf3f21  e928fdffff           jmp      0x142cf3c4e
0000000142cf3f26  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cf3f2b  488bbc2420010000     mov      rdi, qword ptr [rsp + 0x120]
0000000142cf3f33  48ffc3               inc      rbx
0000000142cf3f36  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142cf3f3b  483b5c2448           cmp      rbx, qword ptr [rsp + 0x48]
0000000142cf3f40  0f8cedfcffff         jl       0x142cf3c33
0000000142cf3f46  4c8d9c24e0000000     lea      r11, [rsp + 0xe0]
0000000142cf3f4e  498b5b48             mov      rbx, qword ptr [r11 + 0x48]
0000000142cf3f52  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cf3f57  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cf3f5c  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cf3f61  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cf3f66  498be3               mov      rsp, r11
0000000142cf3f69  415f                 pop      r15
0000000142cf3f6b  415e                 pop      r14
0000000142cf3f6d  415d                 pop      r13
0000000142cf3f6f  415c                 pop      r12
0000000142cf3f71  5f                   pop      rdi
0000000142cf3f72  5e                   pop      rsi
0000000142cf3f73  5d                   pop      rbp
0000000142cf3f74  c3                   ret      
