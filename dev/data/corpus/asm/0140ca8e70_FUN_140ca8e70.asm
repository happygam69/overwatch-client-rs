; 0x140ca8e70..0x140ca8fcb linear .pdata disassembly
0000000140ca8e70  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140ca8e75  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140ca8e7a  57                   push     rdi
0000000140ca8e7b  4883ec20             sub      rsp, 0x20
0000000140ca8e7f  448b81a8100000       mov      r8d, dword ptr [rcx + 0x10a8]
0000000140ca8e86  8bda                 mov      ebx, edx
0000000140ca8e88  488bf1               mov      rsi, rcx
0000000140ca8e8b  418d50ff             lea      edx, [r8 - 1]
0000000140ca8e8f  85d2                 test     edx, edx
0000000140ca8e91  783f                 js       0x140ca8ed2
0000000140ca8e93  488b89a0100000       mov      rcx, qword ptr [rcx + 0x10a0]
0000000140ca8e9a  4863c2               movsxd   rax, edx
0000000140ca8e9d  0f1f00               nop      dword ptr [rax]
0000000140ca8ea0  391c81               cmp      dword ptr [rcx + rax*4], ebx
0000000140ca8ea3  740a                 je       0x140ca8eaf
0000000140ca8ea5  ffca                 dec      edx
0000000140ca8ea7  4883e801             sub      rax, 1
0000000140ca8eab  79f3                 jns      0x140ca8ea0
0000000140ca8ead  eb23                 jmp      0x140ca8ed2
0000000140ca8eaf  442bc2               sub      r8d, edx
0000000140ca8eb2  4863c2               movsxd   rax, edx
0000000140ca8eb5  41ffc8               dec      r8d
0000000140ca8eb8  4d63c0               movsxd   r8, r8d
0000000140ca8ebb  49c1e002             shl      r8, 2
0000000140ca8ebf  488d0c81             lea      rcx, [rcx + rax*4]
0000000140ca8ec3  488d5104             lea      rdx, [rcx + 4]
0000000140ca8ec7  e8e4532502           call     0x142efe2b0
0000000140ca8ecc  ff8ea8100000         dec      dword ptr [rsi + 0x10a8]
0000000140ca8ed2  8bbeb8100000         mov      edi, dword ptr [rsi + 0x10b8]
0000000140ca8ed8  83ef01               sub      edi, 1
0000000140ca8edb  0f88da000000         js       0x140ca8fbb
0000000140ca8ee1  4c8b86b0100000       mov      r8, qword ptr [rsi + 0x10b0]
0000000140ca8ee8  4863cf               movsxd   rcx, edi
0000000140ca8eeb  488d144d01000000     lea      rdx, [rcx*2 + 1]
0000000140ca8ef3  4803d1               add      rdx, rcx
0000000140ca8ef6  498d14d0             lea      rdx, [r8 + rdx*8]
0000000140ca8efa  660f1f440000         nop      word ptr [rax + rax]
0000000140ca8f00  391a                 cmp      dword ptr [rdx], ebx
0000000140ca8f02  741c                 je       0x140ca8f20
0000000140ca8f04  ffcf                 dec      edi
0000000140ca8f06  4883ea18             sub      rdx, 0x18
0000000140ca8f0a  4883e901             sub      rcx, 1
0000000140ca8f0e  79f0                 jns      0x140ca8f00
0000000140ca8f10  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000140ca8f15  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140ca8f1a  4883c420             add      rsp, 0x20
0000000140ca8f1e  5f                   pop      rdi
0000000140ca8f1f  c3                   ret      
0000000140ca8f20  4863c7               movsxd   rax, edi
0000000140ca8f23  4c89742430           mov      qword ptr [rsp + 0x30], r14
0000000140ca8f28  488d0c40             lea      rcx, [rax + rax*2]
0000000140ca8f2c  4c8d34cd00000000     lea      r14, [rcx*8]
0000000140ca8f34  4b8b1c06             mov      rbx, qword ptr [r14 + r8]
0000000140ca8f38  4885db               test     rbx, rbx
0000000140ca8f3b  744c                 je       0x140ca8f89
0000000140ca8f3d  f6431801             test     byte ptr [rbx + 0x18], 1
0000000140ca8f41  742a                 je       0x140ca8f6d
0000000140ca8f43  488b0b               mov      rcx, qword ptr [rbx]
0000000140ca8f46  4885c9               test     rcx, rcx
0000000140ca8f49  740c                 je       0x140ca8f57
0000000140ca8f4b  e84070f000           call     0x141baff90
0000000140ca8f50  48c70300000000       mov      qword ptr [rbx], 0
0000000140ca8f57  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000140ca8f5b  4885c9               test     rcx, rcx
0000000140ca8f5e  740d                 je       0x140ca8f6d
0000000140ca8f60  e82b70f000           call     0x141baff90
0000000140ca8f65  48c7430800000000     mov      qword ptr [rbx + 8], 0
0000000140ca8f6d  ba20000000           mov      edx, 0x20
0000000140ca8f72  488bcb               mov      rcx, rbx
0000000140ca8f75  e81670f000           call     0x141baff90
0000000140ca8f7a  488b86b0100000       mov      rax, qword ptr [rsi + 0x10b0]
0000000140ca8f81  49c7040600000000     mov      qword ptr [r14 + rax], 0
0000000140ca8f89  8b86b8100000         mov      eax, dword ptr [rsi + 0x10b8]
0000000140ca8f8f  488b8eb0100000       mov      rcx, qword ptr [rsi + 0x10b0]
0000000140ca8f96  2bc7                 sub      eax, edi
0000000140ca8f98  ffc8                 dec      eax
0000000140ca8f9a  4903ce               add      rcx, r14
0000000140ca8f9d  4898                 cdqe     
0000000140ca8f9f  488d5118             lea      rdx, [rcx + 0x18]
0000000140ca8fa3  4c8d0440             lea      r8, [rax + rax*2]
0000000140ca8fa7  49c1e003             shl      r8, 3
0000000140ca8fab  e800532502           call     0x142efe2b0
0000000140ca8fb0  ff8eb8100000         dec      dword ptr [rsi + 0x10b8]
0000000140ca8fb6  4c8b742430           mov      r14, qword ptr [rsp + 0x30]
0000000140ca8fbb  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000140ca8fc0  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140ca8fc5  4883c420             add      rsp, 0x20
0000000140ca8fc9  5f                   pop      rdi
0000000140ca8fca  c3                   ret      
