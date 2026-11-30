; 0x140cad1c0..0x140cad344 linear .pdata disassembly
0000000140cad1c0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cad1c5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cad1ca  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cad1cf  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140cad1d4  4156                 push     r14
0000000140cad1d6  4883ec20             sub      rsp, 0x20
0000000140cad1da  807c245000           cmp      byte ptr [rsp + 0x50], 0
0000000140cad1df  418be9               mov      ebp, r9d
0000000140cad1e2  4d8bf0               mov      r14, r8
0000000140cad1e5  8bfa                 mov      edi, edx
0000000140cad1e7  4c8bd1               mov      r10, rcx
0000000140cad1ea  744a                 je       0x140cad236
0000000140cad1ec  448b5918             mov      r11d, dword ptr [rcx + 0x18]
0000000140cad1f0  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140cad1f3  413bc3               cmp      eax, r11d
0000000140cad1f6  7336                 jae      0x140cad22e
0000000140cad1f8  4d8b4208             mov      r8, qword ptr [r10 + 8]
0000000140cad1fc  8d5001               lea      edx, [rax + 1]
0000000140cad1ff  8bc8                 mov      ecx, eax
0000000140cad201  4189521c             mov      dword ptr [r10 + 0x1c], edx
0000000140cad205  c1ea06               shr      edx, 6
0000000140cad208  49d3e8               shr      r8, cl
0000000140cad20b  c1e806               shr      eax, 6
0000000140cad20e  3bc2                 cmp      eax, edx
0000000140cad210  7416                 je       0x140cad228
0000000140cad212  418d433f             lea      eax, [r11 + 0x3f]
0000000140cad216  c1e806               shr      eax, 6
0000000140cad219  3bd0                 cmp      edx, eax
0000000140cad21b  730b                 jae      0x140cad228
0000000140cad21d  498b02               mov      rax, qword ptr [r10]
0000000140cad220  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000140cad224  49894a08             mov      qword ptr [r10 + 8], rcx
0000000140cad228  41f6c001             test     r8b, 1
0000000140cad22c  7508                 jne      0x140cad236
0000000140cad22e  41893e               mov      dword ptr [r14], edi
0000000140cad231  e9f3000000           jmp      0x140cad329
0000000140cad236  418b5a18             mov      ebx, dword ptr [r10 + 0x18]
0000000140cad23a  418b421c             mov      eax, dword ptr [r10 + 0x1c]
0000000140cad23e  3bc3                 cmp      eax, ebx
0000000140cad240  0f83dc000000         jae      0x140cad322
0000000140cad246  4d8b4208             mov      r8, qword ptr [r10 + 8]
0000000140cad24a  8d5001               lea      edx, [rax + 1]
0000000140cad24d  8bc8                 mov      ecx, eax
0000000140cad24f  4189521c             mov      dword ptr [r10 + 0x1c], edx
0000000140cad253  49d3e8               shr      r8, cl
0000000140cad256  8bca                 mov      ecx, edx
0000000140cad258  c1e906               shr      ecx, 6
0000000140cad25b  c1e806               shr      eax, 6
0000000140cad25e  3bc1                 cmp      eax, ecx
0000000140cad260  7415                 je       0x140cad277
0000000140cad262  8d433f               lea      eax, [rbx + 0x3f]
0000000140cad265  c1e806               shr      eax, 6
0000000140cad268  3bc8                 cmp      ecx, eax
0000000140cad26a  730b                 jae      0x140cad277
0000000140cad26c  498b02               mov      rax, qword ptr [r10]
0000000140cad26f  488b0cc8             mov      rcx, qword ptr [rax + rcx*8]
0000000140cad273  49894a08             mov      qword ptr [r10 + 8], rcx
0000000140cad277  41f6c001             test     r8b, 1
0000000140cad27b  0f84a1000000         je       0x140cad322
0000000140cad281  4533c9               xor      r9d, r9d
0000000140cad284  4c8d1d555abc02       lea      r11, [rip + 0x2bc5a55]
0000000140cad28b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cad290  418b3b               mov      edi, dword ptr [r11]
0000000140cad293  8bc2                 mov      eax, edx
0000000140cad295  3bd3                 cmp      edx, ebx
0000000140cad297  7336                 jae      0x140cad2cf
0000000140cad299  4d8b4208             mov      r8, qword ptr [r10 + 8]
0000000140cad29d  8bc8                 mov      ecx, eax
0000000140cad29f  ffc2                 inc      edx
0000000140cad2a1  49d3e8               shr      r8, cl
0000000140cad2a4  8bca                 mov      ecx, edx
0000000140cad2a6  c1e806               shr      eax, 6
0000000140cad2a9  c1e906               shr      ecx, 6
0000000140cad2ac  4189521c             mov      dword ptr [r10 + 0x1c], edx
0000000140cad2b0  3bc1                 cmp      eax, ecx
0000000140cad2b2  7415                 je       0x140cad2c9
0000000140cad2b4  8d433f               lea      eax, [rbx + 0x3f]
0000000140cad2b7  c1e806               shr      eax, 6
0000000140cad2ba  3bc8                 cmp      ecx, eax
0000000140cad2bc  730b                 jae      0x140cad2c9
0000000140cad2be  498b02               mov      rax, qword ptr [r10]
0000000140cad2c1  488b0cc8             mov      rcx, qword ptr [rax + rcx*8]
0000000140cad2c5  49894a08             mov      qword ptr [r10 + 8], rcx
0000000140cad2c9  41f6c001             test     r8b, 1
0000000140cad2cd  7521                 jne      0x140cad2f0
0000000140cad2cf  41ffc1               inc      r9d
0000000140cad2d2  4983c304             add      r11, 4
0000000140cad2d6  4183f902             cmp      r9d, 2
0000000140cad2da  72b4                 jb       0x140cad290
0000000140cad2dc  ba20000000           mov      edx, 0x20
0000000140cad2e1  498bca               mov      rcx, r10
0000000140cad2e4  e8076097ff           call     0x1406232f0
0000000140cad2e9  2be8                 sub      ebp, eax
0000000140cad2eb  41892e               mov      dword ptr [r14], ebp
0000000140cad2ee  eb39                 jmp      0x140cad329
0000000140cad2f0  8bd7                 mov      edx, edi
0000000140cad2f2  498bca               mov      rcx, r10
0000000140cad2f5  e8f65f97ff           call     0x1406232f0
0000000140cad2fa  8d4fff               lea      ecx, [rdi - 1]
0000000140cad2fd  0fb6d1               movzx    edx, cl
0000000140cad300  0fa3d0               bt       eax, edx
0000000140cad303  7316                 jae      0x140cad31b
0000000140cad305  b920000000           mov      ecx, 0x20
0000000140cad30a  ba01000000           mov      edx, 1
0000000140cad30f  2bcf                 sub      ecx, edi
0000000140cad311  d3e2                 shl      edx, cl
0000000140cad313  8bcf                 mov      ecx, edi
0000000140cad315  ffca                 dec      edx
0000000140cad317  d3e2                 shl      edx, cl
0000000140cad319  0bc2                 or       eax, edx
0000000140cad31b  2be8                 sub      ebp, eax
0000000140cad31d  41892e               mov      dword ptr [r14], ebp
0000000140cad320  eb07                 jmp      0x140cad329
0000000140cad322  41c706ffffffff       mov      dword ptr [r14], 0xffffffff
0000000140cad329  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140cad32e  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000140cad333  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140cad338  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000140cad33d  4883c420             add      rsp, 0x20
0000000140cad341  415e                 pop      r14
0000000140cad343  c3                   ret      
