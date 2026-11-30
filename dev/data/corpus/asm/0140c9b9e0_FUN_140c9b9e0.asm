; 0x140c9b9e0..0x140c9bacc linear .pdata disassembly
0000000140c9b9e0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140c9b9e5  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140c9b9ea  57                   push     rdi
0000000140c9b9eb  4883ec40             sub      rsp, 0x40
0000000140c9b9ef  8b421c               mov      eax, dword ptr [rdx + 0x1c]
0000000140c9b9f2  498bd9               mov      rbx, r9
0000000140c9b9f5  448b4a18             mov      r9d, dword ptr [rdx + 0x18]
0000000140c9b9f9  488bfa               mov      rdi, rdx
0000000140c9b9fc  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000140c9ba01  488bf1               mov      rsi, rcx
0000000140c9ba04  4c89742458           mov      qword ptr [rsp + 0x58], r14
0000000140c9ba09  0f57f6               xorps    xmm6, xmm6
0000000140c9ba0c  413bc1               cmp      eax, r9d
0000000140c9ba0f  7206                 jb       0x140c9ba17
0000000140c9ba11  4c8d7108             lea      r14, [rcx + 8]
0000000140c9ba15  eb3d                 jmp      0x140c9ba54
0000000140c9ba17  488b5208             mov      rdx, qword ptr [rdx + 8]
0000000140c9ba1b  448d4001             lea      r8d, [rax + 1]
0000000140c9ba1f  8bc8                 mov      ecx, eax
0000000140c9ba21  4489471c             mov      dword ptr [rdi + 0x1c], r8d
0000000140c9ba25  41c1e806             shr      r8d, 6
0000000140c9ba29  48d3ea               shr      rdx, cl
0000000140c9ba2c  c1e806               shr      eax, 6
0000000140c9ba2f  413bc0               cmp      eax, r8d
0000000140c9ba32  7417                 je       0x140c9ba4b
0000000140c9ba34  418d413f             lea      eax, [r9 + 0x3f]
0000000140c9ba38  c1e806               shr      eax, 6
0000000140c9ba3b  443bc0               cmp      r8d, eax
0000000140c9ba3e  730b                 jae      0x140c9ba4b
0000000140c9ba40  488b07               mov      rax, qword ptr [rdi]
0000000140c9ba43  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140c9ba47  48894f08             mov      qword ptr [rdi + 8], rcx
0000000140c9ba4b  4c8d7608             lea      r14, [rsi + 8]
0000000140c9ba4f  f6c201               test     dl, 1
0000000140c9ba52  7533                 jne      0x140c9ba87
0000000140c9ba54  ba20000000           mov      edx, 0x20
0000000140c9ba59  488bcf               mov      rcx, rdi
0000000140c9ba5c  e88f7898ff           call     0x1406232f0
0000000140c9ba61  8906                 mov      dword ptr [rsi], eax
0000000140c9ba63  4885db               test     rbx, rbx
0000000140c9ba66  7407                 je       0x140c9ba6f
0000000140c9ba68  f30f104b08           movss    xmm1, dword ptr [rbx + 8]
0000000140c9ba6d  eb03                 jmp      0x140c9ba72
0000000140c9ba6f  0f57c9               xorps    xmm1, xmm1
0000000140c9ba72  41b101               mov      r9b, 1
0000000140c9ba75  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9ba7a  4d8bc6               mov      r8, r14
0000000140c9ba7d  488bcf               mov      rcx, rdi
0000000140c9ba80  e8cb180100           call     0x140cad350
0000000140c9ba85  eb0a                 jmp      0x140c9ba91
0000000140c9ba87  8b03                 mov      eax, dword ptr [rbx]
0000000140c9ba89  8906                 mov      dword ptr [rsi], eax
0000000140c9ba8b  8b4308               mov      eax, dword ptr [rbx + 8]
0000000140c9ba8e  418906               mov      dword ptr [r14], eax
0000000140c9ba91  4c8b742458           mov      r14, qword ptr [rsp + 0x58]
0000000140c9ba96  4885db               test     rbx, rbx
0000000140c9ba99  7405                 je       0x140c9baa0
0000000140c9ba9b  f30f107304           movss    xmm6, dword ptr [rbx + 4]
0000000140c9baa0  4c8d4604             lea      r8, [rsi + 4]
0000000140c9baa4  c644242000           mov      byte ptr [rsp + 0x20], 0
0000000140c9baa9  4533c9               xor      r9d, r9d
0000000140c9baac  0f28ce               movaps   xmm1, xmm6
0000000140c9baaf  488bcf               mov      rcx, rdi
0000000140c9bab2  e899180100           call     0x140cad350
0000000140c9bab7  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140c9babc  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000140c9bac1  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000140c9bac6  4883c440             add      rsp, 0x40
0000000140c9baca  5f                   pop      rdi
0000000140c9bacb  c3                   ret      
