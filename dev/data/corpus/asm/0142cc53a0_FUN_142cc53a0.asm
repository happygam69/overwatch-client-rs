; 0x142cc53a0..0x142cc557f linear .pdata disassembly
0000000142cc53a0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cc53a5  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cc53aa  57                   push     rdi
0000000142cc53ab  4883ec20             sub      rsp, 0x20
0000000142cc53af  4c8b82b8020000       mov      r8, qword ptr [rdx + 0x2b8]
0000000142cc53b6  488bfa               mov      rdi, rdx
0000000142cc53b9  48634114             movsxd   rax, dword ptr [rcx + 0x14]
0000000142cc53bd  488bd9               mov      rbx, rcx
0000000142cc53c0  48637118             movsxd   rsi, dword ptr [rcx + 0x18]
0000000142cc53c4  4c63591c             movsxd   r11, dword ptr [rcx + 0x1c]
0000000142cc53c8  4c8d1440             lea      r10, [rax + rax*2]
0000000142cc53cc  48634120             movsxd   rax, dword ptr [rcx + 0x20]
0000000142cc53d0  49c1e206             shl      r10, 6
0000000142cc53d4  4d03d0               add      r10, r8
0000000142cc53d7  4c8d0c40             lea      r9, [rax + rax*2]
0000000142cc53db  49c1e106             shl      r9, 6
0000000142cc53df  4d03c8               add      r9, r8
0000000142cc53e2  4c8d8248030000       lea      r8, [rdx + 0x348]
0000000142cc53e9  83feff               cmp      esi, -1
0000000142cc53ec  7420                 je       0x142cc540e
0000000142cc53ee  488bd6               mov      rdx, rsi
0000000142cc53f1  488bc6               mov      rax, rsi
0000000142cc53f4  48d1f8               sar      rax, 1
0000000142cc53f7  486bc858             imul     rcx, rax, 0x58
0000000142cc53fb  83e201               and      edx, 1
0000000142cc53fe  488d0452             lea      rax, [rdx + rdx*2]
0000000142cc5402  488d0c81             lea      rcx, [rcx + rax*4]
0000000142cc5406  498b00               mov      rax, qword ptr [r8]
0000000142cc5409  44895c011c           mov      dword ptr [rcx + rax + 0x1c], r11d
0000000142cc540e  4183fbff             cmp      r11d, -1
0000000142cc5412  7422                 je       0x142cc5436
0000000142cc5414  498bc3               mov      rax, r11
0000000142cc5417  498bd3               mov      rdx, r11
0000000142cc541a  83e001               and      eax, 1
0000000142cc541d  48d1fa               sar      rdx, 1
0000000142cc5420  4883c002             add      rax, 2
0000000142cc5424  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc5428  486bc258             imul     rax, rdx, 0x58
0000000142cc542c  488d0c88             lea      rcx, [rax + rcx*4]
0000000142cc5430  498b00               mov      rax, qword ptr [r8]
0000000142cc5433  893401               mov      dword ptr [rcx + rax], esi
0000000142cc5436  8b430c               mov      eax, dword ptr [rbx + 0xc]
0000000142cc5439  498bf0               mov      rsi, r8
0000000142cc543c  03c0                 add      eax, eax
0000000142cc543e  413b4248             cmp      eax, dword ptr [r10 + 0x48]
0000000142cc5442  750b                 jne      0x142cc544f
0000000142cc5444  45895a48             mov      dword ptr [r10 + 0x48], r11d
0000000142cc5448  488db748030000       lea      rsi, [rdi + 0x348]
0000000142cc544f  41ff4a4c             dec      dword ptr [r10 + 0x4c]
0000000142cc5453  4c635b24             movsxd   r11, dword ptr [rbx + 0x24]
0000000142cc5457  4c635328             movsxd   r10, dword ptr [rbx + 0x28]
0000000142cc545b  4183fbff             cmp      r11d, -1
0000000142cc545f  7423                 je       0x142cc5484
0000000142cc5461  498bd3               mov      rdx, r11
0000000142cc5464  498bc3               mov      rax, r11
0000000142cc5467  48d1f8               sar      rax, 1
0000000142cc546a  486bc858             imul     rcx, rax, 0x58
0000000142cc546e  83e201               and      edx, 1
0000000142cc5471  488d0452             lea      rax, [rdx + rdx*2]
0000000142cc5475  488d0c81             lea      rcx, [rcx + rax*4]
0000000142cc5479  498b00               mov      rax, qword ptr [r8]
0000000142cc547c  4c8bc6               mov      r8, rsi
0000000142cc547f  448954011c           mov      dword ptr [rcx + rax + 0x1c], r10d
0000000142cc5484  4183faff             cmp      r10d, -1
0000000142cc5488  7423                 je       0x142cc54ad
0000000142cc548a  498bc2               mov      rax, r10
0000000142cc548d  498bd2               mov      rdx, r10
0000000142cc5490  83e001               and      eax, 1
0000000142cc5493  48d1fa               sar      rdx, 1
0000000142cc5496  4883c002             add      rax, 2
0000000142cc549a  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc549e  486bc258             imul     rax, rdx, 0x58
0000000142cc54a2  488d0c88             lea      rcx, [rax + rcx*4]
0000000142cc54a6  498b00               mov      rax, qword ptr [r8]
0000000142cc54a9  44891c01             mov      dword ptr [rcx + rax], r11d
0000000142cc54ad  8b430c               mov      eax, dword ptr [rbx + 0xc]
0000000142cc54b0  8d044501000000       lea      eax, [rax*2 + 1]
0000000142cc54b7  413b4148             cmp      eax, dword ptr [r9 + 0x48]
0000000142cc54bb  7504                 jne      0x142cc54c1
0000000142cc54bd  45895148             mov      dword ptr [r9 + 0x48], r10d
0000000142cc54c1  41ff494c             dec      dword ptr [r9 + 0x4c]
0000000142cc54c5  448b4338             mov      r8d, dword ptr [rbx + 0x38]
0000000142cc54c9  4585c0               test     r8d, r8d
0000000142cc54cc  7e15                 jle      0x142cc54e3
0000000142cc54ce  488b5330             mov      rdx, qword ptr [rbx + 0x30]
0000000142cc54d2  488bcf               mov      rcx, rdi
0000000142cc54d5  e866b5ffff           call     0x142cc0a40
0000000142cc54da  33c0                 xor      eax, eax
0000000142cc54dc  48894330             mov      qword ptr [rbx + 0x30], rax
0000000142cc54e0  894338               mov      dword ptr [rbx + 0x38], eax
0000000142cc54e3  807b5000             cmp      byte ptr [rbx + 0x50], 0
0000000142cc54e7  4c63433c             movsxd   r8, dword ptr [rbx + 0x3c]
0000000142cc54eb  498bc8               mov      rcx, r8
0000000142cc54ee  7523                 jne      0x142cc5513
0000000142cc54f0  8b8774030000         mov      eax, dword ptr [rdi + 0x374]
0000000142cc54f6  4b8d1440             lea      rdx, [r8 + r8*2]
0000000142cc54fa  488b8f60030000       mov      rcx, qword ptr [rdi + 0x360]
0000000142cc5501  8904d1               mov      dword ptr [rcx + rdx*8], eax
0000000142cc5504  ff8f68030000         dec      dword ptr [rdi + 0x368]
0000000142cc550a  44898774030000       mov      dword ptr [rdi + 0x374], r8d
0000000142cc5511  eb3b                 jmp      0x142cc554e
0000000142cc5513  48c1e106             shl      rcx, 6
0000000142cc5517  488bd7               mov      rdx, rdi
0000000142cc551a  48038f78030000       add      rcx, qword ptr [rdi + 0x378]
0000000142cc5521  e80a540300           call     0x142cfa930
0000000142cc5526  4c63433c             movsxd   r8, dword ptr [rbx + 0x3c]
0000000142cc552a  8b878c030000         mov      eax, dword ptr [rdi + 0x38c]
0000000142cc5530  498bd0               mov      rdx, r8
0000000142cc5533  488b8f78030000       mov      rcx, qword ptr [rdi + 0x378]
0000000142cc553a  48c1e206             shl      rdx, 6
0000000142cc553e  89040a               mov      dword ptr [rdx + rcx], eax
0000000142cc5541  ff8f80030000         dec      dword ptr [rdi + 0x380]
0000000142cc5547  4489878c030000       mov      dword ptr [rdi + 0x38c], r8d
0000000142cc554e  4863434c             movsxd   rax, dword ptr [rbx + 0x4c]
0000000142cc5552  83f8ff               cmp      eax, -1
0000000142cc5555  7418                 je       0x142cc556f
0000000142cc5557  488bc8               mov      rcx, rax
0000000142cc555a  488b8790040000       mov      rax, qword ptr [rdi + 0x490]
0000000142cc5561  c70488ffffffff       mov      dword ptr [rax + rcx*4], 0xffffffff
0000000142cc5568  c7434cffffffff       mov      dword ptr [rbx + 0x4c], 0xffffffff
0000000142cc556f  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cc5574  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cc5579  4883c420             add      rsp, 0x20
0000000142cc557d  5f                   pop      rdi
0000000142cc557e  c3                   ret      
