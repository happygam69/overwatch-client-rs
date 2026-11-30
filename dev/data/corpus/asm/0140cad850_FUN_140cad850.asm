; 0x140cad850..0x140cad9f4 linear .pdata disassembly
0000000140cad850  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cad855  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140cad85a  57                   push     rdi
0000000140cad85b  4883ec30             sub      rsp, 0x30
0000000140cad85f  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140cad864  0f28f1               movaps   xmm6, xmm1
0000000140cad867  498be8               mov      rbp, r8
0000000140cad86a  4c8bd9               mov      r11, rcx
0000000140cad86d  4584c9               test     r9b, r9b
0000000140cad870  7476                 je       0x140cad8e8
0000000140cad872  448b4918             mov      r9d, dword ptr [rcx + 0x18]
0000000140cad876  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140cad879  413bc1               cmp      eax, r9d
0000000140cad87c  7339                 jae      0x140cad8b7
0000000140cad87e  498b5308             mov      rdx, qword ptr [r11 + 8]
0000000140cad882  448d4001             lea      r8d, [rax + 1]
0000000140cad886  8bc8                 mov      ecx, eax
0000000140cad888  4589431c             mov      dword ptr [r11 + 0x1c], r8d
0000000140cad88c  41c1e806             shr      r8d, 6
0000000140cad890  48d3ea               shr      rdx, cl
0000000140cad893  c1e806               shr      eax, 6
0000000140cad896  413bc0               cmp      eax, r8d
0000000140cad899  7417                 je       0x140cad8b2
0000000140cad89b  418d413f             lea      eax, [r9 + 0x3f]
0000000140cad89f  c1e806               shr      eax, 6
0000000140cad8a2  443bc0               cmp      r8d, eax
0000000140cad8a5  730b                 jae      0x140cad8b2
0000000140cad8a7  498b03               mov      rax, qword ptr [r11]
0000000140cad8aa  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140cad8ae  49894b08             mov      qword ptr [r11 + 8], rcx
0000000140cad8b2  f6c201               test     dl, 1
0000000140cad8b5  7531                 jne      0x140cad8e8
0000000140cad8b7  f30f5935b52e4602     mulss    xmm6, dword ptr [rip + 0x2462eb5]
0000000140cad8bf  f30f583531372d02     addss    xmm6, dword ptr [rip + 0x22d3731]
0000000140cad8c7  f30f2cce             cvttss2si ecx, xmm6
0000000140cad8cb  8d41ff               lea      eax, [rcx - 1]
0000000140cad8ce  660f6ec1             movd     xmm0, ecx
0000000140cad8d2  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cad8d5  0f2fc6               comiss   xmm0, xmm6
0000000140cad8d8  660f46c1             cmovbe   ax, cx
0000000140cad8dc  98                   cwde     
0000000140cad8dd  660f6ec0             movd     xmm0, eax
0000000140cad8e1  32c0                 xor      al, al
0000000140cad8e3  e9b2000000           jmp      0x140cad99a
0000000140cad8e8  418b7b18             mov      edi, dword ptr [r11 + 0x18]
0000000140cad8ec  4c8d0dad53bc02       lea      r9, [rip + 0x2bc53ad]
0000000140cad8f3  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000140cad8f8  4533c0               xor      r8d, r8d
0000000140cad8fb  0f1f440000           nop      dword ptr [rax + rax]
0000000140cad900  418b431c             mov      eax, dword ptr [r11 + 0x1c]
0000000140cad904  418b31               mov      esi, dword ptr [r9]
0000000140cad907  3bc7                 cmp      eax, edi
0000000140cad909  7338                 jae      0x140cad943
0000000140cad90b  498b5308             mov      rdx, qword ptr [r11 + 8]
0000000140cad90f  448d5001             lea      r10d, [rax + 1]
0000000140cad913  8bc8                 mov      ecx, eax
0000000140cad915  4589531c             mov      dword ptr [r11 + 0x1c], r10d
0000000140cad919  41c1ea06             shr      r10d, 6
0000000140cad91d  48d3ea               shr      rdx, cl
0000000140cad920  c1e806               shr      eax, 6
0000000140cad923  413bc2               cmp      eax, r10d
0000000140cad926  7416                 je       0x140cad93e
0000000140cad928  8d473f               lea      eax, [rdi + 0x3f]
0000000140cad92b  c1e806               shr      eax, 6
0000000140cad92e  443bd0               cmp      r10d, eax
0000000140cad931  730b                 jae      0x140cad93e
0000000140cad933  498b03               mov      rax, qword ptr [r11]
0000000140cad936  4a8b0cd0             mov      rcx, qword ptr [rax + r10*8]
0000000140cad93a  49894b08             mov      qword ptr [r11 + 8], rcx
0000000140cad93e  f6c201               test     dl, 1
0000000140cad941  757c                 jne      0x140cad9bf
0000000140cad943  41ffc0               inc      r8d
0000000140cad946  4983c104             add      r9, 4
0000000140cad94a  4183f803             cmp      r8d, 3
0000000140cad94e  72b0                 jb       0x140cad900
0000000140cad950  ba10000000           mov      edx, 0x10
0000000140cad955  498bcb               mov      rcx, r11
0000000140cad958  e8935997ff           call     0x1406232f0
0000000140cad95d  440fb7c0             movzx    r8d, ax
0000000140cad961  f30f59350b2e4602     mulss    xmm6, dword ptr [rip + 0x2462e0b]
0000000140cad969  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140cad96e  f30f583582362d02     addss    xmm6, dword ptr [rip + 0x22d3682]
0000000140cad976  f30f2cce             cvttss2si ecx, xmm6
0000000140cad97a  8d41ff               lea      eax, [rcx - 1]
0000000140cad97d  660f6ec1             movd     xmm0, ecx
0000000140cad981  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cad984  0f2fc6               comiss   xmm0, xmm6
0000000140cad987  660f46c1             cmovbe   ax, cx
0000000140cad98b  0fbfc8               movsx    ecx, ax
0000000140cad98e  410fbfc0             movsx    eax, r8w
0000000140cad992  03c8                 add      ecx, eax
0000000140cad994  b001                 mov      al, 1
0000000140cad996  660f6ec1             movd     xmm0, ecx
0000000140cad99a  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000140cad99f  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000140cad9a4  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cad9a7  f30f590511be2d02     mulss    xmm0, dword ptr [rip + 0x22dbe11]
0000000140cad9af  f30f114500           movss    dword ptr [rbp], xmm0
0000000140cad9b4  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000140cad9b9  4883c430             add      rsp, 0x30
0000000140cad9bd  5f                   pop      rdi
0000000140cad9be  c3                   ret      
0000000140cad9bf  8bd6                 mov      edx, esi
0000000140cad9c1  498bcb               mov      rcx, r11
0000000140cad9c4  e8275997ff           call     0x1406232f0
0000000140cad9c9  8d4eff               lea      ecx, [rsi - 1]
0000000140cad9cc  4c8bc0               mov      r8, rax
0000000140cad9cf  0fb6d1               movzx    edx, cl
0000000140cad9d2  410fa3d0             bt       r8d, edx
0000000140cad9d6  7389                 jae      0x140cad961
0000000140cad9d8  b920000000           mov      ecx, 0x20
0000000140cad9dd  ba01000000           mov      edx, 1
0000000140cad9e2  2bce                 sub      ecx, esi
0000000140cad9e4  d3e2                 shl      edx, cl
0000000140cad9e6  8bce                 mov      ecx, esi
0000000140cad9e8  ffca                 dec      edx
0000000140cad9ea  d3e2                 shl      edx, cl
0000000140cad9ec  440bc2               or       r8d, edx
0000000140cad9ef  e96dffffff           jmp      0x140cad961
