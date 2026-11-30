; 0x140cc2eb0..0x140cc2fc1 linear .pdata disassembly
0000000140cc2eb0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cc2eb5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140cc2eba  56                   push     rsi
0000000140cc2ebb  57                   push     rdi
0000000140cc2ebc  4156                 push     r14
0000000140cc2ebe  4883ec20             sub      rsp, 0x20
0000000140cc2ec2  410fb7f9             movzx    edi, r9w
0000000140cc2ec6  410fb6f0             movzx    esi, r8b
0000000140cc2eca  0fb6da               movzx    ebx, dl
0000000140cc2ecd  4c8bf1               mov      r14, rcx
0000000140cc2ed0  e8eb49f900           call     0x141c578c0
0000000140cc2ed5  33ed                 xor      ebp, ebp
0000000140cc2ed7  488d05c2d94402       lea      rax, [rip + 0x244d9c2]
0000000140cc2ede  498906               mov      qword ptr [r14], rax
0000000140cc2ee1  488b442468           mov      rax, qword ptr [rsp + 0x68]
0000000140cc2ee6  49894618             mov      qword ptr [r14 + 0x18], rax
0000000140cc2eea  49896e10             mov      qword ptr [r14 + 0x10], rbp
0000000140cc2eee  49896e20             mov      qword ptr [r14 + 0x20], rbp
0000000140cc2ef2  49896e28             mov      qword ptr [r14 + 0x28], rbp
0000000140cc2ef6  41886e30             mov      byte ptr [r14 + 0x30], bpl
0000000140cc2efa  e8b1b2ef00           call     0x141bbe1b0
0000000140cc2eff  f30f101571da4402     movss    xmm2, dword ptr [rip + 0x244da71]
0000000140cc2f07  498d4e38             lea      rcx, [r14 + 0x38]
0000000140cc2f0b  488bd0               mov      rdx, rax
0000000140cc2f0e  e83d8ef900           call     0x141c5bd50
0000000140cc2f13  e898b2ef00           call     0x141bbe1b0
0000000140cc2f18  f30f101558da4402     movss    xmm2, dword ptr [rip + 0x244da58]
0000000140cc2f20  498d4e50             lea      rcx, [r14 + 0x50]
0000000140cc2f24  488bd0               mov      rdx, rax
0000000140cc2f27  e8248ef900           call     0x141c5bd50
0000000140cc2f2c  e87fb2ef00           call     0x141bbe1b0
0000000140cc2f31  f30f1015cbe02b02     movss    xmm2, dword ptr [rip + 0x22be0cb]
0000000140cc2f39  498d4e68             lea      rcx, [r14 + 0x68]
0000000140cc2f3d  488bd0               mov      rdx, rax
0000000140cc2f40  e80b8ef900           call     0x141c5bd50
0000000140cc2f45  440fb6442448         movzx    r8d, byte ptr [rsp + 0x48]
0000000140cc2f4b  b9b8000000           mov      ecx, 0xb8
0000000140cc2f50  0fb6542448           movzx    edx, byte ptr [rsp + 0x48]
0000000140cc2f55  4989ae80000000       mov      qword ptr [r14 + 0x80], rbp
0000000140cc2f5c  664189be88000000     mov      word ptr [r14 + 0x88], di
0000000140cc2f64  41889e8a000000       mov      byte ptr [r14 + 0x8a], bl
0000000140cc2f6b  4188b68b000000       mov      byte ptr [r14 + 0x8b], sil
0000000140cc2f72  4188ae8c000000       mov      byte ptr [r14 + 0x8c], bpl
0000000140cc2f79  e8827be500           call     0x141b1ab00
0000000140cc2f7e  4885c0               test     rax, rax
0000000140cc2f81  740b                 je       0x140cc2f8e
0000000140cc2f83  488bc8               mov      rcx, rax
0000000140cc2f86  e885507201           call     0x1423e8010
0000000140cc2f8b  488be8               mov      rbp, rax
0000000140cc2f8e  498b8e80000000       mov      rcx, qword ptr [r14 + 0x80]
0000000140cc2f95  4989ae80000000       mov      qword ptr [r14 + 0x80], rbp
0000000140cc2f9c  4885c9               test     rcx, rcx
0000000140cc2f9f  740a                 je       0x140cc2fab
0000000140cc2fa1  488b01               mov      rax, qword ptr [rcx]
0000000140cc2fa4  ba05000000           mov      edx, 5
0000000140cc2fa9  ff10                 call     qword ptr [rax]
0000000140cc2fab  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140cc2fb0  498bc6               mov      rax, r14
0000000140cc2fb3  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000140cc2fb8  4883c420             add      rsp, 0x20
0000000140cc2fbc  415e                 pop      r14
0000000140cc2fbe  5f                   pop      rdi
0000000140cc2fbf  5e                   pop      rsi
0000000140cc2fc0  c3                   ret      
