; 0x14068a480..0x14068a592 linear .pdata disassembly
000000014068a480  4883ec68             sub      rsp, 0x68
000000014068a484  803dc6da4f0300       cmp      byte ptr [rip + 0x34fdac6], 0
000000014068a48b  0f85fa000000         jne      0x14068a58b
000000014068a491  48895c2470           mov      qword ptr [rsp + 0x70], rbx
000000014068a496  33db                 xor      ebx, ebx
000000014068a498  381d4da21c03         cmp      byte ptr [rip + 0x31ca24d], bl
000000014068a49e  48897c2460           mov      qword ptr [rsp + 0x60], rdi
000000014068a4a3  488d3d565b97ff       lea      rdi, [rip - 0x68a4aa]
000000014068a4aa  7442                 je       0x14068a4ee
000000014068a4ac  f70532a21c03ffffff00 test     dword ptr [rip + 0x31ca232], 0xffffff
000000014068a4b6  8bd3                 mov      edx, ebx
000000014068a4b8  762e                 jbe      0x14068a4e8
000000014068a4ba  660f1f440000         nop      word ptr [rax + rax]
000000014068a4c0  8bc2                 mov      eax, edx
000000014068a4c2  ffc2                 inc      edx
000000014068a4c4  488d88ec468503       lea      rcx, [rax + 0x38546ec]
000000014068a4cb  83e007               and      eax, 7
000000014068a4ce  0fb68438e0468503     movzx    eax, byte ptr [rax + rdi + 0x38546e0]
000000014068a4d6  300439               xor      byte ptr [rcx + rdi], al
000000014068a4d9  8b0509a21c03         mov      eax, dword ptr [rip + 0x31ca209]
000000014068a4df  25ffffff00           and      eax, 0xffffff
000000014068a4e4  3bd0                 cmp      edx, eax
000000014068a4e6  72d8                 jb       0x14068a4c0
000000014068a4e8  881dfda11c03         mov      byte ptr [rip + 0x31ca1fd], bl
000000014068a4ee  488d15f7a11c03       lea      rdx, [rip + 0x31ca1f7]
000000014068a4f5  488d4c2440           lea      rcx, [rsp + 0x40]
000000014068a4fa  e841e85201           call     0x141bb8d40
000000014068a4ff  381daea11c03         cmp      byte ptr [rip + 0x31ca1ae], bl
000000014068a505  7438                 je       0x14068a53f
000000014068a507  f7059fa11c03ffffff00 test     dword ptr [rip + 0x31ca19f], 0xffffff
000000014068a511  7625                 jbe      0x14068a538
000000014068a513  8bc3                 mov      eax, ebx
000000014068a515  83e007               and      eax, 7
000000014068a518  0fb68438a8468503     movzx    eax, byte ptr [rax + rdi + 0x38546a8]
000000014068a520  30843bb4468503       xor      byte ptr [rbx + rdi + 0x38546b4], al
000000014068a527  ffc3                 inc      ebx
000000014068a529  8b0581a11c03         mov      eax, dword ptr [rip + 0x31ca181]
000000014068a52f  25ffffff00           and      eax, 0xffffff
000000014068a534  3bd8                 cmp      ebx, eax
000000014068a536  72db                 jb       0x14068a513
000000014068a538  c60574a11c0300       mov      byte ptr [rip + 0x31ca174], 0
000000014068a53f  488d156ea11c03       lea      rdx, [rip + 0x31ca16e]
000000014068a546  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068a54b  e8f0e75201           call     0x141bb8d40
000000014068a550  4c8d05f9d94f03       lea      r8, [rip + 0x34fd9f9]
000000014068a557  488d542440           lea      rdx, [rsp + 0x40]
000000014068a55c  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068a561  e86a1a5a01           call     0x141c2bfd0
000000014068a566  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068a56b  e830e95201           call     0x141bb8ea0
000000014068a570  488d4c2440           lea      rcx, [rsp + 0x40]
000000014068a575  e826e95201           call     0x141bb8ea0
000000014068a57a  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
000000014068a57f  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
000000014068a584  c605c6d94f0301       mov      byte ptr [rip + 0x34fd9c6], 1
000000014068a58b  b001                 mov      al, 1
000000014068a58d  4883c468             add      rsp, 0x68
000000014068a591  c3                   ret      
