; 0x1420445f0..0x142044818 linear .pdata disassembly
00000001420445f0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
00000001420445f5  55                   push     rbp
00000001420445f6  56                   push     rsi
00000001420445f7  57                   push     rdi
00000001420445f8  4154                 push     r12
00000001420445fa  4155                 push     r13
00000001420445fc  4156                 push     r14
00000001420445fe  4157                 push     r15
0000000142044600  4881ec10010000       sub      rsp, 0x110
0000000142044607  488b053219a801       mov      rax, qword ptr [rip + 0x1a81932]
000000014204460e  4833c4               xor      rax, rsp
0000000142044611  4889842400010000     mov      qword ptr [rsp + 0x100], rax
0000000142044619  440fb64a01           movzx    r9d, byte ptr [rdx + 1]
000000014204461e  33ed                 xor      ebp, ebp
0000000142044620  488bda               mov      rbx, rdx
0000000142044623  4c8be9               mov      r13, rcx
0000000142044626  8bc5                 mov      eax, ebp
0000000142044628  4585c9               test     r9d, r9d
000000014204462b  743a                 je       0x142044667
000000014204462d  4c8d8424f0000000     lea      r8, [rsp + 0xf0]
0000000142044635  488d4c2470           lea      rcx, [rsp + 0x70]
000000014204463a  488d542430           lea      rdx, [rsp + 0x30]
000000014204463f  90                   nop      
0000000142044640  c70207000000         mov      dword ptr [rdx], 7
0000000142044646  488929               mov      qword ptr [rcx], rbp
0000000142044649  83f810               cmp      eax, 0x10
000000014204464c  0f83c0010000         jae      0x142044812
0000000142044652  418828               mov      byte ptr [r8], bpl
0000000142044655  ffc0                 inc      eax
0000000142044657  49ffc0               inc      r8
000000014204465a  4883c204             add      rdx, 4
000000014204465e  4883c108             add      rcx, 8
0000000142044662  413bc1               cmp      eax, r9d
0000000142044665  72d9                 jb       0x142044640
0000000142044667  fe03                 inc      byte ptr [rbx]
0000000142044669  498d5520             lea      rdx, [r13 + 0x20]
000000014204466d  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142044672  4032f6               xor      sil, sil
0000000142044675  e8b6e4e7ff           call     0x141ec2b30
000000014204467a  4d8b7d08             mov      r15, qword ptr [r13 + 8]
000000014204467e  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000142044688  49634530             movsxd   rax, dword ptr [r13 + 0x30]
000000014204468c  4c03f9               add      r15, rcx
000000014204468f  49c1cf22             ror      r15, 0x22
0000000142044693  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
000000014204469d  4c33f9               xor      r15, rcx
00000001420446a0  49c1cf2b             ror      r15, 0x2b
00000001420446a4  85c0                 test     eax, eax
00000001420446a6  0f8eea000000         jle      0x142044796
00000001420446ac  4c8be0               mov      r12, rax
00000001420446af  4c8bf5               mov      r14, rbp
00000001420446b2  0fb64301             movzx    eax, byte ptr [rbx + 1]
00000001420446b6  384302               cmp      byte ptr [rbx + 2], al
00000001420446b9  0f83d7000000         jae      0x142044796
00000001420446bf  498b4528             mov      rax, qword ptr [r13 + 0x28]
00000001420446c3  4c8bc3               mov      r8, rbx
00000001420446c6  498bd7               mov      rdx, r15
00000001420446c9  4a8b3cf0             mov      rdi, qword ptr [rax + r14*8]
00000001420446cd  488bcf               mov      rcx, rdi
00000001420446d0  488b07               mov      rax, qword ptr [rdi]
00000001420446d3  ff5018               call     qword ptr [rax + 0x18]
00000001420446d6  8bd5                 mov      edx, ebp
00000001420446d8  385301               cmp      byte ptr [rbx + 1], dl
00000001420446db  0f86a9000000         jbe      0x14204478a
00000001420446e1  8bc2                 mov      eax, edx
00000001420446e3  0fb64c1854           movzx    ecx, byte ptr [rax + rbx + 0x54]
00000001420446e8  4c8d1418             lea      r10, [rax + rbx]
00000001420446ec  84c9                 test     cl, cl
00000001420446ee  7408                 je       0x1420446f8
00000001420446f0  3a0b                 cmp      cl, byte ptr [rbx]
00000001420446f2  0f8684000000         jbe      0x14204477c
00000001420446f8  0fb64f08             movzx    ecx, byte ptr [rdi + 8]
00000001420446fc  450fb64244           movzx    r8d, byte ptr [r10 + 0x44]
0000000142044701  80e101               and      cl, 1
0000000142044704  448b4c8430           mov      r9d, dword ptr [rsp + rax*4 + 0x30]
0000000142044709  453bc1               cmp      r8d, r9d
000000014204470c  7d29                 jge      0x142044737
000000014204470e  4489448430           mov      dword ptr [rsp + rax*4 + 0x30], r8d
0000000142044713  48897cc470           mov      qword ptr [rsp + rax*8 + 0x70], rdi
0000000142044718  888c04f0000000       mov      byte ptr [rsp + rax + 0xf0], cl
000000014204471f  4183f803             cmp      r8d, 3
0000000142044723  7757                 ja       0x14204477c
0000000142044725  84c9                 test     cl, cl
0000000142044727  7553                 jne      0x14204477c
0000000142044729  48897cc368           mov      qword ptr [rbx + rax*8 + 0x68], rdi
000000014204472e  0fb603               movzx    eax, byte ptr [rbx]
0000000142044731  41884254             mov      byte ptr [r10 + 0x54], al
0000000142044735  eb3f                 jmp      0x142044776
0000000142044737  7543                 jne      0x14204477c
0000000142044739  4c8d8424f0000000     lea      r8, [rsp + 0xf0]
0000000142044741  4c03c0               add      r8, rax
0000000142044744  413828               cmp      byte ptr [r8], bpl
0000000142044747  7433                 je       0x14204477c
0000000142044749  84c9                 test     cl, cl
000000014204474b  752f                 jne      0x14204477c
000000014204474d  8bc2                 mov      eax, edx
000000014204474f  48897cc470           mov      qword ptr [rsp + rax*8 + 0x70], rdi
0000000142044754  83fa10               cmp      edx, 0x10
0000000142044757  0f83b5000000         jae      0x142044812
000000014204475d  418828               mov      byte ptr [r8], bpl
0000000142044760  4183f903             cmp      r9d, 3
0000000142044764  7f16                 jg       0x14204477c
0000000142044766  8bc2                 mov      eax, edx
0000000142044768  8bca                 mov      ecx, edx
000000014204476a  48897cc368           mov      qword ptr [rbx + rax*8 + 0x68], rdi
000000014204476f  0fb603               movzx    eax, byte ptr [rbx]
0000000142044772  88441954             mov      byte ptr [rcx + rbx + 0x54], al
0000000142044776  fe4302               inc      byte ptr [rbx + 2]
0000000142044779  40fec6               inc      sil
000000014204477c  0fb64301             movzx    eax, byte ptr [rbx + 1]
0000000142044780  ffc2                 inc      edx
0000000142044782  3bd0                 cmp      edx, eax
0000000142044784  0f8257ffffff         jb       0x1420446e1
000000014204478a  49ffc6               inc      r14
000000014204478d  4d3bf4               cmp      r14, r12
0000000142044790  0f8c1cffffff         jl       0x1420446b2
0000000142044796  488b442420           mov      rax, qword ptr [rsp + 0x20]
000000014204479b  f081000000c0ff       lock add dword ptr [rax], 0xffc00000
00000001420447a2  40386b01             cmp      byte ptr [rbx + 1], bpl
00000001420447a6  7639                 jbe      0x1420447e1
00000001420447a8  0f1f840000000000     nop      dword ptr [rax + rax]
00000001420447b0  8bcd                 mov      ecx, ebp
00000001420447b2  0fb6441954           movzx    eax, byte ptr [rcx + rbx + 0x54]
00000001420447b7  84c0                 test     al, al
00000001420447b9  7404                 je       0x1420447bf
00000001420447bb  3a03                 cmp      al, byte ptr [rbx]
00000001420447bd  7618                 jbe      0x1420447d7
00000001420447bf  488b54cc70           mov      rdx, qword ptr [rsp + rcx*8 + 0x70]
00000001420447c4  4885d2               test     rdx, rdx
00000001420447c7  740e                 je       0x1420447d7
00000001420447c9  0fb6448c30           movzx    eax, byte ptr [rsp + rcx*4 + 0x30]
00000001420447ce  88441944             mov      byte ptr [rcx + rbx + 0x44], al
00000001420447d2  488954cb68           mov      qword ptr [rbx + rcx*8 + 0x68], rdx
00000001420447d7  0fb64301             movzx    eax, byte ptr [rbx + 1]
00000001420447db  ffc5                 inc      ebp
00000001420447dd  3be8                 cmp      ebp, eax
00000001420447df  72cf                 jb       0x1420447b0
00000001420447e1  40287302             sub      byte ptr [rbx + 2], sil
00000001420447e5  fe0b                 dec      byte ptr [rbx]
00000001420447e7  488b8c2400010000     mov      rcx, qword ptr [rsp + 0x100]
00000001420447ef  4833cc               xor      rcx, rsp
00000001420447f2  e849f56700           call     0x1426c3d40
00000001420447f7  488b9c2460010000     mov      rbx, qword ptr [rsp + 0x160]
00000001420447ff  4881c410010000       add      rsp, 0x110
0000000142044806  415f                 pop      r15
0000000142044808  415e                 pop      r14
000000014204480a  415d                 pop      r13
000000014204480c  415c                 pop      r12
000000014204480e  5f                   pop      rdi
000000014204480f  5e                   pop      rsi
0000000142044810  5d                   pop      rbp
0000000142044811  c3                   ret      
0000000142044812  e831fa6700           call     0x1426c4248
0000000142044817  cc                   int3     
