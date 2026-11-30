; 0x140ca8c40..0x140ca8e62 linear .pdata disassembly
0000000140ca8c40  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca8c45  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140ca8c4a  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000140ca8c4f  4156                 push     r14
0000000140ca8c51  4883ec20             sub      rsp, 0x20
0000000140ca8c55  4c8b09               mov      r9, qword ptr [rcx]
0000000140ca8c58  4c8bf2               mov      r14, rdx
0000000140ca8c5b  4963c0               movsxd   rax, r8d
0000000140ca8c5e  488bf1               mov      rsi, rcx
0000000140ca8c61  4c8d1440             lea      r10, [rax + rax*2]
0000000140ca8c65  49c1e204             shl      r10, 4
0000000140ca8c69  488d0590744602       lea      rax, [rip + 0x2467490]
0000000140ca8c70  488902               mov      qword ptr [rdx], rax
0000000140ca8c73  438b440a08           mov      eax, dword ptr [r10 + r9 + 8]
0000000140ca8c78  894208               mov      dword ptr [rdx + 8], eax
0000000140ca8c7b  4b8b440a10           mov      rax, qword ptr [r10 + r9 + 0x10]
0000000140ca8c80  48894210             mov      qword ptr [rdx + 0x10], rax
0000000140ca8c84  438b440a18           mov      eax, dword ptr [r10 + r9 + 0x18]
0000000140ca8c89  894218               mov      dword ptr [rdx + 0x18], eax
0000000140ca8c8c  438b440a1c           mov      eax, dword ptr [r10 + r9 + 0x1c]
0000000140ca8c91  89421c               mov      dword ptr [rdx + 0x1c], eax
0000000140ca8c94  438b440a20           mov      eax, dword ptr [r10 + r9 + 0x20]
0000000140ca8c99  894220               mov      dword ptr [rdx + 0x20], eax
0000000140ca8c9c  488d056d744602       lea      rax, [rip + 0x246746d]
0000000140ca8ca3  488902               mov      qword ptr [rdx], rax
0000000140ca8ca6  4b8b440a28           mov      rax, qword ptr [r10 + r9 + 0x28]
0000000140ca8cab  48894228             mov      qword ptr [rdx + 0x28], rax
0000000140ca8caf  488b11               mov      rdx, qword ptr [rcx]
0000000140ca8cb2  8b4108               mov      eax, dword ptr [rcx + 8]
0000000140ca8cb5  4903d2               add      rdx, r10
0000000140ca8cb8  412bc0               sub      eax, r8d
0000000140ca8cbb  ffc8                 dec      eax
0000000140ca8cbd  4c63c0               movsxd   r8, eax
0000000140ca8cc0  488d4a30             lea      rcx, [rdx + 0x30]
0000000140ca8cc4  483bd1               cmp      rdx, rcx
0000000140ca8cc7  0f844e010000         je       0x140ca8e1b
0000000140ca8ccd  4983f804             cmp      r8, 4
0000000140ca8cd1  0f8201010000         jb       0x140ca8dd8
0000000140ca8cd7  4d8d48fc             lea      r9, [r8 - 4]
0000000140ca8cdb  49c1e902             shr      r9, 2
0000000140ca8cdf  49ffc1               inc      r9
0000000140ca8ce2  496bc1fc             imul     rax, r9, -4
0000000140ca8ce6  4c03c0               add      r8, rax
0000000140ca8ce9  0f1f8000000000       nop      dword ptr [rax]
0000000140ca8cf0  8b4108               mov      eax, dword ptr [rcx + 8]
0000000140ca8cf3  894208               mov      dword ptr [rdx + 8], eax
0000000140ca8cf6  488b4110             mov      rax, qword ptr [rcx + 0x10]
0000000140ca8cfa  48894210             mov      qword ptr [rdx + 0x10], rax
0000000140ca8cfe  8b4118               mov      eax, dword ptr [rcx + 0x18]
0000000140ca8d01  894218               mov      dword ptr [rdx + 0x18], eax
0000000140ca8d04  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140ca8d07  89421c               mov      dword ptr [rdx + 0x1c], eax
0000000140ca8d0a  8b4120               mov      eax, dword ptr [rcx + 0x20]
0000000140ca8d0d  894220               mov      dword ptr [rdx + 0x20], eax
0000000140ca8d10  488b4128             mov      rax, qword ptr [rcx + 0x28]
0000000140ca8d14  48894228             mov      qword ptr [rdx + 0x28], rax
0000000140ca8d18  8b4138               mov      eax, dword ptr [rcx + 0x38]
0000000140ca8d1b  894238               mov      dword ptr [rdx + 0x38], eax
0000000140ca8d1e  488b4140             mov      rax, qword ptr [rcx + 0x40]
0000000140ca8d22  48894240             mov      qword ptr [rdx + 0x40], rax
0000000140ca8d26  8b4148               mov      eax, dword ptr [rcx + 0x48]
0000000140ca8d29  894248               mov      dword ptr [rdx + 0x48], eax
0000000140ca8d2c  8b414c               mov      eax, dword ptr [rcx + 0x4c]
0000000140ca8d2f  89424c               mov      dword ptr [rdx + 0x4c], eax
0000000140ca8d32  8b4150               mov      eax, dword ptr [rcx + 0x50]
0000000140ca8d35  894250               mov      dword ptr [rdx + 0x50], eax
0000000140ca8d38  488b4158             mov      rax, qword ptr [rcx + 0x58]
0000000140ca8d3c  48894258             mov      qword ptr [rdx + 0x58], rax
0000000140ca8d40  8b4168               mov      eax, dword ptr [rcx + 0x68]
0000000140ca8d43  894268               mov      dword ptr [rdx + 0x68], eax
0000000140ca8d46  488b4170             mov      rax, qword ptr [rcx + 0x70]
0000000140ca8d4a  48894270             mov      qword ptr [rdx + 0x70], rax
0000000140ca8d4e  8b4178               mov      eax, dword ptr [rcx + 0x78]
0000000140ca8d51  894278               mov      dword ptr [rdx + 0x78], eax
0000000140ca8d54  8b417c               mov      eax, dword ptr [rcx + 0x7c]
0000000140ca8d57  89427c               mov      dword ptr [rdx + 0x7c], eax
0000000140ca8d5a  8b8180000000         mov      eax, dword ptr [rcx + 0x80]
0000000140ca8d60  898280000000         mov      dword ptr [rdx + 0x80], eax
0000000140ca8d66  488b8188000000       mov      rax, qword ptr [rcx + 0x88]
0000000140ca8d6d  48898288000000       mov      qword ptr [rdx + 0x88], rax
0000000140ca8d74  8b8198000000         mov      eax, dword ptr [rcx + 0x98]
0000000140ca8d7a  898298000000         mov      dword ptr [rdx + 0x98], eax
0000000140ca8d80  488b81a0000000       mov      rax, qword ptr [rcx + 0xa0]
0000000140ca8d87  488982a0000000       mov      qword ptr [rdx + 0xa0], rax
0000000140ca8d8e  8b81a8000000         mov      eax, dword ptr [rcx + 0xa8]
0000000140ca8d94  8982a8000000         mov      dword ptr [rdx + 0xa8], eax
0000000140ca8d9a  8b81ac000000         mov      eax, dword ptr [rcx + 0xac]
0000000140ca8da0  8982ac000000         mov      dword ptr [rdx + 0xac], eax
0000000140ca8da6  8b81b0000000         mov      eax, dword ptr [rcx + 0xb0]
0000000140ca8dac  8982b0000000         mov      dword ptr [rdx + 0xb0], eax
0000000140ca8db2  488b81b8000000       mov      rax, qword ptr [rcx + 0xb8]
0000000140ca8db9  4881c1c0000000       add      rcx, 0xc0
0000000140ca8dc0  488982b8000000       mov      qword ptr [rdx + 0xb8], rax
0000000140ca8dc7  4881c2c0000000       add      rdx, 0xc0
0000000140ca8dce  4983e901             sub      r9, 1
0000000140ca8dd2  0f8518ffffff         jne      0x140ca8cf0
0000000140ca8dd8  4d85c0               test     r8, r8
0000000140ca8ddb  743e                 je       0x140ca8e1b
0000000140ca8ddd  4883c110             add      rcx, 0x10
0000000140ca8de1  4883c210             add      rdx, 0x10
0000000140ca8de5  8b41f8               mov      eax, dword ptr [rcx - 8]
0000000140ca8de8  488d4930             lea      rcx, [rcx + 0x30]
0000000140ca8dec  8942f8               mov      dword ptr [rdx - 8], eax
0000000140ca8def  488d5230             lea      rdx, [rdx + 0x30]
0000000140ca8df3  488b41d0             mov      rax, qword ptr [rcx - 0x30]
0000000140ca8df7  488942d0             mov      qword ptr [rdx - 0x30], rax
0000000140ca8dfb  8b41d8               mov      eax, dword ptr [rcx - 0x28]
0000000140ca8dfe  8942d8               mov      dword ptr [rdx - 0x28], eax
0000000140ca8e01  8b41dc               mov      eax, dword ptr [rcx - 0x24]
0000000140ca8e04  8942dc               mov      dword ptr [rdx - 0x24], eax
0000000140ca8e07  8b41e0               mov      eax, dword ptr [rcx - 0x20]
0000000140ca8e0a  8942e0               mov      dword ptr [rdx - 0x20], eax
0000000140ca8e0d  488b41e8             mov      rax, qword ptr [rcx - 0x18]
0000000140ca8e11  488942e8             mov      qword ptr [rdx - 0x18], rax
0000000140ca8e15  4983e801             sub      r8, 1
0000000140ca8e19  75ca                 jne      0x140ca8de5
0000000140ca8e1b  48634608             movsxd   rax, dword ptr [rsi + 8]
0000000140ca8e1f  488d3c40             lea      rdi, [rax + rax*2]
0000000140ca8e23  48c1e704             shl      rdi, 4
0000000140ca8e27  48033e               add      rdi, qword ptr [rsi]
0000000140ca8e2a  488d5fd0             lea      rbx, [rdi - 0x30]
0000000140ca8e2e  483bdf               cmp      rbx, rdi
0000000140ca8e31  7413                 je       0x140ca8e46
0000000140ca8e33  488b03               mov      rax, qword ptr [rbx]
0000000140ca8e36  33d2                 xor      edx, edx
0000000140ca8e38  488bcb               mov      rcx, rbx
0000000140ca8e3b  ff10                 call     qword ptr [rax]
0000000140ca8e3d  4883c330             add      rbx, 0x30
0000000140ca8e41  483bdf               cmp      rbx, rdi
0000000140ca8e44  75ed                 jne      0x140ca8e33
0000000140ca8e46  ff4e08               dec      dword ptr [rsi + 8]
0000000140ca8e49  498bc6               mov      rax, r14
0000000140ca8e4c  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140ca8e51  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140ca8e56  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000140ca8e5b  4883c420             add      rsp, 0x20
0000000140ca8e5f  415e                 pop      r14
0000000140ca8e61  c3                   ret      
