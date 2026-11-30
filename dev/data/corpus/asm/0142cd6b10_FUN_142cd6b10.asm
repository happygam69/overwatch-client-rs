; 0x142cd6b10..0x142cd6c58 linear .pdata disassembly
0000000142cd6b10  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cd6b15  488bc2               mov      rax, rdx
0000000142cd6b18  4c8bca               mov      r9, rdx
0000000142cd6b1b  482bc1               sub      rax, rcx
0000000142cd6b1e  4983e910             sub      r9, 0x10
0000000142cd6b22  48c1f804             sar      rax, 4
0000000142cd6b26  4c8bd1               mov      r10, rcx
0000000142cd6b29  4899                 cqo      
0000000142cd6b2b  482bc2               sub      rax, rdx
0000000142cd6b2e  48d1f8               sar      rax, 1
0000000142cd6b31  f3410f105204         movss    xmm2, dword ptr [r10 + 4]
0000000142cd6b37  4c8bc0               mov      r8, rax
0000000142cd6b3a  49c1e004             shl      r8, 4
0000000142cd6b3e  498bc1               mov      rax, r9
0000000142cd6b41  482bc1               sub      rax, rcx
0000000142cd6b44  4c03c1               add      r8, rcx
0000000142cd6b47  48c1f804             sar      rax, 4
0000000142cd6b4b  48ffc0               inc      rax
0000000142cd6b4e  4899                 cqo      
0000000142cd6b50  83e207               and      edx, 7
0000000142cd6b53  4803c2               add      rax, rdx
0000000142cd6b56  48c1f803             sar      rax, 3
0000000142cd6b5a  488bd8               mov      rbx, rax
0000000142cd6b5d  4c8bd8               mov      r11, rax
0000000142cd6b60  48c1e305             shl      rbx, 5
0000000142cd6b64  f30f10440b04         movss    xmm0, dword ptr [rbx + rcx + 4]
0000000142cd6b6a  488d040b             lea      rax, [rbx + rcx]
0000000142cd6b6e  49c1e304             shl      r11, 4
0000000142cd6b72  4903cb               add      rcx, r11
0000000142cd6b75  f30f104904           movss    xmm1, dword ptr [rcx + 4]
0000000142cd6b7a  0f2fd1               comiss   xmm2, xmm1
0000000142cd6b7d  760d                 jbe      0x142cd6b8c
0000000142cd6b7f  0f2fc8               comiss   xmm1, xmm0
0000000142cd6b82  7719                 ja       0x142cd6b9d
0000000142cd6b84  498bca               mov      rcx, r10
0000000142cd6b87  0f2fd0               comiss   xmm2, xmm0
0000000142cd6b8a  eb0d                 jmp      0x142cd6b99
0000000142cd6b8c  0f2fd0               comiss   xmm2, xmm0
0000000142cd6b8f  7605                 jbe      0x142cd6b96
0000000142cd6b91  498bca               mov      rcx, r10
0000000142cd6b94  eb07                 jmp      0x142cd6b9d
0000000142cd6b96  0f2fc8               comiss   xmm1, xmm0
0000000142cd6b99  480f47c8             cmova    rcx, rax
0000000142cd6b9d  f3410f104804         movss    xmm1, dword ptr [r8 + 4]
0000000142cd6ba3  4b8d1403             lea      rdx, [r11 + r8]
0000000142cd6ba7  f30f104204           movss    xmm0, dword ptr [rdx + 4]
0000000142cd6bac  498bc0               mov      rax, r8
0000000142cd6baf  492bc3               sub      rax, r11
0000000142cd6bb2  f30f105004           movss    xmm2, dword ptr [rax + 4]
0000000142cd6bb7  0f2fd1               comiss   xmm2, xmm1
0000000142cd6bba  760d                 jbe      0x142cd6bc9
0000000142cd6bbc  0f2fc8               comiss   xmm1, xmm0
0000000142cd6bbf  7719                 ja       0x142cd6bda
0000000142cd6bc1  4c8bc0               mov      r8, rax
0000000142cd6bc4  0f2fd0               comiss   xmm2, xmm0
0000000142cd6bc7  eb0d                 jmp      0x142cd6bd6
0000000142cd6bc9  0f2fd0               comiss   xmm2, xmm0
0000000142cd6bcc  7605                 jbe      0x142cd6bd3
0000000142cd6bce  4c8bc0               mov      r8, rax
0000000142cd6bd1  eb07                 jmp      0x142cd6bda
0000000142cd6bd3  0f2fc8               comiss   xmm1, xmm0
0000000142cd6bd6  4c0f47c2             cmova    r8, rdx
0000000142cd6bda  f3410f104104         movss    xmm0, dword ptr [r9 + 4]
0000000142cd6be0  498bc1               mov      rax, r9
0000000142cd6be3  492bc3               sub      rax, r11
0000000142cd6be6  498bd1               mov      rdx, r9
0000000142cd6be9  482bd3               sub      rdx, rbx
0000000142cd6bec  f30f104804           movss    xmm1, dword ptr [rax + 4]
0000000142cd6bf1  f30f105204           movss    xmm2, dword ptr [rdx + 4]
0000000142cd6bf6  0f2fd1               comiss   xmm2, xmm1
0000000142cd6bf9  760d                 jbe      0x142cd6c08
0000000142cd6bfb  0f2fc8               comiss   xmm1, xmm0
0000000142cd6bfe  7719                 ja       0x142cd6c19
0000000142cd6c00  488bc2               mov      rax, rdx
0000000142cd6c03  0f2fd0               comiss   xmm2, xmm0
0000000142cd6c06  eb0d                 jmp      0x142cd6c15
0000000142cd6c08  0f2fd0               comiss   xmm2, xmm0
0000000142cd6c0b  7605                 jbe      0x142cd6c12
0000000142cd6c0d  488bc2               mov      rax, rdx
0000000142cd6c10  eb07                 jmp      0x142cd6c19
0000000142cd6c12  0f2fc8               comiss   xmm1, xmm0
0000000142cd6c15  490f47c1             cmova    rax, r9
0000000142cd6c19  f3410f104804         movss    xmm1, dword ptr [r8 + 4]
0000000142cd6c1f  f30f105104           movss    xmm2, dword ptr [rcx + 4]
0000000142cd6c24  0f2fd1               comiss   xmm2, xmm1
0000000142cd6c27  f30f104004           movss    xmm0, dword ptr [rax + 4]
0000000142cd6c2c  7615                 jbe      0x142cd6c43
0000000142cd6c2e  0f2fc8               comiss   xmm1, xmm0
0000000142cd6c31  771c                 ja       0x142cd6c4f
0000000142cd6c33  0f2fd0               comiss   xmm2, xmm0
0000000142cd6c36  480f47c8             cmova    rcx, rax
0000000142cd6c3a  488bc1               mov      rax, rcx
0000000142cd6c3d  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142cd6c42  c3                   ret      
0000000142cd6c43  0f2fd0               comiss   xmm2, xmm0
0000000142cd6c46  77f2                 ja       0x142cd6c3a
0000000142cd6c48  0f2fc8               comiss   xmm1, xmm0
0000000142cd6c4b  4c0f47c0             cmova    r8, rax
0000000142cd6c4f  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142cd6c54  498bc0               mov      rax, r8
0000000142cd6c57  c3                   ret      
