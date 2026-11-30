; 0x142cd0540..0x142cd0ad4 linear .pdata disassembly
0000000142cd0540  488bc4               mov      rax, rsp
0000000142cd0543  55                   push     rbp
0000000142cd0544  53                   push     rbx
0000000142cd0545  56                   push     rsi
0000000142cd0546  57                   push     rdi
0000000142cd0547  4155                 push     r13
0000000142cd0549  4156                 push     r14
0000000142cd054b  4157                 push     r15
0000000142cd054d  488da888feffff       lea      rbp, [rax - 0x178]
0000000142cd0554  4881ec40020000       sub      rsp, 0x240
0000000142cd055b  440f294898           movaps   xmmword ptr [rax - 0x68], xmm9
0000000142cd0560  440f295088           movaps   xmmword ptr [rax - 0x78], xmm10
0000000142cd0565  440f299878ffffff     movaps   xmmword ptr [rax - 0x88], xmm11
0000000142cd056d  440f29a068ffffff     movaps   xmmword ptr [rax - 0x98], xmm12
0000000142cd0575  488b05c459df00       mov      rax, qword ptr [rip + 0xdf59c4]
0000000142cd057c  4833c4               xor      rax, rsp
0000000142cd057f  488985d0000000       mov      qword ptr [rbp + 0xd0], rax
0000000142cd0586  448bada0010000       mov      r13d, dword ptr [rbp + 0x1a0]
0000000142cd058d  498bf1               mov      rsi, r9
0000000142cd0590  448bbda8010000       mov      r15d, dword ptr [rbp + 0x1a8]
0000000142cd0597  4d8bd0               mov      r10, r8
0000000142cd059a  488bfa               mov      rdi, rdx
0000000142cd059d  4c8bf1               mov      r14, rcx
0000000142cd05a0  4585ed               test     r13d, r13d
0000000142cd05a3  0f88f0040000         js       0x142cd0a99
0000000142cd05a9  443929               cmp      dword ptr [rcx], r13d
0000000142cd05ac  0f8ee7040000         jle      0x142cd0a99
0000000142cd05b2  4585ff               test     r15d, r15d
0000000142cd05b5  0f88de040000         js       0x142cd0a99
0000000142cd05bb  448b5904             mov      r11d, dword ptr [rcx + 4]
0000000142cd05bf  453bdf               cmp      r11d, r15d
0000000142cd05c2  0f8ed1040000         jle      0x142cd0a99
0000000142cd05c8  498b5e38             mov      rbx, qword ptr [r14 + 0x38]
0000000142cd05cc  418bcb               mov      ecx, r11d
0000000142cd05cf  410fafcd             imul     ecx, r13d
0000000142cd05d3  428d0439             lea      eax, [rcx + r15]
0000000142cd05d7  4863d0               movsxd   rdx, eax
0000000142cd05da  4c8b0cd3             mov      r9, qword ptr [rbx + rdx*8]
0000000142cd05de  4c894c2420           mov      qword ptr [rsp + 0x20], r9
0000000142cd05e3  49c1e938             shr      r9, 0x38
0000000142cd05e7  4183f904             cmp      r9d, 4
0000000142cd05eb  0f84a8040000         je       0x142cd0a99
0000000142cd05f1  f3410f104608         movss    xmm0, dword ptr [r14 + 8]
0000000142cd05f7  458d4701             lea      r8d, [r15 + 1]
0000000142cd05fb  f30f101cd3           movss    xmm3, dword ptr [rbx + rdx*8]
0000000142cd0600  418d0408             lea      eax, [r8 + rcx]
0000000142cd0604  0f29b42430020000     movaps   xmmword ptr [rsp + 0x230], xmm6
0000000142cd060c  418d5501             lea      edx, [r13 + 1]
0000000142cd0610  0f29bc2420020000     movaps   xmmword ptr [rsp + 0x220], xmm7
0000000142cd0618  0f57e4               xorps    xmm4, xmm4
0000000142cd061b  4863c8               movsxd   rcx, eax
0000000142cd061e  0f57ff               xorps    xmm7, xmm7
0000000142cd0621  f3410f2afd           cvtsi2ss xmm7, r13d
0000000142cd0626  c744245c00000000     mov      dword ptr [rsp + 0x5c], 0
0000000142cd062e  c744243c00000000     mov      dword ptr [rsp + 0x3c], 0
0000000142cd0636  c744246c00000000     mov      dword ptr [rsp + 0x6c], 0
0000000142cd063e  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142cd0646  f30f102ccb           movss    xmm5, dword ptr [rbx + rcx*8]
0000000142cd064b  440f284c2430         movaps   xmm9, xmmword ptr [rsp + 0x30]
0000000142cd0651  440f28542450         movaps   xmm10, xmmword ptr [rsp + 0x50]
0000000142cd0657  440f28642440         movaps   xmm12, xmmword ptr [rsp + 0x40]
0000000142cd065d  440f285c2460         movaps   xmm11, xmmword ptr [rsp + 0x60]
0000000142cd0663  f30f59f8             mulss    xmm7, xmm0
0000000142cd0667  410fafd3             imul     edx, r11d
0000000142cd066b  f3410f2ae7           cvtsi2ss xmm4, r15d
0000000142cd0670  f3440f10d7           movss    xmm10, xmm7
0000000142cd0675  f3440f10df           movss    xmm11, xmm7
0000000142cd067a  f30f59e0             mulss    xmm4, xmm0
0000000142cd067e  0f28d7               movaps   xmm2, xmm7
0000000142cd0681  428d043a             lea      eax, [rdx + r15]
0000000142cd0685  0f28bc2420020000     movaps   xmm7, xmmword ptr [rsp + 0x220]
0000000142cd068d  f30f58d0             addss    xmm2, xmm0
0000000142cd0691  4863c8               movsxd   rcx, eax
0000000142cd0694  428d0402             lea      eax, [rdx + r8]
0000000142cd0698  450fc6d2e1           shufps   xmm10, xmm10, 0xe1
0000000142cd069d  0f28f4               movaps   xmm6, xmm4
0000000142cd06a0  f30f58f0             addss    xmm6, xmm0
0000000142cd06a4  450fc6dbe1           shufps   xmm11, xmm11, 0xe1
0000000142cd06a9  f3440f10d4           movss    xmm10, xmm4
0000000142cd06ae  f30f1004cb           movss    xmm0, dword ptr [rbx + rcx*8]
0000000142cd06b3  f3440f10ca           movss    xmm9, xmm2
0000000142cd06b8  f3440f10e2           movss    xmm12, xmm2
0000000142cd06bd  450fc6c9e1           shufps   xmm9, xmm9, 0xe1
0000000142cd06c2  450fc6e4e1           shufps   xmm12, xmm12, 0xe1
0000000142cd06c7  f3440f10cc           movss    xmm9, xmm4
0000000142cd06cc  f3440f10e6           movss    xmm12, xmm6
0000000142cd06d1  4863c8               movsxd   rcx, eax
0000000142cd06d4  f3440f10de           movss    xmm11, xmm6
0000000142cd06d9  450fc6c9c6           shufps   xmm9, xmm9, 0xc6
0000000142cd06de  0f28b42430020000     movaps   xmm6, xmmword ptr [rsp + 0x230]
0000000142cd06e6  f3440f10c8           movss    xmm9, xmm0
0000000142cd06eb  450fc6d2c6           shufps   xmm10, xmm10, 0xc6
0000000142cd06f0  f30f100ccb           movss    xmm1, dword ptr [rbx + rcx*8]
0000000142cd06f5  f3440f10d3           movss    xmm10, xmm3
0000000142cd06fa  450fc6e4c6           shufps   xmm12, xmm12, 0xc6
0000000142cd06ff  f3440f10e1           movss    xmm12, xmm1
0000000142cd0704  450fc6dbc6           shufps   xmm11, xmm11, 0xc6
0000000142cd0709  0f104e10             movups   xmm1, xmmword ptr [rsi + 0x10]
0000000142cd070d  f3440f10dd           movss    xmm11, xmm5
0000000142cd0712  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cd0717  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142cd071c  410f28c1             movaps   xmm0, xmm9
0000000142cd0720  450fc6e4c9           shufps   xmm12, xmm12, 0xc9
0000000142cd0725  410f28d2             movaps   xmm2, xmm10
0000000142cd0729  410f5dc4             minps    xmm0, xmm12
0000000142cd072d  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
0000000142cd0732  410f28da             movaps   xmm3, xmm10
0000000142cd0736  410f5dd3             minps    xmm2, xmm11
0000000142cd073a  410f5fdb             maxps    xmm3, xmm11
0000000142cd073e  0f5dd0               minps    xmm2, xmm0
0000000142cd0741  410f28c1             movaps   xmm0, xmm9
0000000142cd0745  0f5c5640             subps    xmm2, xmmword ptr [rsi + 0x40]
0000000142cd0749  410f5fc4             maxps    xmm0, xmm12
0000000142cd074d  0f5cca               subps    xmm1, xmm2
0000000142cd0750  0f5fd8               maxps    xmm3, xmm0
0000000142cd0753  0f585e40             addps    xmm3, xmmword ptr [rsi + 0x40]
0000000142cd0757  0f28c3               movaps   xmm0, xmm3
0000000142cd075a  0f5c06               subps    xmm0, xmmword ptr [rsi]
0000000142cd075d  0f56c8               orps     xmm1, xmm0
0000000142cd0760  0f50c1               movmskps eax, xmm1
0000000142cd0763  a807                 test     al, 7
0000000142cd0765  0f852e030000         jne      0x142cd0a99
0000000142cd076b  0f104630             movups   xmm0, xmmword ptr [rsi + 0x30]
0000000142cd076f  0f28cb               movaps   xmm1, xmm3
0000000142cd0772  0f5cca               subps    xmm1, xmm2
0000000142cd0775  0f58da               addps    xmm3, xmm2
0000000142cd0778  410f1012             movups   xmm2, xmmword ptr [r10]
0000000142cd077c  0f590d5d3d2b00       mulps    xmm1, xmmword ptr [rip + 0x2b3d5d]
0000000142cd0783  0f591d563d2b00       mulps    xmm3, xmmword ptr [rip + 0x2b3d56]
0000000142cd078a  0f5cd3               subps    xmm2, xmm3
0000000142cd078d  0f28d8               movaps   xmm3, xmm0
0000000142cd0790  0fc6d8c9             shufps   xmm3, xmm0, 0xc9
0000000142cd0794  0f59d9               mulps    xmm3, xmm1
0000000142cd0797  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd079b  0f59c8               mulps    xmm1, xmm0
0000000142cd079e  0f104620             movups   xmm0, xmmword ptr [rsi + 0x20]
0000000142cd07a2  0f58d9               addps    xmm3, xmm1
0000000142cd07a5  0f28c8               movaps   xmm1, xmm0
0000000142cd07a8  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cd07ac  0f59ca               mulps    xmm1, xmm2
0000000142cd07af  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cd07b3  0f59d0               mulps    xmm2, xmm0
0000000142cd07b6  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd07ba  0f5cca               subps    xmm1, xmm2
0000000142cd07bd  0f28153c422b00       movaps   xmm2, xmmword ptr [rip + 0x2b423c]
0000000142cd07c4  0f28c2               movaps   xmm0, xmm2
0000000142cd07c7  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd07cb  0f540d1ea32a00       andps    xmm1, xmmword ptr [rip + 0x2aa31e]
0000000142cd07d2  0f5ccb               subps    xmm1, xmm3
0000000142cd07d5  0fc2c101             cmpltps  xmm0, xmm1
0000000142cd07d9  0f50c0               movmskps eax, xmm0
0000000142cd07dc  a807                 test     al, 7
0000000142cd07de  0f85b5020000         jne      0x142cd0a99
0000000142cd07e4  410f1002             movups   xmm0, xmmword ptr [r10]
0000000142cd07e8  33d2                 xor      edx, edx
0000000142cd07ea  410f104a10           movups   xmm1, xmmword ptr [r10 + 0x10]
0000000142cd07ef  8bf2                 mov      esi, edx
0000000142cd07f1  0f294550             movaps   xmmword ptr [rbp + 0x50], xmm0
0000000142cd07f5  410f104220           movups   xmm0, xmmword ptr [r10 + 0x20]
0000000142cd07fa  0f294d60             movaps   xmmword ptr [rbp + 0x60], xmm1
0000000142cd07fe  410f104a30           movups   xmm1, xmmword ptr [r10 + 0x30]
0000000142cd0803  0f294570             movaps   xmmword ptr [rbp + 0x70], xmm0
0000000142cd0807  410f104240           movups   xmm0, xmmword ptr [r10 + 0x40]
0000000142cd080c  0f298d80000000       movaps   xmmword ptr [rbp + 0x80], xmm1
0000000142cd0813  410f104a50           movups   xmm1, xmmword ptr [r10 + 0x50]
0000000142cd0818  4c89a42498020000     mov      qword ptr [rsp + 0x298], r12
0000000142cd0820  4532e4               xor      r12b, r12b
0000000142cd0823  0f298590000000       movaps   xmmword ptr [rbp + 0x90], xmm0
0000000142cd082a  410f104260           movups   xmm0, xmmword ptr [r10 + 0x60]
0000000142cd082f  0f298da0000000       movaps   xmmword ptr [rbp + 0xa0], xmm1
0000000142cd0836  410f104a70           movups   xmm1, xmmword ptr [r10 + 0x70]
0000000142cd083b  0f2985b0000000       movaps   xmmword ptr [rbp + 0xb0], xmm0
0000000142cd0842  0f298dc0000000       movaps   xmmword ptr [rbp + 0xc0], xmm1
0000000142cd0849  4585c9               test     r9d, r9d
0000000142cd084c  7510                 jne      0x142cd085e
0000000142cd084e  418bcf               mov      ecx, r15d
0000000142cd0851  418bc5               mov      eax, r13d
0000000142cd0854  83e101               and      ecx, 1
0000000142cd0857  83e001               and      eax, 1
0000000142cd085a  3bc1                 cmp      eax, ecx
0000000142cd085c  eb04                 jmp      0x142cd0862
0000000142cd085e  4183f901             cmp      r9d, 1
0000000142cd0862  bbffffffff           mov      ebx, 0xffffffff
0000000142cd0867  66895538             mov      word ptr [rbp + 0x38], dx
0000000142cd086b  b8ffff0000           mov      eax, 0xffff
0000000142cd0870  88553a               mov      byte ptr [rbp + 0x3a], dl
0000000142cd0873  895540               mov      dword ptr [rbp + 0x40], edx
0000000142cd0876  4c8d4550             lea      r8, [rbp + 0x50]
0000000142cd087a  8955a4               mov      dword ptr [rbp - 0x5c], edx
0000000142cd087d  488d4dc0             lea      rcx, [rbp - 0x40]
0000000142cd0881  488955ac             mov      qword ptr [rbp - 0x54], rdx
0000000142cd0885  488d542470           lea      rdx, [rsp + 0x70]
0000000142cd088a  895d3c               mov      dword ptr [rbp + 0x3c], ebx
0000000142cd088d  895da0               mov      dword ptr [rbp - 0x60], ebx
0000000142cd0890  66895da8             mov      word ptr [rbp - 0x58], bx
0000000142cd0894  66894544             mov      word ptr [rbp + 0x44], ax
0000000142cd0898  48c74520ffffffff     mov      qword ptr [rbp + 0x20], 0xffffffffffffffff
0000000142cd08a0  48c74528ffffffff     mov      qword ptr [rbp + 0x28], 0xffffffffffffffff
0000000142cd08a8  0f2955f0             movaps   xmmword ptr [rbp - 0x10], xmm2
0000000142cd08ac  0f295500             movaps   xmmword ptr [rbp], xmm2
0000000142cd08b0  0f295510             movaps   xmmword ptr [rbp + 0x10], xmm2
0000000142cd08b4  48c74530ffffffff     mov      qword ptr [rbp + 0x30], 0xffffffffffffffff
0000000142cd08bc  440f2955c0           movaps   xmmword ptr [rbp - 0x40], xmm10
0000000142cd08c1  440f294dd0           movaps   xmmword ptr [rbp - 0x30], xmm9
0000000142cd08c6  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000142cd08cb  0f295580             movaps   xmmword ptr [rbp - 0x80], xmm2
0000000142cd08cf  0f295590             movaps   xmmword ptr [rbp - 0x70], xmm2
0000000142cd08d3  0f8518010000         jne      0x142cd09f1
0000000142cd08d9  440f2965e0           movaps   xmmword ptr [rbp - 0x20], xmm12
0000000142cd08de  e84ddbffff           call     0x142cce430
0000000142cd08e3  84c0                 test     al, al
0000000142cd08e5  743e                 je       0x142cd0925
0000000142cd08e7  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000142cd08ec  41b401               mov      r12b, 1
0000000142cd08ef  0f284d80             movaps   xmm1, xmmword ptr [rbp - 0x80]
0000000142cd08f3  0f285590             movaps   xmm2, xmmword ptr [rbp - 0x70]
0000000142cd08f7  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cd08fa  0f2845a0             movaps   xmm0, xmmword ptr [rbp - 0x60]
0000000142cd08fe  0f114f10             movups   xmmword ptr [rdi + 0x10], xmm1
0000000142cd0902  0f284db0             movaps   xmm1, xmmword ptr [rbp - 0x50]
0000000142cd0906  0f115720             movups   xmmword ptr [rdi + 0x20], xmm2
0000000142cd090a  0f114730             movups   xmmword ptr [rdi + 0x30], xmm0
0000000142cd090e  0f114f40             movups   xmmword ptr [rdi + 0x40], xmm1
0000000142cd0912  418b7604             mov      esi, dword ptr [r14 + 4]
0000000142cd0916  ffce                 dec      esi
0000000142cd0918  0f295570             movaps   xmmword ptr [rbp + 0x70], xmm2
0000000142cd091c  410faff5             imul     esi, r13d
0000000142cd0920  4103f7               add      esi, r15d
0000000142cd0923  03f6                 add      esi, esi
0000000142cd0925  440f2955c0           movaps   xmmword ptr [rbp - 0x40], xmm10
0000000142cd092a  0f2805cf402b00       movaps   xmm0, xmmword ptr [rip + 0x2b40cf]
0000000142cd0931  4c8d4550             lea      r8, [rbp + 0x50]
0000000142cd0935  33c9                 xor      ecx, ecx
0000000142cd0937  48c74530ffffffff     mov      qword ptr [rbp + 0x30], 0xffffffffffffffff
0000000142cd093f  894d40               mov      dword ptr [rbp + 0x40], ecx
0000000142cd0942  488d542470           lea      rdx, [rsp + 0x70]
0000000142cd0947  884d3a               mov      byte ptr [rbp + 0x3a], cl
0000000142cd094a  b8ffff0000           mov      eax, 0xffff
0000000142cd094f  66894d38             mov      word ptr [rbp + 0x38], cx
0000000142cd0953  894da4               mov      dword ptr [rbp - 0x5c], ecx
0000000142cd0956  48894dac             mov      qword ptr [rbp - 0x54], rcx
0000000142cd095a  488d4dc0             lea      rcx, [rbp - 0x40]
0000000142cd095e  66894544             mov      word ptr [rbp + 0x44], ax
0000000142cd0962  0f294510             movaps   xmmword ptr [rbp + 0x10], xmm0
0000000142cd0966  0f294500             movaps   xmmword ptr [rbp], xmm0
0000000142cd096a  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000142cd096e  48c74528ffffffff     mov      qword ptr [rbp + 0x28], 0xffffffffffffffff
0000000142cd0976  48c74520ffffffff     mov      qword ptr [rbp + 0x20], 0xffffffffffffffff
0000000142cd097e  895d3c               mov      dword ptr [rbp + 0x3c], ebx
0000000142cd0981  440f2965d0           movaps   xmmword ptr [rbp - 0x30], xmm12
0000000142cd0986  440f295de0           movaps   xmmword ptr [rbp - 0x20], xmm11
0000000142cd098b  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cd0990  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000142cd0994  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000142cd0998  895da0               mov      dword ptr [rbp - 0x60], ebx
0000000142cd099b  66895da8             mov      word ptr [rbp - 0x58], bx
0000000142cd099f  e88cdaffff           call     0x142cce430
0000000142cd09a4  84c0                 test     al, al
0000000142cd09a6  0f849b000000         je       0x142cd0a47
0000000142cd09ac  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000142cd09b1  41b401               mov      r12b, 1
0000000142cd09b4  0f284d80             movaps   xmm1, xmmword ptr [rbp - 0x80]
0000000142cd09b8  0f285590             movaps   xmm2, xmmword ptr [rbp - 0x70]
0000000142cd09bc  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cd09bf  0f2845a0             movaps   xmm0, xmmword ptr [rbp - 0x60]
0000000142cd09c3  0f114f10             movups   xmmword ptr [rdi + 0x10], xmm1
0000000142cd09c7  0f284db0             movaps   xmm1, xmmword ptr [rbp - 0x50]
0000000142cd09cb  0f115720             movups   xmmword ptr [rdi + 0x20], xmm2
0000000142cd09cf  0f114730             movups   xmmword ptr [rdi + 0x30], xmm0
0000000142cd09d3  0f114f40             movups   xmmword ptr [rdi + 0x40], xmm1
0000000142cd09d7  418b4604             mov      eax, dword ptr [r14 + 4]
0000000142cd09db  ffc8                 dec      eax
0000000142cd09dd  0f295570             movaps   xmmword ptr [rbp + 0x70], xmm2
0000000142cd09e1  410fafc5             imul     eax, r13d
0000000142cd09e5  4103c7               add      eax, r15d
0000000142cd09e8  8d344501000000       lea      esi, [rax*2 + 1]
0000000142cd09ef  eb5b                 jmp      0x142cd0a4c
0000000142cd09f1  440f295de0           movaps   xmmword ptr [rbp - 0x20], xmm11
0000000142cd09f6  e835daffff           call     0x142cce430
0000000142cd09fb  84c0                 test     al, al
0000000142cd09fd  743e                 je       0x142cd0a3d
0000000142cd09ff  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000142cd0a04  41b401               mov      r12b, 1
0000000142cd0a07  0f284d80             movaps   xmm1, xmmword ptr [rbp - 0x80]
0000000142cd0a0b  0f285590             movaps   xmm2, xmmword ptr [rbp - 0x70]
0000000142cd0a0f  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cd0a12  0f2845a0             movaps   xmm0, xmmword ptr [rbp - 0x60]
0000000142cd0a16  0f114f10             movups   xmmword ptr [rdi + 0x10], xmm1
0000000142cd0a1a  0f284db0             movaps   xmm1, xmmword ptr [rbp - 0x50]
0000000142cd0a1e  0f115720             movups   xmmword ptr [rdi + 0x20], xmm2
0000000142cd0a22  0f114730             movups   xmmword ptr [rdi + 0x30], xmm0
0000000142cd0a26  0f114f40             movups   xmmword ptr [rdi + 0x40], xmm1
0000000142cd0a2a  418b7604             mov      esi, dword ptr [r14 + 4]
0000000142cd0a2e  ffce                 dec      esi
0000000142cd0a30  0f295570             movaps   xmmword ptr [rbp + 0x70], xmm2
0000000142cd0a34  410faff5             imul     esi, r13d
0000000142cd0a38  4103f7               add      esi, r15d
0000000142cd0a3b  03f6                 add      esi, esi
0000000142cd0a3d  440f294dc0           movaps   xmmword ptr [rbp - 0x40], xmm9
0000000142cd0a42  e9e3feffff           jmp      0x142cd092a
0000000142cd0a47  4584e4               test     r12b, r12b
0000000142cd0a4a  7431                 je       0x142cd0a7d
0000000142cd0a4c  0fb7442424           movzx    eax, word ptr [rsp + 0x24]
0000000142cd0a51  66894734             mov      word ptr [rdi + 0x34], ax
0000000142cd0a55  897730               mov      dword ptr [rdi + 0x30], esi
0000000142cd0a58  498b4640             mov      rax, qword ptr [r14 + 0x40]
0000000142cd0a5c  4885c0               test     rax, rax
0000000142cd0a5f  740f                 je       0x142cd0a70
0000000142cd0a61  440fb6442426         movzx    r8d, byte ptr [rsp + 0x26]
0000000142cd0a67  8bd6                 mov      edx, esi
0000000142cd0a69  498bce               mov      rcx, r14
0000000142cd0a6c  ffd0                 call     rax
0000000142cd0a6e  eb05                 jmp      0x142cd0a75
0000000142cd0a70  410fb74630           movzx    eax, word ptr [r14 + 0x30]
0000000142cd0a75  66894736             mov      word ptr [rdi + 0x36], ax
0000000142cd0a79  66895f38             mov      word ptr [rdi + 0x38], bx
0000000142cd0a7d  410fb6c4             movzx    eax, r12b
0000000142cd0a81  c7474001000000       mov      dword ptr [rdi + 0x40], 1
0000000142cd0a88  4c8ba42498020000     mov      r12, qword ptr [rsp + 0x298]
0000000142cd0a90  c7473c00000000       mov      dword ptr [rdi + 0x3c], 0
0000000142cd0a97  eb02                 jmp      0x142cd0a9b
0000000142cd0a99  32c0                 xor      al, al
0000000142cd0a9b  488b8dd0000000       mov      rcx, qword ptr [rbp + 0xd0]
0000000142cd0aa2  4833cc               xor      rcx, rsp
0000000142cd0aa5  e896329fff           call     0x1426c3d40
0000000142cd0aaa  4c8d9c2440020000     lea      r11, [rsp + 0x240]
0000000142cd0ab2  450f284bd0           movaps   xmm9, xmmword ptr [r11 - 0x30]
0000000142cd0ab7  450f2853c0           movaps   xmm10, xmmword ptr [r11 - 0x40]
0000000142cd0abc  450f285bb0           movaps   xmm11, xmmword ptr [r11 - 0x50]
0000000142cd0ac1  450f2863a0           movaps   xmm12, xmmword ptr [r11 - 0x60]
0000000142cd0ac6  498be3               mov      rsp, r11
0000000142cd0ac9  415f                 pop      r15
0000000142cd0acb  415e                 pop      r14
0000000142cd0acd  415d                 pop      r13
0000000142cd0acf  5f                   pop      rdi
0000000142cd0ad0  5e                   pop      rsi
0000000142cd0ad1  5b                   pop      rbx
0000000142cd0ad2  5d                   pop      rbp
0000000142cd0ad3  c3                   ret      
