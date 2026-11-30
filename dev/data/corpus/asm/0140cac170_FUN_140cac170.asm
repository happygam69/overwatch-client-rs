; 0x140cac170..0x140cac1ca linear .pdata disassembly
0000000140cac170  4c8bdc               mov      r11, rsp
0000000140cac173  53                   push     rbx
0000000140cac174  4883ec50             sub      rsp, 0x50
0000000140cac178  33c0                 xor      eax, eax
0000000140cac17a  f20f114c2428         movsd    qword ptr [rsp + 0x28], xmm1
0000000140cac180  49894320             mov      qword ptr [r11 + 0x20], rax
0000000140cac184  4d8d4b20             lea      r9, [r11 + 0x20]
0000000140cac188  498943d8             mov      qword ptr [r11 - 0x28], rax
0000000140cac18c  498d53e8             lea      rdx, [r11 - 0x18]
0000000140cac190  498d43d8             lea      rax, [r11 - 0x28]
0000000140cac194  498bd8               mov      rbx, r8
0000000140cac197  4d8d43e0             lea      r8, [r11 - 0x20]
0000000140cac19b  498943c8             mov      qword ptr [r11 - 0x38], rax
0000000140cac19f  e80cfaffff           call     0x140cabbb0
0000000140cac1a4  488b442478           mov      rax, qword ptr [rsp + 0x78]
0000000140cac1a9  4885c0               test     rax, rax
0000000140cac1ac  740c                 je       0x140cac1ba
0000000140cac1ae  8b00                 mov      eax, dword ptr [rax]
0000000140cac1b0  8903                 mov      dword ptr [rbx], eax
0000000140cac1b2  b001                 mov      al, 1
0000000140cac1b4  4883c450             add      rsp, 0x50
0000000140cac1b8  5b                   pop      rbx
0000000140cac1b9  c3                   ret      
0000000140cac1ba  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000140cac1bf  4885c0               test     rax, rax
0000000140cac1c2  75ea                 jne      0x140cac1ae
0000000140cac1c4  4883c450             add      rsp, 0x50
0000000140cac1c8  5b                   pop      rbx
0000000140cac1c9  c3                   ret      
