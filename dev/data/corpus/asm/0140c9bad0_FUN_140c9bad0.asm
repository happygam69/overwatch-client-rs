; 0x140c9bad0..0x140c9bdcc linear .pdata disassembly
0000000140c9bad0  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000140c9bad5  55                   push     rbp
0000000140c9bad6  56                   push     rsi
0000000140c9bad7  4154                 push     r12
0000000140c9bad9  4156                 push     r14
0000000140c9badb  4157                 push     r15
0000000140c9badd  4881ec80000000       sub      rsp, 0x80
0000000140c9bae4  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000140c9bae9  498bd9               mov      rbx, r9
0000000140c9baec  4c8bf2               mov      r14, rdx
0000000140c9baef  488be9               mov      rbp, rcx
0000000140c9baf2  4d85c9               test     r9, r9
0000000140c9baf5  7405                 je       0x140c9bafc
0000000140c9baf7  450fb64910           movzx    r9d, byte ptr [r9 + 0x10]
0000000140c9bafc  448b5218             mov      r10d, dword ptr [rdx + 0x18]
0000000140c9bb00  8b421c               mov      eax, dword ptr [rdx + 0x1c]
0000000140c9bb03  4c89ac24c0000000     mov      qword ptr [rsp + 0xc0], r13
0000000140c9bb0b  413bc2               cmp      eax, r10d
0000000140c9bb0e  734b                 jae      0x140c9bb5b
0000000140c9bb10  488b5208             mov      rdx, qword ptr [rdx + 8]
0000000140c9bb14  448d4001             lea      r8d, [rax + 1]
0000000140c9bb18  8bc8                 mov      ecx, eax
0000000140c9bb1a  4589461c             mov      dword ptr [r14 + 0x1c], r8d
0000000140c9bb1e  41c1e806             shr      r8d, 6
0000000140c9bb22  48d3ea               shr      rdx, cl
0000000140c9bb25  c1e806               shr      eax, 6
0000000140c9bb28  413bc0               cmp      eax, r8d
0000000140c9bb2b  7417                 je       0x140c9bb44
0000000140c9bb2d  418d423f             lea      eax, [r10 + 0x3f]
0000000140c9bb31  c1e806               shr      eax, 6
0000000140c9bb34  443bc0               cmp      r8d, eax
0000000140c9bb37  730b                 jae      0x140c9bb44
0000000140c9bb39  498b06               mov      rax, qword ptr [r14]
0000000140c9bb3c  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140c9bb40  49894e08             mov      qword ptr [r14 + 8], rcx
0000000140c9bb44  80e201               and      dl, 1
0000000140c9bb47  7412                 je       0x140c9bb5b
0000000140c9bb49  ba08000000           mov      edx, 8
0000000140c9bb4e  498bce               mov      rcx, r14
0000000140c9bb51  e89a7798ff           call     0x1406232f0
0000000140c9bb56  4c8be8               mov      r13, rax
0000000140c9bb59  eb04                 jmp      0x140c9bb5f
0000000140c9bb5b  450fb6e9             movzx    r13d, r9b
0000000140c9bb5f  4533c9               xor      r9d, r9d
0000000140c9bb62  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bb67  4c8d452c             lea      r8, [rbp + 0x2c]
0000000140c9bb6b  0f57f6               xorps    xmm6, xmm6
0000000140c9bb6e  498bce               mov      rcx, r14
0000000140c9bb71  4885db               test     rbx, rbx
0000000140c9bb74  7474                 je       0x140c9bbea
0000000140c9bb76  f30f104b2c           movss    xmm1, dword ptr [rbx + 0x2c]
0000000140c9bb7b  e8d0170100           call     0x140cad350
0000000140c9bb80  f30f104b30           movss    xmm1, dword ptr [rbx + 0x30]
0000000140c9bb85  4c8d4530             lea      r8, [rbp + 0x30]
0000000140c9bb89  4533c9               xor      r9d, r9d
0000000140c9bb8c  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bb91  498bce               mov      rcx, r14
0000000140c9bb94  e8b7170100           call     0x140cad350
0000000140c9bb99  f30f104b34           movss    xmm1, dword ptr [rbx + 0x34]
0000000140c9bb9e  4c8d4534             lea      r8, [rbp + 0x34]
0000000140c9bba2  4533c9               xor      r9d, r9d
0000000140c9bba5  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bbaa  498bce               mov      rcx, r14
0000000140c9bbad  e89e170100           call     0x140cad350
0000000140c9bbb2  f30f104b38           movss    xmm1, dword ptr [rbx + 0x38]
0000000140c9bbb7  4c8d4538             lea      r8, [rbp + 0x38]
0000000140c9bbbb  4533c9               xor      r9d, r9d
0000000140c9bbbe  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bbc3  498bce               mov      rcx, r14
0000000140c9bbc6  e885170100           call     0x140cad350
0000000140c9bbcb  f30f104b3c           movss    xmm1, dword ptr [rbx + 0x3c]
0000000140c9bbd0  4c8d453c             lea      r8, [rbp + 0x3c]
0000000140c9bbd4  4533c9               xor      r9d, r9d
0000000140c9bbd7  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bbdc  498bce               mov      rcx, r14
0000000140c9bbdf  e86c170100           call     0x140cad350
0000000140c9bbe4  488d4340             lea      rax, [rbx + 0x40]
0000000140c9bbe8  eb6b                 jmp      0x140c9bc55
0000000140c9bbea  0f57c9               xorps    xmm1, xmm1
0000000140c9bbed  e85e170100           call     0x140cad350
0000000140c9bbf2  4c8d4530             lea      r8, [rbp + 0x30]
0000000140c9bbf6  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bbfb  4533c9               xor      r9d, r9d
0000000140c9bbfe  0f57c9               xorps    xmm1, xmm1
0000000140c9bc01  498bce               mov      rcx, r14
0000000140c9bc04  e847170100           call     0x140cad350
0000000140c9bc09  4c8d4534             lea      r8, [rbp + 0x34]
0000000140c9bc0d  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bc12  4533c9               xor      r9d, r9d
0000000140c9bc15  0f57c9               xorps    xmm1, xmm1
0000000140c9bc18  498bce               mov      rcx, r14
0000000140c9bc1b  e830170100           call     0x140cad350
0000000140c9bc20  4c8d4538             lea      r8, [rbp + 0x38]
0000000140c9bc24  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bc29  4533c9               xor      r9d, r9d
0000000140c9bc2c  0f57c9               xorps    xmm1, xmm1
0000000140c9bc2f  498bce               mov      rcx, r14
0000000140c9bc32  e819170100           call     0x140cad350
0000000140c9bc37  4c8d453c             lea      r8, [rbp + 0x3c]
0000000140c9bc3b  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bc40  4533c9               xor      r9d, r9d
0000000140c9bc43  0f57c9               xorps    xmm1, xmm1
0000000140c9bc46  498bce               mov      rcx, r14
0000000140c9bc49  e802170100           call     0x140cad350
0000000140c9bc4e  488d05eb105f02       lea      rax, [rip + 0x25f10eb]
0000000140c9bc55  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140c9bc58  4c8d442460           lea      r8, [rsp + 0x60]
0000000140c9bc5d  4533c9               xor      r9d, r9d
0000000140c9bc60  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000140c9bc65  488d542450           lea      rdx, [rsp + 0x50]
0000000140c9bc6a  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bc6f  498bce               mov      rcx, r14
0000000140c9bc72  e809210100           call     0x140cadd80
0000000140c9bc77  0f28442460           movaps   xmm0, xmmword ptr [rsp + 0x60]
0000000140c9bc7c  4c8d442440           lea      r8, [rsp + 0x40]
0000000140c9bc81  4533c9               xor      r9d, r9d
0000000140c9bc84  0f114540             movups   xmmword ptr [rbp + 0x40], xmm0
0000000140c9bc88  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bc8d  488d542430           lea      rdx, [rsp + 0x30]
0000000140c9bc92  498bce               mov      rcx, r14
0000000140c9bc95  4885db               test     rbx, rbx
0000000140c9bc98  741d                 je       0x140c9bcb7
0000000140c9bc9a  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000140c9bc9d  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140c9bca2  e8d9200100           call     0x140cadd80
0000000140c9bca7  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000140c9bcac  0f114500             movups   xmmword ptr [rbp], xmm0
0000000140c9bcb0  f30f107328           movss    xmm6, dword ptr [rbx + 0x28]
0000000140c9bcb5  eb1a                 jmp      0x140c9bcd1
0000000140c9bcb7  0f280582105f02       movaps   xmm0, xmmword ptr [rip + 0x25f1082]
0000000140c9bcbe  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140c9bcc3  e8b8200100           call     0x140cadd80
0000000140c9bcc8  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000140c9bccd  0f114500             movups   xmmword ptr [rbp], xmm0
0000000140c9bcd1  4c8d4528             lea      r8, [rbp + 0x28]
0000000140c9bcd5  41b101               mov      r9b, 1
0000000140c9bcd8  0f28ce               movaps   xmm1, xmm6
0000000140c9bcdb  498bce               mov      rcx, r14
0000000140c9bcde  e8bd130100           call     0x140cad0a0
0000000140c9bce3  ba20000000           mov      edx, 0x20
0000000140c9bce8  498bce               mov      rcx, r14
0000000140c9bceb  e8007698ff           call     0x1406232f0
0000000140c9bcf0  0f28742470           movaps   xmm6, xmmword ptr [rsp + 0x70]
0000000140c9bcf5  33f6                 xor      esi, esi
0000000140c9bcf7  894550               mov      dword ptr [rbp + 0x50], eax
0000000140c9bcfa  89b424b0000000       mov      dword ptr [rsp + 0xb0], esi
0000000140c9bd01  4885db               test     rbx, rbx
0000000140c9bd04  7405                 je       0x140c9bd0b
0000000140c9bd06  8b5320               mov      edx, dword ptr [rbx + 0x20]
0000000140c9bd09  eb02                 jmp      0x140c9bd0d
0000000140c9bd0b  8bd6                 mov      edx, esi
0000000140c9bd0d  4c8d8424b0000000     lea      r8, [rsp + 0xb0]
0000000140c9bd15  498bce               mov      rcx, r14
0000000140c9bd18  e8830f0000           call     0x140c9cca0
0000000140c9bd1d  448ba424b0000000     mov      r12d, dword ptr [rsp + 0xb0]
0000000140c9bd25  897520               mov      dword ptr [rbp + 0x20], esi
0000000140c9bd28  4183fc01             cmp      r12d, 1
0000000140c9bd2c  7c1c                 jl       0x140c9bd4a
0000000140c9bd2e  8b4524               mov      eax, dword ptr [rbp + 0x24]
0000000140c9bd31  03c0                 add      eax, eax
0000000140c9bd33  d1f8                 sar      eax, 1
0000000140c9bd35  443be0               cmp      r12d, eax
0000000140c9bd38  7e10                 jle      0x140c9bd4a
0000000140c9bd3a  418bd4               mov      edx, r12d
0000000140c9bd3d  488d4d18             lea      rcx, [rbp + 0x18]
0000000140c9bd41  e8baac92ff           call     0x1405c6a00
0000000140c9bd46  84c0                 test     al, al
0000000140c9bd48  7404                 je       0x140c9bd4e
0000000140c9bd4a  44896520             mov      dword ptr [rbp + 0x20], r12d
0000000140c9bd4e  4585e4               test     r12d, r12d
0000000140c9bd51  7e51                 jle      0x140c9bda4
0000000140c9bd53  4889bc24b8000000     mov      qword ptr [rsp + 0xb8], rdi
0000000140c9bd5b  488bfe               mov      rdi, rsi
0000000140c9bd5e  6690                 nop      
0000000140c9bd60  4885db               test     rbx, rbx
0000000140c9bd63  740e                 je       0x140c9bd73
0000000140c9bd65  397320               cmp      dword ptr [rbx + 0x20], esi
0000000140c9bd68  7e09                 jle      0x140c9bd73
0000000140c9bd6a  488b5318             mov      rdx, qword ptr [rbx + 0x18]
0000000140c9bd6e  4803d7               add      rdx, rdi
0000000140c9bd71  eb07                 jmp      0x140c9bd7a
0000000140c9bd73  488d15c60f5f02       lea      rdx, [rip + 0x25f0fc6]
0000000140c9bd7a  4c8b4518             mov      r8, qword ptr [rbp + 0x18]
0000000140c9bd7e  41b101               mov      r9b, 1
0000000140c9bd81  4c03c7               add      r8, rdi
0000000140c9bd84  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bd89  498bce               mov      rcx, r14
0000000140c9bd8c  e8ef1f0100           call     0x140cadd80
0000000140c9bd91  ffc6                 inc      esi
0000000140c9bd93  4883c710             add      rdi, 0x10
0000000140c9bd97  413bf4               cmp      esi, r12d
0000000140c9bd9a  7cc4                 jl       0x140c9bd60
0000000140c9bd9c  488bbc24b8000000     mov      rdi, qword ptr [rsp + 0xb8]
0000000140c9bda4  488b9c24c8000000     mov      rbx, qword ptr [rsp + 0xc8]
0000000140c9bdac  410fb6c5             movzx    eax, r13b
0000000140c9bdb0  4c8bac24c0000000     mov      r13, qword ptr [rsp + 0xc0]
0000000140c9bdb8  66894510             mov      word ptr [rbp + 0x10], ax
0000000140c9bdbc  4881c480000000       add      rsp, 0x80
0000000140c9bdc3  415f                 pop      r15
0000000140c9bdc5  415e                 pop      r14
0000000140c9bdc7  415c                 pop      r12
0000000140c9bdc9  5e                   pop      rsi
0000000140c9bdca  5d                   pop      rbp
0000000140c9bdcb  c3                   ret      
