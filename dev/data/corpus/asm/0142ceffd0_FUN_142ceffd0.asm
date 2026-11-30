; 0x142ceffd0..0x142cf01b0 linear .pdata disassembly
0000000142ceffd0  4883ec18             sub      rsp, 0x18
0000000142ceffd4  488b4128             mov      rax, qword ptr [rcx + 0x28]
0000000142ceffd8  4863d2               movsxd   rdx, edx
0000000142ceffdb  0f293424             movaps   xmmword ptr [rsp], xmm6
0000000142ceffdf  4c8b04d0             mov      r8, qword ptr [rax + rdx*8]
0000000142ceffe3  498b4028             mov      rax, qword ptr [r8 + 0x28]
0000000142ceffe7  488b4838             mov      rcx, qword ptr [rax + 0x38]
0000000142ceffeb  498b4038             mov      rax, qword ptr [r8 + 0x38]
0000000142ceffef  0f1019               movups   xmm3, xmmword ptr [rcx]
0000000142cefff2  0f1010               movups   xmm2, xmmword ptr [rax]
0000000142cefff5  0f28eb               movaps   xmm5, xmm3
0000000142cefff8  498b4030             mov      rax, qword ptr [r8 + 0x30]
0000000142cefffc  0f28f2               movaps   xmm6, xmm2
0000000142ceffff  0fc6eb55             shufps   xmm5, xmm3, 0x55
0000000142cf0003  0f28c5               movaps   xmm0, xmm5
0000000142cf0006  0fc6f255             shufps   xmm6, xmm2, 0x55
0000000142cf000a  0fc2c600             cmpeqps  xmm0, xmm6
0000000142cf000e  488b4838             mov      rcx, qword ptr [rax + 0x38]
0000000142cf0012  0f50c0               movmskps eax, xmm0
0000000142cf0015  0f1021               movups   xmm4, xmmword ptr [rcx]
0000000142cf0018  83f80f               cmp      eax, 0xf
0000000142cf001b  0f94c0               sete     al
0000000142cf001e  0fb6d0               movzx    edx, al
0000000142cf0021  84c0                 test     al, al
0000000142cf0023  7417                 je       0x142cf003c
0000000142cf0025  0f28ca               movaps   xmm1, xmm2
0000000142cf0028  0f28c3               movaps   xmm0, xmm3
0000000142cf002b  0fc6ca00             shufps   xmm1, xmm2, 0
0000000142cf002f  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cf0033  0fc2c801             cmpltps  xmm1, xmm0
0000000142cf0037  0f50c1               movmskps eax, xmm1
0000000142cf003a  eb0a                 jmp      0x142cf0046
0000000142cf003c  0f28c5               movaps   xmm0, xmm5
0000000142cf003f  0fc2c601             cmpltps  xmm0, xmm6
0000000142cf0043  0f50c0               movmskps eax, xmm0
0000000142cf0046  83f80f               cmp      eax, 0xf
0000000142cf0049  0f94c0               sete     al
0000000142cf004c  84c0                 test     al, al
0000000142cf004e  744a                 je       0x142cf009a
0000000142cf0050  0f28cc               movaps   xmm1, xmm4
0000000142cf0053  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142cf0057  0f28c1               movaps   xmm0, xmm1
0000000142cf005a  0fc2c600             cmpeqps  xmm0, xmm6
0000000142cf005e  0f50c0               movmskps eax, xmm0
0000000142cf0061  83f80f               cmp      eax, 0xf
0000000142cf0064  7517                 jne      0x142cf007d
0000000142cf0066  0f28c2               movaps   xmm0, xmm2
0000000142cf0069  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cf006d  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cf0071  0fc2c401             cmpltps  xmm0, xmm4
0000000142cf0075  0f50c0               movmskps eax, xmm0
0000000142cf0078  83f80f               cmp      eax, 0xf
0000000142cf007b  eb0a                 jmp      0x142cf0087
0000000142cf007d  0fc2ce01             cmpltps  xmm1, xmm6
0000000142cf0081  0f50c9               movmskps ecx, xmm1
0000000142cf0084  83f90f               cmp      ecx, 0xf
0000000142cf0087  0f94c0               sete     al
0000000142cf008a  84c0                 test     al, al
0000000142cf008c  740c                 je       0x142cf009a
0000000142cf008e  498bc0               mov      rax, r8
0000000142cf0091  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142cf0095  4883c418             add      rsp, 0x18
0000000142cf0099  c3                   ret      
0000000142cf009a  84d2                 test     dl, dl
0000000142cf009c  7411                 je       0x142cf00af
0000000142cf009e  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf00a2  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf00a6  0fc2d301             cmpltps  xmm2, xmm3
0000000142cf00aa  0f50c2               movmskps eax, xmm2
0000000142cf00ad  eb07                 jmp      0x142cf00b6
0000000142cf00af  0fc2ee01             cmpltps  xmm5, xmm6
0000000142cf00b3  0f50c5               movmskps eax, xmm5
0000000142cf00b6  83f80f               cmp      eax, 0xf
0000000142cf00b9  498bd0               mov      rdx, r8
0000000142cf00bc  0f94c0               sete     al
0000000142cf00bf  84c0                 test     al, al
0000000142cf00c1  747d                 je       0x142cf0140
0000000142cf00c3  0f1f4000             nop      dword ptr [rax]
0000000142cf00c7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cf00d0  488b4a30             mov      rcx, qword ptr [rdx + 0x30]
0000000142cf00d4  488b4138             mov      rax, qword ptr [rcx + 0x38]
0000000142cf00d8  0f1018               movups   xmm3, xmmword ptr [rax]
0000000142cf00db  488b4238             mov      rax, qword ptr [rdx + 0x38]
0000000142cf00df  0f28d3               movaps   xmm2, xmm3
0000000142cf00e2  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142cf00e6  0f28c2               movaps   xmm0, xmm2
0000000142cf00e9  0f1008               movups   xmm1, xmmword ptr [rax]
0000000142cf00ec  0f28e1               movaps   xmm4, xmm1
0000000142cf00ef  0fc6e155             shufps   xmm4, xmm1, 0x55
0000000142cf00f3  0fc2c400             cmpeqps  xmm0, xmm4
0000000142cf00f7  0f50c0               movmskps eax, xmm0
0000000142cf00fa  83f80f               cmp      eax, 0xf
0000000142cf00fd  7511                 jne      0x142cf0110
0000000142cf00ff  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf0103  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cf0107  0fc2cb01             cmpltps  xmm1, xmm3
0000000142cf010b  0f50c1               movmskps eax, xmm1
0000000142cf010e  eb07                 jmp      0x142cf0117
0000000142cf0110  0fc2d401             cmpltps  xmm2, xmm4
0000000142cf0114  0f50c2               movmskps eax, xmm2
0000000142cf0117  83f80f               cmp      eax, 0xf
0000000142cf011a  0f94c0               sete     al
0000000142cf011d  84c0                 test     al, al
0000000142cf011f  0f857f000000         jne      0x142cf01a4
0000000142cf0125  488bd1               mov      rdx, rcx
0000000142cf0128  493bc8               cmp      rcx, r8
0000000142cf012b  75a3                 jne      0x142cf00d0
0000000142cf012d  33c0                 xor      eax, eax
0000000142cf012f  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142cf0133  4883c418             add      rsp, 0x18
0000000142cf0137  c3                   ret      
0000000142cf0138  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cf0140  488b4a28             mov      rcx, qword ptr [rdx + 0x28]
0000000142cf0144  488b4138             mov      rax, qword ptr [rcx + 0x38]
0000000142cf0148  0f1018               movups   xmm3, xmmword ptr [rax]
0000000142cf014b  488b4238             mov      rax, qword ptr [rdx + 0x38]
0000000142cf014f  0f28d3               movaps   xmm2, xmm3
0000000142cf0152  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142cf0156  0f28c2               movaps   xmm0, xmm2
0000000142cf0159  0f1008               movups   xmm1, xmmword ptr [rax]
0000000142cf015c  0f28e1               movaps   xmm4, xmm1
0000000142cf015f  0fc6e155             shufps   xmm4, xmm1, 0x55
0000000142cf0163  0fc2c400             cmpeqps  xmm0, xmm4
0000000142cf0167  0f50c0               movmskps eax, xmm0
0000000142cf016a  83f80f               cmp      eax, 0xf
0000000142cf016d  7511                 jne      0x142cf0180
0000000142cf016f  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf0173  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cf0177  0fc2cb01             cmpltps  xmm1, xmm3
0000000142cf017b  0f50c1               movmskps eax, xmm1
0000000142cf017e  eb07                 jmp      0x142cf0187
0000000142cf0180  0fc2d401             cmpltps  xmm2, xmm4
0000000142cf0184  0f50c2               movmskps eax, xmm2
0000000142cf0187  83f80f               cmp      eax, 0xf
0000000142cf018a  0f94c0               sete     al
0000000142cf018d  84c0                 test     al, al
0000000142cf018f  7513                 jne      0x142cf01a4
0000000142cf0191  488bd1               mov      rdx, rcx
0000000142cf0194  493bc8               cmp      rcx, r8
0000000142cf0197  75a7                 jne      0x142cf0140
0000000142cf0199  33c0                 xor      eax, eax
0000000142cf019b  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142cf019f  4883c418             add      rsp, 0x18
0000000142cf01a3  c3                   ret      
0000000142cf01a4  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142cf01a8  488bc2               mov      rax, rdx
0000000142cf01ab  4883c418             add      rsp, 0x18
0000000142cf01af  c3                   ret      
