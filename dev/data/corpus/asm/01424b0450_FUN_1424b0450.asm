; 0x1424b0450..0x1424b0783 linear .pdata disassembly
00000001424b0450  4055                 push     rbp
00000001424b0452  53                   push     rbx
00000001424b0453  56                   push     rsi
00000001424b0454  57                   push     rdi
00000001424b0455  4154                 push     r12
00000001424b0457  488d6c24d9           lea      rbp, [rsp - 0x27]
00000001424b045c  4881ece0000000       sub      rsp, 0xe0
00000001424b0463  488b05d65a6101       mov      rax, qword ptr [rip + 0x1615ad6]
00000001424b046a  4833c4               xor      rax, rsp
00000001424b046d  4889450f             mov      qword ptr [rbp + 0xf], rax
00000001424b0471  488b4577             mov      rax, qword ptr [rbp + 0x77]
00000001424b0475  410fb6f1             movzx    esi, r9b
00000001424b0479  488945a7             mov      qword ptr [rbp - 0x59], rax
00000001424b047d  4c8be2               mov      r12, rdx
00000001424b0480  488b457f             mov      rax, qword ptr [rbp + 0x7f]
00000001424b0484  488bf9               mov      rdi, rcx
00000001424b0487  4889459f             mov      qword ptr [rbp - 0x61], rax
00000001424b048b  44884c2431           mov      byte ptr [rsp + 0x31], r9b
00000001424b0490  418bd8               mov      ebx, r8d
00000001424b0493  48894daf             mov      qword ptr [rbp - 0x51], rcx
00000001424b0497  e804eb79ff           call     0x141c4efa0
00000001424b049c  488bc8               mov      rcx, rax
00000001424b049f  e83c451e00           call     0x1426949e0
00000001424b04a4  85db                 test     ebx, ebx
00000001424b04a6  0f84bd020000         je       0x1424b0769
00000001424b04ac  4c89ac2420010000     mov      qword ptr [rsp + 0x120], r13
00000001424b04b4  488d0d05f95f01       lea      rcx, [rip + 0x15ff905]
00000001424b04bb  4c89b424d8000000     mov      qword ptr [rsp + 0xd8], r14
00000001424b04c3  4983c408             add      r12, 8
00000001424b04c7  4c89bc24d0000000     mov      qword ptr [rsp + 0xd0], r15
00000001424b04cf  448bf3               mov      r14d, ebx
00000001424b04d2  48895d97             mov      qword ptr [rbp - 0x69], rbx
00000001424b04d6  41bf08000000         mov      r15d, 8
00000001424b04dc  33db                 xor      ebx, ebx
00000001424b04de  6690                 nop      
00000001424b04e0  41f64424f801         test     byte ptr [r12 - 8], 1
00000001424b04e6  498bd4               mov      rdx, r12
00000001424b04e9  7504                 jne      0x1424b04ef
00000001424b04eb  498b1424             mov      rdx, qword ptr [r12]
00000001424b04ef  41f644245801         test     byte ptr [r12 + 0x58], 1
00000001424b04f5  4d8d442460           lea      r8, [r12 + 0x60]
00000001424b04fa  7503                 jne      0x1424b04ff
00000001424b04fc  4d8b00               mov      r8, qword ptr [r8]
00000001424b04ff  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001424b0503  440fb6ce             movzx    r9d, sil
00000001424b0507  4889442428           mov      qword ptr [rsp + 0x28], rax
00000001424b050c  488b4718             mov      rax, qword ptr [rdi + 0x18]
00000001424b0510  48894c2438           mov      qword ptr [rsp + 0x38], rcx
00000001424b0515  488d4c2438           lea      rcx, [rsp + 0x38]
00000001424b051a  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001424b051f  48895d87             mov      qword ptr [rbp - 0x79], rbx
00000001424b0523  48c7458f00000000     mov      qword ptr [rbp - 0x71], 0
00000001424b052b  e8c08e0200           call     0x1424d93f0
00000001424b0530  8b558f               mov      edx, dword ptr [rbp - 0x71]
00000001424b0533  4c8d0d86f85f01       lea      r9, [rip + 0x15ff886]
00000001424b053a  4c894db7             mov      qword ptr [rbp - 0x49], r9
00000001424b053e  488d7dcf             lea      rdi, [rbp - 0x31]
00000001424b0542  88442430             mov      byte ptr [rsp + 0x30], al
00000001424b0546  be08000080           mov      esi, 0x80000008
00000001424b054b  48897dbf             mov      qword ptr [rbp - 0x41], rdi
00000001424b054f  440fb6e8             movzx    r13d, al
00000001424b0553  895dc7               mov      dword ptr [rbp - 0x39], ebx
00000001424b0556  8bcb                 mov      ecx, ebx
00000001424b0558  8975cb               mov      dword ptr [rbp - 0x35], esi
00000001424b055b  83fa08               cmp      edx, 8
00000001424b055e  7670                 jbe      0x1424b05d0
00000001424b0560  488b0559f85f01       mov      rax, qword ptr [rip + 0x15ff859]
00000001424b0567  b90c000000           mov      ecx, 0xc
00000001424b056c  3bd1                 cmp      edx, ecx
00000001424b056e  4d8bc7               mov      r8, r15
00000001424b0571  0f47ca               cmova    ecx, edx
00000001424b0574  83f908               cmp      ecx, 8
00000001424b0577  410f42cf             cmovb    ecx, r15d
00000001424b057b  8bd1                 mov      edx, ecx
00000001424b057d  8bf1                 mov      esi, ecx
00000001424b057f  488d0d3af85f01       lea      rcx, [rip + 0x15ff83a]
00000001424b0586  48c1e203             shl      rdx, 3
00000001424b058a  ff5018               call     qword ptr [rax + 0x18]
00000001424b058d  448b45c7             mov      r8d, dword ptr [rbp - 0x39]
00000001424b0591  488bc8               mov      rcx, rax
00000001424b0594  488b55bf             mov      rdx, qword ptr [rbp - 0x41]
00000001424b0598  49c1e003             shl      r8, 3
00000001424b059c  e80fdda400           call     0x142efe2b0
00000001424b05a1  f745cb00000080       test     dword ptr [rbp - 0x35], 0x80000000
00000001424b05a8  488bf8               mov      rdi, rax
00000001424b05ab  750e                 jne      0x1424b05bb
00000001424b05ad  488b4db7             mov      rcx, qword ptr [rbp - 0x49]
00000001424b05b1  488b55bf             mov      rdx, qword ptr [rbp - 0x41]
00000001424b05b5  488b01               mov      rax, qword ptr [rcx]
00000001424b05b8  ff5030               call     qword ptr [rax + 0x30]
00000001424b05bb  8b558f               mov      edx, dword ptr [rbp - 0x71]
00000001424b05be  0fbaf61f             btr      esi, 0x1f
00000001424b05c2  8b4dc7               mov      ecx, dword ptr [rbp - 0x39]
00000001424b05c5  4c8b4db7             mov      r9, qword ptr [rbp - 0x49]
00000001424b05c9  8975cb               mov      dword ptr [rbp - 0x35], esi
00000001424b05cc  48897dbf             mov      qword ptr [rbp - 0x41], rdi
00000001424b05d0  4584ed               test     r13b, r13b
00000001424b05d3  0f85d7000000         jne      0x1424b06b0
00000001424b05d9  488b5d87             mov      rbx, qword ptr [rbp - 0x79]
00000001424b05dd  448bfa               mov      r15d, edx
00000001424b05e0  49c1e705             shl      r15, 5
00000001424b05e4  4c03fb               add      r15, rbx
00000001424b05e7  493bdf               cmp      rbx, r15
00000001424b05ea  0f84ba000000         je       0x1424b06aa
00000001424b05f0  41bd08000000         mov      r13d, 8
00000001424b05f6  f60301               test     byte ptr [rbx], 1
00000001424b05f9  4c8d7308             lea      r14, [rbx + 8]
00000001424b05fd  7503                 jne      0x1424b0602
00000001424b05ff  4d8b36               mov      r14, qword ptr [r14]
00000001424b0602  8bc6                 mov      eax, esi
00000001424b0604  0fbaf01f             btr      eax, 0x1f
00000001424b0608  3bc8                 cmp      ecx, eax
00000001424b060a  756d                 jne      0x1424b0679
00000001424b060c  8d5101               lea      edx, [rcx + 1]
00000001424b060f  3bd0                 cmp      edx, eax
00000001424b0611  7666                 jbe      0x1424b0679
00000001424b0613  d1ee                 shr      esi, 1
00000001424b0615  4d8bc5               mov      r8, r13
00000001424b0618  81e6ffffff3f         and      esi, 0x3fffffff
00000001424b061e  498bc9               mov      rcx, r9
00000001424b0621  03c6                 add      eax, esi
00000001424b0623  3bd0                 cmp      edx, eax
00000001424b0625  0f47c2               cmova    eax, edx
00000001424b0628  413bc5               cmp      eax, r13d
00000001424b062b  410f42c5             cmovb    eax, r13d
00000001424b062f  8bd0                 mov      edx, eax
00000001424b0631  8bf0                 mov      esi, eax
00000001424b0633  498b01               mov      rax, qword ptr [r9]
00000001424b0636  48c1e203             shl      rdx, 3
00000001424b063a  ff5018               call     qword ptr [rax + 0x18]
00000001424b063d  448b45c7             mov      r8d, dword ptr [rbp - 0x39]
00000001424b0641  488bc8               mov      rcx, rax
00000001424b0644  488b55bf             mov      rdx, qword ptr [rbp - 0x41]
00000001424b0648  49c1e003             shl      r8, 3
00000001424b064c  e85fdca400           call     0x142efe2b0
00000001424b0651  f745cb00000080       test     dword ptr [rbp - 0x35], 0x80000000
00000001424b0658  488bf8               mov      rdi, rax
00000001424b065b  750e                 jne      0x1424b066b
00000001424b065d  488b4db7             mov      rcx, qword ptr [rbp - 0x49]
00000001424b0661  488b55bf             mov      rdx, qword ptr [rbp - 0x41]
00000001424b0665  488b01               mov      rax, qword ptr [rcx]
00000001424b0668  ff5030               call     qword ptr [rax + 0x30]
00000001424b066b  8b4dc7               mov      ecx, dword ptr [rbp - 0x39]
00000001424b066e  0fbaf61f             btr      esi, 0x1f
00000001424b0672  8975cb               mov      dword ptr [rbp - 0x35], esi
00000001424b0675  48897dbf             mov      qword ptr [rbp - 0x41], rdi
00000001424b0679  8bc1                 mov      eax, ecx
00000001424b067b  4883c320             add      rbx, 0x20
00000001424b067f  4c8934c7             mov      qword ptr [rdi + rax*8], r14
00000001424b0683  8b4dc7               mov      ecx, dword ptr [rbp - 0x39]
00000001424b0686  488b7dbf             mov      rdi, qword ptr [rbp - 0x41]
00000001424b068a  ffc1                 inc      ecx
00000001424b068c  894dc7               mov      dword ptr [rbp - 0x39], ecx
00000001424b068f  493bdf               cmp      rbx, r15
00000001424b0692  740c                 je       0x1424b06a0
00000001424b0694  8b75cb               mov      esi, dword ptr [rbp - 0x35]
00000001424b0697  4c8b4db7             mov      r9, qword ptr [rbp - 0x49]
00000001424b069b  e956ffffff           jmp      0x1424b05f6
00000001424b06a0  440fb66c2430         movzx    r13d, byte ptr [rsp + 0x30]
00000001424b06a6  4c8b7597             mov      r14, qword ptr [rbp - 0x69]
00000001424b06aa  41bf08000000         mov      r15d, 8
00000001424b06b0  894c2420             mov      dword ptr [rsp + 0x20], ecx
00000001424b06b4  498d5424f8           lea      rdx, [r12 - 8]
00000001424b06b9  488b4d9f             mov      rcx, qword ptr [rbp - 0x61]
00000001424b06bd  4c8bcf               mov      r9, rdi
00000001424b06c0  450fb6c5             movzx    r8d, r13b
00000001424b06c4  ff55a7               call     qword ptr [rbp - 0x59]
00000001424b06c7  f745cb00000080       test     dword ptr [rbp - 0x35], 0x80000000
00000001424b06ce  750e                 jne      0x1424b06de
00000001424b06d0  488b4db7             mov      rcx, qword ptr [rbp - 0x49]
00000001424b06d4  488b55bf             mov      rdx, qword ptr [rbp - 0x41]
00000001424b06d8  488b01               mov      rax, qword ptr [rcx]
00000001424b06db  ff5030               call     qword ptr [rax + 0x30]
00000001424b06de  488b5d87             mov      rbx, qword ptr [rbp - 0x79]
00000001424b06e2  4885db               test     rbx, rbx
00000001424b06e5  7440                 je       0x1424b0727
00000001424b06e7  8b7d8f               mov      edi, dword ptr [rbp - 0x71]
00000001424b06ea  48c1e705             shl      rdi, 5
00000001424b06ee  4803fb               add      rdi, rbx
00000001424b06f1  483bdf               cmp      rbx, rdi
00000001424b06f4  7423                 je       0x1424b0719
00000001424b06f6  488b0b               mov      rcx, qword ptr [rbx]
00000001424b06f9  f6c101               test     cl, 1
00000001424b06fc  750e                 jne      0x1424b070c
00000001424b06fe  488b5308             mov      rdx, qword ptr [rbx + 8]
00000001424b0702  4883e1fe             and      rcx, 0xfffffffffffffffe
00000001424b0706  488b01               mov      rax, qword ptr [rcx]
00000001424b0709  ff5030               call     qword ptr [rax + 0x30]
00000001424b070c  4883c320             add      rbx, 0x20
00000001424b0710  483bdf               cmp      rbx, rdi
00000001424b0713  75e1                 jne      0x1424b06f6
00000001424b0715  488b5d87             mov      rbx, qword ptr [rbp - 0x79]
00000001424b0719  488b4c2438           mov      rcx, qword ptr [rsp + 0x38]
00000001424b071e  488bd3               mov      rdx, rbx
00000001424b0721  488b01               mov      rax, qword ptr [rcx]
00000001424b0724  ff5030               call     qword ptr [rax + 0x30]
00000001424b0727  488b7daf             mov      rdi, qword ptr [rbp - 0x51]
00000001424b072b  488d0d8ef65f01       lea      rcx, [rip + 0x15ff68e]
00000001424b0732  0fb6742431           movzx    esi, byte ptr [rsp + 0x31]
00000001424b0737  4981c4c0000000       add      r12, 0xc0
00000001424b073e  4983ee01             sub      r14, 1
00000001424b0742  bb00000000           mov      ebx, 0
00000001424b0747  4c897597             mov      qword ptr [rbp - 0x69], r14
00000001424b074b  0f858ffdffff         jne      0x1424b04e0
00000001424b0751  4c8bbc24d0000000     mov      r15, qword ptr [rsp + 0xd0]
00000001424b0759  4c8bb424d8000000     mov      r14, qword ptr [rsp + 0xd8]
00000001424b0761  4c8bac2420010000     mov      r13, qword ptr [rsp + 0x120]
00000001424b0769  488b4d0f             mov      rcx, qword ptr [rbp + 0xf]
00000001424b076d  4833cc               xor      rcx, rsp
00000001424b0770  e8cb352100           call     0x1426c3d40
00000001424b0775  4881c4e0000000       add      rsp, 0xe0
00000001424b077c  415c                 pop      r12
00000001424b077e  5f                   pop      rdi
00000001424b077f  5e                   pop      rsi
00000001424b0780  5b                   pop      rbx
00000001424b0781  5d                   pop      rbp
00000001424b0782  c3                   ret      
