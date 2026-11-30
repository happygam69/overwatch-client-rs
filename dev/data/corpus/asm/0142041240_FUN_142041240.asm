; 0x142041240..0x1420412bc linear .pdata disassembly
0000000142041240  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142041245  48896c2418           mov      qword ptr [rsp + 0x18], rbp
000000014204124a  4889742420           mov      qword ptr [rsp + 0x20], rsi
000000014204124f  57                   push     rdi
0000000142041250  4883ec20             sub      rsp, 0x20
0000000142041254  488bfa               mov      rdi, rdx
0000000142041257  488911               mov      qword ptr [rcx], rdx
000000014204125a  488bf1               mov      rsi, rcx
000000014204125d  bb01000000           mov      ebx, 1
0000000142041262  bd00040000           mov      ebp, 0x400
0000000142041267  660f1f840000000000   nop      word ptr [rax + rax]
0000000142041270  8b07                 mov      eax, dword ptr [rdi]
0000000142041272  90                   nop      
0000000142041273  a900f4ffff           test     eax, 0xfffff400
0000000142041278  751e                 jne      0x142041298
000000014204127a  f00fb12f             lock cmpxchg dword ptr [rdi], ebp
000000014204127e  7525                 jne      0x1420412a5
0000000142041280  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000142041285  488bc6               mov      rax, rsi
0000000142041288  488b742448           mov      rsi, qword ptr [rsp + 0x48]
000000014204128d  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142041292  4883c420             add      rsp, 0x20
0000000142041296  5f                   pop      rdi
0000000142041297  c3                   ret      
0000000142041298  0fbae00b             bt       eax, 0xb
000000014204129c  7207                 jb       0x1420412a5
000000014204129e  f0810f00080000       lock or  dword ptr [rdi], 0x800
00000001420412a5  83fb10               cmp      ebx, 0x10
00000001420412a8  7704                 ja       0x1420412ae
00000001420412aa  03db                 add      ebx, ebx
00000001420412ac  ebc2                 jmp      0x142041270
00000001420412ae  33c9                 xor      ecx, ecx
00000001420412b0  bb01000000           mov      ebx, 1
00000001420412b5  e88676c0ff           call     0x141c48940
00000001420412ba  ebb4                 jmp      0x142041270
