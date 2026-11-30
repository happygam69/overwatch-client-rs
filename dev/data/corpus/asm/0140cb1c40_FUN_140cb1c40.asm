; 0x140cb1c40..0x140cb2010 linear .pdata disassembly
0000000140cb1c40  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140cb1c45  55                   push     rbp
0000000140cb1c46  56                   push     rsi
0000000140cb1c47  57                   push     rdi
0000000140cb1c48  4156                 push     r14
0000000140cb1c4a  4157                 push     r15
0000000140cb1c4c  488bec               mov      rbp, rsp
0000000140cb1c4f  4883ec50             sub      rsp, 0x50
0000000140cb1c53  8b99d0100000         mov      ebx, dword ptr [rcx + 0x10d0]
0000000140cb1c59  4d8bf9               mov      r15, r9
0000000140cb1c5c  440fb64d50           movzx    r9d, byte ptr [rbp + 0x50]
0000000140cb1c61  4d8bf0               mov      r14, r8
0000000140cb1c64  81e300008000         and      ebx, 0x800000
0000000140cb1c6a  488bf9               mov      rdi, rcx
0000000140cb1c6d  410f95c0             setne    r8b
0000000140cb1c71  e8aa930000           call     0x140cbb020
0000000140cb1c76  0fb6f0               movzx    esi, al
0000000140cb1c79  84c0                 test     al, al
0000000140cb1c7b  0f847b030000         je       0x140cb1ffc
0000000140cb1c81  80bf111b000000       cmp      byte ptr [rdi + 0x1b11], 0
0000000140cb1c88  0f84cd010000         je       0x140cb1e5b
0000000140cb1c8e  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140cb1c92  4c8d4d30             lea      r9, [rbp + 0x30]
0000000140cb1c96  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cb1ca0  4c89a42488000000     mov      qword ptr [rsp + 0x88], r12
0000000140cb1ca8  4803d8               add      rbx, rax
0000000140cb1cab  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cb1caf  48c1cb22             ror      rbx, 0x22
0000000140cb1cb3  488d55e8             lea      rdx, [rbp - 0x18]
0000000140cb1cb7  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cb1cc1  488d4de0             lea      rcx, [rbp - 0x20]
0000000140cb1cc5  4833d8               xor      rbx, rax
0000000140cb1cc8  48c1cb2b             ror      rbx, 0x2b
0000000140cb1ccc  e83fb30900           call     0x140d4d010
0000000140cb1cd1  448b4530             mov      r8d, dword ptr [rbp + 0x30]
0000000140cb1cd5  8b4dd0               mov      ecx, dword ptr [rbp - 0x30]
0000000140cb1cd8  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cb1ce0  4c8be2               mov      r12, rdx
0000000140cb1ce3  482355e8             and      rdx, qword ptr [rbp - 0x18]
0000000140cb1ce7  4c2365e0             and      r12, qword ptr [rbp - 0x20]
0000000140cb1ceb  488bc2               mov      rax, rdx
0000000140cb1cee  48d1e8               shr      rax, 1
0000000140cb1cf1  49d3ec               shr      r12, cl
0000000140cb1cf4  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cb1cfe  4823c1               and      rax, rcx
0000000140cb1d01  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cb1d0b  482bd0               sub      rdx, rax
0000000140cb1d0e  488bc2               mov      rax, rdx
0000000140cb1d11  4823d1               and      rdx, rcx
0000000140cb1d14  48c1e802             shr      rax, 2
0000000140cb1d18  4823c1               and      rax, rcx
0000000140cb1d1b  4803c2               add      rax, rdx
0000000140cb1d1e  488bc8               mov      rcx, rax
0000000140cb1d21  48c1e904             shr      rcx, 4
0000000140cb1d25  4803c8               add      rcx, rax
0000000140cb1d28  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb1d32  4823c8               and      rcx, rax
0000000140cb1d35  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb1d3f  480fafc8             imul     rcx, rax
0000000140cb1d43  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cb1d4c  48c1e938             shr      rcx, 0x38
0000000140cb1d50  4803c8               add      rcx, rax
0000000140cb1d53  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb1d5a  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb1d5e  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb1d68  48c1ca38             ror      rdx, 0x38
0000000140cb1d6c  488d4dd8             lea      rcx, [rbp - 0x28]
0000000140cb1d70  4803d0               add      rdx, rax
0000000140cb1d73  488b051e78ec02       mov      rax, qword ptr [rip + 0x2ec781e]
0000000140cb1d7a  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb1d81  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb1d8b  4833d0               xor      rdx, rax
0000000140cb1d8e  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb1d98  482bd0               sub      rdx, rax
0000000140cb1d9b  0fb6055163b902       movzx    eax, byte ptr [rip + 0x2b96351]
0000000140cb1da2  4833d0               xor      rdx, rax
0000000140cb1da5  488955d8             mov      qword ptr [rbp - 0x28], rdx
0000000140cb1da9  e8921689ff           call     0x140543440
0000000140cb1dae  6690                 nop      
0000000140cb1db0  f9                   stc      
0000000140cb1db1  c0e900               shr      cl, 0
0000000140cb1db4  7613                 jbe      0x140cb1dc9
0000000140cb1db6  81c768558185         add      edi, 0x85815568
0000000140cb1dbc  0f8de82d0100         jge      0x140cc4baa
0000000140cb1dc2  c6c360               mov      bl, 0x60
0000000140cb1dc5  83c24e               add      edx, 0x4e
0000000140cb1dc8  e8eb200000           call     0x140cb3eb8
0000000140cb1dcd  81c5f0058499         add      ebp, 0x998405f0
0000000140cb1dd3  6a02                 push     2
0000000140cb1dd5  c6c104               mov      cl, 4
0000000140cb1dd8  80c5f9               add      ch, 0xf9
0000000140cb1ddb  c7c18e703ea5         mov      ecx, 0xa53e708e
0000000140cb1de1  c7c107d10906         mov      ecx, 0x609d107
0000000140cb1de7  6b838c48488b45       imul     eax, dword ptr [rbx - 0x74b7b774], 0x45
0000000140cb1dee  d841f7               fadd     dword ptr [rcx - 9]
0000000140cb1df1  dc488b               fmul     qword ptr [rax - 0x75]
0000000140cb1df4  9f                   lahf     
0000000140cb1df5  400200               add      al, byte ptr [rax]
0000000140cb1df8  00488b               add      byte ptr [rax - 0x75], cl
0000000140cb1dfb  c848c1e1             enter    -0x3eb8, -0x1f
0000000140cb1dff  2b48c1               sub      ecx, dword ptr [rax - 0x3f]
0000000140cb1e02  e815480bc8           call     0x108d6661c
0000000140cb1e07  4963c4               movsxd   rax, r12d
0000000140cb1e0a  4823c8               and      rcx, rax
0000000140cb1e0d  e8fea60900           call     0x140d4c510
0000000140cb1e12  8bd0                 mov      edx, eax
0000000140cb1e14  488bcb               mov      rcx, rbx
0000000140cb1e17  e814e23701           call     0x142030030
0000000140cb1e1c  410f1006             movups   xmm0, xmmword ptr [r14]
0000000140cb1e20  4c8d45f0             lea      r8, [rbp - 0x10]
0000000140cb1e24  410f5807             addps    xmm0, xmmword ptr [r15]
0000000140cb1e28  4533c9               xor      r9d, r9d
0000000140cb1e2b  498bd6               mov      rdx, r14
0000000140cb1e2e  488bc8               mov      rcx, rax
0000000140cb1e31  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000140cb1e35  e80657e300           call     0x141ae7540
0000000140cb1e3a  4c8ba42488000000     mov      r12, qword ptr [rsp + 0x88]
0000000140cb1e42  84c0                 test     al, al
0000000140cb1e44  7419                 je       0x140cb1e5f
0000000140cb1e46  0f2845f0             movaps   xmm0, xmmword ptr [rbp - 0x10]
0000000140cb1e4a  400fb6c6             movzx    eax, sil
0000000140cb1e4e  410f5c06             subps    xmm0, xmmword ptr [r14]
0000000140cb1e52  410f1107             movups   xmmword ptr [r15], xmm0
0000000140cb1e56  e9a1010000           jmp      0x140cb1ffc
0000000140cb1e5b  85db                 test     ebx, ebx
0000000140cb1e5d  7407                 je       0x140cb1e66
0000000140cb1e5f  32c0                 xor      al, al
0000000140cb1e61  e996010000           jmp      0x140cb1ffc
0000000140cb1e66  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140cb1e6a  4c8d4d30             lea      r9, [rbp + 0x30]
0000000140cb1e6e  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cb1e78  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cb1e7c  4803d8               add      rbx, rax
0000000140cb1e7f  488d55e0             lea      rdx, [rbp - 0x20]
0000000140cb1e83  48c1cb22             ror      rbx, 0x22
0000000140cb1e87  488d4de8             lea      rcx, [rbp - 0x18]
0000000140cb1e8b  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cb1e95  4833d8               xor      rbx, rax
0000000140cb1e98  48c1cb2b             ror      rbx, 0x2b
0000000140cb1e9c  e86fb10900           call     0x140d4d010
0000000140cb1ea1  448b4530             mov      r8d, dword ptr [rbp + 0x30]
0000000140cb1ea5  8b4dd0               mov      ecx, dword ptr [rbp - 0x30]
0000000140cb1ea8  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cb1eb0  488bf2               mov      rsi, rdx
0000000140cb1eb3  482355e0             and      rdx, qword ptr [rbp - 0x20]
0000000140cb1eb7  482375e8             and      rsi, qword ptr [rbp - 0x18]
0000000140cb1ebb  488bc2               mov      rax, rdx
0000000140cb1ebe  48d1e8               shr      rax, 1
0000000140cb1ec1  48d3ee               shr      rsi, cl
0000000140cb1ec4  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cb1ece  4823c1               and      rax, rcx
0000000140cb1ed1  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cb1edb  482bd0               sub      rdx, rax
0000000140cb1ede  488bc2               mov      rax, rdx
0000000140cb1ee1  4823d1               and      rdx, rcx
0000000140cb1ee4  48c1e802             shr      rax, 2
0000000140cb1ee8  4823c1               and      rax, rcx
0000000140cb1eeb  4803c2               add      rax, rdx
0000000140cb1eee  488bc8               mov      rcx, rax
0000000140cb1ef1  48c1e904             shr      rcx, 4
0000000140cb1ef5  4803c8               add      rcx, rax
0000000140cb1ef8  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb1f02  4823c8               and      rcx, rax
0000000140cb1f05  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb1f0f  480fafc8             imul     rcx, rax
0000000140cb1f13  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cb1f1c  48c1e938             shr      rcx, 0x38
0000000140cb1f20  4803c8               add      rcx, rax
0000000140cb1f23  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb1f2a  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb1f2e  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb1f38  48c1ca38             ror      rdx, 0x38
0000000140cb1f3c  488d4dd8             lea      rcx, [rbp - 0x28]
0000000140cb1f40  4803d0               add      rdx, rax
0000000140cb1f43  488b054e76ec02       mov      rax, qword ptr [rip + 0x2ec764e]
0000000140cb1f4a  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb1f51  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb1f5b  4833d0               xor      rdx, rax
0000000140cb1f5e  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb1f68  482bd0               sub      rdx, rax
0000000140cb1f6b  0fb6058161b902       movzx    eax, byte ptr [rip + 0x2b96181]
0000000140cb1f72  4833d0               xor      rdx, rax
0000000140cb1f75  488955d8             mov      qword ptr [rbp - 0x28], rdx
0000000140cb1f79  e8c21489ff           call     0x140543440
0000000140cb1f7e  6690                 nop      
0000000140cb1f80  f9                   stc      
0000000140cb1f81  86e4                 xchg     ah, ah
0000000140cb1f83  762d                 jbe      0x140cb1fb2
0000000140cb1f85  90                   nop      
0000000140cb1f86  90                   nop      
0000000140cb1f87  6690                 nop      
0000000140cb1f89  81c047030c6a         add      eax, 0x6a0c0347
0000000140cb1f8f  6a8e                 push     -0x72
0000000140cb1f91  5b                   pop      rbx
0000000140cb1f92  c7c5fe9a7623         mov      ebp, 0x23769afe
0000000140cb1f98  5b                   pop      rbx
0000000140cb1f99  f6de                 neg      dh
0000000140cb1f9b  55                   push     rbp
0000000140cb1f9c  f6d9                 neg      cl
0000000140cb1f9e  83c51f               add      ebp, 0x1f
0000000140cb1fa1  83c7c8               add      edi, -0x38
0000000140cb1fa4  c7c340a21dde         mov      ebx, 0xde1da240
0000000140cb1faa  0f8c779c0100         jl       0x140ccbc27
0000000140cb1fb0  c7c776e2cf71         mov      edi, 0x71cfe276
0000000140cb1fb6  4a6bac1e2f488b45d8   imul     rbp, qword ptr [rsi + r11 + 0x458b482f], -0x28
0000000140cb1fbf  f7de                 neg      esi
0000000140cb1fc1  488b9f40020000       mov      rbx, qword ptr [rdi + 0x240]
0000000140cb1fc8  488bc8               mov      rcx, rax
0000000140cb1fcb  48c1e12b             shl      rcx, 0x2b
0000000140cb1fcf  48c1e815             shr      rax, 0x15
0000000140cb1fd3  480bc8               or       rcx, rax
0000000140cb1fd6  4863c6               movsxd   rax, esi
0000000140cb1fd9  4823c8               and      rcx, rax
0000000140cb1fdc  e82fa50900           call     0x140d4c510
0000000140cb1fe1  8bd0                 mov      edx, eax
0000000140cb1fe3  488bcb               mov      rcx, rbx
0000000140cb1fe6  e845e03701           call     0x142030030
0000000140cb1feb  4533c9               xor      r9d, r9d
0000000140cb1fee  4d8bc7               mov      r8, r15
0000000140cb1ff1  498bd6               mov      rdx, r14
0000000140cb1ff4  488bc8               mov      rcx, rax
0000000140cb1ff7  e8244ce200           call     0x141ad6c20
0000000140cb1ffc  488b9c2490000000     mov      rbx, qword ptr [rsp + 0x90]
0000000140cb2004  4883c450             add      rsp, 0x50
0000000140cb2008  415f                 pop      r15
0000000140cb200a  415e                 pop      r14
0000000140cb200c  5f                   pop      rdi
0000000140cb200d  5e                   pop      rsi
0000000140cb200e  5d                   pop      rbp
0000000140cb200f  c3                   ret      
