; 0x140cb4b60..0x140cb4d0a linear .pdata disassembly
0000000140cb4b60  4c8bdc               mov      r11, rsp
0000000140cb4b63  57                   push     rdi
0000000140cb4b64  4881ec60030000       sub      rsp, 0x360
0000000140cb4b6b  410f2973e8           movaps   xmmword ptr [r11 - 0x18], xmm6
0000000140cb4b70  488b05c913e102       mov      rax, qword ptr [rip + 0x2e113c9]
0000000140cb4b77  4833c4               xor      rax, rsp
0000000140cb4b7a  4889842448030000     mov      qword ptr [rsp + 0x348], rax
0000000140cb4b82  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cb4b8a  0f28f3               movaps   xmm6, xmm3
0000000140cb4b8d  488bf9               mov      rdi, rcx
0000000140cb4b90  0f8453010000         je       0x140cb4ce9
0000000140cb4b96  c7442458ffffffff     mov      dword ptr [rsp + 0x58], 0xffffffff
0000000140cb4b9e  488d0533b64502       lea      rax, [rip + 0x245b633]
0000000140cb4ba5  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000140cb4baa  488d4c2460           lea      rcx, [rsp + 0x60]
0000000140cb4baf  488d0582b34502       lea      rax, [rip + 0x245b382]
0000000140cb4bb6  49895b10             mov      qword ptr [r11 + 0x10], rbx
0000000140cb4bba  4889442468           mov      qword ptr [rsp + 0x68], rax
0000000140cb4bbf  488d050ab44502       lea      rax, [rip + 0x245b40a]
0000000140cb4bc6  49898340fdffff       mov      qword ptr [r11 - 0x2c0], rax
0000000140cb4bcd  488d056cb54502       lea      rax, [rip + 0x245b56c]
0000000140cb4bd4  49c78360fdffffffffffff mov      qword ptr [r11 - 0x2a0], 0xffffffffffffffff
0000000140cb4bdf  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000140cb4be4  8b02                 mov      eax, dword ptr [rdx]
0000000140cb4be6  89442440             mov      dword ptr [rsp + 0x40], eax
0000000140cb4bea  488b4208             mov      rax, qword ptr [rdx + 8]
0000000140cb4bee  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000140cb4bf3  8b4210               mov      eax, dword ptr [rdx + 0x10]
0000000140cb4bf6  498bd0               mov      rdx, r8
0000000140cb4bf9  89442454             mov      dword ptr [rsp + 0x54], eax
0000000140cb4bfd  e87efdfeff           call     0x140ca4980
0000000140cb4c02  488d9f700a0000       lea      rbx, [rdi + 0xa70]
0000000140cb4c09  f30f11742450         movss    dword ptr [rsp + 0x50], xmm6
0000000140cb4c0f  448b4308             mov      r8d, dword ptr [rbx + 8]
0000000140cb4c13  4183e801             sub      r8d, 1
0000000140cb4c17  c7442458ffffffff     mov      dword ptr [rsp + 0x58], 0xffffffff
0000000140cb4c1f  7872                 js       0x140cb4c93
0000000140cb4c21  4c8b4c2448           mov      r9, qword ptr [rsp + 0x48]
0000000140cb4c26  8b542440             mov      edx, dword ptr [rsp + 0x40]
0000000140cb4c2a  4963c0               movsxd   rax, r8d
0000000140cb4c2d  4869c888010000       imul     rcx, rax, 0x188
0000000140cb4c34  48030b               add      rcx, qword ptr [rbx]
0000000140cb4c37  395108               cmp      dword ptr [rcx + 8], edx
0000000140cb4c3a  7506                 jne      0x140cb4c42
0000000140cb4c3c  4c394910             cmp      qword ptr [rcx + 0x10], r9
0000000140cb4c40  7412                 je       0x140cb4c54
0000000140cb4c42  41ffc8               dec      r8d
0000000140cb4c45  4881e988010000       sub      rcx, 0x188
0000000140cb4c4c  4883e801             sub      rax, 1
0000000140cb4c50  79e5                 jns      0x140cb4c37
0000000140cb4c52  eb3f                 jmp      0x140cb4c93
0000000140cb4c54  8b442454             mov      eax, dword ptr [rsp + 0x54]
0000000140cb4c58  39411c               cmp      dword ptr [rcx + 0x1c], eax
0000000140cb4c5b  7526                 jne      0x140cb4c83
0000000140cb4c5d  895108               mov      dword ptr [rcx + 8], edx
0000000140cb4c60  488d542460           lea      rdx, [rsp + 0x60]
0000000140cb4c65  f30f117118           movss    dword ptr [rcx + 0x18], xmm6
0000000140cb4c6a  4c894910             mov      qword ptr [rcx + 0x10], r9
0000000140cb4c6e  89411c               mov      dword ptr [rcx + 0x1c], eax
0000000140cb4c71  c74120ffffffff       mov      dword ptr [rcx + 0x20], 0xffffffff
0000000140cb4c78  4883c128             add      rcx, 0x28
0000000140cb4c7c  e8fffcfeff           call     0x140ca4980
0000000140cb4c81  eb53                 jmp      0x140cb4cd6
0000000140cb4c83  488d9424c0010000     lea      rdx, [rsp + 0x1c0]
0000000140cb4c8b  488bcb               mov      rcx, rbx
0000000140cb4c8e  e84d5c0000           call     0x140cba8e0
0000000140cb4c93  48634308             movsxd   rax, dword ptr [rbx + 8]
0000000140cb4c97  85c0                 test     eax, eax
0000000140cb4c99  7504                 jne      0x140cb4c9f
0000000140cb4c9b  33d2                 xor      edx, edx
0000000140cb4c9d  eb2a                 jmp      0x140cb4cc9
0000000140cb4c9f  488b13               mov      rdx, qword ptr [rbx]
0000000140cb4ca2  4c8d4c2438           lea      r9, [rsp + 0x38]
0000000140cb4ca7  4c69c088010000       imul     r8, rax, 0x188
0000000140cb4cae  488d442430           lea      rax, [rsp + 0x30]
0000000140cb4cb3  4c03c2               add      r8, rdx
0000000140cb4cb6  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb4cbb  488d4c2434           lea      rcx, [rsp + 0x34]
0000000140cb4cc0  e8dbbaffff           call     0x140cb07a0
0000000140cb4cc5  8b542434             mov      edx, dword ptr [rsp + 0x34]
0000000140cb4cc9  4c8d442438           lea      r8, [rsp + 0x38]
0000000140cb4cce  488bcb               mov      rcx, rbx
0000000140cb4cd1  e8caa6ffff           call     0x140caf3a0
0000000140cb4cd6  488b07               mov      rax, qword ptr [rdi]
0000000140cb4cd9  b201                 mov      dl, 1
0000000140cb4cdb  488bcf               mov      rcx, rdi
0000000140cb4cde  ff5068               call     qword ptr [rax + 0x68]
0000000140cb4ce1  488b9c2478030000     mov      rbx, qword ptr [rsp + 0x378]
0000000140cb4ce9  488b8c2448030000     mov      rcx, qword ptr [rsp + 0x348]
0000000140cb4cf1  4833cc               xor      rcx, rsp
0000000140cb4cf4  e847f0a001           call     0x1426c3d40
0000000140cb4cf9  0f28b42450030000     movaps   xmm6, xmmword ptr [rsp + 0x350]
0000000140cb4d01  4881c460030000       add      rsp, 0x360
0000000140cb4d08  5f                   pop      rdi
0000000140cb4d09  c3                   ret      
