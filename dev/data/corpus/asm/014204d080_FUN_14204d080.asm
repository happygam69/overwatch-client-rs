; 0x14204d080..0x14204d2a4 linear .pdata disassembly
000000014204d080  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014204d085  57                   push     rdi
000000014204d086  4883ec20             sub      rsp, 0x20
000000014204d08a  8b8138010000         mov      eax, dword ptr [rcx + 0x138]
000000014204d090  498bd8               mov      rbx, r8
000000014204d093  488bf9               mov      rdi, rcx
000000014204d096  4c8bc2               mov      r8, rdx
000000014204d099  898398010000         mov      dword ptr [rbx + 0x198], eax
000000014204d09f  8b8180000000         mov      eax, dword ptr [rcx + 0x80]
000000014204d0a5  898318010000         mov      dword ptr [rbx + 0x118], eax
000000014204d0ab  8b8184000000         mov      eax, dword ptr [rcx + 0x84]
000000014204d0b1  89831c010000         mov      dword ptr [rbx + 0x11c], eax
000000014204d0b7  8b8188000000         mov      eax, dword ptr [rcx + 0x88]
000000014204d0bd  898320010000         mov      dword ptr [rbx + 0x120], eax
000000014204d0c3  0fb64178             movzx    eax, byte ptr [rcx + 0x78]
000000014204d0c7  b9fcff0000           mov      ecx, 0xfffc
000000014204d0cc  2403                 and      al, 3
000000014204d0ce  0fb6d0               movzx    edx, al
000000014204d0d1  0fb78350010000       movzx    eax, word ptr [rbx + 0x150]
000000014204d0d8  6623c1               and      ax, cx
000000014204d0db  660bd0               or       dx, ax
000000014204d0de  66899350010000       mov      word ptr [rbx + 0x150], dx
000000014204d0e5  8b577c               mov      edx, dword ptr [rdi + 0x7c]
000000014204d0e8  899324010000         mov      dword ptr [rbx + 0x124], edx
000000014204d0ee  488b4738             mov      rax, qword ptr [rdi + 0x38]
000000014204d0f2  8b4820               mov      ecx, dword ptr [rax + 0x20]
000000014204d0f5  c1e91f               shr      ecx, 0x1f
000000014204d0f8  84c9                 test     cl, cl
000000014204d0fa  740c                 je       0x14204d108
000000014204d0fc  81e23ffc7ffe         and      edx, 0xfe7ffc3f
000000014204d102  899324010000         mov      dword ptr [rbx + 0x124], edx
000000014204d108  6644898348010000     mov      word ptr [rbx + 0x148], r8w
000000014204d110  b956000000           mov      ecx, 0x56
000000014204d115  0fb787b4000000       movzx    eax, word ptr [rdi + 0xb4]
000000014204d11c  6689834e010000       mov      word ptr [rbx + 0x14e], ax
000000014204d123  0fb787b4000000       movzx    eax, word ptr [rdi + 0xb4]
000000014204d12a  6689834c010000       mov      word ptr [rbx + 0x14c], ax
000000014204d131  b854000000           mov      eax, 0x54
000000014204d136  807f2900             cmp      byte ptr [rdi + 0x29], 0
000000014204d13a  0f44c8               cmove    ecx, eax
000000014204d13d  488b4738             mov      rax, qword ptr [rdi + 0x38]
000000014204d141  0fb71401             movzx    edx, word ptr [rcx + rax]
000000014204d145  0fb78b54010000       movzx    ecx, word ptr [rbx + 0x154]
000000014204d14c  6689934a010000       mov      word ptr [rbx + 0x14a], dx
000000014204d153  498b80b0010000       mov      rax, qword ptr [r8 + 0x1b0]
000000014204d15a  41b8ffff0000         mov      r8d, 0xffff
000000014204d160  66413bc8             cmp      cx, r8w
000000014204d164  7504                 jne      0x14204d16a
000000014204d166  33c9                 xor      ecx, ecx
000000014204d168  eb03                 jmp      0x14204d16d
000000014204d16a  4803cb               add      rcx, rbx
000000014204d16d  c1e203               shl      edx, 3
000000014204d170  4885c0               test     rax, rax
000000014204d173  740d                 je       0x14204d182
000000014204d175  448bc2               mov      r8d, edx
000000014204d178  488bd0               mov      rdx, rax
000000014204d17b  e87061bdff           call     0x141c232f0
000000014204d180  eb05                 jmp      0x14204d187
000000014204d182  e8a962bdff           call     0x141c23430
000000014204d187  8b87d8000000         mov      eax, dword ptr [rdi + 0xd8]
000000014204d18d  ba5fff0000           mov      edx, 0xff5f
000000014204d192  898338010000         mov      dword ptr [rbx + 0x138], eax
000000014204d198  8b87dc000000         mov      eax, dword ptr [rdi + 0xdc]
000000014204d19e  89833c010000         mov      dword ptr [rbx + 0x13c], eax
000000014204d1a4  8b87e0000000         mov      eax, dword ptr [rdi + 0xe0]
000000014204d1aa  898340010000         mov      dword ptr [rbx + 0x140], eax
000000014204d1b0  8b87e4000000         mov      eax, dword ptr [rdi + 0xe4]
000000014204d1b6  898344010000         mov      dword ptr [rbx + 0x144], eax
000000014204d1bc  0fb78350010000       movzx    eax, word ptr [rbx + 0x150]
000000014204d1c3  8b4f70               mov      ecx, dword ptr [rdi + 0x70]
000000014204d1c6  6623c2               and      ax, dx
000000014204d1c9  c1e903               shr      ecx, 3
000000014204d1cc  6683e120             and      cx, 0x20
000000014204d1d0  660bc8               or       cx, ax
000000014204d1d3  b800010000           mov      eax, 0x100
000000014204d1d8  66898b50010000       mov      word ptr [rbx + 0x150], cx
000000014204d1df  8b5770               mov      edx, dword ptr [rdi + 0x70]
000000014204d1e2  c1ea04               shr      edx, 4
000000014204d1e5  66c1e208             shl      dx, 8
000000014204d1e9  6633d1               xor      dx, cx
000000014204d1ec  6623d0               and      dx, ax
000000014204d1ef  6633d1               xor      dx, cx
000000014204d1f2  66899350010000       mov      word ptr [rbx + 0x150], dx
000000014204d1f9  488b4738             mov      rax, qword ptr [rdi + 0x38]
000000014204d1fd  0fb6485a             movzx    ecx, byte ptr [rax + 0x5a]
000000014204d201  80e13c               and      cl, 0x3c
000000014204d204  f6d9                 neg      cl
000000014204d206  b9fffd0000           mov      ecx, 0xfdff
000000014204d20b  661bc0               sbb      ax, ax
000000014204d20e  6623d1               and      dx, cx
000000014204d211  66250002             and      ax, 0x200
000000014204d215  660bc2               or       ax, dx
000000014204d218  ba00040000           mov      edx, 0x400
000000014204d21d  66898350010000       mov      word ptr [rbx + 0x150], ax
000000014204d224  8b4f70               mov      ecx, dword ptr [rdi + 0x70]
000000014204d227  c1e90d               shr      ecx, 0xd
000000014204d22a  66c1e10a             shl      cx, 0xa
000000014204d22e  6633c8               xor      cx, ax
000000014204d231  6623ca               and      cx, dx
000000014204d234  6633c8               xor      cx, ax
000000014204d237  66898b50010000       mov      word ptr [rbx + 0x150], cx
000000014204d23e  0fb64729             movzx    eax, byte ptr [rdi + 0x29]
000000014204d242  2401                 and      al, 1
000000014204d244  0fb6d0               movzx    edx, al
000000014204d247  b8fff70000           mov      eax, 0xf7ff
000000014204d24c  6623c8               and      cx, ax
000000014204d24f  66c1e20b             shl      dx, 0xb
000000014204d253  660bd1               or       dx, cx
000000014204d256  66899350010000       mov      word ptr [rbx + 0x150], dx
000000014204d25d  488b8798000000       mov      rax, qword ptr [rdi + 0x98]
000000014204d264  48f7d8               neg      rax
000000014204d267  b8ffef0000           mov      eax, 0xefff
000000014204d26c  661bc9               sbb      cx, cx
000000014204d26f  6623d0               and      dx, ax
000000014204d272  0fb6839c010000       movzx    eax, byte ptr [rbx + 0x19c]
000000014204d279  6681e10010           and      cx, 0x1000
000000014204d27e  660bca               or       cx, dx
000000014204d281  66898b50010000       mov      word ptr [rbx + 0x150], cx
000000014204d288  807f2900             cmp      byte ptr [rdi + 0x29], 0
000000014204d28c  0f95c1               setne    cl
000000014204d28f  24fe                 and      al, 0xfe
000000014204d291  0ac8                 or       cl, al
000000014204d293  888b9c010000         mov      byte ptr [rbx + 0x19c], cl
000000014204d299  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014204d29e  4883c420             add      rsp, 0x20
000000014204d2a2  5f                   pop      rdi
000000014204d2a3  c3                   ret      
