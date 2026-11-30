; 0x142042460..0x1420427d4 linear .pdata disassembly
0000000142042460  4057                 push     rdi
0000000142042462  4156                 push     r14
0000000142042464  4157                 push     r15
0000000142042466  4883ec50             sub      rsp, 0x50
000000014204246a  48899c2480000000     mov      qword ptr [rsp + 0x80], rbx
0000000142042472  488bf9               mov      rdi, rcx
0000000142042475  4889742448           mov      qword ptr [rsp + 0x48], rsi
000000014204247a  bb01000000           mov      ebx, 1
000000014204247f  4c89642440           mov      qword ptr [rsp + 0x40], r12
0000000142042484  be00040000           mov      esi, 0x400
0000000142042489  4c8be2               mov      r12, rdx
000000014204248c  0f1f4000             nop      dword ptr [rax]
0000000142042490  8b4750               mov      eax, dword ptr [rdi + 0x50]
0000000142042493  90                   nop      
0000000142042494  a900f4ffff           test     eax, 0xfffff400
0000000142042499  0f85cb020000         jne      0x14204276a
000000014204249f  f00fb17750           lock cmpxchg dword ptr [rdi + 0x50], esi
00000001420424a4  0f85ce020000         jne      0x142042778
00000001420424aa  498d8c24c0000000     lea      rcx, [r12 + 0xc0]
00000001420424b2  c644247000           mov      byte ptr [rsp + 0x70], 0
00000001420424b7  e804e9b2ff           call     0x141b70dc0
00000001420424bc  4533ff               xor      r15d, r15d
00000001420424bf  84c0                 test     al, al
00000001420424c1  0f84b9000000         je       0x142042580
00000001420424c7  418b742408           mov      esi, dword ptr [r12 + 8]
00000001420424cc  418bdf               mov      ebx, r15d
00000001420424cf  85f6                 test     esi, esi
00000001420424d1  0f8ea9000000         jle      0x142042580
00000001420424d7  660f1f840000000000   nop      word ptr [rax + rax]
00000001420424e0  4c8d4c2470           lea      r9, [rsp + 0x70]
00000001420424e5  8bd3                 mov      edx, ebx
00000001420424e7  4c8d442430           lea      r8, [rsp + 0x30]
00000001420424ec  498bcc               mov      rcx, r12
00000001420424ef  e81cf3b2ff           call     0x141b71810
00000001420424f4  03d8                 add      ebx, eax
00000001420424f6  44387c2470           cmp      byte ptr [rsp + 0x70], r15b
00000001420424fb  7479                 je       0x142042576
00000001420424fd  498b0424             mov      rax, qword ptr [r12]
0000000142042501  4863cb               movsxd   rcx, ebx
0000000142042504  8b1488               mov      edx, dword ptr [rax + rcx*4]
0000000142042507  498bcf               mov      rcx, r15
000000014204250a  486387b8000000       movsxd   rax, dword ptr [rdi + 0xb8]
0000000142042511  81e2ffffff3f         and      edx, 0x3fffffff
0000000142042517  85c0                 test     eax, eax
0000000142042519  7e1e                 jle      0x142042539
000000014204251b  4c8bc0               mov      r8, rax
000000014204251e  488b87b0000000       mov      rax, qword ptr [rdi + 0xb0]
0000000142042525  3910                 cmp      dword ptr [rax], edx
0000000142042527  0f8468020000         je       0x142042795
000000014204252d  48ffc1               inc      rcx
0000000142042530  4883c004             add      rax, 4
0000000142042534  493bc8               cmp      rcx, r8
0000000142042537  7cec                 jl       0x142042525
0000000142042539  44887c2428           mov      byte ptr [rsp + 0x28], r15b
000000014204253e  4c8d442430           lea      r8, [rsp + 0x30]
0000000142042543  41b902000000         mov      r9d, 2
0000000142042549  4c897c2420           mov      qword ptr [rsp + 0x20], r15
000000014204254e  488d4f50             lea      rcx, [rdi + 0x50]
0000000142042552  e8b9f1ffff           call     0x142041710
0000000142042557  488b5718             mov      rdx, qword ptr [rdi + 0x18]
000000014204255b  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
0000000142042562  4885c9               test     rcx, rcx
0000000142042565  740f                 je       0x142042576
0000000142042567  4c8bc7               mov      r8, rdi
000000014204256a  e8a10dffff           call     0x142033310
000000014204256f  c687b205000001       mov      byte ptr [rdi + 0x5b2], 1
0000000142042576  ffc3                 inc      ebx
0000000142042578  3bde                 cmp      ebx, esi
000000014204257a  0f8c60ffffff         jl       0x1420424e0
0000000142042580  498d8c24c0010000     lea      rcx, [r12 + 0x1c0]
0000000142042588  4889ac2488000000     mov      qword ptr [rsp + 0x88], rbp
0000000142042590  e82be8b2ff           call     0x141b70dc0
0000000142042595  84c0                 test     al, al
0000000142042597  0f84be000000         je       0x14204265b
000000014204259d  418bac2408010000     mov      ebp, dword ptr [r12 + 0x108]
00000001420425a5  418bdf               mov      ebx, r15d
00000001420425a8  85ed                 test     ebp, ebp
00000001420425aa  0f8eab000000         jle      0x14204265b
00000001420425b0  4c8d4c2470           lea      r9, [rsp + 0x70]
00000001420425b5  8bd3                 mov      edx, ebx
00000001420425b7  4c8d442430           lea      r8, [rsp + 0x30]
00000001420425bc  498d8c2400010000     lea      rcx, [r12 + 0x100]
00000001420425c4  e897f2b2ff           call     0x141b71860
00000001420425c9  03d8                 add      ebx, eax
00000001420425cb  44387c2470           cmp      byte ptr [rsp + 0x70], r15b
00000001420425d0  747f                 je       0x142042651
00000001420425d2  498b842400010000     mov      rax, qword ptr [r12 + 0x100]
00000001420425da  4863cb               movsxd   rcx, ebx
00000001420425dd  8b1488               mov      edx, dword ptr [rax + rcx*4]
00000001420425e0  498bcf               mov      rcx, r15
00000001420425e3  486387b8000000       movsxd   rax, dword ptr [rdi + 0xb8]
00000001420425ea  81e2ffffff3f         and      edx, 0x3fffffff
00000001420425f0  85c0                 test     eax, eax
00000001420425f2  7e20                 jle      0x142042614
00000001420425f4  4c8bc0               mov      r8, rax
00000001420425f7  488b87b0000000       mov      rax, qword ptr [rdi + 0xb0]
00000001420425fe  6690                 nop      
0000000142042600  3910                 cmp      dword ptr [rax], edx
0000000142042602  0f84a2010000         je       0x1420427aa
0000000142042608  48ffc1               inc      rcx
000000014204260b  4883c004             add      rax, 4
000000014204260f  493bc8               cmp      rcx, r8
0000000142042612  7cec                 jl       0x142042600
0000000142042614  44887c2428           mov      byte ptr [rsp + 0x28], r15b
0000000142042619  4c8d442430           lea      r8, [rsp + 0x30]
000000014204261e  41b902000000         mov      r9d, 2
0000000142042624  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000142042629  488d4f50             lea      rcx, [rdi + 0x50]
000000014204262d  e8def0ffff           call     0x142041710
0000000142042632  488b5718             mov      rdx, qword ptr [rdi + 0x18]
0000000142042636  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
000000014204263d  4885c9               test     rcx, rcx
0000000142042640  740f                 je       0x142042651
0000000142042642  4c8bc7               mov      r8, rdi
0000000142042645  e8c60cffff           call     0x142033310
000000014204264a  c687b205000001       mov      byte ptr [rdi + 0x5b2], 1
0000000142042651  ffc3                 inc      ebx
0000000142042653  3bdd                 cmp      ebx, ebp
0000000142042655  0f8c55ffffff         jl       0x1420425b0
000000014204265b  498db42400020000     lea      rsi, [r12 + 0x200]
0000000142042663  488d8ed8000000       lea      rcx, [rsi + 0xd8]
000000014204266a  e851e7b2ff           call     0x141b70dc0
000000014204266f  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
0000000142042674  84c0                 test     al, al
0000000142042676  0f84b3000000         je       0x14204272f
000000014204267c  8b6e08               mov      ebp, dword ptr [rsi + 8]
000000014204267f  418bdf               mov      ebx, r15d
0000000142042682  85ed                 test     ebp, ebp
0000000142042684  0f8ea5000000         jle      0x14204272f
000000014204268a  660f1f440000         nop      word ptr [rax + rax]
0000000142042690  4c8d4c2470           lea      r9, [rsp + 0x70]
0000000142042695  8bd3                 mov      edx, ebx
0000000142042697  4c8d442430           lea      r8, [rsp + 0x30]
000000014204269c  488bce               mov      rcx, rsi
000000014204269f  e80cf2b2ff           call     0x141b718b0
00000001420426a4  03d8                 add      ebx, eax
00000001420426a6  44387c2470           cmp      byte ptr [rsp + 0x70], r15b
00000001420426ab  7478                 je       0x142042725
00000001420426ad  488b06               mov      rax, qword ptr [rsi]
00000001420426b0  4863cb               movsxd   rcx, ebx
00000001420426b3  8b1488               mov      edx, dword ptr [rax + rcx*4]
00000001420426b6  498bcf               mov      rcx, r15
00000001420426b9  486387b8000000       movsxd   rax, dword ptr [rdi + 0xb8]
00000001420426c0  81e2ffffff3f         and      edx, 0x3fffffff
00000001420426c6  85c0                 test     eax, eax
00000001420426c8  7e1e                 jle      0x1420426e8
00000001420426ca  4c8bc0               mov      r8, rax
00000001420426cd  488b87b0000000       mov      rax, qword ptr [rdi + 0xb0]
00000001420426d4  3910                 cmp      dword ptr [rax], edx
00000001420426d6  0f84e3000000         je       0x1420427bf
00000001420426dc  48ffc1               inc      rcx
00000001420426df  4883c004             add      rax, 4
00000001420426e3  493bc8               cmp      rcx, r8
00000001420426e6  7cec                 jl       0x1420426d4
00000001420426e8  44887c2428           mov      byte ptr [rsp + 0x28], r15b
00000001420426ed  4c8d442430           lea      r8, [rsp + 0x30]
00000001420426f2  41b902000000         mov      r9d, 2
00000001420426f8  4c897c2420           mov      qword ptr [rsp + 0x20], r15
00000001420426fd  488d4f50             lea      rcx, [rdi + 0x50]
0000000142042701  e80af0ffff           call     0x142041710
0000000142042706  488b5718             mov      rdx, qword ptr [rdi + 0x18]
000000014204270a  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
0000000142042711  4885c9               test     rcx, rcx
0000000142042714  740f                 je       0x142042725
0000000142042716  4c8bc7               mov      r8, rdi
0000000142042719  e8f20bffff           call     0x142033310
000000014204271e  c687b205000001       mov      byte ptr [rdi + 0x5b2], 1
0000000142042725  ffc3                 inc      ebx
0000000142042727  3bdd                 cmp      ebx, ebp
0000000142042729  0f8c61ffffff         jl       0x142042690
000000014204272f  488b5718             mov      rdx, qword ptr [rdi + 0x18]
0000000142042733  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142042738  488bac2488000000     mov      rbp, qword ptr [rsp + 0x88]
0000000142042740  488b9c2480000000     mov      rbx, qword ptr [rsp + 0x80]
0000000142042748  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
000000014204274f  4885c9               test     rcx, rcx
0000000142042752  7408                 je       0x14204275c
0000000142042754  4c8bc7               mov      r8, rdi
0000000142042757  e8b40bffff           call     0x142033310
000000014204275c  44877f50             xchg     dword ptr [rdi + 0x50], r15d
0000000142042760  4883c450             add      rsp, 0x50
0000000142042764  415f                 pop      r15
0000000142042766  415e                 pop      r14
0000000142042768  5f                   pop      rdi
0000000142042769  c3                   ret      
000000014204276a  0fbae00b             bt       eax, 0xb
000000014204276e  7208                 jb       0x142042778
0000000142042770  f0814f5000080000     lock or  dword ptr [rdi + 0x50], 0x800
0000000142042778  83fb10               cmp      ebx, 0x10
000000014204277b  7707                 ja       0x142042784
000000014204277d  03db                 add      ebx, ebx
000000014204277f  e90cfdffff           jmp      0x142042490
0000000142042784  33c9                 xor      ecx, ecx
0000000142042786  bb01000000           mov      ebx, 1
000000014204278b  e8b061c0ff           call     0x141c48940
0000000142042790  e9fbfcffff           jmp      0x142042490
0000000142042795  488b4760             mov      rax, qword ptr [rdi + 0x60]
0000000142042799  4803c9               add      rcx, rcx
000000014204279c  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
00000001420427a1  0f2904c8             movaps   xmmword ptr [rax + rcx*8], xmm0
00000001420427a5  e9ccfdffff           jmp      0x142042576
00000001420427aa  488b4760             mov      rax, qword ptr [rdi + 0x60]
00000001420427ae  4803c9               add      rcx, rcx
00000001420427b1  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
00000001420427b6  0f2904c8             movaps   xmmword ptr [rax + rcx*8], xmm0
00000001420427ba  e992feffff           jmp      0x142042651
00000001420427bf  488b4760             mov      rax, qword ptr [rdi + 0x60]
00000001420427c3  4803c9               add      rcx, rcx
00000001420427c6  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
00000001420427cb  0f2904c8             movaps   xmmword ptr [rax + rcx*8], xmm0
00000001420427cf  e951ffffff           jmp      0x142042725
