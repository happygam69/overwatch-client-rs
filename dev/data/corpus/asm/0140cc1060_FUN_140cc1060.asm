; 0x140cc1060..0x140cc11d4 linear .pdata disassembly
0000000140cc1060  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cc1065  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140cc106a  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140cc106f  4156                 push     r14
0000000140cc1071  4883ec60             sub      rsp, 0x60
0000000140cc1075  410fb6e9             movzx    ebp, r9b
0000000140cc1079  450fb6f0             movzx    r14d, r8b
0000000140cc107d  488bda               mov      rbx, rdx
0000000140cc1080  488bf9               mov      rdi, rcx
0000000140cc1083  e878f6ffff           call     0x140cc0700
0000000140cc1088  488bd3               mov      rdx, rbx
0000000140cc108b  488bcf               mov      rcx, rdi
0000000140cc108e  e82d53ffff           call     0x140cb63c0
0000000140cc1093  4885db               test     rbx, rbx
0000000140cc1096  0f84b2000000         je       0x140cc114e
0000000140cc109c  8b4b30               mov      ecx, dword ptr [rbx + 0x30]
0000000140cc109f  3b0d43704c03         cmp      ecx, dword ptr [rip + 0x34c7043]
0000000140cc10a5  0f8498000000         je       0x140cc1143
0000000140cc10ab  8bc1                 mov      eax, ecx
0000000140cc10ad  25ffffff1f           and      eax, 0x1fffffff
0000000140cc10b2  3dffffff1f           cmp      eax, 0x1fffffff
0000000140cc10b7  0f8486000000         je       0x140cc1143
0000000140cc10bd  4889742470           mov      qword ptr [rsp + 0x70], rsi
0000000140cc10c2  3b8f20150000         cmp      ecx, dword ptr [rdi + 0x1520]
0000000140cc10c8  7566                 jne      0x140cc1130
0000000140cc10ca  8b8724150000         mov      eax, dword ptr [rdi + 0x1524]
0000000140cc10d0  394334               cmp      dword ptr [rbx + 0x34], eax
0000000140cc10d3  755b                 jne      0x140cc1130
0000000140cc10d5  488d542440           lea      rdx, [rsp + 0x40]
0000000140cc10da  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000140cc10df  488d8fd0100000       lea      rcx, [rdi + 0x10d0]
0000000140cc10e6  e885d5fdff           call     0x140c9e670
0000000140cc10eb  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140cc10f2  e8c9bdff01           call     0x142cbcec0
0000000140cc10f7  4c8d87d0100000       lea      r8, [rdi + 0x10d0]
0000000140cc10fe  488bcf               mov      rcx, rdi
0000000140cc1101  488d542430           lea      rdx, [rsp + 0x30]
0000000140cc1106  0f28f0               movaps   xmm6, xmm0
0000000140cc1109  e8a264feff           call     0x140ca75b0
0000000140cc110e  0f5c742430           subps    xmm6, xmmword ptr [rsp + 0x30]
0000000140cc1113  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000140cc1118  32c0                 xor      al, al
0000000140cc111a  0f5cc6               subps    xmm0, xmm6
0000000140cc111d  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000140cc1122  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000140cc1126  884343               mov      byte ptr [rbx + 0x43], al
0000000140cc1129  488b742470           mov      rsi, qword ptr [rsp + 0x70]
0000000140cc112e  eb1e                 jmp      0x140cc114e
0000000140cc1130  0f57c0               xorps    xmm0, xmm0
0000000140cc1133  b001                 mov      al, 1
0000000140cc1135  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000140cc1139  884343               mov      byte ptr [rbx + 0x43], al
0000000140cc113c  488b742470           mov      rsi, qword ptr [rsp + 0x70]
0000000140cc1141  eb0b                 jmp      0x140cc114e
0000000140cc1143  0f57c0               xorps    xmm0, xmm0
0000000140cc1146  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000140cc114a  c6434300             mov      byte ptr [rbx + 0x43], 0
0000000140cc114e  4c8d4334             lea      r8, [rbx + 0x34]
0000000140cc1152  488bcf               mov      rcx, rdi
0000000140cc1155  488d5330             lea      rdx, [rbx + 0x30]
0000000140cc1159  e8829dffff           call     0x140cbaee0
0000000140cc115e  807b4300             cmp      byte ptr [rbx + 0x43], 0
0000000140cc1162  7437                 je       0x140cc119b
0000000140cc1164  488d8fd0100000       lea      rcx, [rdi + 0x10d0]
0000000140cc116b  488d542440           lea      rdx, [rsp + 0x40]
0000000140cc1170  e89bdffdff           call     0x140c9f110
0000000140cc1175  0f57c0               xorps    xmm0, xmm0
0000000140cc1178  f3480f2a87e8000000   cvtsi2ss xmm0, qword ptr [rdi + 0xe8]
0000000140cc1181  f30f59057f3f2c02     mulss    xmm0, dword ptr [rip + 0x22c3f7f]
0000000140cc1189  0f28c8               movaps   xmm1, xmm0
0000000140cc118c  0fc6c900             shufps   xmm1, xmm1, 0
0000000140cc1190  0f5908               mulps    xmm1, xmmword ptr [rax]
0000000140cc1193  c6434300             mov      byte ptr [rbx + 0x43], 0
0000000140cc1197  0f114b20             movups   xmmword ptr [rbx + 0x20], xmm1
0000000140cc119b  0fb64341             movzx    eax, byte ptr [rbx + 0x41]
0000000140cc119f  488d5310             lea      rdx, [rbx + 0x10]
0000000140cc11a3  440fb64340           movzx    r8d, byte ptr [rbx + 0x40]
0000000140cc11a8  450fb6ce             movzx    r9d, r14b
0000000140cc11ac  88442428             mov      byte ptr [rsp + 0x28], al
0000000140cc11b0  488bcf               mov      rcx, rdi
0000000140cc11b3  40886c2420           mov      byte ptr [rsp + 0x20], bpl
0000000140cc11b8  e883020000           call     0x140cc1440
0000000140cc11bd  4c8d5c2460           lea      r11, [rsp + 0x60]
0000000140cc11c2  498b5b18             mov      rbx, qword ptr [r11 + 0x18]
0000000140cc11c6  498b6b20             mov      rbp, qword ptr [r11 + 0x20]
0000000140cc11ca  498b7b28             mov      rdi, qword ptr [r11 + 0x28]
0000000140cc11ce  498be3               mov      rsp, r11
0000000140cc11d1  415e                 pop      r14
0000000140cc11d3  c3                   ret      
