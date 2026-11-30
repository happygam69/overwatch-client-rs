; 0x14068ae00..0x14068b333 linear .pdata disassembly
000000014068ae00  488bc4               mov      rax, rsp
000000014068ae03  48895820             mov      qword ptr [rax + 0x20], rbx
000000014068ae07  55                   push     rbp
000000014068ae08  56                   push     rsi
000000014068ae09  57                   push     rdi
000000014068ae0a  4154                 push     r12
000000014068ae0c  4155                 push     r13
000000014068ae0e  4156                 push     r14
000000014068ae10  4157                 push     r15
000000014068ae12  4881ec00050000       sub      rsp, 0x500
000000014068ae19  0f2970b8             movaps   xmmword ptr [rax - 0x48], xmm6
000000014068ae1d  0f2978a8             movaps   xmmword ptr [rax - 0x58], xmm7
000000014068ae21  440f294098           movaps   xmmword ptr [rax - 0x68], xmm8
000000014068ae26  488b0513b14303       mov      rax, qword ptr [rip + 0x343b113]
000000014068ae2d  4833c4               xor      rax, rsp
000000014068ae30  48898424c0040000     mov      qword ptr [rsp + 0x4c0], rax
000000014068ae38  498b5808             mov      rbx, qword ptr [r8 + 8]
000000014068ae3c  4c8d4c2434           lea      r9, [rsp + 0x34]
000000014068ae41  448bb2f0040000       mov      r14d, dword ptr [rdx + 0x4f0]
000000014068ae48  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068ae52  4803d8               add      rbx, rax
000000014068ae55  41c1ee0d             shr      r14d, 0xd
000000014068ae59  48c1cb22             ror      rbx, 0x22
000000014068ae5d  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068ae67  4833d8               xor      rbx, rax
000000014068ae6a  4d8be8               mov      r13, r8
000000014068ae6d  488bfa               mov      rdi, rdx
000000014068ae70  48c1cb2b             ror      rbx, 0x2b
000000014068ae74  488be9               mov      rbp, rcx
000000014068ae77  4c8d442430           lea      r8, [rsp + 0x30]
000000014068ae7c  488d542438           lea      rdx, [rsp + 0x38]
000000014068ae81  4180e601             and      r14b, 1
000000014068ae85  488d4c2448           lea      rcx, [rsp + 0x48]
000000014068ae8a  e8d1305f00           call     0x140c7df60
000000014068ae8f  8b542434             mov      edx, dword ptr [rsp + 0x34]
000000014068ae93  49b85555555555555555 movabs   r8, 0x5555555555555555
000000014068ae9d  8b4c2430             mov      ecx, dword ptr [rsp + 0x30]
000000014068aea1  488b742448           mov      rsi, qword ptr [rsp + 0x48]
000000014068aea6  488b84d310010000     mov      rax, qword ptr [rbx + rdx*8 + 0x110]
000000014068aeae  4823f0               and      rsi, rax
000000014068aeb1  48d3ee               shr      rsi, cl
000000014068aeb4  488b4c2438           mov      rcx, qword ptr [rsp + 0x38]
000000014068aeb9  4823c8               and      rcx, rax
000000014068aebc  488bc1               mov      rax, rcx
000000014068aebf  48d1e8               shr      rax, 1
000000014068aec2  4923c0               and      rax, r8
000000014068aec5  49b83333333333333333 movabs   r8, 0x3333333333333333
000000014068aecf  482bc8               sub      rcx, rax
000000014068aed2  488bc1               mov      rax, rcx
000000014068aed5  4923c8               and      rcx, r8
000000014068aed8  48c1e802             shr      rax, 2
000000014068aedc  4923c0               and      rax, r8
000000014068aedf  4803c1               add      rax, rcx
000000014068aee2  488bc8               mov      rcx, rax
000000014068aee5  48c1e904             shr      rcx, 4
000000014068aee9  4803c8               add      rcx, rax
000000014068aeec  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068aef6  4823c8               and      rcx, rax
000000014068aef9  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068af03  480fafc8             imul     rcx, rax
000000014068af07  0fb6841a30010000     movzx    eax, byte ptr [rdx + rbx + 0x130]
000000014068af0f  48c1e938             shr      rcx, 0x38
000000014068af13  4803c8               add      rcx, rax
000000014068af16  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068af1d  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068af21  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068af2b  48c1ca38             ror      rdx, 0x38
000000014068af2f  488d4c2440           lea      rcx, [rsp + 0x40]
000000014068af34  4803d0               add      rdx, rax
000000014068af37  488b055ae64e03       mov      rax, qword ptr [rip + 0x34ee65a]
000000014068af3e  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068af45  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068af4f  4833d0               xor      rdx, rax
000000014068af52  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068af5c  482bd0               sub      rdx, rax
000000014068af5f  0fb6058dd11b03       movzx    eax, byte ptr [rip + 0x31bd18d]
000000014068af66  4833d0               xor      rdx, rax
000000014068af69  4889542440           mov      qword ptr [rsp + 0x40], rdx
000000014068af6e  e8cd84ebff           call     0x140543440
000000014068af73  a831                 test     al, 0x31
000000014068af75  7309                 jae      0x14068af80
000000014068af77  90                   nop      
000000014068af78  90                   nop      
000000014068af79  5c                   pop      rsp
000000014068af7a  80c552               add      ch, 0x52
000000014068af7d  81ebae907302         sub      ebx, 0x27390ae
000000014068af83  81c57327c8a4         add      ebp, 0xa4c82773
000000014068af89  55                   push     rbp
000000014068af8a  83c73a               add      edi, 0x3a
000000014068af8d  0f8e8e630100         jle      0x1406a1321
000000014068af93  80efe7               sub      bh, 0xe7
000000014068af96  57                   push     rdi
000000014068af97  5f                   pop      rdi
000000014068af98  81edc87e0195         sub      ebp, 0x95017ec8
000000014068af9e  f6d9                 neg      cl
000000014068afa0  80efc4               sub      bh, 0xc4
000000014068afa3  e811be0000           call     0x140696db9
000000014068afa8  49698699c9b8488b442440 imul     rax, qword ptr [r14 + 0x48b8c999], 0x4024448b
000000014068afb3  f7de                 neg      esi
000000014068afb5  488bc8               mov      rcx, rax
000000014068afb8  48c1e815             shr      rax, 0x15
000000014068afbc  48c1e12b             shl      rcx, 0x2b
000000014068afc0  480bc8               or       rcx, rax
000000014068afc3  4863c6               movsxd   rax, esi
000000014068afc6  4823c8               and      rcx, rax
000000014068afc9  7408                 je       0x14068afd3
000000014068afcb  e8b01f5f00           call     0x140c7cf80
000000014068afd0  440af0               or       r14b, al
000000014068afd3  498d85d0100000       lea      rax, [r13 + 0x10d0]
000000014068afda  488bd0               mov      rdx, rax
000000014068afdd  4889442438           mov      qword ptr [rsp + 0x38], rax
000000014068afe2  488d4c2450           lea      rcx, [rsp + 0x50]
000000014068afe7  e8c4dcffff           call     0x140688cb0
000000014068afec  488b5d08             mov      rbx, qword ptr [rbp + 8]
000000014068aff0  488db7000e0000       lea      rsi, [rdi + 0xe00]
000000014068aff7  8b4620               mov      eax, dword ptr [rsi + 0x20]
000000014068affa  488d159f6e5703       lea      rdx, [rip + 0x3576e9f]
000000014068b001  0f103e               movups   xmm7, xmmword ptr [rsi]
000000014068b004  448ba7140e0000       mov      r12d, dword ptr [rdi + 0xe14]
000000014068b00b  440f104610           movups   xmm8, xmmword ptr [rsi + 0x10]
000000014068b010  89442430             mov      dword ptr [rsp + 0x30], eax
000000014068b014  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
000000014068b01e  4803d8               add      rbx, rax
000000014068b021  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014068b02b  4833d8               xor      rbx, rax
000000014068b02e  488bcb               mov      rcx, rbx
000000014068b031  488b03               mov      rax, qword ptr [rbx]
000000014068b034  ff5008               call     qword ptr [rax + 8]
000000014068b037  33c9                 xor      ecx, ecx
000000014068b039  0f57f6               xorps    xmm6, xmm6
000000014068b03c  84c0                 test     al, al
000000014068b03e  448bf9               mov      r15d, ecx
000000014068b041  4c0f45fb             cmovne   r15, rbx
000000014068b045  398fe0040000         cmp      dword ptr [rdi + 0x4e0], ecx
000000014068b04b  0f87c2000000         ja       0x14068b113
000000014068b051  4584f6               test     r14b, r14b
000000014068b054  0f85b9000000         jne      0x14068b113
000000014068b05a  488b5d08             mov      rbx, qword ptr [rbp + 8]
000000014068b05e  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
000000014068b068  4803d8               add      rbx, rax
000000014068b06b  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014068b075  4833d8               xor      rbx, rax
000000014068b078  488bcb               mov      rcx, rbx
000000014068b07b  e870fbebff           call     0x14054abf0
000000014068b080  f30f100d74dd8f02     movss    xmm1, dword ptr [rip + 0x28fdd74]
000000014068b088  0f57c0               xorps    xmm0, xmm0
000000014068b08b  8b9764090000         mov      edx, dword ptr [rdi + 0x964]
000000014068b091  418bcc               mov      ecx, r12d
000000014068b094  2bca                 sub      ecx, edx
000000014068b096  f30f105018           movss    xmm2, dword ptr [rax + 0x18]
000000014068b09b  f30f589768090000     addss    xmm2, dword ptr [rdi + 0x968]
000000014068b0a3  f30f119768090000     movss    dword ptr [rdi + 0x968], xmm2
000000014068b0ab  8b83f0010000         mov      eax, dword ptr [rbx + 0x1f0]
000000014068b0b1  488d9f60090000       lea      rbx, [rdi + 0x960]
000000014068b0b8  f3480f2ac0           cvtsi2ss xmm0, rax
000000014068b0bd  33c0                 xor      eax, eax
000000014068b0bf  85c9                 test     ecx, ecx
000000014068b0c1  0f4fc1               cmovg    eax, ecx
000000014068b0c4  f30f5ec8             divss    xmm1, xmm0
000000014068b0c8  0f57c0               xorps    xmm0, xmm0
000000014068b0cb  f30f59ca             mulss    xmm1, xmm2
000000014068b0cf  0f28d9               movaps   xmm3, xmm1
000000014068b0d2  f30f5d1d0afa8e02     minss    xmm3, dword ptr [rip + 0x28efa0a]
000000014068b0da  f30f5fd8             maxss    xmm3, xmm0
000000014068b0de  660f6ec0             movd     xmm0, eax
000000014068b0e2  0f5bc0               cvtdq2ps xmm0, xmm0
000000014068b0e5  f30f59d8             mulss    xmm3, xmm0
000000014068b0e9  f30f2cc3             cvttss2si eax, xmm3
000000014068b0ed  660f6ec0             movd     xmm0, eax
000000014068b0f1  8d4801               lea      ecx, [rax + 1]
000000014068b0f4  0f5bc0               cvtdq2ps xmm0, xmm0
000000014068b0f7  0f2fd8               comiss   xmm3, xmm0
000000014068b0fa  0f46c8               cmovbe   ecx, eax
000000014068b0fd  33c0                 xor      eax, eax
000000014068b0ff  85c9                 test     ecx, ecx
000000014068b101  0f4fc1               cmovg    eax, ecx
000000014068b104  8d2c10               lea      ebp, [rax + rdx]
000000014068b107  3b2b                 cmp      ebp, dword ptr [rbx]
000000014068b109  0f422b               cmovb    ebp, dword ptr [rbx]
000000014068b10c  413bec               cmp      ebp, r12d
000000014068b10f  720c                 jb       0x14068b11d
000000014068b111  eb07                 jmp      0x14068b11a
000000014068b113  488d9f60090000       lea      rbx, [rdi + 0x960]
000000014068b11a  418bec               mov      ebp, r12d
000000014068b11d  498b07               mov      rax, qword ptr [r15]
000000014068b120  498bcf               mov      rcx, r15
000000014068b123  ff9098000000         call     qword ptr [rax + 0x98]
000000014068b129  488b08               mov      rcx, qword ptr [rax]
000000014068b12c  488b5158             mov      rdx, qword ptr [rcx + 0x58]
000000014068b130  488bc8               mov      rcx, rax
000000014068b133  ffd2                 call     rdx
000000014068b135  8b97f8040000         mov      edx, dword ptr [rdi + 0x4f8]
000000014068b13b  488bc8               mov      rcx, rax
000000014068b13e  e84dae5d00           call     0x140c65f90
000000014068b143  488d97f0040000       lea      rdx, [rdi + 0x4f0]
000000014068b14a  41c785781b000001000000 mov      dword ptr [r13 + 0x1b78], 1
000000014068b155  498bcd               mov      rcx, r13
000000014068b158  e863fb6200           call     0x140cbacc0
000000014068b15d  498b07               mov      rax, qword ptr [r15]
000000014068b160  498bcf               mov      rcx, r15
000000014068b163  ff9098000000         call     qword ptr [rax + 0x98]
000000014068b169  488b08               mov      rcx, qword ptr [rax]
000000014068b16c  488b5158             mov      rdx, qword ptr [rcx + 0x58]
000000014068b170  488bc8               mov      rcx, rax
000000014068b173  ffd2                 call     rdx
000000014068b175  8b13                 mov      edx, dword ptr [rbx]
000000014068b177  488bc8               mov      rcx, rax
000000014068b17a  e811ae5d00           call     0x140c65f90
000000014068b17f  488bcf               mov      rcx, rdi
000000014068b182  e859c40f00           call     0x1407875e0
000000014068b187  4885c0               test     rax, rax
000000014068b18a  740a                 je       0x14068b196
000000014068b18c  83783000             cmp      dword ptr [rax + 0x30], 0
000000014068b190  0f8f93000000         jg       0x14068b229
000000014068b196  4584f6               test     r14b, r14b
000000014068b199  0f858a000000         jne      0x14068b229
000000014068b19f  392b                 cmp      dword ptr [rbx], ebp
000000014068b1a1  0f8782000000         ja       0x14068b229
000000014068b1a7  498b85701b0000       mov      rax, qword ptr [r13 + 0x1b70]
000000014068b1ae  448bcd               mov      r9d, ebp
000000014068b1b1  c744242001000000     mov      dword ptr [rsp + 0x20], 1
000000014068b1b9  488b88c0040000       mov      rcx, qword ptr [rax + 0x4c0]
000000014068b1c0  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068b1ca  c681682c010001       mov      byte ptr [rcx + 0x12c68], 1
000000014068b1d1  488d8ff00d0000       lea      rcx, [rdi + 0xdf0]
000000014068b1d8  488b5708             mov      rdx, qword ptr [rdi + 8]
000000014068b1dc  448b03               mov      r8d, dword ptr [rbx]
000000014068b1df  4803d0               add      rdx, rax
000000014068b1e2  48c1ca22             ror      rdx, 0x22
000000014068b1e6  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068b1f0  4833d0               xor      rdx, rax
000000014068b1f3  48c1ca2b             ror      rdx, 0x2b
000000014068b1f7  e8c4cd6500           call     0x140ce7fc0
000000014068b1fc  498b85701b0000       mov      rax, qword ptr [r13 + 0x1b70]
000000014068b203  488d8ff0040000       lea      rcx, [rdi + 0x4f0]
000000014068b20a  488b90c0040000       mov      rdx, qword ptr [rax + 0x4c0]
000000014068b211  8d4501               lea      eax, [rbp + 1]
000000014068b214  4488b2682c0100       mov      byte ptr [rdx + 0x12c68], r14b
000000014068b21b  498d95d0100000       lea      rdx, [r13 + 0x10d0]
000000014068b222  8903                 mov      dword ptr [rbx], eax
000000014068b224  e8477cfcff           call     0x140652e70
000000014068b229  33db                 xor      ebx, ebx
000000014068b22b  41899d781b0000       mov      dword ptr [r13 + 0x1b78], ebx
000000014068b232  413bec               cmp      ebp, r12d
000000014068b235  7544                 jne      0x14068b27b
000000014068b237  f30f1005e5081d03     movss    xmm0, dword ptr [rip + 0x31d08e5]
000000014068b23f  0f2fc6               comiss   xmm0, xmm6
000000014068b242  762d                 jbe      0x14068b271
000000014068b244  4584f6               test     r14b, r14b
000000014068b247  7528                 jne      0x14068b271
000000014068b249  488d542450           lea      rdx, [rsp + 0x50]
000000014068b24e  488d4f30             lea      rcx, [rdi + 0x30]
000000014068b252  e839e26000           call     0x140c99490
000000014068b257  488b542438           mov      rdx, qword ptr [rsp + 0x38]
000000014068b25c  4c8d442450           lea      r8, [rsp + 0x50]
000000014068b261  488d4f30             lea      rcx, [rdi + 0x30]
000000014068b265  e8e6e66000           call     0x140c99950
000000014068b26a  895f60               mov      dword ptr [rdi + 0x60], ebx
000000014068b26d  b301                 mov      bl, 1
000000014068b26f  eb55                 jmp      0x14068b2c6
000000014068b271  895f50               mov      dword ptr [rdi + 0x50], ebx
000000014068b274  895f60               mov      dword ptr [rdi + 0x60], ebx
000000014068b277  b301                 mov      bl, 1
000000014068b279  eb4b                 jmp      0x14068b2c6
000000014068b27b  498b07               mov      rax, qword ptr [r15]
000000014068b27e  498bcf               mov      rcx, r15
000000014068b281  ff9098000000         call     qword ptr [rax + 0x98]
000000014068b287  488bc8               mov      rcx, rax
000000014068b28a  488b10               mov      rdx, qword ptr [rax]
000000014068b28d  ff5258               call     qword ptr [rdx + 0x58]
000000014068b290  8b542458             mov      edx, dword ptr [rsp + 0x58]
000000014068b294  488bc8               mov      rcx, rax
000000014068b297  e8f4ac5d00           call     0x140c65f90
000000014068b29c  488d542450           lea      rdx, [rsp + 0x50]
000000014068b2a1  498bcd               mov      rcx, r13
000000014068b2a4  e817fa6200           call     0x140cbacc0
000000014068b2a9  488d87f00d0000       lea      rax, [rdi + 0xdf0]
000000014068b2b0  4885c0               test     rax, rax
000000014068b2b3  8b442430             mov      eax, dword ptr [rsp + 0x30]
000000014068b2b7  480f44f3             cmove    rsi, rbx
000000014068b2bb  0f113e               movups   xmmword ptr [rsi], xmm7
000000014068b2be  440f114610           movups   xmmword ptr [rsi + 0x10], xmm8
000000014068b2c3  894620               mov      dword ptr [rsi + 0x20], eax
000000014068b2c6  488d8c2400020000     lea      rcx, [rsp + 0x200]
000000014068b2ce  e80d5cf9ff           call     0x140620ee0
000000014068b2d3  488b9424b8010000     mov      rdx, qword ptr [rsp + 0x1b8]
000000014068b2db  4885d2               test     rdx, rdx
000000014068b2de  7416                 je       0x14068b2f6
000000014068b2e0  83bc24c401000000     cmp      dword ptr [rsp + 0x1c4], 0
000000014068b2e8  7c0c                 jl       0x14068b2f6
000000014068b2ea  488d0d276a3703       lea      rcx, [rip + 0x3376a27]
000000014068b2f1  e89aceeeff           call     0x140578190
000000014068b2f6  0fb6c3               movzx    eax, bl
000000014068b2f9  488b8c24c0040000     mov      rcx, qword ptr [rsp + 0x4c0]
000000014068b301  4833cc               xor      rcx, rsp
000000014068b304  e8378a0302           call     0x1426c3d40
000000014068b309  4c8d9c2400050000     lea      r11, [rsp + 0x500]
000000014068b311  498b5b58             mov      rbx, qword ptr [r11 + 0x58]
000000014068b315  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
000000014068b31a  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
000000014068b31f  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
000000014068b324  498be3               mov      rsp, r11
000000014068b327  415f                 pop      r15
000000014068b329  415e                 pop      r14
000000014068b32b  415d                 pop      r13
000000014068b32d  415c                 pop      r12
000000014068b32f  5f                   pop      rdi
000000014068b330  5e                   pop      rsi
000000014068b331  5d                   pop      rbp
000000014068b332  c3                   ret      
