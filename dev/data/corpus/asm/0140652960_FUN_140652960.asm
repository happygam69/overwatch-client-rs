; 0x140652960..0x140652b53 linear .pdata disassembly
0000000140652960  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140652965  57                   push     rdi
0000000140652966  4883ec20             sub      rsp, 0x20
000000014065296a  488bd9               mov      rbx, rcx
000000014065296d  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140652972  e8197f5e00           call     0x140c3a890
0000000140652977  0fb61595571f03       movzx    edx, byte ptr [rip + 0x31f5795]
000000014065297e  0fb638               movzx    edi, byte ptr [rax]
0000000140652981  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000140652988  48c1c817             ror      rax, 0x17
000000014065298c  4833d0               xor      rdx, rax
000000014065298f  90                   nop      
0000000140652990  f9                   stc      
0000000140652991  c0ed00               shr      ch, 0
0000000140652994  762a                 jbe      0x1406529c0
0000000140652996  90                   nop      
0000000140652997  90                   nop      
0000000140652998  6690                 nop      
000000014065299a  76c3                 jbe      0x14065295f
000000014065299c  81c17e910057         add      ecx, 0x5700917e
00000001406529a2  72c4                 jb       0x140652968
00000001406529a4  e88c060100           call     0x140663035
00000001406529a9  81ef5958f658         sub      edi, 0x58f65859
00000001406529af  c7c20e7cce1c         mov      edx, 0x1cce7c0e
00000001406529b5  54                   push     rsp
00000001406529b6  c6c659               mov      dh, 0x59
00000001406529b9  0f85760c0000         jne      0x140653635
00000001406529bf  e876f90000           call     0x14066233a
00000001406529c4  83886e058d488b       or       dword ptr [rax + 0x488d056e], 0xffffff8b
00000001406529cb  05c86b5203           add      eax, 0x3526bc8
00000001406529d0  488d4c2438           lea      rcx, [rsp + 0x38]
00000001406529d5  4833504c             xor      rdx, qword ptr [rax + 0x4c]
00000001406529d9  48b816f0e4878c9f7786 movabs   rax, 0x86779f8c87e4f016
00000001406529e3  4833d0               xor      rdx, rax
00000001406529e6  48b8d22fc62585bf9b30 movabs   rax, 0x309bbf8525c62fd2
00000001406529f0  4803d0               add      rdx, rax
00000001406529f3  4889542438           mov      qword ptr [rsp + 0x38], rdx
00000001406529f8  e87309efff           call     0x140543370
00000001406529fd  488b9bf0000000       mov      rbx, qword ptr [rbx + 0xf0]
0000000140652a04  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140652a09  48c1e704             shl      rdi, 4
0000000140652a0d  48037c2438           add      rdi, qword ptr [rsp + 0x38]
0000000140652a12  e8797e5e00           call     0x140c3a890
0000000140652a17  0fb600               movzx    eax, byte ptr [rax]
0000000140652a1a  4803c0               add      rax, rax
0000000140652a1d  837f0800             cmp      dword ptr [rdi + 8], 0
0000000140652a21  7526                 jne      0x140652a49
0000000140652a23  837cc30800           cmp      dword ptr [rbx + rax*8 + 8], 0
0000000140652a28  750d                 jne      0x140652a37
0000000140652a2a  33c0                 xor      eax, eax
0000000140652a2c  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140652a31  4883c420             add      rsp, 0x20
0000000140652a35  5f                   pop      rdi
0000000140652a36  c3                   ret      
0000000140652a37  488b04c3             mov      rax, qword ptr [rbx + rax*8]
0000000140652a3b  488b00               mov      rax, qword ptr [rax]
0000000140652a3e  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140652a43  4883c420             add      rsp, 0x20
0000000140652a47  5f                   pop      rdi
0000000140652a48  c3                   ret      
0000000140652a49  488b07               mov      rax, qword ptr [rdi]
0000000140652a4c  48b9a9ff70a0157139ba movabs   rcx, 0xba397115a070ffa9
0000000140652a56  488b10               mov      rdx, qword ptr [rax]
0000000140652a59  48b8891a91c7a9aa9440 movabs   rax, 0x4094aaa9c7911a89
0000000140652a63  4833d1               xor      rdx, rcx
0000000140652a66  4803d0               add      rdx, rax
0000000140652a69  0f1f8000000000       nop      dword ptr [rax]
0000000140652a70  7638                 jbe      0x140652aaa
0000000140652a72  86c0                 xchg     al, al
0000000140652a74  7702                 ja       0x140652a78
0000000140652a76  0f8277320000         jb       0x140655cf3
0000000140652a7c  c6c7dc               mov      bh, 0xdc
0000000140652a7f  0f8d148a0000         jge      0x14065b499
0000000140652a85  81eb96ddef74         sub      ebx, 0x74efdd96
0000000140652a8b  80ebe1               sub      bl, 0xe1
0000000140652a8e  c7c0417619d5         mov      eax, 0xd5197641
0000000140652a94  81c0aaa1c572         add      eax, 0x72c5a1aa
0000000140652a9a  5a                   pop      rdx
0000000140652a9b  81c67ea206bf         add      esi, 0xbf06a27e
0000000140652aa1  80e928               sub      cl, 0x28
0000000140652aa4  83c20d               add      edx, 0xd
0000000140652aa7  81b45676e5488bca48b838 xor      dword ptr [rsi + rdx*2 - 0x74b71a8a], 0x38b848ca
0000000140652ab2  dd47fa               fld      qword ptr [rdi - 6]
0000000140652ab5  90                   nop      
0000000140652ab6  a9191148c1           test     eax, 0xc1481119
0000000140652abb  e138                 loope    0x140652af5
0000000140652abd  48c1ea08             shr      rdx, 8
0000000140652ac1  480bca               or       rcx, rdx
0000000140652ac4  4803c8               add      rcx, rax
0000000140652ac7  0fb605fd5b1f03       movzx    eax, byte ptr [rip + 0x31f5bfd]
0000000140652ace  4833c8               xor      rcx, rax
0000000140652ad1  48894c2430           mov      qword ptr [rsp + 0x30], rcx
0000000140652ad6  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140652adb  e8d009efff           call     0x1405434b0
0000000140652ae0  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000140652ae5  488bd0               mov      rdx, rax
0000000140652ae8  48c1e021             shl      rax, 0x21
0000000140652aec  48c1ea1f             shr      rdx, 0x1f
0000000140652af0  480bd0               or       rdx, rax
0000000140652af3  0c00                 or       al, 0
0000000140652af5  86c0                 xchg     al, al
0000000140652af7  7126                 jno      0x140652b1f
0000000140652af9  90                   nop      
0000000140652afa  90                   nop      
0000000140652afb  6690                 nop      
0000000140652afd  e871370100           call     0x140666273
0000000140652b02  c7c5ac86ee45         mov      ebp, 0x45ee86ac
0000000140652b08  0f83d5440000         jae      0x140656fe3
0000000140652b0e  c6c264               mov      dl, 0x64
0000000140652b11  83c785               add      edi, -0x7b
0000000140652b14  80e855               sub      al, 0x55
0000000140652b17  83c041               add      eax, 0x41
0000000140652b1a  80c2ed               add      dl, 0xed
0000000140652b1d  c7c59071047a         mov      ebp, 0x7a047190
0000000140652b23  81c22571d6e8         add      edx, 0xe8d67125
0000000140652b29  80c6bc               add      dh, 0xbc
0000000140652b2c  0f31                 rdtsc    
0000000140652b2e  81ed603997b8         sub      ebp, 0xb8973960
0000000140652b34  2982f2488b0d         sub      dword ptr [rdx + 0xd8b48f2], eax
0000000140652b3a  5a                   pop      rdx
0000000140652b3b  6a52                 push     0x52
0000000140652b3d  03488b               add      ecx, dword ptr [rax - 0x75]
0000000140652b40  5c                   pop      rsp
0000000140652b41  2440                 and      al, 0x40
0000000140652b43  483391ac000000       xor      rdx, qword ptr [rcx + 0xac]
0000000140652b4a  488bc2               mov      rax, rdx
0000000140652b4d  4883c420             add      rsp, 0x20
0000000140652b51  5f                   pop      rdi
0000000140652b52  c3                   ret      
