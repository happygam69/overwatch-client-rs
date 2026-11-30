; 0x142042cc0..0x142042e54 linear .pdata disassembly
0000000142042cc0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142042cc5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142042cca  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142042ccf  57                   push     rdi
0000000142042cd0  4883ec20             sub      rsp, 0x20
0000000142042cd4  488bea               mov      rbp, rdx
0000000142042cd7  488bf9               mov      rdi, rcx
0000000142042cda  bb01000000           mov      ebx, 1
0000000142042cdf  e84c60adff           call     0x141b18d30
0000000142042ce4  8bf0                 mov      esi, eax
0000000142042ce6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142042cf0  8b5720               mov      edx, dword ptr [rdi + 0x20]
0000000142042cf3  90                   nop      
0000000142042cf4  8bc2                 mov      eax, edx
0000000142042cf6  f7c200f0ffff         test     edx, 0xfffff000
0000000142042cfc  0f8587000000         jne      0x142042d89
0000000142042d02  8d8e00100000         lea      ecx, [rsi + 0x1000]
0000000142042d08  f00fb14f20           lock cmpxchg dword ptr [rdi + 0x20], ecx
0000000142042d0d  0f85a2000000         jne      0x142042db5
0000000142042d13  8b4730               mov      eax, dword ptr [rdi + 0x30]
0000000142042d16  488d5f28             lea      rbx, [rdi + 0x28]
0000000142042d1a  83e801               sub      eax, 1
0000000142042d1d  7824                 js       0x142042d43
0000000142042d1f  4863c8               movsxd   rcx, eax
0000000142042d22  488b03               mov      rax, qword ptr [rbx]
0000000142042d25  488d14c8             lea      rdx, [rax + rcx*8]
0000000142042d29  0f1f8000000000       nop      dword ptr [rax]
0000000142042d30  48392a               cmp      qword ptr [rdx], rbp
0000000142042d33  0f84da000000         je       0x142042e13
0000000142042d39  4883ea08             sub      rdx, 8
0000000142042d3d  4883e901             sub      rcx, 1
0000000142042d41  79ed                 jns      0x142042d30
0000000142042d43  48635308             movsxd   rdx, dword ptr [rbx + 8]
0000000142042d47  85d2                 test     edx, edx
0000000142042d49  0f8483000000         je       0x142042dd2
0000000142042d4f  488b03               mov      rax, qword ptr [rbx]
0000000142042d52  4c8d42ff             lea      r8, [rdx - 1]
0000000142042d56  4e8d04c0             lea      r8, [rax + r8*8]
0000000142042d5a  4d85c0               test     r8, r8
0000000142042d5d  7473                 je       0x142042dd2
0000000142042d5f  488d7738             lea      rsi, [rdi + 0x38]
0000000142042d63  493930               cmp      qword ptr [r8], rsi
0000000142042d66  756a                 jne      0x142042dd2
0000000142042d68  498928               mov      qword ptr [r8], rbp
0000000142042d6b  488bcb               mov      rcx, rbx
0000000142042d6e  8b5308               mov      edx, dword ptr [rbx + 8]
0000000142042d71  ffc2                 inc      edx
0000000142042d73  e8a85351fe           call     0x140558120
0000000142042d78  84c0                 test     al, al
0000000142042d7a  7472                 je       0x142042dee
0000000142042d7c  48634b08             movsxd   rcx, dword ptr [rbx + 8]
0000000142042d80  488b03               mov      rax, qword ptr [rbx]
0000000142042d83  488934c8             mov      qword ptr [rax + rcx*8], rsi
0000000142042d87  eb62                 jmp      0x142042deb
0000000142042d89  25ff030000           and      eax, 0x3ff
0000000142042d8e  3bf0                 cmp      esi, eax
0000000142042d90  7515                 jne      0x142042da7
0000000142042d92  8d8a00100000         lea      ecx, [rdx + 0x1000]
0000000142042d98  8bc2                 mov      eax, edx
0000000142042d9a  f00fb14f20           lock cmpxchg dword ptr [rdi + 0x20], ecx
0000000142042d9f  0f846effffff         je       0x142042d13
0000000142042da5  eb0e                 jmp      0x142042db5
0000000142042da7  0fbae20a             bt       edx, 0xa
0000000142042dab  7208                 jb       0x142042db5
0000000142042dad  f0814f2000040000     lock or  dword ptr [rdi + 0x20], 0x400
0000000142042db5  83fb10               cmp      ebx, 0x10
0000000142042db8  7707                 ja       0x142042dc1
0000000142042dba  03db                 add      ebx, ebx
0000000142042dbc  e92fffffff           jmp      0x142042cf0
0000000142042dc1  33c9                 xor      ecx, ecx
0000000142042dc3  bb01000000           mov      ebx, 1
0000000142042dc8  e8735bc0ff           call     0x141c48940
0000000142042dcd  e91effffff           jmp      0x142042cf0
0000000142042dd2  ffc2                 inc      edx
0000000142042dd4  488bcb               mov      rcx, rbx
0000000142042dd7  e8445351fe           call     0x140558120
0000000142042ddc  84c0                 test     al, al
0000000142042dde  740e                 je       0x142042dee
0000000142042de0  48634b08             movsxd   rcx, dword ptr [rbx + 8]
0000000142042de4  488b03               mov      rax, qword ptr [rbx]
0000000142042de7  48892cc8             mov      qword ptr [rax + rcx*8], rbp
0000000142042deb  ff4308               inc      dword ptr [rbx + 8]
0000000142042dee  f0ff450c             lock inc dword ptr [rbp + 0xc]
0000000142042df2  488b5718             mov      rdx, qword ptr [rdi + 0x18]
0000000142042df6  66c787b10500000101   mov      word ptr [rdi + 0x5b1], 0x101
0000000142042dff  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
0000000142042e06  4885c9               test     rcx, rcx
0000000142042e09  7408                 je       0x142042e13
0000000142042e0b  4c8bc7               mov      r8, rdi
0000000142042e0e  e8fd04ffff           call     0x142033310
0000000142042e13  8b4720               mov      eax, dword ptr [rdi + 0x20]
0000000142042e16  90                   nop      
0000000142042e17  0500f0ffff           add      eax, 0xfffff000
0000000142042e1c  a900f03f00           test     eax, 0x3ff000
0000000142042e21  7519                 jne      0x142042e3c
0000000142042e23  a90000c0ff           test     eax, 0xffc00000
0000000142042e28  7410                 je       0x142042e3a
0000000142042e2a  8b4720               mov      eax, dword ptr [rdi + 0x20]
0000000142042e2d  90                   nop      
0000000142042e2e  0500004000           add      eax, 0x400000
0000000142042e33  25000cc0ff           and      eax, 0xffc00c00
0000000142042e38  eb02                 jmp      0x142042e3c
0000000142042e3a  33c0                 xor      eax, eax
0000000142042e3c  874720               xchg     dword ptr [rdi + 0x20], eax
0000000142042e3f  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000142042e44  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142042e49  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142042e4e  4883c420             add      rsp, 0x20
0000000142042e52  5f                   pop      rdi
0000000142042e53  c3                   ret      
