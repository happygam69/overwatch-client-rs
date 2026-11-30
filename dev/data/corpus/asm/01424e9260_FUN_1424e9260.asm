; 0x1424e9260..0x1424e942f linear .pdata disassembly
00000001424e9260  4053                 push     rbx
00000001424e9262  55                   push     rbp
00000001424e9263  56                   push     rsi
00000001424e9264  57                   push     rdi
00000001424e9265  4156                 push     r14
00000001424e9267  4883ec60             sub      rsp, 0x60
00000001424e926b  488b05cecc5d01       mov      rax, qword ptr [rip + 0x15dccce]
00000001424e9272  4833c4               xor      rax, rsp
00000001424e9275  4889442450           mov      qword ptr [rsp + 0x50], rax
00000001424e927a  498bc0               mov      rax, r8
00000001424e927d  488bea               mov      rbp, rdx
00000001424e9280  488bd9               mov      rbx, rcx
00000001424e9283  488bd0               mov      rdx, rax
00000001424e9286  488bcd               mov      rcx, rbp
00000001424e9289  4533c0               xor      r8d, r8d
00000001424e928c  e82f38faff           call     0x14248cac0
00000001424e9291  488d4b38             lea      rcx, [rbx + 0x38]
00000001424e9295  488bd3               mov      rdx, rbx
00000001424e9298  0fb6f8               movzx    edi, al
00000001424e929b  e83037faff           call     0x14248c9d0
00000001424e92a0  488bf0               mov      rsi, rax
00000001424e92a3  4885db               test     rbx, rbx
00000001424e92a6  7404                 je       0x1424e92ac
00000001424e92a8  f0ff4308             lock inc dword ptr [rbx + 8]
00000001424e92ac  4533f6               xor      r14d, r14d
00000001424e92af  4c89b3e8000000       mov      qword ptr [rbx + 0xe8], r14
00000001424e92b6  4084ff               test     dil, dil
00000001424e92b9  7447                 je       0x1424e9302
00000001424e92bb  488b8ba8000000       mov      rcx, qword ptr [rbx + 0xa8]
00000001424e92c2  4080ff02             cmp      dil, 2
00000001424e92c6  750f                 jne      0x1424e92d7
00000001424e92c8  4885c9               test     rcx, rcx
00000001424e92cb  7405                 je       0x1424e92d2
00000001424e92cd  e80e11ffff           call     0x1424da3e0
00000001424e92d2  40b702               mov      dil, 2
00000001424e92d5  eb0d                 jmp      0x1424e92e4
00000001424e92d7  4885c9               test     rcx, rcx
00000001424e92da  7405                 je       0x1424e92e1
00000001424e92dc  e8ff10ffff           call     0x1424da3e0
00000001424e92e1  40b707               mov      dil, 7
00000001424e92e4  ba01000000           mov      edx, 1
00000001424e92e9  488bcb               mov      rcx, rbx
00000001424e92ec  e88fb2fdff           call     0x1424c4580
00000001424e92f1  400fb6d7             movzx    edx, dil
00000001424e92f5  488bcb               mov      rcx, rbx
00000001424e92f8  e8936efaff           call     0x142490190
00000001424e92fd  e9f3000000           jmp      0x1424e93f5
00000001424e9302  8b8300010000         mov      eax, dword ptr [rbx + 0x100]
00000001424e9308  4438b3b1000000       cmp      byte ptr [rbx + 0xb1], r14b
00000001424e930f  7433                 je       0x1424e9344
00000001424e9311  488b93f8000000       mov      rdx, qword ptr [rbx + 0xf8]
00000001424e9318  4c8d4c2420           lea      r9, [rsp + 0x20]
00000001424e931d  448bc0               mov      r8d, eax
00000001424e9320  4489742420           mov      dword ptr [rsp + 0x20], r14d
00000001424e9325  488d4b60             lea      rcx, [rbx + 0x60]
00000001424e9329  4c89742424           mov      qword ptr [rsp + 0x24], r14
00000001424e932e  4c89742434           mov      qword ptr [rsp + 0x34], r14
00000001424e9333  4c8974243c           mov      qword ptr [rsp + 0x3c], r14
00000001424e9338  4c89742444           mov      qword ptr [rsp + 0x44], r14
00000001424e933d  e84e09ffff           call     0x1424d9c90
00000001424e9342  eb1a                 jmp      0x1424e935e
00000001424e9344  4c8b83f8000000       mov      r8, qword ptr [rbx + 0xf8]
00000001424e934b  488d5360             lea      rdx, [rbx + 0x60]
00000001424e934f  488b8ba8000000       mov      rcx, qword ptr [rbx + 0xa8]
00000001424e9356  448bc8               mov      r9d, eax
00000001424e9359  e86211ffff           call     0x1424da4c0
00000001424e935e  84c0                 test     al, al
00000001424e9360  745b                 je       0x1424e93bd
00000001424e9362  8b8b0c010000         mov      ecx, dword ptr [rbx + 0x10c]
00000001424e9368  8d4101               lea      eax, [rcx + 1]
00000001424e936b  89830c010000         mov      dword ptr [rbx + 0x10c], eax
00000001424e9371  83f903               cmp      ecx, 3
00000001424e9374  731d                 jae      0x1424e9393
00000001424e9376  8b9308010000         mov      edx, dword ptr [rbx + 0x108]
00000001424e937c  4c8d4360             lea      r8, [rbx + 0x60]
00000001424e9380  488b8dc8050000       mov      rcx, qword ptr [rbp + 0x5c8]
00000001424e9387  e8c474fcff           call     0x1424b0850
00000001424e938c  ba05000000           mov      edx, 5
00000001424e9391  eb5a                 jmp      0x1424e93ed
00000001424e9393  488b8ba8000000       mov      rcx, qword ptr [rbx + 0xa8]
00000001424e939a  4885c9               test     rcx, rcx
00000001424e939d  7405                 je       0x1424e93a4
00000001424e939f  e83c10ffff           call     0x1424da3e0
00000001424e93a4  ba01000000           mov      edx, 1
00000001424e93a9  488bcb               mov      rcx, rbx
00000001424e93ac  e8cfb1fdff           call     0x1424c4580
00000001424e93b1  b207                 mov      dl, 7
00000001424e93b3  488bcb               mov      rcx, rbx
00000001424e93b6  e8d56dfaff           call     0x142490190
00000001424e93bb  eb38                 jmp      0x1424e93f5
00000001424e93bd  4438b3b1000000       cmp      byte ptr [rbx + 0xb1], r14b
00000001424e93c4  7522                 jne      0x1424e93e8
00000001424e93c6  4438b3b2000000       cmp      byte ptr [rbx + 0xb2], r14b
00000001424e93cd  7519                 jne      0x1424e93e8
00000001424e93cf  ba01000000           mov      edx, 1
00000001424e93d4  488bcb               mov      rcx, rbx
00000001424e93d7  e8a4b1fdff           call     0x1424c4580
00000001424e93dc  33d2                 xor      edx, edx
00000001424e93de  488bcb               mov      rcx, rbx
00000001424e93e1  e8aa6dfaff           call     0x142490190
00000001424e93e6  eb0d                 jmp      0x1424e93f5
00000001424e93e8  ba07000000           mov      edx, 7
00000001424e93ed  488bcb               mov      rcx, rbx
00000001424e93f0  e88bb0fdff           call     0x1424c4480
00000001424e93f5  4885f6               test     rsi, rsi
00000001424e93f8  7404                 je       0x1424e93fe
00000001424e93fa  90                   nop      
00000001424e93fb  4c8936               mov      qword ptr [rsi], r14
00000001424e93fe  b8ffffffff           mov      eax, 0xffffffff
00000001424e9403  f00fc14308           lock xadd dword ptr [rbx + 8], eax
00000001424e9408  83f801               cmp      eax, 1
00000001424e940b  750a                 jne      0x1424e9417
00000001424e940d  90                   nop      
00000001424e940e  488bcb               mov      rcx, rbx
00000001424e9411  488b03               mov      rax, qword ptr [rbx]
00000001424e9414  ff5008               call     qword ptr [rax + 8]
00000001424e9417  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
00000001424e941c  4833cc               xor      rcx, rsp
00000001424e941f  e81ca91d00           call     0x1426c3d40
00000001424e9424  4883c460             add      rsp, 0x60
00000001424e9428  415e                 pop      r14
00000001424e942a  5f                   pop      rdi
00000001424e942b  5e                   pop      rsi
00000001424e942c  5d                   pop      rbp
00000001424e942d  5b                   pop      rbx
00000001424e942e  c3                   ret      
