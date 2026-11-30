; 0x141fec0d0..0x141fec312 linear .pdata disassembly
0000000141fec0d0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000141fec0d5  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000141fec0da  56                   push     rsi
0000000141fec0db  57                   push     rdi
0000000141fec0dc  4154                 push     r12
0000000141fec0de  4156                 push     r14
0000000141fec0e0  4157                 push     r15
0000000141fec0e2  4883ec50             sub      rsp, 0x50
0000000141fec0e6  488b7210             mov      rsi, qword ptr [rdx + 0x10]
0000000141fec0ea  488bea               mov      rbp, rdx
0000000141fec0ed  85c9                 test     ecx, ecx
0000000141fec0ef  757e                 jne      0x141fec16f
0000000141fec0f1  448b7220             mov      r14d, dword ptr [rdx + 0x20]
0000000141fec0f5  4c8b7a18             mov      r15, qword ptr [rdx + 0x18]
0000000141fec0f9  443b766c             cmp      r14d, dword ptr [rsi + 0x6c]
0000000141fec0fd  747f                 je       0x141fec17e
0000000141fec0ff  488bd6               mov      rdx, rsi
0000000141fec102  498bcf               mov      rcx, r15
0000000141fec105  e8362fffff           call     0x141fdf040
0000000141fec10a  803d4231a90100       cmp      byte ptr [rip + 0x1a93142], 0
0000000141fec111  448b466c             mov      r8d, dword ptr [rsi + 0x6c]
0000000141fec115  7441                 je       0x141fec158
0000000141fec117  33db                 xor      ebx, ebx
0000000141fec119  f7052d31a901ffffff00 test     dword ptr [rip + 0x1a9312d], 0xffffff
0000000141fec123  762c                 jbe      0x141fec151
0000000141fec125  488d151c31a901       lea      rdx, [rip + 0x1a9311c]
0000000141fec12c  0f1f4000             nop      dword ptr [rax]
0000000141fec130  8bc3                 mov      eax, ebx
0000000141fec132  ffc3                 inc      ebx
0000000141fec134  488d0c10             lea      rcx, [rax + rdx]
0000000141fec138  83e007               and      eax, 7
0000000141fec13b  0fb60410             movzx    eax, byte ptr [rax + rdx]
0000000141fec13f  30410c               xor      byte ptr [rcx + 0xc], al
0000000141fec142  8b050831a901         mov      eax, dword ptr [rip + 0x1a93108]
0000000141fec148  25ffffff00           and      eax, 0xffffff
0000000141fec14d  3bd8                 cmp      ebx, eax
0000000141fec14f  72df                 jb       0x141fec130
0000000141fec151  c605fb30a90100       mov      byte ptr [rip + 0x1a930fb], 0
0000000141fec158  458bce               mov      r9d, r14d
0000000141fec15b  488d15f230a901       lea      rdx, [rip + 0x1a930f2]
0000000141fec162  488bce               mov      rcx, rsi
0000000141fec165  e8c6e1dbff           call     0x141daa330
0000000141fec16a  b904000000           mov      ecx, 4
0000000141fec16f  8bd1                 mov      edx, ecx
0000000141fec171  488bce               mov      rcx, rsi
0000000141fec174  e817fdffff           call     0x141febe90
0000000141fec179  e973010000           jmp      0x141fec2f1
0000000141fec17e  8b4610               mov      eax, dword ptr [rsi + 0x10]
0000000141fec181  90                   nop      
0000000141fec182  83f806               cmp      eax, 6
0000000141fec185  0f8545010000         jne      0x141fec2d0
0000000141fec18b  803dd910160200       cmp      byte ptr [rip + 0x21610d9], 0
0000000141fec192  0f8538010000         jne      0x141fec2d0
0000000141fec198  488d4e78             lea      rcx, [rsi + 0x78]
0000000141fec19c  e86f58ffff           call     0x141fe1a10
0000000141fec1a1  84c0                 test     al, al
0000000141fec1a3  0f8527010000         jne      0x141fec2d0
0000000141fec1a9  0f104678             movups   xmm0, xmmword ptr [rsi + 0x78]
0000000141fec1ad  33c0                 xor      eax, eax
0000000141fec1af  41bc00040000         mov      r12d, 0x400
0000000141fec1b5  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000141fec1ba  f0440fb125d9d51c02   lock cmpxchg dword ptr [rip + 0x21cd5d9], r12d
0000000141fec1c3  740f                 je       0x141fec1d4
0000000141fec1c5  418bd4               mov      edx, r12d
0000000141fec1c8  488d0dcdd51c02       lea      rcx, [rip + 0x21cd5cd]
0000000141fec1cf  e8fc01c7ff           call     0x141c5c3d0
0000000141fec1d4  488b3dc5d51c02       mov      rdi, qword ptr [rip + 0x21cd5c5]
0000000141fec1db  33db                 xor      ebx, ebx
0000000141fec1dd  4885ff               test     rdi, rdi
0000000141fec1e0  750a                 jne      0x141fec1ec
0000000141fec1e2  8bc3                 mov      eax, ebx
0000000141fec1e4  8705b2d51c02         xchg     dword ptr [rip + 0x21cd5b2], eax
0000000141fec1ea  eb2f                 jmp      0x141fec21b
0000000141fec1ec  488b4708             mov      rax, qword ptr [rdi + 8]
0000000141fec1f0  488905a9d51c02       mov      qword ptr [rip + 0x21cd5a9], rax
0000000141fec1f7  4885c0               test     rax, rax
0000000141fec1fa  7405                 je       0x141fec201
0000000141fec1fc  488918               mov      qword ptr [rax], rbx
0000000141fec1ff  eb07                 jmp      0x141fec208
0000000141fec201  48891da0d51c02       mov      qword ptr [rip + 0x21cd5a0], rbx
0000000141fec208  ff0da2d51c02         dec      dword ptr [rip + 0x21cd5a2]
0000000141fec20e  8bc3                 mov      eax, ebx
0000000141fec210  870586d51c02         xchg     dword ptr [rip + 0x21cd586], eax
0000000141fec216  4885ff               test     rdi, rdi
0000000141fec219  751f                 jne      0x141fec23a
0000000141fec21b  33d2                 xor      edx, edx
0000000141fec21d  b940000000           mov      ecx, 0x40
0000000141fec222  e8093dbcff           call     0x141baff30
0000000141fec227  488bf8               mov      rdi, rax
0000000141fec22a  4885c0               test     rax, rax
0000000141fec22d  0f84be000000         je       0x141fec2f1
0000000141fec233  488918               mov      qword ptr [rax], rbx
0000000141fec236  48895808             mov      qword ptr [rax + 8], rbx
0000000141fec23a  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000141fec23f  488d05da000000       lea      rax, [rip + 0xda]
0000000141fec246  48894730             mov      qword ptr [rdi + 0x30], rax
0000000141fec24a  498bc6               mov      rax, r14
0000000141fec24d  0f114710             movups   xmmword ptr [rdi + 0x10], xmm0
0000000141fec251  44897720             mov      dword ptr [rdi + 0x20], r14d
0000000141fec255  4c897f28             mov      qword ptr [rdi + 0x28], r15
0000000141fec259  48897738             mov      qword ptr [rdi + 0x38], rsi
0000000141fec25d  f0480105ebd51c02     lock add qword ptr [rip + 0x21cd5eb], rax
0000000141fec265  f0ff05e0d51c02       lock inc dword ptr [rip + 0x21cd5e0]
0000000141fec26c  33c0                 xor      eax, eax
0000000141fec26e  f0440fb125d1d51c02   lock cmpxchg dword ptr [rip + 0x21cd5d1], r12d
0000000141fec277  740f                 je       0x141fec288
0000000141fec279  418bd4               mov      edx, r12d
0000000141fec27c  488d0dc5d51c02       lea      rcx, [rip + 0x21cd5c5]
0000000141fec283  e84801c7ff           call     0x141c5c3d0
0000000141fec288  488b05a9d51c02       mov      rax, qword ptr [rip + 0x21cd5a9]
0000000141fec28f  4885c0               test     rax, rax
0000000141fec292  740d                 je       0x141fec2a1
0000000141fec294  48897808             mov      qword ptr [rax + 8], rdi
0000000141fec298  488b0599d51c02       mov      rax, qword ptr [rip + 0x21cd599]
0000000141fec29f  eb07                 jmp      0x141fec2a8
0000000141fec2a1  48893d88d51c02       mov      qword ptr [rip + 0x21cd588], rdi
0000000141fec2a8  488907               mov      qword ptr [rdi], rax
0000000141fec2ab  488d0d06d51c02       lea      rcx, [rip + 0x21cd506]
0000000141fec2b2  48895f08             mov      qword ptr [rdi + 8], rbx
0000000141fec2b6  ff0584d51c02         inc      dword ptr [rip + 0x21cd584]
0000000141fec2bc  48893d75d51c02       mov      qword ptr [rip + 0x21cd575], rdi
0000000141fec2c3  871d7fd51c02         xchg     dword ptr [rip + 0x21cd57f], ebx
0000000141fec2c9  e8d201c7ff           call     0x141c5c4a0
0000000141fec2ce  eb21                 jmp      0x141fec2f1
0000000141fec2d0  41b101               mov      r9b, 1
0000000141fec2d3  458bc6               mov      r8d, r14d
0000000141fec2d6  498bd7               mov      rdx, r15
0000000141fec2d9  488bce               mov      rcx, rsi
0000000141fec2dc  e86f75ffff           call     0x141fe3850
0000000141fec2e1  41b001               mov      r8b, 1
0000000141fec2e4  ba0e000000           mov      edx, 0xe
0000000141fec2e9  488bce               mov      rcx, rsi
0000000141fec2ec  e8cf75ffff           call     0x141fe38c0
0000000141fec2f1  488bcd               mov      rcx, rbp
0000000141fec2f4  e807fbffff           call     0x141febe00
0000000141fec2f9  4c8d5c2450           lea      r11, [rsp + 0x50]
0000000141fec2fe  498b5b40             mov      rbx, qword ptr [r11 + 0x40]
0000000141fec302  498b6b48             mov      rbp, qword ptr [r11 + 0x48]
0000000141fec306  498be3               mov      rsp, r11
0000000141fec309  415f                 pop      r15
0000000141fec30b  415e                 pop      r14
0000000141fec30d  415c                 pop      r12
0000000141fec30f  5f                   pop      rdi
0000000141fec310  5e                   pop      rsi
0000000141fec311  c3                   ret      
