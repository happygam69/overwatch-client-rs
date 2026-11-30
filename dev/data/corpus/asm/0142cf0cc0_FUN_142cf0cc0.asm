; 0x142cf0cc0..0x142cf105d linear .pdata disassembly
0000000142cf0cc0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf0cc5  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cf0cca  57                   push     rdi
0000000142cf0ccb  4883ec20             sub      rsp, 0x20
0000000142cf0ccf  488b01               mov      rax, qword ptr [rcx]
0000000142cf0cd2  488bda               mov      rbx, rdx
0000000142cf0cd5  488bf1               mov      rsi, rcx
0000000142cf0cd8  483bd0               cmp      rdx, rax
0000000142cf0cdb  7538                 jne      0x142cf0d15
0000000142cf0cdd  488b4808             mov      rcx, qword ptr [rax + 8]
0000000142cf0ce1  4885c9               test     rcx, rcx
0000000142cf0ce4  752c                 jne      0x142cf0d12
0000000142cf0ce6  488b4010             mov      rax, qword ptr [rax + 0x10]
0000000142cf0cea  488906               mov      qword ptr [rsi], rax
0000000142cf0ced  4885c0               test     rax, rax
0000000142cf0cf0  7523                 jne      0x142cf0d15
0000000142cf0cf2  33ff                 xor      edi, edi
0000000142cf0cf4  48893a               mov      qword ptr [rdx], rdi
0000000142cf0cf7  48897a08             mov      qword ptr [rdx + 8], rdi
0000000142cf0cfb  48897a10             mov      qword ptr [rdx + 0x10], rdi
0000000142cf0cff  897a18               mov      dword ptr [rdx + 0x18], edi
0000000142cf0d02  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf0d07  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cf0d0c  4883c420             add      rsp, 0x20
0000000142cf0d10  5f                   pop      rdi
0000000142cf0d11  c3                   ret      
0000000142cf0d12  48890e               mov      qword ptr [rsi], rcx
0000000142cf0d15  488b4a08             mov      rcx, qword ptr [rdx + 8]
0000000142cf0d19  4885c9               test     rcx, rcx
0000000142cf0d1c  0f85da000000         jne      0x142cf0dfc
0000000142cf0d22  48394a10             cmp      qword ptr [rdx + 0x10], rcx
0000000142cf0d26  756a                 jne      0x142cf0d92
0000000142cf0d28  4c8b0a               mov      r9, qword ptr [rdx]
0000000142cf0d2b  33ff                 xor      edi, edi
0000000142cf0d2d  49395908             cmp      qword ptr [r9 + 8], rbx
0000000142cf0d31  7506                 jne      0x142cf0d39
0000000142cf0d33  49897908             mov      qword ptr [r9 + 8], rdi
0000000142cf0d37  eb04                 jmp      0x142cf0d3d
0000000142cf0d39  49897910             mov      qword ptr [r9 + 0x10], rdi
0000000142cf0d3d  837a1802             cmp      dword ptr [rdx + 0x18], 2
0000000142cf0d41  48893a               mov      qword ptr [rdx], rdi
0000000142cf0d44  7537                 jne      0x142cf0d7d
0000000142cf0d46  488b06               mov      rax, qword ptr [rsi]
0000000142cf0d49  488b08               mov      rcx, qword ptr [rax]
0000000142cf0d4c  4885c9               test     rcx, rcx
0000000142cf0d4f  740e                 je       0x142cf0d5f
0000000142cf0d51  48890e               mov      qword ptr [rsi], rcx
0000000142cf0d54  488b01               mov      rax, qword ptr [rcx]
0000000142cf0d57  488bc8               mov      rcx, rax
0000000142cf0d5a  4885c0               test     rax, rax
0000000142cf0d5d  75f2                 jne      0x142cf0d51
0000000142cf0d5f  48893a               mov      qword ptr [rdx], rdi
0000000142cf0d62  48897a08             mov      qword ptr [rdx + 8], rdi
0000000142cf0d66  48897a10             mov      qword ptr [rdx + 0x10], rdi
0000000142cf0d6a  897a18               mov      dword ptr [rdx + 0x18], edi
0000000142cf0d6d  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf0d72  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cf0d77  4883c420             add      rsp, 0x20
0000000142cf0d7b  5f                   pop      rdi
0000000142cf0d7c  c3                   ret      
0000000142cf0d7d  4d8b4108             mov      r8, qword ptr [r9 + 8]
0000000142cf0d81  4d85c0               test     r8, r8
0000000142cf0d84  7504                 jne      0x142cf0d8a
0000000142cf0d86  4d8b4110             mov      r8, qword ptr [r9 + 0x10]
0000000142cf0d8a  488bd7               mov      rdx, rdi
0000000142cf0d8d  e98c020000           jmp      0x142cf101e
0000000142cf0d92  488b02               mov      rax, qword ptr [rdx]
0000000142cf0d95  488b4a10             mov      rcx, qword ptr [rdx + 0x10]
0000000142cf0d99  4885c0               test     rax, rax
0000000142cf0d9c  7410                 je       0x142cf0dae
0000000142cf0d9e  48395808             cmp      qword ptr [rax + 8], rbx
0000000142cf0da2  7506                 jne      0x142cf0daa
0000000142cf0da4  48894808             mov      qword ptr [rax + 8], rcx
0000000142cf0da8  eb04                 jmp      0x142cf0dae
0000000142cf0daa  48894810             mov      qword ptr [rax + 0x10], rcx
0000000142cf0dae  488b02               mov      rax, qword ptr [rdx]
0000000142cf0db1  33ff                 xor      edi, edi
0000000142cf0db3  488901               mov      qword ptr [rcx], rax
0000000142cf0db6  48893a               mov      qword ptr [rdx], rdi
0000000142cf0db9  48897a10             mov      qword ptr [rdx + 0x10], rdi
0000000142cf0dbd  c7411801000000       mov      dword ptr [rcx + 0x18], 1
0000000142cf0dc4  488b06               mov      rax, qword ptr [rsi]
0000000142cf0dc7  488b08               mov      rcx, qword ptr [rax]
0000000142cf0dca  4885c9               test     rcx, rcx
0000000142cf0dcd  7490                 je       0x142cf0d5f
0000000142cf0dcf  90                   nop      
0000000142cf0dd0  48890e               mov      qword ptr [rsi], rcx
0000000142cf0dd3  488b01               mov      rax, qword ptr [rcx]
0000000142cf0dd6  488bc8               mov      rcx, rax
0000000142cf0dd9  4885c0               test     rax, rax
0000000142cf0ddc  75f2                 jne      0x142cf0dd0
0000000142cf0dde  48893a               mov      qword ptr [rdx], rdi
0000000142cf0de1  48897a08             mov      qword ptr [rdx + 8], rdi
0000000142cf0de5  48897a10             mov      qword ptr [rdx + 0x10], rdi
0000000142cf0de9  897a18               mov      dword ptr [rdx + 0x18], edi
0000000142cf0dec  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf0df1  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cf0df6  4883c420             add      rsp, 0x20
0000000142cf0dfa  5f                   pop      rdi
0000000142cf0dfb  c3                   ret      
0000000142cf0dfc  4c8b4a10             mov      r9, qword ptr [rdx + 0x10]
0000000142cf0e00  4d85c9               test     r9, r9
0000000142cf0e03  7569                 jne      0x142cf0e6e
0000000142cf0e05  488b02               mov      rax, qword ptr [rdx]
0000000142cf0e08  4885c0               test     rax, rax
0000000142cf0e0b  7410                 je       0x142cf0e1d
0000000142cf0e0d  48395808             cmp      qword ptr [rax + 8], rbx
0000000142cf0e11  7506                 jne      0x142cf0e19
0000000142cf0e13  48894808             mov      qword ptr [rax + 8], rcx
0000000142cf0e17  eb04                 jmp      0x142cf0e1d
0000000142cf0e19  48894810             mov      qword ptr [rax + 0x10], rcx
0000000142cf0e1d  488b02               mov      rax, qword ptr [rdx]
0000000142cf0e20  33ff                 xor      edi, edi
0000000142cf0e22  488901               mov      qword ptr [rcx], rax
0000000142cf0e25  48893a               mov      qword ptr [rdx], rdi
0000000142cf0e28  48897a08             mov      qword ptr [rdx + 8], rdi
0000000142cf0e2c  c7411801000000       mov      dword ptr [rcx + 0x18], 1
0000000142cf0e33  488b06               mov      rax, qword ptr [rsi]
0000000142cf0e36  488b08               mov      rcx, qword ptr [rax]
0000000142cf0e39  4885c9               test     rcx, rcx
0000000142cf0e3c  0f841dffffff         je       0x142cf0d5f
0000000142cf0e42  48890e               mov      qword ptr [rsi], rcx
0000000142cf0e45  488b01               mov      rax, qword ptr [rcx]
0000000142cf0e48  488bc8               mov      rcx, rax
0000000142cf0e4b  4885c0               test     rax, rax
0000000142cf0e4e  75f2                 jne      0x142cf0e42
0000000142cf0e50  48893a               mov      qword ptr [rdx], rdi
0000000142cf0e53  48897a08             mov      qword ptr [rdx + 8], rdi
0000000142cf0e57  48897a10             mov      qword ptr [rdx + 0x10], rdi
0000000142cf0e5b  897a18               mov      dword ptr [rdx + 0x18], edi
0000000142cf0e5e  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf0e63  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cf0e68  4883c420             add      rsp, 0x20
0000000142cf0e6c  5f                   pop      rdi
0000000142cf0e6d  c3                   ret      
0000000142cf0e6e  498b4908             mov      rcx, qword ptr [r9 + 8]
0000000142cf0e72  4885c9               test     rcx, rcx
0000000142cf0e75  7418                 je       0x142cf0e8f
0000000142cf0e77  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cf0e80  488b4108             mov      rax, qword ptr [rcx + 8]
0000000142cf0e84  4c8bc9               mov      r9, rcx
0000000142cf0e87  488bc8               mov      rcx, rax
0000000142cf0e8a  4885c0               test     rax, rax
0000000142cf0e8d  75f1                 jne      0x142cf0e80
0000000142cf0e8f  498b09               mov      rcx, qword ptr [r9]
0000000142cf0e92  488b02               mov      rax, qword ptr [rdx]
0000000142cf0e95  498b5110             mov      rdx, qword ptr [r9 + 0x10]
0000000142cf0e99  483bcb               cmp      rcx, rbx
0000000142cf0e9c  0f85c1000000         jne      0x142cf0f63
0000000142cf0ea2  4885c0               test     rax, rax
0000000142cf0ea5  7410                 je       0x142cf0eb7
0000000142cf0ea7  48395808             cmp      qword ptr [rax + 8], rbx
0000000142cf0eab  7506                 jne      0x142cf0eb3
0000000142cf0ead  4c894808             mov      qword ptr [rax + 8], r9
0000000142cf0eb1  eb04                 jmp      0x142cf0eb7
0000000142cf0eb3  4c894810             mov      qword ptr [rax + 0x10], r9
0000000142cf0eb7  498901               mov      qword ptr [r9], rax
0000000142cf0eba  33ff                 xor      edi, edi
0000000142cf0ebc  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cf0ec0  49894108             mov      qword ptr [r9 + 8], rax
0000000142cf0ec4  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cf0ec8  4c8908               mov      qword ptr [rax], r9
0000000142cf0ecb  48893b               mov      qword ptr [rbx], rdi
0000000142cf0ece  48897b08             mov      qword ptr [rbx + 8], rdi
0000000142cf0ed2  48897b10             mov      qword ptr [rbx + 0x10], rdi
0000000142cf0ed6  4183791802           cmp      dword ptr [r9 + 0x18], 2
0000000142cf0edb  7536                 jne      0x142cf0f13
0000000142cf0edd  8b4318               mov      eax, dword ptr [rbx + 0x18]
0000000142cf0ee0  41894118             mov      dword ptr [r9 + 0x18], eax
0000000142cf0ee4  488b06               mov      rax, qword ptr [rsi]
0000000142cf0ee7  488b08               mov      rcx, qword ptr [rax]
0000000142cf0eea  4885c9               test     rcx, rcx
0000000142cf0eed  0f844c010000         je       0x142cf103f
0000000142cf0ef3  0f1f4000             nop      dword ptr [rax]
0000000142cf0ef7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cf0f00  48890e               mov      qword ptr [rsi], rcx
0000000142cf0f03  488b01               mov      rax, qword ptr [rcx]
0000000142cf0f06  488bc8               mov      rcx, rax
0000000142cf0f09  4885c0               test     rax, rax
0000000142cf0f0c  75f2                 jne      0x142cf0f00
0000000142cf0f0e  e92c010000           jmp      0x142cf103f
0000000142cf0f13  4885d2               test     rdx, rdx
0000000142cf0f16  743b                 je       0x142cf0f53
0000000142cf0f18  c7421801000000       mov      dword ptr [rdx + 0x18], 1
0000000142cf0f1f  8b4318               mov      eax, dword ptr [rbx + 0x18]
0000000142cf0f22  41894118             mov      dword ptr [r9 + 0x18], eax
0000000142cf0f26  488b06               mov      rax, qword ptr [rsi]
0000000142cf0f29  488b08               mov      rcx, qword ptr [rax]
0000000142cf0f2c  4885c9               test     rcx, rcx
0000000142cf0f2f  0f840a010000         je       0x142cf103f
0000000142cf0f35  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf0f40  48890e               mov      qword ptr [rsi], rcx
0000000142cf0f43  488b01               mov      rax, qword ptr [rcx]
0000000142cf0f46  488bc8               mov      rcx, rax
0000000142cf0f49  4885c0               test     rax, rax
0000000142cf0f4c  75f2                 jne      0x142cf0f40
0000000142cf0f4e  e9ec000000           jmp      0x142cf103f
0000000142cf0f53  8b4318               mov      eax, dword ptr [rbx + 0x18]
0000000142cf0f56  4d8b4108             mov      r8, qword ptr [r9 + 8]
0000000142cf0f5a  41894118             mov      dword ptr [r9 + 0x18], eax
0000000142cf0f5e  e9bb000000           jmp      0x142cf101e
0000000142cf0f63  4885d2               test     rdx, rdx
0000000142cf0f66  7403                 je       0x142cf0f6b
0000000142cf0f68  48890a               mov      qword ptr [rdx], rcx
0000000142cf0f6b  48895108             mov      qword ptr [rcx + 8], rdx
0000000142cf0f6f  4885c0               test     rax, rax
0000000142cf0f72  7410                 je       0x142cf0f84
0000000142cf0f74  48395808             cmp      qword ptr [rax + 8], rbx
0000000142cf0f78  7506                 jne      0x142cf0f80
0000000142cf0f7a  4c894808             mov      qword ptr [rax + 8], r9
0000000142cf0f7e  eb04                 jmp      0x142cf0f84
0000000142cf0f80  4c894810             mov      qword ptr [rax + 0x10], r9
0000000142cf0f84  498901               mov      qword ptr [r9], rax
0000000142cf0f87  33ff                 xor      edi, edi
0000000142cf0f89  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cf0f8d  49894108             mov      qword ptr [r9 + 8], rax
0000000142cf0f91  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cf0f95  49894110             mov      qword ptr [r9 + 0x10], rax
0000000142cf0f99  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cf0f9d  4c8908               mov      qword ptr [rax], r9
0000000142cf0fa0  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cf0fa4  4c8908               mov      qword ptr [rax], r9
0000000142cf0fa7  48893b               mov      qword ptr [rbx], rdi
0000000142cf0faa  48897b08             mov      qword ptr [rbx + 8], rdi
0000000142cf0fae  48897b10             mov      qword ptr [rbx + 0x10], rdi
0000000142cf0fb2  4183791802           cmp      dword ptr [r9 + 0x18], 2
0000000142cf0fb7  7527                 jne      0x142cf0fe0
0000000142cf0fb9  8b4318               mov      eax, dword ptr [rbx + 0x18]
0000000142cf0fbc  41894118             mov      dword ptr [r9 + 0x18], eax
0000000142cf0fc0  488b06               mov      rax, qword ptr [rsi]
0000000142cf0fc3  488b08               mov      rcx, qword ptr [rax]
0000000142cf0fc6  4885c9               test     rcx, rcx
0000000142cf0fc9  7474                 je       0x142cf103f
0000000142cf0fcb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cf0fd0  48890e               mov      qword ptr [rsi], rcx
0000000142cf0fd3  488b01               mov      rax, qword ptr [rcx]
0000000142cf0fd6  488bc8               mov      rcx, rax
0000000142cf0fd9  4885c0               test     rax, rax
0000000142cf0fdc  75f2                 jne      0x142cf0fd0
0000000142cf0fde  eb5f                 jmp      0x142cf103f
0000000142cf0fe0  4885d2               test     rdx, rdx
0000000142cf0fe3  742b                 je       0x142cf1010
0000000142cf0fe5  c7421801000000       mov      dword ptr [rdx + 0x18], 1
0000000142cf0fec  8b4318               mov      eax, dword ptr [rbx + 0x18]
0000000142cf0fef  41894118             mov      dword ptr [r9 + 0x18], eax
0000000142cf0ff3  488b06               mov      rax, qword ptr [rsi]
0000000142cf0ff6  488b08               mov      rcx, qword ptr [rax]
0000000142cf0ff9  4885c9               test     rcx, rcx
0000000142cf0ffc  7441                 je       0x142cf103f
0000000142cf0ffe  6690                 nop      
0000000142cf1000  48890e               mov      qword ptr [rsi], rcx
0000000142cf1003  488b01               mov      rax, qword ptr [rcx]
0000000142cf1006  488bc8               mov      rcx, rax
0000000142cf1009  4885c0               test     rax, rax
0000000142cf100c  75f2                 jne      0x142cf1000
0000000142cf100e  eb2f                 jmp      0x142cf103f
0000000142cf1010  8b4318               mov      eax, dword ptr [rbx + 0x18]
0000000142cf1013  41894118             mov      dword ptr [r9 + 0x18], eax
0000000142cf1017  4c8bc9               mov      r9, rcx
0000000142cf101a  4c8b4110             mov      r8, qword ptr [rcx + 0x10]
0000000142cf101e  488bce               mov      rcx, rsi
0000000142cf1021  e80aeeffff           call     0x142cefe30
0000000142cf1026  488b06               mov      rax, qword ptr [rsi]
0000000142cf1029  488b08               mov      rcx, qword ptr [rax]
0000000142cf102c  4885c9               test     rcx, rcx
0000000142cf102f  740e                 je       0x142cf103f
0000000142cf1031  48890e               mov      qword ptr [rsi], rcx
0000000142cf1034  488b01               mov      rax, qword ptr [rcx]
0000000142cf1037  488bc8               mov      rcx, rax
0000000142cf103a  4885c0               test     rax, rax
0000000142cf103d  75f2                 jne      0x142cf1031
0000000142cf103f  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cf1044  48893b               mov      qword ptr [rbx], rdi
0000000142cf1047  48897b08             mov      qword ptr [rbx + 8], rdi
0000000142cf104b  48897b10             mov      qword ptr [rbx + 0x10], rdi
0000000142cf104f  897b18               mov      dword ptr [rbx + 0x18], edi
0000000142cf1052  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf1057  4883c420             add      rsp, 0x20
0000000142cf105b  5f                   pop      rdi
0000000142cf105c  c3                   ret      
