; 0x142cecb60..0x142cecc92 linear .pdata disassembly
0000000142cecb60  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cecb65  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cecb6a  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000142cecb6f  4c635904             movsxd   r11, dword ptr [rcx + 4]
0000000142cecb73  488bda               mov      rbx, rdx
0000000142cecb76  4c6311               movsxd   r10, dword ptr [rcx]
0000000142cecb79  498bcb               mov      rcx, r11
0000000142cecb7c  498b7010             mov      rsi, qword ptr [r8 + 0x10]
0000000142cecb80  498b4008             mov      rax, qword ptr [r8 + 8]
0000000142cecb84  480fafce             imul     rcx, rsi
0000000142cecb88  482bc1               sub      rax, rcx
0000000142cecb8b  8b0a                 mov      ecx, dword ptr [rdx]
0000000142cecb8d  412bca               sub      ecx, r10d
0000000142cecb90  4c63c9               movsxd   r9, ecx
0000000142cecb93  498bca               mov      rcx, r10
0000000142cecb96  49f7e9               imul     r9
0000000142cecb99  480fafce             imul     rcx, rsi
0000000142cecb9d  4c8bc8               mov      r9, rax
0000000142cecba0  488bfa               mov      rdi, rdx
0000000142cecba3  498b00               mov      rax, qword ptr [r8]
0000000142cecba6  482bc1               sub      rax, rcx
0000000142cecba9  8b4b04               mov      ecx, dword ptr [rbx + 4]
0000000142cecbac  412bcb               sub      ecx, r11d
0000000142cecbaf  458bd9               mov      r11d, r9d
0000000142cecbb2  4c63c1               movsxd   r8, ecx
0000000142cecbb5  49f7e8               imul     r8
0000000142cecbb8  49c1e920             shr      r9, 0x20
0000000142cecbbc  4c8bc0               mov      r8, rax
0000000142cecbbf  4c8bd2               mov      r10, rdx
0000000142cecbc2  48c1e820             shr      rax, 0x20
0000000142cecbc6  49f7d0               not      r8
0000000142cecbc9  458bc0               mov      r8d, r8d
0000000142cecbcc  49f7d2               not      r10
0000000142cecbcf  49ffc0               inc      r8
0000000142cecbd2  48f7d2               not      rdx
0000000142cecbd5  4d03d8               add      r11, r8
0000000142cecbd8  8bd2                 mov      edx, edx
0000000142cecbda  498bcb               mov      rcx, r11
0000000142cecbdd  41b8ffffffff         mov      r8d, 0xffffffff
0000000142cecbe3  4c33c0               xor      r8, rax
0000000142cecbe6  48c1e920             shr      rcx, 0x20
0000000142cecbea  4c03c1               add      r8, rcx
0000000142cecbed  48b900000000ffffffff movabs   rcx, 0xffffffff00000000
0000000142cecbf7  4c23d1               and      r10, rcx
0000000142cecbfa  4d03c1               add      r8, r9
0000000142cecbfd  498bc0               mov      rax, r8
0000000142cecc00  48c1e820             shr      rax, 0x20
0000000142cecc04  4803d0               add      rdx, rax
0000000142cecc07  8bc7                 mov      eax, edi
0000000142cecc09  4803d0               add      rdx, rax
0000000142cecc0c  4823f9               and      rdi, rcx
0000000142cecc0f  488bc2               mov      rax, rdx
0000000142cecc12  4823c1               and      rax, rcx
0000000142cecc15  4c03d0               add      r10, rax
0000000142cecc18  8bc2                 mov      eax, edx
0000000142cecc1a  4c03d7               add      r10, rdi
0000000142cecc1d  4c0bd0               or       r10, rax
0000000142cecc20  498bc2               mov      rax, r10
0000000142cecc23  48c1e83f             shr      rax, 0x3f
0000000142cecc27  84c0                 test     al, al
0000000142cecc29  7422                 je       0x142cecc4d
0000000142cecc2b  b8ffffffff           mov      eax, 0xffffffff
0000000142cecc30  4885f6               test     rsi, rsi
0000000142cecc33  b901000000           mov      ecx, 1
0000000142cecc38  0f48c8               cmovs    ecx, eax
0000000142cecc3b  8bc1                 mov      eax, ecx
0000000142cecc3d  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142cecc42  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000142cecc47  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000142cecc4c  c3                   ret      
0000000142cecc4d  4d85d2               test     r10, r10
0000000142cecc50  7f20                 jg       0x142cecc72
0000000142cecc52  750c                 jne      0x142cecc60
0000000142cecc54  49c1e020             shl      r8, 0x20
0000000142cecc58  418bc3               mov      eax, r11d
0000000142cecc5b  4c0bc0               or       r8, rax
0000000142cecc5e  7512                 jne      0x142cecc72
0000000142cecc60  33c0                 xor      eax, eax
0000000142cecc62  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142cecc67  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000142cecc6c  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000142cecc71  c3                   ret      
0000000142cecc72  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142cecc77  4885f6               test     rsi, rsi
0000000142cecc7a  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000142cecc7f  b8ffffffff           mov      eax, 0xffffffff
0000000142cecc84  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000142cecc89  b901000000           mov      ecx, 1
0000000142cecc8e  0f48c1               cmovs    eax, ecx
0000000142cecc91  c3                   ret      
