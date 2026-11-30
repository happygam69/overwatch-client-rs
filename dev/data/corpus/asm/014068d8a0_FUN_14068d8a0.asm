; 0x14068d8a0..0x14068e18d linear .pdata disassembly
000000014068d8a0  4055                 push     rbp
000000014068d8a2  57                   push     rdi
000000014068d8a3  488d6c24a8           lea      rbp, [rsp - 0x58]
000000014068d8a8  4881ec58010000       sub      rsp, 0x158
000000014068d8af  488b058a864303       mov      rax, qword ptr [rip + 0x343868a]
000000014068d8b6  4833c4               xor      rax, rsp
000000014068d8b9  48894530             mov      qword ptr [rbp + 0x30], rax
000000014068d8bd  488b0de4bd4e03       mov      rcx, qword ptr [rip + 0x34ebde4]
000000014068d8c4  e857caebff           call     0x14054a320
000000014068d8c9  488bf8               mov      rdi, rax
000000014068d8cc  4885c0               test     rax, rax
000000014068d8cf  0f84a2080000         je       0x14068e177
000000014068d8d5  488bc8               mov      rcx, rax
000000014068d8d8  e80302eeff           call     0x14056dae0
000000014068d8dd  4885c0               test     rax, rax
000000014068d8e0  0f8491080000         je       0x14068e177
000000014068d8e6  48899c2470010000     mov      qword ptr [rsp + 0x170], rbx
000000014068d8ee  488d4c2421           lea      rcx, [rsp + 0x21]
000000014068d8f3  4889b42478010000     mov      qword ptr [rsp + 0x178], rsi
000000014068d8fb  4c89a42480010000     mov      qword ptr [rsp + 0x180], r12
000000014068d903  4c89b42448010000     mov      qword ptr [rsp + 0x148], r14
000000014068d90b  e8008e1200           call     0x1407b6710
000000014068d910  0fb60dfca71b03       movzx    ecx, byte ptr [rip + 0x31ba7fc]
000000014068d917  0fb630               movzx    esi, byte ptr [rax]
000000014068d91a  488b87b0000000       mov      rax, qword ptr [rdi + 0xb0]
000000014068d921  48c1c817             ror      rax, 0x17
000000014068d925  4833c8               xor      rcx, rax
000000014068d928  0f1f840000000000     nop      dword ptr [rax + rax]
000000014068d930  84cc                 test     ah, cl
000000014068d932  7133                 jno      0x14068d967
000000014068d934  90                   nop      
000000014068d935  90                   nop      
000000014068d936  6690                 nop      
000000014068d938  e874f30000           call     0x14069ccb1
000000014068d93d  5d                   pop      rbp
000000014068d93e  80ed4c               sub      ch, 0x4c
000000014068d941  f6de                 neg      dh
000000014068d943  80c6ad               add      dh, 0xad
000000014068d946  c7c7711fde10         mov      edi, 0x10de1f71
000000014068d94c  e879420100           call     0x1406a1bca
000000014068d951  80edd5               sub      ch, 0xd5
000000014068d954  81eec0ff817e         sub      esi, 0x7e81ffc0
000000014068d95a  0f8a8a9b0100         jp       0x1406a74ea
000000014068d960  c6c088               mov      al, 0x88
000000014068d963  83905ede71df48       adc      dword ptr [rax - 0x208e21a2], 0x48
000000014068d96a  8b0528bc4e03         mov      eax, dword ptr [rip + 0x34ebc28]
000000014068d970  49be16f0e4878c9f7786 movabs   r14, 0x86779f8c87e4f016
000000014068d97a  49bcd22fc62585bf9b30 movabs   r12, 0x309bbf8525c62fd2
000000014068d984  4833484c             xor      rcx, qword ptr [rax + 0x4c]
000000014068d988  4933ce               xor      rcx, r14
000000014068d98b  4903cc               add      rcx, r12
000000014068d98e  48894c2428           mov      qword ptr [rsp + 0x28], rcx
000000014068d993  488d4c2428           lea      rcx, [rsp + 0x28]
000000014068d998  e8d359ebff           call     0x140543370
000000014068d99d  488b9ff0000000       mov      rbx, qword ptr [rdi + 0xf0]
000000014068d9a4  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068d9a9  e8628d1200           call     0x1407b6710
000000014068d9ae  488bd6               mov      rdx, rsi
000000014068d9b1  48c1e204             shl      rdx, 4
000000014068d9b5  0fb608               movzx    ecx, byte ptr [rax]
000000014068d9b8  488b442428           mov      rax, qword ptr [rsp + 0x28]
000000014068d9bd  4803c9               add      rcx, rcx
000000014068d9c0  8b4ccb08             mov      ecx, dword ptr [rbx + rcx*8 + 8]
000000014068d9c4  034c0208             add      ecx, dword ptr [rdx + rax + 8]
000000014068d9c8  83f903               cmp      ecx, 3
000000014068d9cb  0f8c86070000         jl       0x14068e157
000000014068d9d1  4c89ac2450010000     mov      qword ptr [rsp + 0x150], r13
000000014068d9d9  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068d9de  4c89bc2440010000     mov      qword ptr [rsp + 0x140], r15
000000014068d9e6  e8c5115a00           call     0x140c2ebb0
000000014068d9eb  488b9760010000       mov      rdx, qword ptr [rdi + 0x160]
000000014068d9f2  48b9a62f19e7c881a93f movabs   rcx, 0x3fa981c8e7192fa6
000000014068d9fc  4803d1               add      rdx, rcx
000000014068d9ff  4533ff               xor      r15d, r15d
000000014068da02  48c1ca1f             ror      rdx, 0x1f
000000014068da06  48b98802583a33b48487 movabs   rcx, 0x8784b4333a580288
000000014068da10  4833d1               xor      rdx, rcx
000000014068da13  0fb608               movzx    ecx, byte ptr [rax]
000000014068da16  48c1ca29             ror      rdx, 0x29
000000014068da1a  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
000000014068da24  4803c2               add      rax, rdx
000000014068da27  488b0cc8             mov      rcx, qword ptr [rax + rcx*8]
000000014068da2b  8b4118               mov      eax, dword ptr [rcx + 0x18]
000000014068da2e  488d4c2470           lea      rcx, [rsp + 0x70]
000000014068da33  48894c2460           mov      qword ptr [rsp + 0x60], rcx
000000014068da38  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068da3d  89442430             mov      dword ptr [rsp + 0x30], eax
000000014068da41  44897c2468           mov      dword ptr [rsp + 0x68], r15d
000000014068da46  c744246c18000080     mov      dword ptr [rsp + 0x6c], 0x80000018
000000014068da4e  e80db61300           call     0x1407c9060
000000014068da53  0fb60db9a61b03       movzx    ecx, byte ptr [rip + 0x31ba6b9]
000000014068da5a  0fb618               movzx    ebx, byte ptr [rax]
000000014068da5d  488b87b0000000       mov      rax, qword ptr [rdi + 0xb0]
000000014068da64  48c1c817             ror      rax, 0x17
000000014068da68  4833c8               xor      rcx, rax
000000014068da6b  0f1f440000           nop      dword ptr [rax + rax]
000000014068da70  7b1a                 jnp      0x14068da8c
000000014068da72  86c9                 xchg     cl, cl
000000014068da74  7a09                 jp       0x14068da7f
000000014068da76  90                   nop      
000000014068da77  90                   nop      
000000014068da78  83c38a               add      ebx, -0x76
000000014068da7b  81ea55077a19         sub      edx, 0x197a0755
000000014068da81  81c586e47a22         add      ebp, 0x227ae486
000000014068da87  c6c582               mov      ch, 0x82
000000014068da8a  0f8f7b040100         jg       0x14069df0b
000000014068da90  50                   push     rax
000000014068da91  e87b150000           call     0x14068f011
000000014068da96  81edc467ebe7         sub      ebp, 0xe7eb67c4
000000014068da9c  68db6239ce           push     -0x31c69d25
000000014068daa1  80c213               add      dl, 0x13
000000014068daa4  c0a1355dd9488b       shl      byte ptr [rcx + 0x48d95d35], 0x8b
000000014068daab  05e8ba4e03           add      eax, 0x34ebae8
000000014068dab0  4833484c             xor      rcx, qword ptr [rax + 0x4c]
000000014068dab4  4933ce               xor      rcx, r14
000000014068dab7  4903cc               add      rcx, r12
000000014068daba  48894c2428           mov      qword ptr [rsp + 0x28], rcx
000000014068dabf  488d4c2428           lea      rcx, [rsp + 0x28]
000000014068dac4  e8a758ebff           call     0x140543370
000000014068dac9  488bf3               mov      rsi, rbx
000000014068dacc  488d4c2421           lea      rcx, [rsp + 0x21]
000000014068dad1  488b9ff0000000       mov      rbx, qword ptr [rdi + 0xf0]
000000014068dad8  48c1e604             shl      rsi, 4
000000014068dadc  4803742428           add      rsi, qword ptr [rsp + 0x28]
000000014068dae1  4889742448           mov      qword ptr [rsp + 0x48], rsi
000000014068dae6  e875b51300           call     0x1407c9060
000000014068daeb  458bef               mov      r13d, r15d
000000014068daee  458be7               mov      r12d, r15d
000000014068daf1  48ba28a398471a42e201 movabs   rdx, 0x1e2421a4798a328
000000014068dafb  48b9a9ff70a0157139ba movabs   rcx, 0xba397115a070ffa9
000000014068db05  49ba0d1708b33c9e37e1 movabs   r10, 0xe1379e3cb308170d
000000014068db0f  49b8891a91c7a9aa9440 movabs   r8, 0x4094aaa9c7911a89
000000014068db19  440fb630             movzx    r14d, byte ptr [rax]
000000014068db1d  49b938dd47fa90a91911 movabs   r9, 0x1119a990fa47dd38
000000014068db27  49c1e604             shl      r14, 4
000000014068db2b  4c03f3               add      r14, rbx
000000014068db2e  4c89742440           mov      qword ptr [rsp + 0x40], r14
000000014068db33  44397e08             cmp      dword ptr [rsi + 8], r15d
000000014068db37  751b                 jne      0x14068db54
000000014068db39  45397e08             cmp      dword ptr [r14 + 8], r15d
000000014068db3d  0f844f030000         je       0x14068de92
000000014068db43  498b06               mov      rax, qword ptr [r14]
000000014068db46  41bc01000000         mov      r12d, 1
000000014068db4c  488b08               mov      rcx, qword ptr [rax]
000000014068db4f  e902010000           jmp      0x14068dc56
000000014068db54  488b06               mov      rax, qword ptr [rsi]
000000014068db57  41bd01000000         mov      r13d, 1
000000014068db5d  488b10               mov      rdx, qword ptr [rax]
000000014068db60  4833d1               xor      rdx, rcx
000000014068db63  4903d0               add      rdx, r8
000000014068db66  66660f1f840000000000 nop      word ptr [rax + rax]
000000014068db70  7c11                 jl       0x14068db83
000000014068db72  8ad2                 mov      dl, dl
000000014068db74  7d12                 jge      0x14068db88
000000014068db76  6690                 nop      
000000014068db78  6690                 nop      
000000014068db7a  0f8158810100         jno      0x1406a5cd8
000000014068db80  c7c3ad907c26         mov      ebx, 0x267c90ad
000000014068db86  81c07d228094         add      eax, 0x9480227d
000000014068db8c  52                   push     rdx
000000014068db8d  83c291               add      edx, -0x6f
000000014068db90  81c00981684a         add      eax, 0x4a688109
000000014068db96  0f839c4a0100         jae      0x1406a2638
000000014068db9c  81ef598e37a7         sub      edi, 0xa7378e59
000000014068dba2  81c0ac109e8b         add      eax, 0x8b9e10ac
000000014068dba8  81a0e4000fb60518ab1b and      dword ptr [rax - 0x49f0ff1c], 0x1bab1805
000000014068dbb2  03488b               add      ecx, dword ptr [rax - 0x75]
000000014068dbb5  ca48c1               retf     0xc148
000000014068dbb8  e138                 loope    0x14068dbf2
000000014068dbba  48c1ea08             shr      rdx, 8
000000014068dbbe  480bca               or       rcx, rdx
000000014068dbc1  4903c9               add      rcx, r9
000000014068dbc4  4833c8               xor      rcx, rax
000000014068dbc7  48894c2428           mov      qword ptr [rsp + 0x28], rcx
000000014068dbcc  488d4c2428           lea      rcx, [rsp + 0x28]
000000014068dbd1  e8da58ebff           call     0x1405434b0
000000014068dbd6  488b442428           mov      rax, qword ptr [rsp + 0x28]
000000014068dbdb  488bc8               mov      rcx, rax
000000014068dbde  48c1e021             shl      rax, 0x21
000000014068dbe2  48c1e91f             shr      rcx, 0x1f
000000014068dbe6  480bc8               or       rcx, rax
000000014068dbe9  0f1f8000000000       nop      dword ptr [rax]
000000014068dbf0  81fc00200000         cmp      esp, 0x2000
000000014068dbf6  7703                 ja       0x14068dbfb
000000014068dbf8  83ec95               sub      esp, -0x6b
000000014068dbfb  7408                 je       0x14068dc05
000000014068dbfd  7506                 jne      0x14068dc05
000000014068dbff  e800000000           call     0x14068dc04
000000014068dc04  c3                   ret      
000000014068dc05  50                   push     rax
000000014068dc06  ebff                 jmp      0x14068dc07
000000014068dc08  c0587024             rcr      byte ptr [rax + 0x70], 0x24
000000014068dc0c  8aff                 mov      bh, bh
000000014068dc0e  7118                 jno      0x14068dc28
000000014068dc10  90                   nop      
000000014068dc11  90                   nop      
000000014068dc12  83c6fb               add      esi, -5
000000014068dc15  0f8d70040100         jge      0x14069e08b
000000014068dc1b  81c38aed7013         add      ebx, 0x1370ed8a
000000014068dc21  c6c049               mov      al, 0x49
000000014068dc24  c7c615c7710a         mov      esi, 0xa71c715
000000014068dc2a  5d                   pop      rbp
000000014068dc2b  80c376               add      bl, 0x76
000000014068dc2e  c19670e5f05748       rcl      dword ptr [rsi + 0x57f0e570], 0x48
000000014068dc35  8b055db94e03         mov      eax, dword ptr [rip + 0x34eb95d]
000000014068dc3b  48ba28a398471a42e201 movabs   rdx, 0x1e2421a4798a328
000000014068dc45  49ba0d1708b33c9e37e1 movabs   r10, 0xe1379e3cb308170d
000000014068dc4f  483388ac000000       xor      rcx, qword ptr [rax + 0xac]
000000014068dc56  4885c9               test     rcx, rcx
000000014068dc59  0f8433020000         je       0x14068de92
000000014068dc5f  90                   nop      
000000014068dc60  488b7108             mov      rsi, qword ptr [rcx + 8]
000000014068dc64  8b44246c             mov      eax, dword ptr [rsp + 0x6c]
000000014068dc68  4803f2               add      rsi, rdx
000000014068dc6b  8b7c2468             mov      edi, dword ptr [rsp + 0x68]
000000014068dc6f  48c1ce22             ror      rsi, 0x22
000000014068dc73  ffc7                 inc      edi
000000014068dc75  4933f2               xor      rsi, r10
000000014068dc78  8d0c00               lea      ecx, [rax + rax]
000000014068dc7b  48c1ce2b             ror      rsi, 0x2b
000000014068dc7f  d1f9                 sar      ecx, 1
000000014068dc81  3bf9                 cmp      edi, ecx
000000014068dc83  0f8eb1000000         jle      0x14068dd3a
000000014068dc89  85c9                 test     ecx, ecx
000000014068dc8b  740d                 je       0x14068dc9a
000000014068dc8d  8bc1                 mov      eax, ecx
000000014068dc8f  d1f8                 sar      eax, 1
000000014068dc91  03c8                 add      ecx, eax
000000014068dc93  3bcf                 cmp      ecx, edi
000000014068dc95  0f4ccf               cmovl    ecx, edi
000000014068dc98  8bf9                 mov      edi, ecx
000000014068dc9a  8d14fd00000000       lea      edx, [rdi*8]
000000014068dca1  41b801000000         mov      r8d, 1
000000014068dca7  488d0d6a403703       lea      rcx, [rip + 0x337406a]
000000014068dcae  e8dd575901           call     0x141c23490
000000014068dcb3  4885c0               test     rax, rax
000000014068dcb6  418bdf               mov      ebx, r15d
000000014068dcb9  0f45df               cmovne   ebx, edi
000000014068dcbc  7405                 je       0x14068dcc3
000000014068dcbe  418bff               mov      edi, r15d
000000014068dcc1  eb16                 jmp      0x14068dcd9
000000014068dcc3  8b7c246c             mov      edi, dword ptr [rsp + 0x6c]
000000014068dcc7  488b442460           mov      rax, qword ptr [rsp + 0x60]
000000014068dccc  8d1c3f               lea      ebx, [rdi + rdi]
000000014068dccf  c1ef1f               shr      edi, 0x1f
000000014068dcd2  d1fb                 sar      ebx, 1
000000014068dcd4  4885c0               test     rax, rax
000000014068dcd7  7473                 je       0x14068dd4c
000000014068dcd9  448b742468           mov      r14d, dword ptr [rsp + 0x68]
000000014068dcde  488bc8               mov      rcx, rax
000000014068dce1  488b542460           mov      rdx, qword ptr [rsp + 0x60]
000000014068dce6  413bde               cmp      ebx, r14d
000000014068dce9  440f4cf3             cmovl    r14d, ebx
000000014068dced  4d63c6               movsxd   r8, r14d
000000014068dcf0  49c1e003             shl      r8, 3
000000014068dcf4  e8b7058702           call     0x142efe2b0
000000014068dcf9  f744246c00000080     test     dword ptr [rsp + 0x6c], 0x80000000
000000014068dd01  4889442438           mov      qword ptr [rsp + 0x38], rax
000000014068dd06  7516                 jne      0x14068dd1e
000000014068dd08  488b542460           mov      rdx, qword ptr [rsp + 0x60]
000000014068dd0d  488d0d04403703       lea      rcx, [rip + 0x3374004]
000000014068dd14  e877a4eeff           call     0x140578190
000000014068dd19  488b442438           mov      rax, qword ptr [rsp + 0x38]
000000014068dd1e  c1e71f               shl      edi, 0x1f
000000014068dd21  0fbaf31f             btr      ebx, 0x1f
000000014068dd25  0bfb                 or       edi, ebx
000000014068dd27  4489742468           mov      dword ptr [rsp + 0x68], r14d
000000014068dd2c  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
000000014068dd31  897c246c             mov      dword ptr [rsp + 0x6c], edi
000000014068dd35  4889442460           mov      qword ptr [rsp + 0x60], rax
000000014068dd3a  48634c2468           movsxd   rcx, dword ptr [rsp + 0x68]
000000014068dd3f  488b442460           mov      rax, qword ptr [rsp + 0x60]
000000014068dd44  488934c8             mov      qword ptr [rax + rcx*8], rsi
000000014068dd48  ff442468             inc      dword ptr [rsp + 0x68]
000000014068dd4c  488b542448           mov      rdx, qword ptr [rsp + 0x48]
000000014068dd51  443b6a08             cmp      r13d, dword ptr [rdx + 8]
000000014068dd55  751c                 jne      0x14068dd73
000000014068dd57  453b6608             cmp      r12d, dword ptr [r14 + 8]
000000014068dd5b  0f8431010000         je       0x14068de92
000000014068dd61  498b06               mov      rax, qword ptr [r14]
000000014068dd64  4963cc               movsxd   rcx, r12d
000000014068dd67  41ffc4               inc      r12d
000000014068dd6a  488b0cc8             mov      rcx, qword ptr [rax + rcx*8]
000000014068dd6e  e902010000           jmp      0x14068de75
000000014068dd73  488b02               mov      rax, qword ptr [rdx]
000000014068dd76  4963cd               movsxd   rcx, r13d
000000014068dd79  41ffc5               inc      r13d
000000014068dd7c  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068dd80  48b8a9ff70a0157139ba movabs   rax, 0xba397115a070ffa9
000000014068dd8a  4833d0               xor      rdx, rax
000000014068dd8d  48b8891a91c7a9aa9440 movabs   rax, 0x4094aaa9c7911a89
000000014068dd97  4803d0               add      rdx, rax
000000014068dd9a  660f1f440000         nop      word ptr [rax + rax]
000000014068dda0  f9                   stc      
000000014068dda1  86c9                 xchg     cl, cl
000000014068dda3  7618                 jbe      0x14068ddbd
000000014068dda5  6690                 nop      
000000014068dda7  6690                 nop      
000000014068dda9  83c117               add      ecx, 0x17
000000014068ddac  c7c6b370b4be         mov      esi, 0xbeb470b3
000000014068ddb2  c7c16e94fcea         mov      ecx, 0xeafc946e
000000014068ddb8  53                   push     rbx
000000014068ddb9  f6d9                 neg      cl
000000014068ddbb  0f82761d0100         jb       0x14069fb37
000000014068ddc1  57                   push     rdi
000000014068ddc2  81ed0b68e478         sub      ebp, 0x78e4680b
000000014068ddc8  c7c0b4472266         mov      eax, 0x662247b4
000000014068ddce  80c15f               add      cl, 0x5f
000000014068ddd1  e8298c0100           call     0x1406a69ff
000000014068ddd6  838b362a348048       or       dword ptr [rbx - 0x7fcbd5ca], 0x48
000000014068dddd  8bca                 mov      ecx, edx
000000014068dddf  48b838dd47fa90a91911 movabs   rax, 0x1119a990fa47dd38
000000014068dde9  48c1e138             shl      rcx, 0x38
000000014068dded  48c1ea08             shr      rdx, 8
000000014068ddf1  480bca               or       rcx, rdx
000000014068ddf4  4803c8               add      rcx, rax
000000014068ddf7  0fb605cda81b03       movzx    eax, byte ptr [rip + 0x31ba8cd]
000000014068ddfe  4833c8               xor      rcx, rax
000000014068de01  48894c2428           mov      qword ptr [rsp + 0x28], rcx
000000014068de06  488d4c2428           lea      rcx, [rsp + 0x28]
000000014068de0b  e8a056ebff           call     0x1405434b0
000000014068de10  488b442428           mov      rax, qword ptr [rsp + 0x28]
000000014068de15  488bc8               mov      rcx, rax
000000014068de18  48c1e021             shl      rax, 0x21
000000014068de1c  48c1e91f             shr      rcx, 0x1f
000000014068de20  480bc8               or       rcx, rax
000000014068de23  743e                 je       0x14068de63
000000014068de25  c0ed00               shr      ch, 0
000000014068de28  7523                 jne      0x14068de4d
000000014068de2a  6690                 nop      
000000014068de2c  6690                 nop      
000000014068de2e  83c3a1               add      ebx, -0x5f
000000014068de31  83c631               add      esi, 0x31
000000014068de34  81e85537e198         sub      eax, 0x98e13755
000000014068de3a  81edab642150         sub      ebp, 0x502164ab
000000014068de40  59                   pop      rcx
000000014068de41  83c1b4               add      ecx, -0x4c
000000014068de44  e8eb200000           call     0x14068ff34
000000014068de49  6a92                 push     -0x6e
000000014068de4b  0f8a75180000         jp       0x14068f6c6
000000014068de51  80eb5a               sub      bl, 0x5a
000000014068de54  0f82cfb50000         jb       0x140699429
000000014068de5a  83c02b               add      eax, 0x2b
000000014068de5d  5a                   pop      rdx
000000014068de5e  56                   push     rsi
000000014068de5f  c0b46e489074dffa     sal      byte ptr [rsi + rbp*2 - 0x208b6fb8], 0xfa
000000014068de67  488b052ab74e03       mov      rax, qword ptr [rip + 0x34eb72a]
000000014068de6e  483388ac000000       xor      rcx, qword ptr [rax + 0xac]
000000014068de75  48ba28a398471a42e201 movabs   rdx, 0x1e2421a4798a328
000000014068de7f  49ba0d1708b33c9e37e1 movabs   r10, 0xe1379e3cb308170d
000000014068de89  4885c9               test     rcx, rcx
000000014068de8c  0f85cefdffff         jne      0x14068dc60
000000014068de92  44397c2468           cmp      dword ptr [rsp + 0x68], r15d
000000014068de97  0f8e8a020000         jle      0x14068e127
000000014068de9d  448b642430           mov      r12d, dword ptr [rsp + 0x30]
000000014068dea2  4d8bf7               mov      r14, r15
000000014068dea5  48be3333333333333333 movabs   rsi, 0x3333333333333333
000000014068deaf  49bd070000000080ffff movabs   r13, 0xffff800000000007
000000014068deb9  0f1f8000000000       nop      dword ptr [rax]
000000014068dec0  488b442460           mov      rax, qword ptr [rsp + 0x60]
000000014068dec5  4c8d4c2430           lea      r9, [rsp + 0x30]
000000014068deca  4c8d442428           lea      r8, [rsp + 0x28]
000000014068decf  488d542440           lea      rdx, [rsp + 0x40]
000000014068ded4  488d4c2448           lea      rcx, [rsp + 0x48]
000000014068ded9  498b1c06             mov      rbx, qword ptr [r14 + rax]
000000014068dedd  e86ed95c00           call     0x140c5b850
000000014068dee2  448b442430           mov      r8d, dword ptr [rsp + 0x30]
000000014068dee7  8b4c2428             mov      ecx, dword ptr [rsp + 0x28]
000000014068deeb  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068def3  488bfa               mov      rdi, rdx
000000014068def6  4823542440           and      rdx, qword ptr [rsp + 0x40]
000000014068defb  48237c2448           and      rdi, qword ptr [rsp + 0x48]
000000014068df00  488bc2               mov      rax, rdx
000000014068df03  48d1e8               shr      rax, 1
000000014068df06  48d3ef               shr      rdi, cl
000000014068df09  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014068df13  4823c1               and      rax, rcx
000000014068df16  482bd0               sub      rdx, rax
000000014068df19  488bc2               mov      rax, rdx
000000014068df1c  4823d6               and      rdx, rsi
000000014068df1f  48c1e802             shr      rax, 2
000000014068df23  4823c6               and      rax, rsi
000000014068df26  4803c2               add      rax, rdx
000000014068df29  488bc8               mov      rcx, rax
000000014068df2c  48c1e904             shr      rcx, 4
000000014068df30  4803c8               add      rcx, rax
000000014068df33  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068df3d  4823c8               and      rcx, rax
000000014068df40  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068df4a  480fafc8             imul     rcx, rax
000000014068df4e  420fb6840330010000   movzx    eax, byte ptr [rbx + r8 + 0x130]
000000014068df57  48c1e938             shr      rcx, 0x38
000000014068df5b  4803c8               add      rcx, rax
000000014068df5e  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068df65  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068df69  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068df73  48c1ca38             ror      rdx, 0x38
000000014068df77  488d4c2438           lea      rcx, [rsp + 0x38]
000000014068df7c  4803d0               add      rdx, rax
000000014068df7f  488b0512b64e03       mov      rax, qword ptr [rip + 0x34eb612]
000000014068df86  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068df8d  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068df97  4833d0               xor      rdx, rax
000000014068df9a  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068dfa4  482bd0               sub      rdx, rax
000000014068dfa7  0fb60545a11b03       movzx    eax, byte ptr [rip + 0x31ba145]
000000014068dfae  4833d0               xor      rdx, rax
000000014068dfb1  4889542438           mov      qword ptr [rsp + 0x38], rdx
000000014068dfb6  e88554ebff           call     0x140543440
000000014068dfbb  0f1f440000           nop      dword ptr [rax + rax]
000000014068dfc0  7a34                 jp       0x14068dff6
000000014068dfc2  8ae4                 mov      ah, ah
000000014068dfc4  7b1b                 jnp      0x14068dfe1
000000014068dfc6  90                   nop      
000000014068dfc7  90                   nop      
000000014068dfc8  6690                 nop      
000000014068dfca  80eacb               sub      dl, 0xcb
000000014068dfcd  81c522782c99         add      ebp, 0x992c7822
000000014068dfd3  81c07f7d80ba         add      eax, 0xba807d7f
000000014068dfd9  6a56                 push     0x56
000000014068dfdb  83c7f7               add      edi, -9
000000014068dfde  c7c2687b1810         mov      edx, 0x10187b68
000000014068dfe4  81c1638ad684         add      ecx, 0x84d68a63
000000014068dfea  80ed57               sub      ch, 0x57
000000014068dfed  6a77                 push     0x77
000000014068dfef  6a50                 push     0x50
000000014068dff1  7eb1                 jle      0x14068dfa4
000000014068dff3  4ac1828ac9907a00     rol      qword ptr [rdx + 0x7a90c98a], 0
000000014068dffb  488b442438           mov      rax, qword ptr [rsp + 0x38]
000000014068e000  f7df                 neg      edi
000000014068e002  488bd8               mov      rbx, rax
000000014068e005  48c1e815             shr      rax, 0x15
000000014068e009  48c1e32b             shl      rbx, 0x2b
000000014068e00d  480bd8               or       rbx, rax
000000014068e010  4863c7               movsxd   rax, edi
000000014068e013  4823d8               and      rbx, rax
000000014068e016  0f84f9000000         je       0x14068e115
000000014068e01c  8d83e1000000         lea      eax, [rbx + 0xe1]
000000014068e022  8bc8                 mov      ecx, eax
000000014068e024  c1e910               shr      ecx, 0x10
000000014068e027  33c8                 xor      ecx, eax
000000014068e029  69c16bcaeb85         imul     eax, ecx, 0x85ebca6b
000000014068e02f  8bc8                 mov      ecx, eax
000000014068e031  c1e90d               shr      ecx, 0xd
000000014068e034  33c8                 xor      ecx, eax
000000014068e036  69c135aeb2c2         imul     eax, ecx, 0xc2b2ae35
000000014068e03c  8bc8                 mov      ecx, eax
000000014068e03e  c1e910               shr      ecx, 0x10
000000014068e041  33c8                 xor      ecx, eax
000000014068e043  b89f11e019           mov      eax, 0x19e0119f
000000014068e048  4103cc               add      ecx, r12d
000000014068e04b  f7e1                 mul      ecx
000000014068e04d  8bc1                 mov      eax, ecx
000000014068e04f  2bc2                 sub      eax, edx
000000014068e051  d1e8                 shr      eax, 1
000000014068e053  03c2                 add      eax, edx
000000014068e055  c1e80c               shr      eax, 0xc
000000014068e058  69c0101d0000         imul     eax, eax, 0x1d10
000000014068e05e  3bc8                 cmp      ecx, eax
000000014068e060  0f85af000000         jne      0x14068e115
000000014068e066  488b7b08             mov      rdi, qword ptr [rbx + 8]
000000014068e06a  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068e074  4803f8               add      rdi, rax
000000014068e077  b9e8000000           mov      ecx, 0xe8
000000014068e07c  48c1cf22             ror      rdi, 0x22
000000014068e080  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068e08a  4833f8               xor      rdi, rax
000000014068e08d  48c1cf2b             ror      rdi, 0x2b
000000014068e091  e8da59ecff           call     0x140553a70
000000014068e096  488bd3               mov      rdx, rbx
000000014068e099  488bc8               mov      rcx, rax
000000014068e09c  488bf0               mov      rsi, rax
000000014068e09f  e8cc240000           call     0x140690570
000000014068e0a4  4889742450           mov      qword ptr [rsp + 0x50], rsi
000000014068e0a9  c644245800           mov      byte ptr [rsp + 0x58], 0
000000014068e0ae  4c852e               test     qword ptr [rsi], r13
000000014068e0b1  740d                 je       0x14068e0c0
000000014068e0b3  488bce               mov      rcx, rsi
000000014068e0b6  e86542ebff           call     0x140542320
000000014068e0bb  c644245801           mov      byte ptr [rsp + 0x58], 1
000000014068e0c0  488b06               mov      rax, qword ptr [rsi]
000000014068e0c3  488bce               mov      rcx, rsi
000000014068e0c6  ff5008               call     qword ptr [rax + 8]
000000014068e0c9  488d4c2450           lea      rcx, [rsp + 0x50]
000000014068e0ce  e81d85ebff           call     0x1405465f0
000000014068e0d3  4c8bc6               mov      r8, rsi
000000014068e0d6  488bd7               mov      rdx, rdi
000000014068e0d9  488bcb               mov      rcx, rbx
000000014068e0dc  e87fceecff           call     0x14055af60
000000014068e0e1  488bd3               mov      rdx, rbx
000000014068e0e4  488bce               mov      rcx, rsi
000000014068e0e7  e8a4000000           call     0x14068e190
000000014068e0ec  4c852b               test     qword ptr [rbx], r13
000000014068e0ef  7408                 je       0x14068e0f9
000000014068e0f1  488bcb               mov      rcx, rbx
000000014068e0f4  e82742ebff           call     0x140542320
000000014068e0f9  488b03               mov      rax, qword ptr [rbx]
000000014068e0fc  33d2                 xor      edx, edx
000000014068e0fe  488bcb               mov      rcx, rbx
000000014068e101  ff10                 call     qword ptr [rax]
000000014068e103  488bcb               mov      rcx, rbx
000000014068e106  e8851e5201           call     0x141baff90
000000014068e10b  48be3333333333333333 movabs   rsi, 0x3333333333333333
000000014068e115  41ffc7               inc      r15d
000000014068e118  4983c608             add      r14, 8
000000014068e11c  443b7c2468           cmp      r15d, dword ptr [rsp + 0x68]
000000014068e121  0f8c99fdffff         jl       0x14068dec0
000000014068e127  488b542460           mov      rdx, qword ptr [rsp + 0x60]
000000014068e12c  4c8bbc2440010000     mov      r15, qword ptr [rsp + 0x140]
000000014068e134  4c8bac2450010000     mov      r13, qword ptr [rsp + 0x150]
000000014068e13c  4885d2               test     rdx, rdx
000000014068e13f  7416                 je       0x14068e157
000000014068e141  f744246c00000080     test     dword ptr [rsp + 0x6c], 0x80000000
000000014068e149  750c                 jne      0x14068e157
000000014068e14b  488d0dc63b3703       lea      rcx, [rip + 0x3373bc6]
000000014068e152  e839a0eeff           call     0x140578190
000000014068e157  4c8ba42480010000     mov      r12, qword ptr [rsp + 0x180]
000000014068e15f  488bb42478010000     mov      rsi, qword ptr [rsp + 0x178]
000000014068e167  488b9c2470010000     mov      rbx, qword ptr [rsp + 0x170]
000000014068e16f  4c8bb42448010000     mov      r14, qword ptr [rsp + 0x148]
000000014068e177  488b4d30             mov      rcx, qword ptr [rbp + 0x30]
000000014068e17b  4833cc               xor      rcx, rsp
000000014068e17e  e8bd5b0302           call     0x1426c3d40
000000014068e183  4881c458010000       add      rsp, 0x158
000000014068e18a  5f                   pop      rdi
000000014068e18b  5d                   pop      rbp
000000014068e18c  c3                   ret      
