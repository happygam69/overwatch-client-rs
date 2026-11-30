; 0x142043170..0x1420432c4 linear .pdata disassembly
0000000142043170  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142043175  48896c2418           mov      qword ptr [rsp + 0x18], rbp
000000014204317a  4889742420           mov      qword ptr [rsp + 0x20], rsi
000000014204317f  57                   push     rdi
0000000142043180  4883ec20             sub      rsp, 0x20
0000000142043184  488bf2               mov      rsi, rdx
0000000142043187  488bf9               mov      rdi, rcx
000000014204318a  bb01000000           mov      ebx, 1
000000014204318f  e89c5badff           call     0x141b18d30
0000000142043194  8be8                 mov      ebp, eax
0000000142043196  66660f1f840000000000 nop      word ptr [rax + rax]
00000001420431a0  8b5720               mov      edx, dword ptr [rdi + 0x20]
00000001420431a3  90                   nop      
00000001420431a4  8bc2                 mov      eax, edx
00000001420431a6  f7c200f0ffff         test     edx, 0xfffff000
00000001420431ac  753a                 jne      0x1420431e8
00000001420431ae  8d8d00100000         lea      ecx, [rbp + 0x1000]
00000001420431b4  f00fb14f20           lock cmpxchg dword ptr [rdi + 0x20], ecx
00000001420431b9  7555                 jne      0x142043210
00000001420431bb  8b5f30               mov      ebx, dword ptr [rdi + 0x30]
00000001420431be  83eb01               sub      ebx, 1
00000001420431c1  0f88bc000000         js       0x142043283
00000001420431c7  488b4728             mov      rax, qword ptr [rdi + 0x28]
00000001420431cb  4863cb               movsxd   rcx, ebx
00000001420431ce  488d14c8             lea      rdx, [rax + rcx*8]
00000001420431d2  483932               cmp      qword ptr [rdx], rsi
00000001420431d5  7453                 je       0x14204322a
00000001420431d7  ffcb                 dec      ebx
00000001420431d9  4883ea08             sub      rdx, 8
00000001420431dd  4883e901             sub      rcx, 1
00000001420431e1  79ef                 jns      0x1420431d2
00000001420431e3  e99b000000           jmp      0x142043283
00000001420431e8  25ff030000           and      eax, 0x3ff
00000001420431ed  3be8                 cmp      ebp, eax
00000001420431ef  7511                 jne      0x142043202
00000001420431f1  8d8a00100000         lea      ecx, [rdx + 0x1000]
00000001420431f7  8bc2                 mov      eax, edx
00000001420431f9  f00fb14f20           lock cmpxchg dword ptr [rdi + 0x20], ecx
00000001420431fe  74bb                 je       0x1420431bb
0000000142043200  eb0e                 jmp      0x142043210
0000000142043202  0fbae20a             bt       edx, 0xa
0000000142043206  7208                 jb       0x142043210
0000000142043208  f0814f2000040000     lock or  dword ptr [rdi + 0x20], 0x400
0000000142043210  83fb10               cmp      ebx, 0x10
0000000142043213  7704                 ja       0x142043219
0000000142043215  03db                 add      ebx, ebx
0000000142043217  eb87                 jmp      0x1420431a0
0000000142043219  33c9                 xor      ecx, ecx
000000014204321b  bb01000000           mov      ebx, 1
0000000142043220  e81b57c0ff           call     0x141c48940
0000000142043225  e976ffffff           jmp      0x1420431a0
000000014204322a  b8ffffffff           mov      eax, 0xffffffff
000000014204322f  f00fc1460c           lock xadd dword ptr [rsi + 0xc], eax
0000000142043234  83f801               cmp      eax, 1
0000000142043237  751a                 jne      0x142043253
0000000142043239  488b06               mov      rax, qword ptr [rsi]
000000014204323c  488bce               mov      rcx, rsi
000000014204323f  ff5030               call     qword ptr [rax + 0x30]
0000000142043242  84c0                 test     al, al
0000000142043244  750d                 jne      0x142043253
0000000142043246  488b06               mov      rax, qword ptr [rsi]
0000000142043249  ba05000000           mov      edx, 5
000000014204324e  488bce               mov      rcx, rsi
0000000142043251  ff10                 call     qword ptr [rax]
0000000142043253  488b4728             mov      rax, qword ptr [rdi + 0x28]
0000000142043257  4863cb               movsxd   rcx, ebx
000000014204325a  488d0cc8             lea      rcx, [rax + rcx*8]
000000014204325e  8b4730               mov      eax, dword ptr [rdi + 0x30]
0000000142043261  2bc3                 sub      eax, ebx
0000000142043263  488d5108             lea      rdx, [rcx + 8]
0000000142043267  ffc8                 dec      eax
0000000142043269  4c63c0               movsxd   r8, eax
000000014204326c  49c1e003             shl      r8, 3
0000000142043270  e83bb0eb00           call     0x142efe2b0
0000000142043275  ff4f30               dec      dword ptr [rdi + 0x30]
0000000142043278  488bd6               mov      rdx, rsi
000000014204327b  488bcf               mov      rcx, rdi
000000014204327e  e86d240000           call     0x1420456f0
0000000142043283  8b4720               mov      eax, dword ptr [rdi + 0x20]
0000000142043286  90                   nop      
0000000142043287  0500f0ffff           add      eax, 0xfffff000
000000014204328c  a900f03f00           test     eax, 0x3ff000
0000000142043291  7519                 jne      0x1420432ac
0000000142043293  a90000c0ff           test     eax, 0xffc00000
0000000142043298  7410                 je       0x1420432aa
000000014204329a  8b4720               mov      eax, dword ptr [rdi + 0x20]
000000014204329d  90                   nop      
000000014204329e  0500004000           add      eax, 0x400000
00000001420432a3  25000cc0ff           and      eax, 0xffc00c00
00000001420432a8  eb02                 jmp      0x1420432ac
00000001420432aa  33c0                 xor      eax, eax
00000001420432ac  874720               xchg     dword ptr [rdi + 0x20], eax
00000001420432af  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
00000001420432b4  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
00000001420432b9  488b742448           mov      rsi, qword ptr [rsp + 0x48]
00000001420432be  4883c420             add      rsp, 0x20
00000001420432c2  5f                   pop      rdi
00000001420432c3  c3                   ret      
