; 0x142cdf350..0x142cdf3fa linear .pdata disassembly
0000000142cdf350  4053                 push     rbx
0000000142cdf352  4883ec20             sub      rsp, 0x20
0000000142cdf356  4889742438           mov      qword ptr [rsp + 0x38], rsi
0000000142cdf35b  48637124             movsxd   rsi, dword ptr [rcx + 0x24]
0000000142cdf35f  4c89742448           mov      qword ptr [rsp + 0x48], r14
0000000142cdf364  4c8bf1               mov      r14, rcx
0000000142cdf367  4885f6               test     rsi, rsi
0000000142cdf36a  7e59                 jle      0x142cdf3c5
0000000142cdf36c  48896c2430           mov      qword ptr [rsp + 0x30], rbp
0000000142cdf371  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000142cdf376  33ff                 xor      edi, edi
0000000142cdf378  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cdf380  498b6e18             mov      rbp, qword ptr [r14 + 0x18]
0000000142cdf384  488b5c2f34           mov      rbx, qword ptr [rdi + rbp + 0x34]
0000000142cdf389  488bcb               mov      rcx, rbx
0000000142cdf38c  e88f55fdff           call     0x142cb4920
0000000142cdf391  84c0                 test     al, al
0000000142cdf393  751c                 jne      0x142cdf3b1
0000000142cdf395  f30f104c2f24         movss    xmm1, dword ptr [rdi + rbp + 0x24]
0000000142cdf39b  488bcb               mov      rcx, rbx
0000000142cdf39e  e80d5efdff           call     0x142cb51b0
0000000142cdf3a3  f30f104c2f28         movss    xmm1, dword ptr [rdi + rbp + 0x28]
0000000142cdf3a9  488bcb               mov      rcx, rbx
0000000142cdf3ac  e82f5afdff           call     0x142cb4de0
0000000142cdf3b1  4883c740             add      rdi, 0x40
0000000142cdf3b5  4883ee01             sub      rsi, 1
0000000142cdf3b9  75c5                 jne      0x142cdf380
0000000142cdf3bb  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000142cdf3c0  488b6c2430           mov      rbp, qword ptr [rsp + 0x30]
0000000142cdf3c5  498b9e40010000       mov      rbx, qword ptr [r14 + 0x140]
0000000142cdf3cc  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
0000000142cdf3d1  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cdf3d6  4885db               test     rbx, rbx
0000000142cdf3d9  7419                 je       0x142cdf3f4
0000000142cdf3db  0f1f440000           nop      dword ptr [rax + rax]
0000000142cdf3e0  488bcb               mov      rcx, rbx
0000000142cdf3e3  e868ffffff           call     0x142cdf350
0000000142cdf3e8  488b9b50010000       mov      rbx, qword ptr [rbx + 0x150]
0000000142cdf3ef  4885db               test     rbx, rbx
0000000142cdf3f2  75ec                 jne      0x142cdf3e0
0000000142cdf3f4  4883c420             add      rsp, 0x20
0000000142cdf3f8  5b                   pop      rbx
0000000142cdf3f9  c3                   ret      
