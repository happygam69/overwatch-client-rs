; 0x140653ed0..0x140653fb0 linear .pdata disassembly
0000000140653ed0  4c8bdc               mov      r11, rsp
0000000140653ed3  49895b10             mov      qword ptr [r11 + 0x10], rbx
0000000140653ed7  49897318             mov      qword ptr [r11 + 0x18], rsi
0000000140653edb  57                   push     rdi
0000000140653edc  4883ec50             sub      rsp, 0x50
0000000140653ee0  448b5220             mov      r10d, dword ptr [rdx + 0x20]
0000000140653ee4  488d4238             lea      rax, [rdx + 0x38]
0000000140653ee8  448b4a24             mov      r9d, dword ptr [rdx + 0x24]
0000000140653eec  488bf2               mov      rsi, rdx
0000000140653eef  498953f0             mov      qword ptr [r11 - 0x10], rdx
0000000140653ef3  488bf9               mov      rdi, rcx
0000000140653ef6  488b5210             mov      rdx, qword ptr [rdx + 0x10]
0000000140653efa  4883c1d8             add      rcx, -0x28
0000000140653efe  45894be8             mov      dword ptr [r11 - 0x18], r9d
0000000140653f02  498bd8               mov      rbx, r8
0000000140653f05  458953e0             mov      dword ptr [r11 - 0x20], r10d
0000000140653f09  c644243000           mov      byte ptr [rsp + 0x30], 0
0000000140653f0e  498943d0             mov      qword ptr [r11 - 0x30], rax
0000000140653f12  458953c8             mov      dword ptr [r11 - 0x38], r10d
0000000140653f16  e8050f0000           call     0x140654e20
0000000140653f1b  448b4b18             mov      r9d, dword ptr [rbx + 0x18]
0000000140653f1f  8b431c               mov      eax, dword ptr [rbx + 0x1c]
0000000140653f22  413bc1               cmp      eax, r9d
0000000140653f25  7379                 jae      0x140653fa0
0000000140653f27  488b5308             mov      rdx, qword ptr [rbx + 8]
0000000140653f2b  448d4001             lea      r8d, [rax + 1]
0000000140653f2f  8bc8                 mov      ecx, eax
0000000140653f31  4489431c             mov      dword ptr [rbx + 0x1c], r8d
0000000140653f35  41c1e806             shr      r8d, 6
0000000140653f39  48d3ea               shr      rdx, cl
0000000140653f3c  c1e806               shr      eax, 6
0000000140653f3f  413bc0               cmp      eax, r8d
0000000140653f42  7417                 je       0x140653f5b
0000000140653f44  418d413f             lea      eax, [r9 + 0x3f]
0000000140653f48  c1e806               shr      eax, 6
0000000140653f4b  443bc0               cmp      r8d, eax
0000000140653f4e  730b                 jae      0x140653f5b
0000000140653f50  488b03               mov      rax, qword ptr [rbx]
0000000140653f53  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140653f57  48894b08             mov      qword ptr [rbx + 8], rcx
0000000140653f5b  f6c201               test     dl, 1
0000000140653f5e  7440                 je       0x140653fa0
0000000140653f60  ba10000000           mov      edx, 0x10
0000000140653f65  488bcb               mov      rcx, rbx
0000000140653f68  e883f3fcff           call     0x1406232f0
0000000140653f6d  488b4e40             mov      rcx, qword ptr [rsi + 0x40]
0000000140653f71  488bd8               mov      rbx, rax
0000000140653f74  e8f77d6000           call     0x140c5bd70
0000000140653f79  4885c0               test     rax, rax
0000000140653f7c  7422                 je       0x140653fa0
0000000140653f7e  8b4f3c               mov      ecx, dword ptr [rdi + 0x3c]
0000000140653f81  398838010000         cmp      dword ptr [rax + 0x138], ecx
0000000140653f87  7517                 jne      0x140653fa0
0000000140653f89  0f57c0               xorps    xmm0, xmm0
0000000140653f8c  8bc3                 mov      eax, ebx
0000000140653f8e  f2480f2ac0           cvtsi2sd xmm0, rax
0000000140653f93  f20f59054d0d9302     mulsd    xmm0, qword ptr [rip + 0x2930d4d]
0000000140653f9b  f20f114748           movsd    qword ptr [rdi + 0x48], xmm0
0000000140653fa0  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000140653fa5  488b742470           mov      rsi, qword ptr [rsp + 0x70]
0000000140653faa  4883c450             add      rsp, 0x50
0000000140653fae  5f                   pop      rdi
0000000140653faf  c3                   ret      
