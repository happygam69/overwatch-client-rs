; 0x142041710..0x142041aab linear .pdata disassembly
0000000142041710  44894c2420           mov      dword ptr [rsp + 0x20], r9d
0000000142041715  53                   push     rbx
0000000142041716  55                   push     rbp
0000000142041717  56                   push     rsi
0000000142041718  57                   push     rdi
0000000142041719  4156                 push     r14
000000014204171b  4883ec20             sub      rsp, 0x20
000000014204171f  8b7118               mov      esi, dword ptr [rcx + 0x18]
0000000142041722  488bd9               mov      rbx, rcx
0000000142041725  8b491c               mov      ecx, dword ptr [rcx + 0x1c]
0000000142041728  ffc6                 inc      esi
000000014204172a  4c89642450           mov      qword ptr [rsp + 0x50], r12
000000014204172f  03c9                 add      ecx, ecx
0000000142041731  4c896c2458           mov      qword ptr [rsp + 0x58], r13
0000000142041736  33ff                 xor      edi, edi
0000000142041738  d1f9                 sar      ecx, 1
000000014204173a  4d8be0               mov      r12, r8
000000014204173d  4c897c2460           mov      qword ptr [rsp + 0x60], r15
0000000142041742  448bea               mov      r13d, edx
0000000142041745  3bf1                 cmp      esi, ecx
0000000142041747  0f8e94000000         jle      0x1420417e1
000000014204174d  85c9                 test     ecx, ecx
000000014204174f  740d                 je       0x14204175e
0000000142041751  8bc1                 mov      eax, ecx
0000000142041753  d1f8                 sar      eax, 1
0000000142041755  03c8                 add      ecx, eax
0000000142041757  3bce                 cmp      ecx, esi
0000000142041759  0f4cce               cmovl    ecx, esi
000000014204175c  8bf1                 mov      esi, ecx
000000014204175e  8bd6                 mov      edx, esi
0000000142041760  488d0db1059c01       lea      rcx, [rip + 0x19c05b1]
0000000142041767  c1e204               shl      edx, 4
000000014204176a  41b801000000         mov      r8d, 1
0000000142041770  e81b1dbeff           call     0x141c23490
0000000142041775  4885c0               test     rax, rax
0000000142041778  8bef                 mov      ebp, edi
000000014204177a  0f45ee               cmovne   ebp, esi
000000014204177d  7404                 je       0x142041783
000000014204177f  8bf7                 mov      esi, edi
0000000142041781  eb14                 jmp      0x142041797
0000000142041783  8b731c               mov      esi, dword ptr [rbx + 0x1c]
0000000142041786  488b4310             mov      rax, qword ptr [rbx + 0x10]
000000014204178a  8d2c36               lea      ebp, [rsi + rsi]
000000014204178d  c1ee1f               shr      esi, 0x1f
0000000142041790  d1fd                 sar      ebp, 1
0000000142041792  4885c0               test     rax, rax
0000000142041795  7462                 je       0x1420417f9
0000000142041797  448b7318             mov      r14d, dword ptr [rbx + 0x18]
000000014204179b  488bc8               mov      rcx, rax
000000014204179e  488b5310             mov      rdx, qword ptr [rbx + 0x10]
00000001420417a2  413bee               cmp      ebp, r14d
00000001420417a5  440f4cf5             cmovl    r14d, ebp
00000001420417a9  4d63c6               movsxd   r8, r14d
00000001420417ac  49c1e004             shl      r8, 4
00000001420417b0  e8fbcaeb00           call     0x142efe2b0
00000001420417b5  4c8bf8               mov      r15, rax
00000001420417b8  397b1c               cmp      dword ptr [rbx + 0x1c], edi
00000001420417bb  7c10                 jl       0x1420417cd
00000001420417bd  488b5310             mov      rdx, qword ptr [rbx + 0x10]
00000001420417c1  488d0d50059c01       lea      rcx, [rip + 0x19c0550]
00000001420417c8  e8c36953fe           call     0x140578190
00000001420417cd  c1e61f               shl      esi, 0x1f
00000001420417d0  0fbaf51f             btr      ebp, 0x1f
00000001420417d4  0bf5                 or       esi, ebp
00000001420417d6  4c897b10             mov      qword ptr [rbx + 0x10], r15
00000001420417da  89731c               mov      dword ptr [rbx + 0x1c], esi
00000001420417dd  44897318             mov      dword ptr [rbx + 0x18], r14d
00000001420417e1  48634b18             movsxd   rcx, dword ptr [rbx + 0x18]
00000001420417e5  410f280424           movaps   xmm0, xmmword ptr [r12]
00000001420417ea  4803c9               add      rcx, rcx
00000001420417ed  488b4310             mov      rax, qword ptr [rbx + 0x10]
00000001420417f1  660f7f04c8           movdqa   xmmword ptr [rax + rcx*8], xmm0
00000001420417f6  ff4318               inc      dword ptr [rbx + 0x18]
00000001420417f9  8b4b6c               mov      ecx, dword ptr [rbx + 0x6c]
00000001420417fc  8b7368               mov      esi, dword ptr [rbx + 0x68]
00000001420417ff  03c9                 add      ecx, ecx
0000000142041801  4c8b642450           mov      r12, qword ptr [rsp + 0x50]
0000000142041806  ffc6                 inc      esi
0000000142041808  d1f9                 sar      ecx, 1
000000014204180a  3bf1                 cmp      esi, ecx
000000014204180c  0f8e96000000         jle      0x1420418a8
0000000142041812  85c9                 test     ecx, ecx
0000000142041814  740d                 je       0x142041823
0000000142041816  8bc1                 mov      eax, ecx
0000000142041818  d1f8                 sar      eax, 1
000000014204181a  03c8                 add      ecx, eax
000000014204181c  3bce                 cmp      ecx, esi
000000014204181e  0f4cce               cmovl    ecx, esi
0000000142041821  8bf1                 mov      esi, ecx
0000000142041823  8d14b500000000       lea      edx, [rsi*4]
000000014204182a  41b801000000         mov      r8d, 1
0000000142041830  488d0de1049c01       lea      rcx, [rip + 0x19c04e1]
0000000142041837  e8541cbeff           call     0x141c23490
000000014204183c  4885c0               test     rax, rax
000000014204183f  8bef                 mov      ebp, edi
0000000142041841  0f45ee               cmovne   ebp, esi
0000000142041844  7404                 je       0x14204184a
0000000142041846  8bf7                 mov      esi, edi
0000000142041848  eb14                 jmp      0x14204185e
000000014204184a  8b736c               mov      esi, dword ptr [rbx + 0x6c]
000000014204184d  488b4360             mov      rax, qword ptr [rbx + 0x60]
0000000142041851  8d2c36               lea      ebp, [rsi + rsi]
0000000142041854  c1ee1f               shr      esi, 0x1f
0000000142041857  d1fd                 sar      ebp, 1
0000000142041859  4885c0               test     rax, rax
000000014204185c  7459                 je       0x1420418b7
000000014204185e  448b7368             mov      r14d, dword ptr [rbx + 0x68]
0000000142041862  488bc8               mov      rcx, rax
0000000142041865  488b5360             mov      rdx, qword ptr [rbx + 0x60]
0000000142041869  413bee               cmp      ebp, r14d
000000014204186c  440f4cf5             cmovl    r14d, ebp
0000000142041870  4d63c6               movsxd   r8, r14d
0000000142041873  49c1e002             shl      r8, 2
0000000142041877  e834caeb00           call     0x142efe2b0
000000014204187c  4c8bf8               mov      r15, rax
000000014204187f  397b6c               cmp      dword ptr [rbx + 0x6c], edi
0000000142041882  7c10                 jl       0x142041894
0000000142041884  488b5360             mov      rdx, qword ptr [rbx + 0x60]
0000000142041888  488d0d89049c01       lea      rcx, [rip + 0x19c0489]
000000014204188f  e8fc6853fe           call     0x140578190
0000000142041894  c1e61f               shl      esi, 0x1f
0000000142041897  0fbaf51f             btr      ebp, 0x1f
000000014204189b  0bf5                 or       esi, ebp
000000014204189d  4c897b60             mov      qword ptr [rbx + 0x60], r15
00000001420418a1  89736c               mov      dword ptr [rbx + 0x6c], esi
00000001420418a4  44897368             mov      dword ptr [rbx + 0x68], r14d
00000001420418a8  48634b68             movsxd   rcx, dword ptr [rbx + 0x68]
00000001420418ac  488b4360             mov      rax, qword ptr [rbx + 0x60]
00000001420418b0  44892c88             mov      dword ptr [rax + rcx*4], r13d
00000001420418b4  ff4368               inc      dword ptr [rbx + 0x68]
00000001420418b7  8b8b8c000000         mov      ecx, dword ptr [rbx + 0x8c]
00000001420418bd  8bb388000000         mov      esi, dword ptr [rbx + 0x88]
00000001420418c3  03c9                 add      ecx, ecx
00000001420418c5  4c8b6c2458           mov      r13, qword ptr [rsp + 0x58]
00000001420418ca  ffc6                 inc      esi
00000001420418cc  d1f9                 sar      ecx, 1
00000001420418ce  3bf1                 cmp      esi, ecx
00000001420418d0  0f8ea8000000         jle      0x14204197e
00000001420418d6  85c9                 test     ecx, ecx
00000001420418d8  740d                 je       0x1420418e7
00000001420418da  8bc1                 mov      eax, ecx
00000001420418dc  d1f8                 sar      eax, 1
00000001420418de  03c8                 add      ecx, eax
00000001420418e0  3bce                 cmp      ecx, esi
00000001420418e2  0f4cce               cmovl    ecx, esi
00000001420418e5  8bf1                 mov      esi, ecx
00000001420418e7  41b801000000         mov      r8d, 1
00000001420418ed  488d0d24049c01       lea      rcx, [rip + 0x19c0424]
00000001420418f4  8bd6                 mov      edx, esi
00000001420418f6  e8951bbeff           call     0x141c23490
00000001420418fb  4885c0               test     rax, rax
00000001420418fe  8bef                 mov      ebp, edi
0000000142041900  0f45ee               cmovne   ebp, esi
0000000142041903  7404                 je       0x142041909
0000000142041905  8bf7                 mov      esi, edi
0000000142041907  eb1a                 jmp      0x142041923
0000000142041909  8bb38c000000         mov      esi, dword ptr [rbx + 0x8c]
000000014204190f  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142041916  8d2c36               lea      ebp, [rsi + rsi]
0000000142041919  c1ee1f               shr      esi, 0x1f
000000014204191c  d1fd                 sar      ebp, 1
000000014204191e  4885c0               test     rax, rax
0000000142041921  7476                 je       0x142041999
0000000142041923  448bb388000000       mov      r14d, dword ptr [rbx + 0x88]
000000014204192a  488bc8               mov      rcx, rax
000000014204192d  488b9380000000       mov      rdx, qword ptr [rbx + 0x80]
0000000142041934  413bee               cmp      ebp, r14d
0000000142041937  440f4cf5             cmovl    r14d, ebp
000000014204193b  4d63c6               movsxd   r8, r14d
000000014204193e  e86dc9eb00           call     0x142efe2b0
0000000142041943  4c8bf8               mov      r15, rax
0000000142041946  39bb8c000000         cmp      dword ptr [rbx + 0x8c], edi
000000014204194c  7c13                 jl       0x142041961
000000014204194e  488b9380000000       mov      rdx, qword ptr [rbx + 0x80]
0000000142041955  488d0dbc039c01       lea      rcx, [rip + 0x19c03bc]
000000014204195c  e82f6853fe           call     0x140578190
0000000142041961  c1e61f               shl      esi, 0x1f
0000000142041964  0fbaf51f             btr      ebp, 0x1f
0000000142041968  0bf5                 or       esi, ebp
000000014204196a  4c89bb80000000       mov      qword ptr [rbx + 0x80], r15
0000000142041971  89b38c000000         mov      dword ptr [rbx + 0x8c], esi
0000000142041977  4489b388000000       mov      dword ptr [rbx + 0x88], r14d
000000014204197e  48638b88000000       movsxd   rcx, dword ptr [rbx + 0x88]
0000000142041985  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204198c  8b542468             mov      edx, dword ptr [rsp + 0x68]
0000000142041990  881401               mov      byte ptr [rcx + rax], dl
0000000142041993  ff8388000000         inc      dword ptr [rbx + 0x88]
0000000142041999  488db398000000       lea      rsi, [rbx + 0x98]
00000001420419a0  8b5608               mov      edx, dword ptr [rsi + 8]
00000001420419a3  488bce               mov      rcx, rsi
00000001420419a6  ffc2                 inc      edx
00000001420419a8  e8736751fe           call     0x140558120
00000001420419ad  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
00000001420419b2  84c0                 test     al, al
00000001420419b4  7413                 je       0x1420419c9
00000001420419b6  48635608             movsxd   rdx, dword ptr [rsi + 8]
00000001420419ba  488b0e               mov      rcx, qword ptr [rsi]
00000001420419bd  488b442470           mov      rax, qword ptr [rsp + 0x70]
00000001420419c2  488904d1             mov      qword ptr [rcx + rdx*8], rax
00000001420419c6  ff4608               inc      dword ptr [rsi + 8]
00000001420419c9  8b8bd4000000         mov      ecx, dword ptr [rbx + 0xd4]
00000001420419cf  8babd0000000         mov      ebp, dword ptr [rbx + 0xd0]
00000001420419d5  03c9                 add      ecx, ecx
00000001420419d7  d1f9                 sar      ecx, 1
00000001420419d9  ffc5                 inc      ebp
00000001420419db  3be9                 cmp      ebp, ecx
00000001420419dd  0f8ea1000000         jle      0x142041a84
00000001420419e3  85c9                 test     ecx, ecx
00000001420419e5  740d                 je       0x1420419f4
00000001420419e7  8bc1                 mov      eax, ecx
00000001420419e9  d1f8                 sar      eax, 1
00000001420419eb  03c8                 add      ecx, eax
00000001420419ed  3bcd                 cmp      ecx, ebp
00000001420419ef  0f4ccd               cmovl    ecx, ebp
00000001420419f2  8be9                 mov      ebp, ecx
00000001420419f4  41b801000000         mov      r8d, 1
00000001420419fa  488d0d17039c01       lea      rcx, [rip + 0x19c0317]
0000000142041a01  8bd5                 mov      edx, ebp
0000000142041a03  e8881abeff           call     0x141c23490
0000000142041a08  4885c0               test     rax, rax
0000000142041a0b  8bf7                 mov      esi, edi
0000000142041a0d  0f45f5               cmovne   esi, ebp
0000000142041a10  751a                 jne      0x142041a2c
0000000142041a12  8bbbd4000000         mov      edi, dword ptr [rbx + 0xd4]
0000000142041a18  488b83c8000000       mov      rax, qword ptr [rbx + 0xc8]
0000000142041a1f  8d343f               lea      esi, [rdi + rdi]
0000000142041a22  c1ef1f               shr      edi, 0x1f
0000000142041a25  d1fe                 sar      esi, 1
0000000142041a27  4885c0               test     rax, rax
0000000142041a2a  7474                 je       0x142041aa0
0000000142041a2c  8babd0000000         mov      ebp, dword ptr [rbx + 0xd0]
0000000142041a32  488bc8               mov      rcx, rax
0000000142041a35  488b93c8000000       mov      rdx, qword ptr [rbx + 0xc8]
0000000142041a3c  3bf5                 cmp      esi, ebp
0000000142041a3e  0f4cee               cmovl    ebp, esi
0000000142041a41  4c63c5               movsxd   r8, ebp
0000000142041a44  e867c8eb00           call     0x142efe2b0
0000000142041a49  83bbd400000000       cmp      dword ptr [rbx + 0xd4], 0
0000000142041a50  4c8bf0               mov      r14, rax
0000000142041a53  7c13                 jl       0x142041a68
0000000142041a55  488b93c8000000       mov      rdx, qword ptr [rbx + 0xc8]
0000000142041a5c  488d0db5029c01       lea      rcx, [rip + 0x19c02b5]
0000000142041a63  e8286753fe           call     0x140578190
0000000142041a68  c1e71f               shl      edi, 0x1f
0000000142041a6b  0fbaf61f             btr      esi, 0x1f
0000000142041a6f  0bfe                 or       edi, esi
0000000142041a71  4c89b3c8000000       mov      qword ptr [rbx + 0xc8], r14
0000000142041a78  89bbd4000000         mov      dword ptr [rbx + 0xd4], edi
0000000142041a7e  89abd0000000         mov      dword ptr [rbx + 0xd0], ebp
0000000142041a84  486393d0000000       movsxd   rdx, dword ptr [rbx + 0xd0]
0000000142041a8b  488b8bc8000000       mov      rcx, qword ptr [rbx + 0xc8]
0000000142041a92  0fb6442478           movzx    eax, byte ptr [rsp + 0x78]
0000000142041a97  88040a               mov      byte ptr [rdx + rcx], al
0000000142041a9a  ff83d0000000         inc      dword ptr [rbx + 0xd0]
0000000142041aa0  4883c420             add      rsp, 0x20
0000000142041aa4  415e                 pop      r14
0000000142041aa6  5f                   pop      rdi
0000000142041aa7  5e                   pop      rsi
0000000142041aa8  5d                   pop      rbp
0000000142041aa9  5b                   pop      rbx
0000000142041aaa  c3                   ret      
