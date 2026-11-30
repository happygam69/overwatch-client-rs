; 0x1406511c0..0x140651432 linear .pdata disassembly
00000001406511c0  4055                 push     rbp
00000001406511c2  56                   push     rsi
00000001406511c3  57                   push     rdi
00000001406511c4  4157                 push     r15
00000001406511c6  b8a8100000           mov      eax, 0x10a8
00000001406511cb  e8102b0702           call     0x1426c3ce0
00000001406511d0  482be0               sub      rsp, rax
00000001406511d3  488b05664d4703       mov      rax, qword ptr [rip + 0x3474d66]
00000001406511da  4833c4               xor      rax, rsp
00000001406511dd  4889842490100000     mov      qword ptr [rsp + 0x1090], rax
00000001406511e5  488bf1               mov      rsi, rcx
00000001406511e8  4533ff               xor      r15d, r15d
00000001406511eb  488b89c8070000       mov      rcx, qword ptr [rcx + 0x7c8]
00000001406511f2  488bfa               mov      rdi, rdx
00000001406511f5  bdffffffff           mov      ebp, 0xffffffff
00000001406511fa  4885c9               test     rcx, rcx
00000001406511fd  742b                 je       0x14065122a
00000001406511ff  44387938             cmp      byte ptr [rcx + 0x38], r15b
0000000140651203  750c                 jne      0x140651211
0000000140651205  48890a               mov      qword ptr [rdx], rcx
0000000140651208  f0ff4108             lock inc dword ptr [rcx + 8]
000000014065120c  e901020000           jmp      0x140651412
0000000140651211  8bc5                 mov      eax, ebp
0000000140651213  f00fc14108           lock xadd dword ptr [rcx + 8], eax
0000000140651218  83e801               sub      eax, 1
000000014065121b  7f06                 jg       0x140651223
000000014065121d  488b01               mov      rax, qword ptr [rcx]
0000000140651220  ff5008               call     qword ptr [rax + 8]
0000000140651223  4c89bec8070000       mov      qword ptr [rsi + 0x7c8], r15
000000014065122a  48899c24e0100000     mov      qword ptr [rsp + 0x10e0], rbx
0000000140651232  488d8c2490000000     lea      rcx, [rsp + 0x90]
000000014065123a  33d2                 xor      edx, edx
000000014065123c  4c89b424a0100000     mov      qword ptr [rsp + 0x10a0], r14
0000000140651244  41b800100000         mov      r8d, 0x1000
000000014065124a  e801d78a02           call     0x142efe950
000000014065124f  488d0d5a811f03       lea      rcx, [rip + 0x31f815a]
0000000140651256  44897c2430           mov      dword ptr [rsp + 0x30], r15d
000000014065125b  e880aec901           call     0x1422ec0e0
0000000140651260  4c8d4c2430           lea      r9, [rsp + 0x30]
0000000140651265  4c897c2420           mov      qword ptr [rsp + 0x20], r15
000000014065126a  41b800100000         mov      r8d, 0x1000
0000000140651270  488d942490000000     lea      rdx, [rsp + 0x90]
0000000140651278  488b08               mov      rcx, qword ptr [rax]
000000014065127b  488b01               mov      rax, qword ptr [rcx]
000000014065127e  ff5068               call     qword ptr [rax + 0x68]
0000000140651281  448bf0               mov      r14d, eax
0000000140651284  85c0                 test     eax, eax
0000000140651286  0f859f000000         jne      0x14065132b
000000014065128c  44383d58162003       cmp      byte ptr [rip + 0x3201658], r15b
0000000140651293  7444                 je       0x1406512d9
0000000140651295  f70549162003ffffff00 test     dword ptr [rip + 0x3201649], 0xffffff
000000014065129f  418bd7               mov      edx, r15d
00000001406512a2  762e                 jbe      0x1406512d2
00000001406512a4  4c8d0535162003       lea      r8, [rip + 0x3201635]
00000001406512ab  0f1f440000           nop      dword ptr [rax + rax]
00000001406512b0  8bc2                 mov      eax, edx
00000001406512b2  ffc2                 inc      edx
00000001406512b4  4a8d0c00             lea      rcx, [rax + r8]
00000001406512b8  83e007               and      eax, 7
00000001406512bb  420fb60400           movzx    eax, byte ptr [rax + r8]
00000001406512c0  30410c               xor      byte ptr [rcx + 0xc], al
00000001406512c3  8b051f162003         mov      eax, dword ptr [rip + 0x320161f]
00000001406512c9  25ffffff00           and      eax, 0xffffff
00000001406512ce  3bd0                 cmp      edx, eax
00000001406512d0  72de                 jb       0x1406512b0
00000001406512d2  44883d12162003       mov      byte ptr [rip + 0x3201612], r15b
00000001406512d9  488d0d0c162003       lea      rcx, [rip + 0x320160c]
00000001406512e0  e84bbb0702           call     0x1426cce30
00000001406512e5  488d4c2440           lea      rcx, [rsp + 0x40]
00000001406512ea  48c74424387b000100   mov      qword ptr [rsp + 0x38], 0x1007b
00000001406512f3  488bd8               mov      rbx, rax
00000001406512f6  e8857b5601           call     0x141bb8e80
00000001406512fb  448bc3               mov      r8d, ebx
00000001406512fe  488d15e7152003       lea      rdx, [rip + 0x32015e7]
0000000140651305  488d4c2440           lea      rcx, [rsp + 0x40]
000000014065130a  e8c1935601           call     0x141bba6d0
000000014065130f  488d542438           lea      rdx, [rsp + 0x38]
0000000140651314  488bcf               mov      rcx, rdi
0000000140651317  e864735700           call     0x140bc8680
000000014065131c  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140651321  e87a7b5601           call     0x141bb8ea0
0000000140651326  e9d7000000           jmp      0x140651402
000000014065132b  8b542430             mov      edx, dword ptr [rsp + 0x30]
000000014065132f  488d442478           lea      rax, [rsp + 0x78]
0000000140651334  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000140651339  4c8d442460           lea      r8, [rsp + 0x60]
000000014065133e  48b80f00000000000080 movabs   rax, 0x800000000000000f
0000000140651348  4c897c2468           mov      qword ptr [rsp + 0x68], r15
000000014065134d  488d8c2490000000     lea      rcx, [rsp + 0x90]
0000000140651355  4889442470           mov      qword ptr [rsp + 0x70], rax
000000014065135a  44887c2478           mov      byte ptr [rsp + 0x78], r15b
000000014065135f  e80cd4ca01           call     0x1422fe770
0000000140651364  33d2                 xor      edx, edx
0000000140651366  b998000000           mov      ecx, 0x98
000000014065136b  e8c0eb5501           call     0x141baff30
0000000140651370  488bd8               mov      rbx, rax
0000000140651373  4885c0               test     rax, rax
0000000140651376  7426                 je       0x14065139e
0000000140651378  488bc8               mov      rcx, rax
000000014065137b  e800675700           call     0x140bc7a80
0000000140651380  488d05f9639302       lea      rax, [rip + 0x29363f9]
0000000140651387  44897370             mov      dword ptr [rbx + 0x70], r14d
000000014065138b  488d4b78             lea      rcx, [rbx + 0x78]
000000014065138f  488903               mov      qword ptr [rbx], rax
0000000140651392  488d542460           lea      rdx, [rsp + 0x60]
0000000140651397  e8b4785601           call     0x141bb8c50
000000014065139c  eb03                 jmp      0x1406513a1
000000014065139e  498bdf               mov      rbx, r15
00000001406513a1  488b8ec8070000       mov      rcx, qword ptr [rsi + 0x7c8]
00000001406513a8  483bcb               cmp      rcx, rbx
00000001406513ab  7427                 je       0x1406513d4
00000001406513ad  4885c9               test     rcx, rcx
00000001406513b0  7412                 je       0x1406513c4
00000001406513b2  f00fc16908           lock xadd dword ptr [rcx + 8], ebp
00000001406513b7  8d45ff               lea      eax, [rbp - 1]
00000001406513ba  85c0                 test     eax, eax
00000001406513bc  7f06                 jg       0x1406513c4
00000001406513be  488b01               mov      rax, qword ptr [rcx]
00000001406513c1  ff5008               call     qword ptr [rax + 8]
00000001406513c4  48899ec8070000       mov      qword ptr [rsi + 0x7c8], rbx
00000001406513cb  4885db               test     rbx, rbx
00000001406513ce  7404                 je       0x1406513d4
00000001406513d0  f0ff4308             lock inc dword ptr [rbx + 8]
00000001406513d4  488b86c8070000       mov      rax, qword ptr [rsi + 0x7c8]
00000001406513db  488907               mov      qword ptr [rdi], rax
00000001406513de  4885c0               test     rax, rax
00000001406513e1  7404                 je       0x1406513e7
00000001406513e3  f0ff4008             lock inc dword ptr [rax + 8]
00000001406513e7  48b80000000000000080 movabs   rax, 0x8000000000000000
00000001406513f1  4885442470           test     qword ptr [rsp + 0x70], rax
00000001406513f6  750a                 jne      0x140651402
00000001406513f8  488b4c2460           mov      rcx, qword ptr [rsp + 0x60]
00000001406513fd  e8de144e01           call     0x141b328e0
0000000140651402  488b9c24e0100000     mov      rbx, qword ptr [rsp + 0x10e0]
000000014065140a  4c8bb424a0100000     mov      r14, qword ptr [rsp + 0x10a0]
0000000140651412  488bc7               mov      rax, rdi
0000000140651415  488b8c2490100000     mov      rcx, qword ptr [rsp + 0x1090]
000000014065141d  4833cc               xor      rcx, rsp
0000000140651420  e81b290702           call     0x1426c3d40
0000000140651425  4881c4a8100000       add      rsp, 0x10a8
000000014065142c  415f                 pop      r15
000000014065142e  5f                   pop      rdi
000000014065142f  5e                   pop      rsi
0000000140651430  5d                   pop      rbp
0000000140651431  c3                   ret      
