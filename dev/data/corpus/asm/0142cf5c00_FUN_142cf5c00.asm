; 0x142cf5c00..0x142cf5daf linear .pdata disassembly
0000000142cf5c00  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf5c05  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cf5c0a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cf5c0f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf5c14  4156                 push     r14
0000000142cf5c16  4883ec50             sub      rsp, 0x50
0000000142cf5c1a  488bbc2480000000     mov      rdi, qword ptr [rsp + 0x80]
0000000142cf5c22  4d8bf0               mov      r14, r8
0000000142cf5c25  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000142cf5c2a  488bf1               mov      rsi, rcx
0000000142cf5c2d  4963e9               movsxd   rbp, r9d
0000000142cf5c30  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
0000000142cf5c35  0f103a               movups   xmm7, xmmword ptr [rdx]
0000000142cf5c38  0f28f7               movaps   xmm6, xmm7
0000000142cf5c3b  89af0c010000         mov      dword ptr [rdi + 0x10c], ebp
0000000142cf5c41  0f59f7               mulps    xmm6, xmm7
0000000142cf5c44  0f28ce               movaps   xmm1, xmm6
0000000142cf5c47  0fc6ce99             shufps   xmm1, xmm6, 0x99
0000000142cf5c4b  f30f58f1             addss    xmm6, xmm1
0000000142cf5c4f  0f28c1               movaps   xmm0, xmm1
0000000142cf5c52  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5c56  f30f58f0             addss    xmm6, xmm0
0000000142cf5c5a  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cf5c5e  0f59355b768f00       mulps    xmm6, xmmword ptr [rip + 0x8f765b]
0000000142cf5c65  39af08010000         cmp      dword ptr [rdi + 0x108], ebp
0000000142cf5c6b  7d40                 jge      0x142cf5cad
0000000142cf5c6d  488b8f00010000       mov      rcx, qword ptr [rdi + 0x100]
0000000142cf5c74  89af08010000         mov      dword ptr [rdi + 0x108], ebp
0000000142cf5c7a  483bcf               cmp      rcx, rdi
0000000142cf5c7d  7405                 je       0x142cf5c84
0000000142cf5c7f  e87c82fbff           call     0x142cadf00
0000000142cf5c84  8b8f08010000         mov      ecx, dword ptr [rdi + 0x108]
0000000142cf5c8a  4c8d056f4d2800       lea      r8, [rip + 0x284d6f]
0000000142cf5c91  c1e104               shl      ecx, 4
0000000142cf5c94  4533c9               xor      r9d, r9d
0000000142cf5c97  ba10000000           mov      edx, 0x10
0000000142cf5c9c  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cf5ca1  e83a82fbff           call     0x142cadee0
0000000142cf5ca6  48898700010000       mov      qword ptr [rdi + 0x100], rax
0000000142cf5cad  85ed                 test     ebp, ebp
0000000142cf5caf  7e2c                 jle      0x142cf5cdd
0000000142cf5cb1  33c9                 xor      ecx, ecx
0000000142cf5cb3  488bd5               mov      rdx, rbp
0000000142cf5cb6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf5cc0  488b8700010000       mov      rax, qword ptr [rdi + 0x100]
0000000142cf5cc7  488d4910             lea      rcx, [rcx + 0x10]
0000000142cf5ccb  0f28052eed2800       movaps   xmm0, xmmword ptr [rip + 0x28ed2e]
0000000142cf5cd2  0f114401f0           movups   xmmword ptr [rcx + rax - 0x10], xmm0
0000000142cf5cd7  4883ea01             sub      rdx, 1
0000000142cf5cdb  75e3                 jne      0x142cf5cc0
0000000142cf5cdd  0f113e               movups   xmmword ptr [rsi], xmm7
0000000142cf5ce0  33d2                 xor      edx, edx
0000000142cf5ce2  0f282517ed2800       movaps   xmm4, xmmword ptr [rip + 0x28ed17]
0000000142cf5ce9  0f1f8000000000       nop      dword ptr [rax]
0000000142cf5cf0  0f28ec               movaps   xmm5, xmm4
0000000142cf5cf3  85ed                 test     ebp, ebp
0000000142cf5cf5  7e76                 jle      0x142cf5d6d
0000000142cf5cf7  33c9                 xor      ecx, ecx
0000000142cf5cf9  4c8bcd               mov      r9, rbp
0000000142cf5cfc  0f1f4000             nop      dword ptr [rax]
0000000142cf5d00  488b8700010000       mov      rax, qword ptr [rdi + 0x100]
0000000142cf5d07  0f1016               movups   xmm2, xmmword ptr [rsi]
0000000142cf5d0a  420f591431           mulps    xmm2, xmmword ptr [rcx + r14]
0000000142cf5d0f  0f101c01             movups   xmm3, xmmword ptr [rcx + rax]
0000000142cf5d13  0f28ca               movaps   xmm1, xmm2
0000000142cf5d16  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf5d1a  f30f58d1             addss    xmm2, xmm1
0000000142cf5d1e  0f28c1               movaps   xmm0, xmm1
0000000142cf5d21  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5d25  f30f58d0             addss    xmm2, xmm0
0000000142cf5d29  0f28c3               movaps   xmm0, xmm3
0000000142cf5d2c  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf5d30  0f5cc2               subps    xmm0, xmm2
0000000142cf5d33  0f5fc4               maxps    xmm0, xmm4
0000000142cf5d36  0f110401             movups   xmmword ptr [rcx + rax], xmm0
0000000142cf5d3a  488b8700010000       mov      rax, qword ptr [rdi + 0x100]
0000000142cf5d41  0f100c01             movups   xmm1, xmmword ptr [rcx + rax]
0000000142cf5d45  0f5ccb               subps    xmm1, xmm3
0000000142cf5d48  0f28c1               movaps   xmm0, xmm1
0000000142cf5d4b  0f59c9               mulps    xmm1, xmm1
0000000142cf5d4e  420f590431           mulps    xmm0, xmmword ptr [rcx + r14]
0000000142cf5d53  4883c110             add      rcx, 0x10
0000000142cf5d57  0f5fe9               maxps    xmm5, xmm1
0000000142cf5d5a  0f5806               addps    xmm0, xmmword ptr [rsi]
0000000142cf5d5d  0f1106               movups   xmmword ptr [rsi], xmm0
0000000142cf5d60  0f282599ec2800       movaps   xmm4, xmmword ptr [rip + 0x28ec99]
0000000142cf5d67  4983e901             sub      r9, 1
0000000142cf5d6b  7593                 jne      0x142cf5d00
0000000142cf5d6d  0fc2ee01             cmpltps  xmm5, xmm6
0000000142cf5d71  0f50c5               movmskps eax, xmm5
0000000142cf5d74  83f80f               cmp      eax, 0xf
0000000142cf5d77  740f                 je       0x142cf5d88
0000000142cf5d79  ffc2                 inc      edx
0000000142cf5d7b  83fa40               cmp      edx, 0x40
0000000142cf5d7e  0f8c6cffffff         jl       0x142cf5cf0
0000000142cf5d84  32c0                 xor      al, al
0000000142cf5d86  eb02                 jmp      0x142cf5d8a
0000000142cf5d88  b001                 mov      al, 1
0000000142cf5d8a  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000142cf5d8f  488b6c2468           mov      rbp, qword ptr [rsp + 0x68]
0000000142cf5d94  488b742470           mov      rsi, qword ptr [rsp + 0x70]
0000000142cf5d99  488b7c2478           mov      rdi, qword ptr [rsp + 0x78]
0000000142cf5d9e  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000142cf5da3  0f287c2430           movaps   xmm7, xmmword ptr [rsp + 0x30]
0000000142cf5da8  4883c450             add      rsp, 0x50
0000000142cf5dac  415e                 pop      r14
0000000142cf5dae  c3                   ret      
