; 0x1424d9980..0x1424d9a39 linear .pdata disassembly
00000001424d9980  4053                 push     rbx
00000001424d9982  55                   push     rbp
00000001424d9983  56                   push     rsi
00000001424d9984  57                   push     rdi
00000001424d9985  4156                 push     r14
00000001424d9987  4883ec50             sub      rsp, 0x50
00000001424d998b  488b05aec55e01       mov      rax, qword ptr [rip + 0x15ec5ae]
00000001424d9992  4833c4               xor      rax, rsp
00000001424d9995  4889442448           mov      qword ptr [rsp + 0x48], rax
00000001424d999a  488bf9               mov      rdi, rcx
00000001424d999d  8bf2                 mov      esi, edx
00000001424d999f  498bc8               mov      rcx, r8
00000001424d99a2  4d8bf1               mov      r14, r9
00000001424d99a5  498be8               mov      rbp, r8
00000001424d99a8  e883341f00           call     0x1426cce30
00000001424d99ad  85c0                 test     eax, eax
00000001424d99af  7413                 je       0x1424d99c4
00000001424d99b1  8d48ff               lea      ecx, [rax - 1]
00000001424d99b4  0fb60c29             movzx    ecx, byte ptr [rcx + rbp]
00000001424d99b8  80f92f               cmp      cl, 0x2f
00000001424d99bb  7407                 je       0x1424d99c4
00000001424d99bd  80f95c               cmp      cl, 0x5c
00000001424d99c0  7402                 je       0x1424d99c4
00000001424d99c2  ffc0                 inc      eax
00000001424d99c4  8d5826               lea      ebx, [rax + 0x26]
00000001424d99c7  4885ff               test     rdi, rdi
00000001424d99ca  7453                 je       0x1424d9a1f
00000001424d99cc  85f6                 test     esi, esi
00000001424d99ce  744f                 je       0x1424d9a1f
00000001424d99d0  3bf3                 cmp      esi, ebx
00000001424d99d2  7705                 ja       0x1424d99d9
00000001424d99d4  c60700               mov      byte ptr [rdi], 0
00000001424d99d7  eb46                 jmp      0x1424d9a1f
00000001424d99d9  4d8bc6               mov      r8, r14
00000001424d99dc  488d4c2420           lea      rcx, [rsp + 0x20]
00000001424d99e1  ba27000000           mov      edx, 0x27
00000001424d99e6  e8c556fbff           call     0x14248f0b0
00000001424d99eb  8b05e795f900         mov      eax, dword ptr [rip + 0xf995e7]
00000001424d99f1  4c8d4c2420           lea      r9, [rsp + 0x20]
00000001424d99f6  89442440             mov      dword ptr [rsp + 0x40], eax
00000001424d99fa  488bd6               mov      rdx, rsi
00000001424d99fd  0fb705d895f900       movzx    eax, word ptr [rip + 0xf995d8]
00000001424d9a04  4c8bc5               mov      r8, rbp
00000001424d9a07  6689442444           mov      word ptr [rsp + 0x44], ax
00000001424d9a0c  488bcf               mov      rcx, rdi
00000001424d9a0f  0fb605c895f900       movzx    eax, byte ptr [rip + 0xf995c8]
00000001424d9a16  88442446             mov      byte ptr [rsp + 0x46], al
00000001424d9a1a  e891811c00           call     0x1426a1bb0
00000001424d9a1f  8bc3                 mov      eax, ebx
00000001424d9a21  488b4c2448           mov      rcx, qword ptr [rsp + 0x48]
00000001424d9a26  4833cc               xor      rcx, rsp
00000001424d9a29  e812a31e00           call     0x1426c3d40
00000001424d9a2e  4883c450             add      rsp, 0x50
00000001424d9a32  415e                 pop      r14
00000001424d9a34  5f                   pop      rdi
00000001424d9a35  5e                   pop      rsi
00000001424d9a36  5d                   pop      rbp
00000001424d9a37  5b                   pop      rbx
00000001424d9a38  c3                   ret      
