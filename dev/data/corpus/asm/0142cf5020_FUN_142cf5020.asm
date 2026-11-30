; 0x142cf5020..0x142cf53c5 linear .pdata disassembly
0000000142cf5020  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf5025  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cf502a  57                   push     rdi
0000000142cf502b  4883ec60             sub      rsp, 0x60
0000000142cf502f  488bd9               mov      rbx, rcx
0000000142cf5032  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000142cf5037  4863894c040000       movsxd   rcx, dword ptr [rcx + 0x44c]
0000000142cf503e  498bf0               mov      rsi, r8
0000000142cf5041  410f1039             movups   xmm7, xmmword ptr [r9]
0000000142cf5045  488bfa               mov      rdi, rdx
0000000142cf5048  41c70000000000       mov      dword ptr [r8], 0
0000000142cf504f  85c9                 test     ecx, ecx
0000000142cf5051  7508                 jne      0x142cf505b
0000000142cf5053  0f113a               movups   xmmword ptr [rdx], xmm7
0000000142cf5056  e952030000           jmp      0x142cf53ad
0000000142cf505b  488b842490000000     mov      rax, qword ptr [rsp + 0x90]
0000000142cf5063  4c8d8340040000       lea      r8, [rbx + 0x440]
0000000142cf506a  0f282d8ff92800       movaps   xmm5, xmmword ptr [rip + 0x28f98f]
0000000142cf5071  4533db               xor      r11d, r11d
0000000142cf5074  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000142cf5079  4c8bd1               mov      r10, rcx
0000000142cf507c  440f29442430         movaps   xmmword ptr [rsp + 0x30], xmm8
0000000142cf5082  440f280596818f00     movaps   xmm8, xmmword ptr [rip + 0x8f8196]
0000000142cf508a  440f294c2420         movaps   xmmword ptr [rsp + 0x20], xmm9
0000000142cf5090  66440f6f0d575a2800   movdqa   xmm9, xmmword ptr [rip + 0x285a57]
0000000142cf5099  440f29542410         movaps   xmmword ptr [rsp + 0x10], xmm10
0000000142cf509f  66440f6f15f8c62800   movdqa   xmm10, xmmword ptr [rip + 0x28c6f8]
0000000142cf50a8  440f291c24           movaps   xmmword ptr [rsp], xmm11
0000000142cf50ad  440f1018             movups   xmm11, xmmword ptr [rax]
0000000142cf50b1  0f1f4000             nop      dword ptr [rax]
0000000142cf50b5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf50c0  4533c9               xor      r9d, r9d
0000000142cf50c3  0f28f5               movaps   xmm6, xmm5
0000000142cf50c6  4983fa04             cmp      r10, 4
0000000142cf50ca  0f8cf3010000         jl       0x142cf52c3
0000000142cf50d0  498d4afc             lea      rcx, [r10 - 4]
0000000142cf50d4  33d2                 xor      edx, edx
0000000142cf50d6  48c1e902             shr      rcx, 2
0000000142cf50da  48ffc1               inc      rcx
0000000142cf50dd  4c8d0c8d00000000     lea      r9, [rcx*4]
0000000142cf50e5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf50f0  498b00               mov      rax, qword ptr [r8]
0000000142cf50f3  0f101c10             movups   xmm3, xmmword ptr [rax + rdx]
0000000142cf50f7  0f28d3               movaps   xmm2, xmm3
0000000142cf50fa  0f59d7               mulps    xmm2, xmm7
0000000142cf50fd  0f28ca               movaps   xmm1, xmm2
0000000142cf5100  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf5104  f30f58d1             addss    xmm2, xmm1
0000000142cf5108  0f28c1               movaps   xmm0, xmm1
0000000142cf510b  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf510f  0f104c1020           movups   xmm1, xmmword ptr [rax + rdx + 0x20]
0000000142cf5114  f30f58d0             addss    xmm2, xmm0
0000000142cf5118  0f28c3               movaps   xmm0, xmm3
0000000142cf511b  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142cf511f  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf5123  0f5cd0               subps    xmm2, xmm0
0000000142cf5126  410f58d0             addps    xmm2, xmm8
0000000142cf512a  410f57d2             xorps    xmm2, xmm10
0000000142cf512e  0f58d1               addps    xmm2, xmm1
0000000142cf5131  0f5d541010           minps    xmm2, xmmword ptr [rax + rdx + 0x10]
0000000142cf5136  0f5fea               maxps    xmm5, xmm2
0000000142cf5139  0f116c1020           movups   xmmword ptr [rax + rdx + 0x20], xmm5
0000000142cf513e  0f5ce9               subps    xmm5, xmm1
0000000142cf5141  498b00               mov      rax, qword ptr [r8]
0000000142cf5144  0f28e5               movaps   xmm4, xmm5
0000000142cf5147  410f54e9             andps    xmm5, xmm9
0000000142cf514b  0f59e3               mulps    xmm4, xmm3
0000000142cf514e  0f105c1040           movups   xmm3, xmmword ptr [rax + rdx + 0x40]
0000000142cf5153  0f5ff5               maxps    xmm6, xmm5
0000000142cf5156  0f58e7               addps    xmm4, xmm7
0000000142cf5159  0f28d4               movaps   xmm2, xmm4
0000000142cf515c  0f59d3               mulps    xmm2, xmm3
0000000142cf515f  0f28ca               movaps   xmm1, xmm2
0000000142cf5162  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf5166  f30f58d1             addss    xmm2, xmm1
0000000142cf516a  0f28c1               movaps   xmm0, xmm1
0000000142cf516d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5171  0f104c1060           movups   xmm1, xmmword ptr [rax + rdx + 0x60]
0000000142cf5176  f30f58d0             addss    xmm2, xmm0
0000000142cf517a  0f28c3               movaps   xmm0, xmm3
0000000142cf517d  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142cf5181  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf5185  0f5cd0               subps    xmm2, xmm0
0000000142cf5188  0f280571f82800       movaps   xmm0, xmmword ptr [rip + 0x28f871]
0000000142cf518f  410f58d0             addps    xmm2, xmm8
0000000142cf5193  410f57d2             xorps    xmm2, xmm10
0000000142cf5197  0f58d1               addps    xmm2, xmm1
0000000142cf519a  0f5d541050           minps    xmm2, xmmword ptr [rax + rdx + 0x50]
0000000142cf519f  0f5fc2               maxps    xmm0, xmm2
0000000142cf51a2  0f11441060           movups   xmmword ptr [rax + rdx + 0x60], xmm0
0000000142cf51a7  0f5cc1               subps    xmm0, xmm1
0000000142cf51aa  498b00               mov      rax, qword ptr [r8]
0000000142cf51ad  0f28e8               movaps   xmm5, xmm0
0000000142cf51b0  410f54c1             andps    xmm0, xmm9
0000000142cf51b4  0f5ff0               maxps    xmm6, xmm0
0000000142cf51b7  0f59eb               mulps    xmm5, xmm3
0000000142cf51ba  0f109c1080000000     movups   xmm3, xmmword ptr [rax + rdx + 0x80]
0000000142cf51c2  0f58ec               addps    xmm5, xmm4
0000000142cf51c5  0f28d5               movaps   xmm2, xmm5
0000000142cf51c8  0f59d3               mulps    xmm2, xmm3
0000000142cf51cb  0f28ca               movaps   xmm1, xmm2
0000000142cf51ce  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf51d2  f30f58d1             addss    xmm2, xmm1
0000000142cf51d6  0f28c1               movaps   xmm0, xmm1
0000000142cf51d9  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf51dd  0f108c10a0000000     movups   xmm1, xmmword ptr [rax + rdx + 0xa0]
0000000142cf51e5  f30f58d0             addss    xmm2, xmm0
0000000142cf51e9  0f28c3               movaps   xmm0, xmm3
0000000142cf51ec  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142cf51f0  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf51f4  0f5cd0               subps    xmm2, xmm0
0000000142cf51f7  0f280502f82800       movaps   xmm0, xmmword ptr [rip + 0x28f802]
0000000142cf51fe  410f58d0             addps    xmm2, xmm8
0000000142cf5202  410f57d2             xorps    xmm2, xmm10
0000000142cf5206  0f58d1               addps    xmm2, xmm1
0000000142cf5209  0f5d941090000000     minps    xmm2, xmmword ptr [rax + rdx + 0x90]
0000000142cf5211  0f5fc2               maxps    xmm0, xmm2
0000000142cf5214  0f118410a0000000     movups   xmmword ptr [rax + rdx + 0xa0], xmm0
0000000142cf521c  0f5cc1               subps    xmm0, xmm1
0000000142cf521f  0f28e0               movaps   xmm4, xmm0
0000000142cf5222  0f59e3               mulps    xmm4, xmm3
0000000142cf5225  0f58e5               addps    xmm4, xmm5
0000000142cf5228  498b00               mov      rax, qword ptr [r8]
0000000142cf522b  410f54c1             andps    xmm0, xmm9
0000000142cf522f  0f5ff0               maxps    xmm6, xmm0
0000000142cf5232  0f109c10c0000000     movups   xmm3, xmmword ptr [rax + rdx + 0xc0]
0000000142cf523a  0f28d4               movaps   xmm2, xmm4
0000000142cf523d  0f59d3               mulps    xmm2, xmm3
0000000142cf5240  0f28ca               movaps   xmm1, xmm2
0000000142cf5243  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf5247  f30f58d1             addss    xmm2, xmm1
0000000142cf524b  0f28c1               movaps   xmm0, xmm1
0000000142cf524e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5252  0f108c10e0000000     movups   xmm1, xmmword ptr [rax + rdx + 0xe0]
0000000142cf525a  f30f58d0             addss    xmm2, xmm0
0000000142cf525e  0f28c3               movaps   xmm0, xmm3
0000000142cf5261  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142cf5265  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf5269  0f5cd0               subps    xmm2, xmm0
0000000142cf526c  0f28058df72800       movaps   xmm0, xmmword ptr [rip + 0x28f78d]
0000000142cf5273  410f58d0             addps    xmm2, xmm8
0000000142cf5277  410f57d2             xorps    xmm2, xmm10
0000000142cf527b  0f58d1               addps    xmm2, xmm1
0000000142cf527e  0f5d9410d0000000     minps    xmm2, xmmword ptr [rax + rdx + 0xd0]
0000000142cf5286  0f5fc2               maxps    xmm0, xmm2
0000000142cf5289  0f118410e0000000     movups   xmmword ptr [rax + rdx + 0xe0], xmm0
0000000142cf5291  0f5cc1               subps    xmm0, xmm1
0000000142cf5294  0f282d65f72800       movaps   xmm5, xmmword ptr [rip + 0x28f765]
0000000142cf529b  4881c200010000       add      rdx, 0x100
0000000142cf52a2  0f28f8               movaps   xmm7, xmm0
0000000142cf52a5  410f54c1             andps    xmm0, xmm9
0000000142cf52a9  0f59fb               mulps    xmm7, xmm3
0000000142cf52ac  0f5ff0               maxps    xmm6, xmm0
0000000142cf52af  0f58fc               addps    xmm7, xmm4
0000000142cf52b2  4883e901             sub      rcx, 1
0000000142cf52b6  0f8534feffff         jne      0x142cf50f0
0000000142cf52bc  4c8d8340040000       lea      r8, [rbx + 0x440]
0000000142cf52c3  4d3bca               cmp      r9, r10
0000000142cf52c6  0f8d84000000         jge      0x142cf5350
0000000142cf52cc  498bc9               mov      rcx, r9
0000000142cf52cf  498bd2               mov      rdx, r10
0000000142cf52d2  48c1e106             shl      rcx, 6
0000000142cf52d6  492bd1               sub      rdx, r9
0000000142cf52d9  498b00               mov      rax, qword ptr [r8]
0000000142cf52dc  0f101c01             movups   xmm3, xmmword ptr [rcx + rax]
0000000142cf52e0  0f28d3               movaps   xmm2, xmm3
0000000142cf52e3  0f59d7               mulps    xmm2, xmm7
0000000142cf52e6  0f28ca               movaps   xmm1, xmm2
0000000142cf52e9  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf52ed  f30f58d1             addss    xmm2, xmm1
0000000142cf52f1  0f28c1               movaps   xmm0, xmm1
0000000142cf52f4  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf52f8  0f104c0120           movups   xmm1, xmmword ptr [rcx + rax + 0x20]
0000000142cf52fd  f30f58d0             addss    xmm2, xmm0
0000000142cf5301  0f28c3               movaps   xmm0, xmm3
0000000142cf5304  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142cf5308  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf530c  0f5cd0               subps    xmm2, xmm0
0000000142cf530f  410f58d0             addps    xmm2, xmm8
0000000142cf5313  410f57d2             xorps    xmm2, xmm10
0000000142cf5317  0f58d1               addps    xmm2, xmm1
0000000142cf531a  0f5d540110           minps    xmm2, xmmword ptr [rcx + rax + 0x10]
0000000142cf531f  0f5fea               maxps    xmm5, xmm2
0000000142cf5322  0f116c0120           movups   xmmword ptr [rcx + rax + 0x20], xmm5
0000000142cf5327  0f5ce9               subps    xmm5, xmm1
0000000142cf532a  4883c140             add      rcx, 0x40
0000000142cf532e  0f28c5               movaps   xmm0, xmm5
0000000142cf5331  0f59c3               mulps    xmm0, xmm3
0000000142cf5334  0f58f8               addps    xmm7, xmm0
0000000142cf5337  410f28c1             movaps   xmm0, xmm9
0000000142cf533b  0f54c5               andps    xmm0, xmm5
0000000142cf533e  0f282dbbf62800       movaps   xmm5, xmmword ptr [rip + 0x28f6bb]
0000000142cf5345  0f5ff0               maxps    xmm6, xmm0
0000000142cf5348  4883ea01             sub      rdx, 1
0000000142cf534c  758b                 jne      0x142cf52d9
0000000142cf534e  eb07                 jmp      0x142cf5357
0000000142cf5350  4c8d8340040000       lea      r8, [rbx + 0x440]
0000000142cf5357  410fc2f301           cmpltps  xmm6, xmm11
0000000142cf535c  0f50c6               movmskps eax, xmm6
0000000142cf535f  83f80f               cmp      eax, 0xf
0000000142cf5362  7410                 je       0x142cf5374
0000000142cf5364  41ffc3               inc      r11d
0000000142cf5367  4181fbc8000000       cmp      r11d, 0xc8
0000000142cf536e  0f8c4cfdffff         jl       0x142cf50c0
0000000142cf5374  44391d35cb5a01       cmp      dword ptr [rip + 0x15acb35], r11d
0000000142cf537b  418bcb               mov      ecx, r11d
0000000142cf537e  440f281c24           movaps   xmm11, xmmword ptr [rsp]
0000000142cf5383  0f4f0d26cb5a01       cmovg    ecx, dword ptr [rip + 0x15acb26]
0000000142cf538a  440f28542410         movaps   xmm10, xmmword ptr [rsp + 0x10]
0000000142cf5390  440f284c2420         movaps   xmm9, xmmword ptr [rsp + 0x20]
0000000142cf5396  440f28442430         movaps   xmm8, xmmword ptr [rsp + 0x30]
0000000142cf539c  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000142cf53a1  890d09cb5a01         mov      dword ptr [rip + 0x15acb09], ecx
0000000142cf53a7  44891e               mov      dword ptr [rsi], r11d
0000000142cf53aa  0f113f               movups   xmmword ptr [rdi], xmm7
0000000142cf53ad  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142cf53b2  488bc7               mov      rax, rdi
0000000142cf53b5  488b742478           mov      rsi, qword ptr [rsp + 0x78]
0000000142cf53ba  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000142cf53bf  4883c460             add      rsp, 0x60
0000000142cf53c3  5f                   pop      rdi
0000000142cf53c4  c3                   ret      
