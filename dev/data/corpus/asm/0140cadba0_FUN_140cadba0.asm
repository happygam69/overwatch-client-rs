; 0x140cadba0..0x140cadd75 linear .pdata disassembly
0000000140cadba0  4055                 push     rbp
0000000140cadba2  4883ec40             sub      rsp, 0x40
0000000140cadba6  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000140cadbab  498be8               mov      rbp, r8
0000000140cadbae  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000140cadbb3  0f28f9               movaps   xmm7, xmm1
0000000140cadbb6  4c8bd1               mov      r10, rcx
0000000140cadbb9  41f6c101             test     r9b, 1
0000000140cadbbd  740a                 je       0x140cadbc9
0000000140cadbbf  f30f1035a12b4602     movss    xmm6, dword ptr [rip + 0x2462ba1]
0000000140cadbc7  eb08                 jmp      0x140cadbd1
0000000140cadbc9  f30f10359b2b4602     movss    xmm6, dword ptr [rip + 0x2462b9b]
0000000140cadbd1  807c247000           cmp      byte ptr [rsp + 0x70], 0
0000000140cadbd6  4c8d591c             lea      r11, [rcx + 0x1c]
0000000140cadbda  48895c2450           mov      qword ptr [rsp + 0x50], rbx
0000000140cadbdf  744f                 je       0x140cadc30
0000000140cadbe1  8b5918               mov      ebx, dword ptr [rcx + 0x18]
0000000140cadbe4  418b03               mov      eax, dword ptr [r11]
0000000140cadbe7  3bc3                 cmp      eax, ebx
0000000140cadbe9  733b                 jae      0x140cadc26
0000000140cadbeb  498b5208             mov      rdx, qword ptr [r10 + 8]
0000000140cadbef  448d4001             lea      r8d, [rax + 1]
0000000140cadbf3  8bc8                 mov      ecx, eax
0000000140cadbf5  458903               mov      dword ptr [r11], r8d
0000000140cadbf8  41c1e806             shr      r8d, 6
0000000140cadbfc  48d3ea               shr      rdx, cl
0000000140cadbff  c1e806               shr      eax, 6
0000000140cadc02  413bc0               cmp      eax, r8d
0000000140cadc05  741a                 je       0x140cadc21
0000000140cadc07  8d433f               lea      eax, [rbx + 0x3f]
0000000140cadc0a  c1e806               shr      eax, 6
0000000140cadc0d  443bc0               cmp      r8d, eax
0000000140cadc10  730f                 jae      0x140cadc21
0000000140cadc12  498b02               mov      rax, qword ptr [r10]
0000000140cadc15  4d8d5a1c             lea      r11, [r10 + 0x1c]
0000000140cadc19  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140cadc1d  49894a08             mov      qword ptr [r10 + 8], rcx
0000000140cadc21  f6c201               test     dl, 1
0000000140cadc24  750a                 jne      0x140cadc30
0000000140cadc26  f30f117d00           movss    dword ptr [rbp], xmm7
0000000140cadc2b  e99c000000           jmp      0x140cadccc
0000000140cadc30  33d2                 xor      edx, edx
0000000140cadc32  4889742458           mov      qword ptr [rsp + 0x58], rsi
0000000140cadc37  48897c2460           mov      qword ptr [rsp + 0x60], rdi
0000000140cadc3c  418b7a18             mov      edi, dword ptr [r10 + 0x18]
0000000140cadc40  41f6c10e             test     r9b, 0xe
0000000140cadc44  0f8497000000         je       0x140cadce1
0000000140cadc4a  488d1d3f50bc02       lea      rbx, [rip + 0x2bc503f]
0000000140cadc51  418b03               mov      eax, dword ptr [r11]
0000000140cadc54  8b33                 mov      esi, dword ptr [rbx]
0000000140cadc56  3bc7                 cmp      eax, edi
0000000140cadc58  733c                 jae      0x140cadc96
0000000140cadc5a  4d8b4208             mov      r8, qword ptr [r10 + 8]
0000000140cadc5e  448d4801             lea      r9d, [rax + 1]
0000000140cadc62  8bc8                 mov      ecx, eax
0000000140cadc64  45890b               mov      dword ptr [r11], r9d
0000000140cadc67  41c1e906             shr      r9d, 6
0000000140cadc6b  49d3e8               shr      r8, cl
0000000140cadc6e  c1e806               shr      eax, 6
0000000140cadc71  413bc1               cmp      eax, r9d
0000000140cadc74  7416                 je       0x140cadc8c
0000000140cadc76  8d473f               lea      eax, [rdi + 0x3f]
0000000140cadc79  c1e806               shr      eax, 6
0000000140cadc7c  443bc8               cmp      r9d, eax
0000000140cadc7f  730b                 jae      0x140cadc8c
0000000140cadc81  498b02               mov      rax, qword ptr [r10]
0000000140cadc84  4a8b0cc8             mov      rcx, qword ptr [rax + r9*8]
0000000140cadc88  49894a08             mov      qword ptr [r10 + 8], rcx
0000000140cadc8c  41f6c001             test     r8b, 1
0000000140cadc90  0f85ab000000         jne      0x140cadd41
0000000140cadc96  ffc2                 inc      edx
0000000140cadc98  4883c304             add      rbx, 4
0000000140cadc9c  83fa03               cmp      edx, 3
0000000140cadc9f  72b0                 jb       0x140cadc51
0000000140cadca1  ba20000000           mov      edx, 0x20
0000000140cadca6  498bca               mov      rcx, r10
0000000140cadca9  e8425697ff           call     0x1406232f0
0000000140cadcae  660f6ec0             movd     xmm0, eax
0000000140cadcb2  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cadcb5  f30f59c6             mulss    xmm0, xmm6
0000000140cadcb9  f30f58c7             addss    xmm0, xmm7
0000000140cadcbd  f30f114500           movss    dword ptr [rbp], xmm0
0000000140cadcc2  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
0000000140cadcc7  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000140cadccc  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000140cadcd1  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000140cadcd6  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000140cadcdb  4883c440             add      rsp, 0x40
0000000140cadcdf  5d                   pop      rbp
0000000140cadce0  c3                   ret      
0000000140cadce1  488d1d984fbc02       lea      rbx, [rip + 0x2bc4f98]
0000000140cadce8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140cadcf0  418b03               mov      eax, dword ptr [r11]
0000000140cadcf3  8b33                 mov      esi, dword ptr [rbx]
0000000140cadcf5  3bc7                 cmp      eax, edi
0000000140cadcf7  7338                 jae      0x140cadd31
0000000140cadcf9  4d8b4208             mov      r8, qword ptr [r10 + 8]
0000000140cadcfd  448d4801             lea      r9d, [rax + 1]
0000000140cadd01  8bc8                 mov      ecx, eax
0000000140cadd03  45890b               mov      dword ptr [r11], r9d
0000000140cadd06  41c1e906             shr      r9d, 6
0000000140cadd0a  49d3e8               shr      r8, cl
0000000140cadd0d  c1e806               shr      eax, 6
0000000140cadd10  413bc1               cmp      eax, r9d
0000000140cadd13  7416                 je       0x140cadd2b
0000000140cadd15  8d473f               lea      eax, [rdi + 0x3f]
0000000140cadd18  c1e806               shr      eax, 6
0000000140cadd1b  443bc8               cmp      r9d, eax
0000000140cadd1e  730b                 jae      0x140cadd2b
0000000140cadd20  498b02               mov      rax, qword ptr [r10]
0000000140cadd23  4a8b0cc8             mov      rcx, qword ptr [rax + r9*8]
0000000140cadd27  49894a08             mov      qword ptr [r10 + 8], rcx
0000000140cadd2b  41f6c001             test     r8b, 1
0000000140cadd2f  7510                 jne      0x140cadd41
0000000140cadd31  ffc2                 inc      edx
0000000140cadd33  4883c304             add      rbx, 4
0000000140cadd37  83fa03               cmp      edx, 3
0000000140cadd3a  72b4                 jb       0x140cadcf0
0000000140cadd3c  e960ffffff           jmp      0x140cadca1
0000000140cadd41  8bd6                 mov      edx, esi
0000000140cadd43  498bca               mov      rcx, r10
0000000140cadd46  e8a55597ff           call     0x1406232f0
0000000140cadd4b  8d4eff               lea      ecx, [rsi - 1]
0000000140cadd4e  0fb6d1               movzx    edx, cl
0000000140cadd51  0fa3d0               bt       eax, edx
0000000140cadd54  0f8354ffffff         jae      0x140cadcae
0000000140cadd5a  b920000000           mov      ecx, 0x20
0000000140cadd5f  ba01000000           mov      edx, 1
0000000140cadd64  2bce                 sub      ecx, esi
0000000140cadd66  d3e2                 shl      edx, cl
0000000140cadd68  8bce                 mov      ecx, esi
0000000140cadd6a  ffca                 dec      edx
0000000140cadd6c  d3e2                 shl      edx, cl
0000000140cadd6e  0bc2                 or       eax, edx
0000000140cadd70  e939ffffff           jmp      0x140cadcae
