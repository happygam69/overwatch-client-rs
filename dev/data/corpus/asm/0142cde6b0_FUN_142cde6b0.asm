; 0x142cde6b0..0x142cde8dd linear .pdata disassembly
0000000142cde6b0  488bc4               mov      rax, rsp
0000000142cde6b3  48895810             mov      qword ptr [rax + 0x10], rbx
0000000142cde6b7  48897018             mov      qword ptr [rax + 0x18], rsi
0000000142cde6bb  4156                 push     r14
0000000142cde6bd  4881ece0000000       sub      rsp, 0xe0
0000000142cde6c4  48897808             mov      qword ptr [rax + 8], rdi
0000000142cde6c8  4c8bf2               mov      r14, rdx
0000000142cde6cb  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cde6d0  488bf1               mov      rsi, rcx
0000000142cde6d3  0fb74958             movzx    ecx, word ptr [rcx + 0x58]
0000000142cde6d7  498bd0               mov      rdx, r8
0000000142cde6da  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cde6df  498bf8               mov      rdi, r8
0000000142cde6e2  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cde6e7  440f28e3             movaps   xmm12, xmm3
0000000142cde6eb  e8b057feff           call     0x142cc3ea0
0000000142cde6f0  0fb74e58             movzx    ecx, word ptr [rsi + 0x58]
0000000142cde6f4  498906               mov      qword ptr [r14], rax
0000000142cde6f7  e8c45dfeff           call     0x142cc44c0
0000000142cde6fc  488b5f0c             mov      rbx, qword ptr [rdi + 0xc]
0000000142cde700  440f28d0             movaps   xmm10, xmm0
0000000142cde704  488bcb               mov      rcx, rbx
0000000142cde707  e8945efdff           call     0x142cb45a0
0000000142cde70c  0fb607               movzx    eax, byte ptr [rdi]
0000000142cde70f  440f28d8             movaps   xmm11, xmm0
0000000142cde713  488bbc24f0000000     mov      rdi, qword ptr [rsp + 0xf0]
0000000142cde71b  3c05                 cmp      al, 5
0000000142cde71d  753e                 jne      0x142cde75d
0000000142cde71f  498b0e               mov      rcx, qword ptr [r14]
0000000142cde722  450f59d2             mulps    xmm10, xmm10
0000000142cde726  f3450f59dc           mulss    xmm11, xmm12
0000000142cde72b  410f28ca             movaps   xmm1, xmm10
0000000142cde72f  410fc6ca99           shufps   xmm1, xmm10, 0x99
0000000142cde734  f3440f58d1           addss    xmm10, xmm1
0000000142cde739  0f28c1               movaps   xmm0, xmm1
0000000142cde73c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cde740  f3440f58d0           addss    xmm10, xmm0
0000000142cde745  f3450f51d2           sqrtss   xmm10, xmm10
0000000142cde74a  f3450f59da           mulss    xmm11, xmm10
0000000142cde74f  410f28cb             movaps   xmm1, xmm11
0000000142cde753  e8e8bdffff           call     0x142cda540
0000000142cde758  e9de000000           jmp      0x142cde83b
0000000142cde75d  2c06                 sub      al, 6
0000000142cde75f  3c02                 cmp      al, 2
0000000142cde761  0f87d4000000         ja       0x142cde83b
0000000142cde767  0f29b424d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm6
0000000142cde76f  488bcb               mov      rcx, rbx
0000000142cde772  0f29bc24c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm7
0000000142cde77a  440f298424b0000000   movaps   xmmword ptr [rsp + 0xb0], xmm8
0000000142cde783  440f298c24a0000000   movaps   xmmword ptr [rsp + 0xa0], xmm9
0000000142cde78c  e8af58fdff           call     0x142cb4040
0000000142cde791  488bd3               mov      rdx, rbx
0000000142cde794  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cde799  440f28c8             movaps   xmm9, xmm0
0000000142cde79d  e82e5cfdff           call     0x142cb43d0
0000000142cde7a2  498b0e               mov      rcx, qword ptr [r14]
0000000142cde7a5  450f59d2             mulps    xmm10, xmm10
0000000142cde7a9  0f1038               movups   xmm7, xmmword ptr [rax]
0000000142cde7ac  f3440f104014         movss    xmm8, dword ptr [rax + 0x14]
0000000142cde7b2  f30f107028           movss    xmm6, dword ptr [rax + 0x28]
0000000142cde7b7  410f28ca             movaps   xmm1, xmm10
0000000142cde7bb  410fc6ca99           shufps   xmm1, xmm10, 0x99
0000000142cde7c0  f3440f58d1           addss    xmm10, xmm1
0000000142cde7c5  0f28c1               movaps   xmm0, xmm1
0000000142cde7c8  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cde7cc  f3440f58d0           addss    xmm10, xmm0
0000000142cde7d1  f3450f51d2           sqrtss   xmm10, xmm10
0000000142cde7d6  e8d5baffff           call     0x142cda2b0
0000000142cde7db  498b0e               mov      rcx, qword ptr [r14]
0000000142cde7de  f3440f58c7           addss    xmm8, xmm7
0000000142cde7e3  f3450f59d4           mulss    xmm10, xmm12
0000000142cde7e8  0f28c8               movaps   xmm1, xmm0
0000000142cde7eb  0f57c0               xorps    xmm0, xmm0
0000000142cde7ee  f3440f58c6           addss    xmm8, xmm6
0000000142cde7f3  f3450f59c1           mulss    xmm8, xmm9
0000000142cde7f8  f3440f59056fc53700   mulss    xmm8, dword ptr [rip + 0x37c56f]
0000000142cde801  f3410f51c0           sqrtss   xmm0, xmm8
0000000142cde806  f30f5fc8             maxss    xmm1, xmm0
0000000142cde80a  f3410f59cb           mulss    xmm1, xmm11
0000000142cde80f  f3410f59ca           mulss    xmm1, xmm10
0000000142cde814  e8d7bdffff           call     0x142cda5f0
0000000142cde819  440f288c24a0000000   movaps   xmm9, xmmword ptr [rsp + 0xa0]
0000000142cde822  440f288424b0000000   movaps   xmm8, xmmword ptr [rsp + 0xb0]
0000000142cde82b  0f28bc24c0000000     movaps   xmm7, xmmword ptr [rsp + 0xc0]
0000000142cde833  0f28b424d0000000     movaps   xmm6, xmmword ptr [rsp + 0xd0]
0000000142cde83b  8b4e30               mov      ecx, dword ptr [rsi + 0x30]
0000000142cde83e  440f28642470         movaps   xmm12, xmmword ptr [rsp + 0x70]
0000000142cde844  440f289c2480000000   movaps   xmm11, xmmword ptr [rsp + 0x80]
0000000142cde84d  440f28942490000000   movaps   xmm10, xmmword ptr [rsp + 0x90]
0000000142cde856  394e34               cmp      dword ptr [rsi + 0x34], ecx
0000000142cde859  7557                 jne      0x142cde8b2
0000000142cde85b  8bc1                 mov      eax, ecx
0000000142cde85d  4c8d059cc12900       lea      r8, [rip + 0x29c19c]
0000000142cde864  d1f8                 sar      eax, 1
0000000142cde866  ba10000000           mov      edx, 0x10
0000000142cde86b  03c8                 add      ecx, eax
0000000142cde86d  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cde872  b802000000           mov      eax, 2
0000000142cde877  3bc8                 cmp      ecx, eax
0000000142cde879  0f4cc8               cmovl    ecx, eax
0000000142cde87c  4533c9               xor      r9d, r9d
0000000142cde87f  894e30               mov      dword ptr [rsi + 0x30], ecx
0000000142cde882  8d0ccd00000000       lea      ecx, [rcx*8]
0000000142cde889  e852f6fcff           call     0x142cadee0
0000000142cde88e  4c634634             movsxd   r8, dword ptr [rsi + 0x34]
0000000142cde892  488bc8               mov      rcx, rax
0000000142cde895  488b5628             mov      rdx, qword ptr [rsi + 0x28]
0000000142cde899  488bd8               mov      rbx, rax
0000000142cde89c  49c1e003             shl      r8, 3
0000000142cde8a0  e80bfa2100           call     0x142efe2b0
0000000142cde8a5  488b4e28             mov      rcx, qword ptr [rsi + 0x28]
0000000142cde8a9  e852f6fcff           call     0x142cadf00
0000000142cde8ae  48895e28             mov      qword ptr [rsi + 0x28], rbx
0000000142cde8b2  48635634             movsxd   rdx, dword ptr [rsi + 0x34]
0000000142cde8b6  4c8d9c24e0000000     lea      r11, [rsp + 0xe0]
0000000142cde8be  488b4e28             mov      rcx, qword ptr [rsi + 0x28]
0000000142cde8c2  498b06               mov      rax, qword ptr [r14]
0000000142cde8c5  498b5b18             mov      rbx, qword ptr [r11 + 0x18]
0000000142cde8c9  488904d1             mov      qword ptr [rcx + rdx*8], rax
0000000142cde8cd  498bc6               mov      rax, r14
0000000142cde8d0  ff4634               inc      dword ptr [rsi + 0x34]
0000000142cde8d3  498b7320             mov      rsi, qword ptr [r11 + 0x20]
0000000142cde8d7  498be3               mov      rsp, r11
0000000142cde8da  415e                 pop      r14
0000000142cde8dc  c3                   ret      
