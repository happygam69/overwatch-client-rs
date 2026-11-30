; 0x142cd68b0..0x142cd6b0e linear .pdata disassembly
0000000142cd68b0  4c8bdc               mov      r11, rsp
0000000142cd68b3  49895310             mov      qword ptr [r11 + 0x10], rdx
0000000142cd68b7  53                   push     rbx
0000000142cd68b8  55                   push     rbp
0000000142cd68b9  4883ec38             sub      rsp, 0x38
0000000142cd68bd  488bc2               mov      rax, rdx
0000000142cd68c0  4d896be8             mov      qword ptr [r11 - 0x18], r13
0000000142cd68c4  482bc1               sub      rax, rcx
0000000142cd68c7  410fb6d9             movzx    ebx, r9b
0000000142cd68cb  4883e0f0             and      rax, 0xfffffffffffffff0
0000000142cd68cf  4d8be8               mov      r13, r8
0000000142cd68d2  4c8bca               mov      r9, rdx
0000000142cd68d5  488be9               mov      rbp, rcx
0000000142cd68d8  483d00020000         cmp      rax, 0x200
0000000142cd68de  0f8eb2010000         jle      0x142cd6a96
0000000142cd68e4  49897308             mov      qword ptr [r11 + 8], rsi
0000000142cd68e8  49897b18             mov      qword ptr [r11 + 0x18], rdi
0000000142cd68ec  4d896320             mov      qword ptr [r11 + 0x20], r12
0000000142cd68f0  4d8973e0             mov      qword ptr [r11 - 0x20], r14
0000000142cd68f4  4d897bd8             mov      qword ptr [r11 - 0x28], r15
0000000142cd68f8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd6900  4d85ed               test     r13, r13
0000000142cd6903  0f8e74010000         jle      0x142cd6a7d
0000000142cd6909  4d8d79f0             lea      r15, [r9 - 0x10]
0000000142cd690d  440fb6c3             movzx    r8d, bl
0000000142cd6911  498bd1               mov      rdx, r9
0000000142cd6914  488bcd               mov      rcx, rbp
0000000142cd6917  498bf7               mov      rsi, r15
0000000142cd691a  4d8bf7               mov      r14, r15
0000000142cd691d  488bfd               mov      rdi, rbp
0000000142cd6920  4c8be5               mov      r12, rbp
0000000142cd6923  e8e8010000           call     0x142cd6b10
0000000142cd6928  410f1007             movups   xmm0, xmmword ptr [r15]
0000000142cd692c  0f1018               movups   xmm3, xmmword ptr [rax]
0000000142cd692f  0f1100               movups   xmmword ptr [rax], xmm0
0000000142cd6932  410f111f             movups   xmmword ptr [r15], xmm3
0000000142cd6936  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd6940  f3410f104704         movss    xmm0, dword ptr [r15 + 4]
0000000142cd6946  0f2f4704             comiss   xmm0, dword ptr [rdi + 4]
0000000142cd694a  7314                 jae      0x142cd6960
0000000142cd694c  0f1f4000             nop      dword ptr [rax]
0000000142cd6950  4883c710             add      rdi, 0x10
0000000142cd6954  0f2f4704             comiss   xmm0, dword ptr [rdi + 4]
0000000142cd6958  72f6                 jb       0x142cd6950
0000000142cd695a  660f1f440000         nop      word ptr [rax + rax]
0000000142cd6960  4883ee10             sub      rsi, 0x10
0000000142cd6964  0f2f4604             comiss   xmm0, dword ptr [rsi + 4]
0000000142cd6968  7605                 jbe      0x142cd696f
0000000142cd696a  483bf5               cmp      rsi, rbp
0000000142cd696d  75f1                 jne      0x142cd6960
0000000142cd696f  0f100f               movups   xmm1, xmmword ptr [rdi]
0000000142cd6972  483bfe               cmp      rdi, rsi
0000000142cd6975  7362                 jae      0x142cd69d9
0000000142cd6977  0f1006               movups   xmm0, xmmword ptr [rsi]
0000000142cd697a  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cd697d  0f110e               movups   xmmword ptr [rsi], xmm1
0000000142cd6980  f3410f104704         movss    xmm0, dword ptr [r15 + 4]
0000000142cd6986  f30f104f04           movss    xmm1, dword ptr [rdi + 4]
0000000142cd698b  0f2fc8               comiss   xmm1, xmm0
0000000142cd698e  7718                 ja       0x142cd69a8
0000000142cd6990  0f2fc1               comiss   xmm0, xmm1
0000000142cd6993  7713                 ja       0x142cd69a8
0000000142cd6995  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142cd6998  498bc4               mov      rax, r12
0000000142cd699b  4983c410             add      r12, 0x10
0000000142cd699f  0f1008               movups   xmm1, xmmword ptr [rax]
0000000142cd69a2  0f1100               movups   xmmword ptr [rax], xmm0
0000000142cd69a5  0f110f               movups   xmmword ptr [rdi], xmm1
0000000142cd69a8  f30f104604           movss    xmm0, dword ptr [rsi + 4]
0000000142cd69ad  f3410f104f04         movss    xmm1, dword ptr [r15 + 4]
0000000142cd69b3  0f2fc8               comiss   xmm1, xmm0
0000000142cd69b6  7718                 ja       0x142cd69d0
0000000142cd69b8  0f2fc1               comiss   xmm0, xmm1
0000000142cd69bb  7713                 ja       0x142cd69d0
0000000142cd69bd  410f1046f0           movups   xmm0, xmmword ptr [r14 - 0x10]
0000000142cd69c2  4983ee10             sub      r14, 0x10
0000000142cd69c6  0f100e               movups   xmm1, xmmword ptr [rsi]
0000000142cd69c9  0f1106               movups   xmmword ptr [rsi], xmm0
0000000142cd69cc  410f110e             movups   xmmword ptr [r14], xmm1
0000000142cd69d0  4883c710             add      rdi, 0x10
0000000142cd69d4  e967ffffff           jmp      0x142cd6940
0000000142cd69d9  410f1007             movups   xmm0, xmmword ptr [r15]
0000000142cd69dd  488d57f0             lea      rdx, [rdi - 0x10]
0000000142cd69e1  488bcd               mov      rcx, rbp
0000000142cd69e4  488d4510             lea      rax, [rbp + 0x10]
0000000142cd69e8  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cd69eb  4883c710             add      rdi, 0x10
0000000142cd69ef  410f110f             movups   xmmword ptr [r15], xmm1
0000000142cd69f3  493bc4               cmp      rax, r12
0000000142cd69f6  7325                 jae      0x142cd6a1d
0000000142cd69f8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd6a00  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cd6a03  0f1009               movups   xmm1, xmmword ptr [rcx]
0000000142cd6a06  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cd6a09  488d4910             lea      rcx, [rcx + 0x10]
0000000142cd6a0d  0f110a               movups   xmmword ptr [rdx], xmm1
0000000142cd6a10  488d4110             lea      rax, [rcx + 0x10]
0000000142cd6a14  4883ea10             sub      rdx, 0x10
0000000142cd6a18  493bc4               cmp      rax, r12
0000000142cd6a1b  72e3                 jb       0x142cd6a00
0000000142cd6a1d  498d47f0             lea      rax, [r15 - 0x10]
0000000142cd6a21  493bc6               cmp      rax, r14
0000000142cd6a24  7623                 jbe      0x142cd6a49
0000000142cd6a26  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd6a30  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cd6a33  0f100f               movups   xmm1, xmmword ptr [rdi]
0000000142cd6a36  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cd6a39  4883c710             add      rdi, 0x10
0000000142cd6a3d  0f1108               movups   xmmword ptr [rax], xmm1
0000000142cd6a40  4883e810             sub      rax, 0x10
0000000142cd6a44  493bc6               cmp      rax, r14
0000000142cd6a47  77e7                 ja       0x142cd6a30
0000000142cd6a49  49d1fd               sar      r13, 1
0000000142cd6a4c  4883c210             add      rdx, 0x10
0000000142cd6a50  4d8bc5               mov      r8, r13
0000000142cd6a53  440fb6cb             movzx    r9d, bl
0000000142cd6a57  488bcd               mov      rcx, rbp
0000000142cd6a5a  e851feffff           call     0x142cd68b0
0000000142cd6a5f  4c8b4c2458           mov      r9, qword ptr [rsp + 0x58]
0000000142cd6a64  488bef               mov      rbp, rdi
0000000142cd6a67  498bc1               mov      rax, r9
0000000142cd6a6a  482bc7               sub      rax, rdi
0000000142cd6a6d  4883e0f0             and      rax, 0xfffffffffffffff0
0000000142cd6a71  483d00020000         cmp      rax, 0x200
0000000142cd6a77  0f8f83feffff         jg       0x142cd6900
0000000142cd6a7d  4c8b742428           mov      r14, qword ptr [rsp + 0x28]
0000000142cd6a82  4c8b642468           mov      r12, qword ptr [rsp + 0x68]
0000000142cd6a87  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
0000000142cd6a8c  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142cd6a91  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000142cd6a96  4c8b6c2430           mov      r13, qword ptr [rsp + 0x30]
0000000142cd6a9b  498bc1               mov      rax, r9
0000000142cd6a9e  482bc5               sub      rax, rbp
0000000142cd6aa1  4883e0f0             and      rax, 0xfffffffffffffff0
0000000142cd6aa5  483d00020000         cmp      rax, 0x200
0000000142cd6aab  7e15                 jle      0x142cd6ac2
0000000142cd6aad  440fb6c3             movzx    r8d, bl
0000000142cd6ab1  498bd1               mov      rdx, r9
0000000142cd6ab4  488bcd               mov      rcx, rbp
0000000142cd6ab7  4883c438             add      rsp, 0x38
0000000142cd6abb  5d                   pop      rbp
0000000142cd6abc  5b                   pop      rbx
0000000142cd6abd  e99e010000           jmp      0x142cd6c60
0000000142cd6ac2  4c3bcd               cmp      r9, rbp
0000000142cd6ac5  7640                 jbe      0x142cd6b07
0000000142cd6ac7  488d5510             lea      rdx, [rbp + 0x10]
0000000142cd6acb  493bd1               cmp      rdx, r9
0000000142cd6ace  7437                 je       0x142cd6b07
0000000142cd6ad0  488bca               mov      rcx, rdx
0000000142cd6ad3  0f1012               movups   xmm2, xmmword ptr [rdx]
0000000142cd6ad6  483bd5               cmp      rdx, rbp
0000000142cd6ad9  7420                 je       0x142cd6afb
0000000142cd6adb  0f28ca               movaps   xmm1, xmm2
0000000142cd6ade  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cd6ae2  0f2f49f4             comiss   xmm1, dword ptr [rcx - 0xc]
0000000142cd6ae6  7613                 jbe      0x142cd6afb
0000000142cd6ae8  0f1041f0             movups   xmm0, xmmword ptr [rcx - 0x10]
0000000142cd6aec  488d41f0             lea      rax, [rcx - 0x10]
0000000142cd6af0  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cd6af3  488bc8               mov      rcx, rax
0000000142cd6af6  483bc5               cmp      rax, rbp
0000000142cd6af9  75e7                 jne      0x142cd6ae2
0000000142cd6afb  4883c210             add      rdx, 0x10
0000000142cd6aff  0f1111               movups   xmmword ptr [rcx], xmm2
0000000142cd6b02  493bd1               cmp      rdx, r9
0000000142cd6b05  75c9                 jne      0x142cd6ad0
0000000142cd6b07  4883c438             add      rsp, 0x38
0000000142cd6b0b  5d                   pop      rbp
0000000142cd6b0c  5b                   pop      rbx
0000000142cd6b0d  c3                   ret      
