; 0x141fea690..0x141fea838 linear .pdata disassembly
0000000141fea690  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141fea695  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000141fea69a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000141fea69f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000141fea6a4  4156                 push     r14
0000000141fea6a6  4883ec20             sub      rsp, 0x20
0000000141fea6aa  83797400             cmp      dword ptr [rcx + 0x74], 0
0000000141fea6ae  450fb6f1             movzx    r14d, r9b
0000000141fea6b2  410fb6e8             movzx    ebp, r8b
0000000141fea6b6  488bf2               mov      rsi, rdx
0000000141fea6b9  488bf9               mov      rdi, rcx
0000000141fea6bc  7474                 je       0x141fea732
0000000141fea6be  488b1a               mov      rbx, qword ptr [rdx]
0000000141fea6c1  8b5770               mov      edx, dword ptr [rdi + 0x70]
0000000141fea6c4  4c8bdb               mov      r11, rbx
0000000141fea6c7  49c1e315             shl      r11, 0x15
0000000141fea6cb  488bc3               mov      rax, rbx
0000000141fea6ce  48f7d0               not      rax
0000000141fea6d1  4c03d8               add      r11, rax
0000000141fea6d4  498bc3               mov      rax, r11
0000000141fea6d7  48c1e818             shr      rax, 0x18
0000000141fea6db  4933c3               xor      rax, r11
0000000141fea6de  4869c809010000       imul     rcx, rax, 0x109
0000000141fea6e5  488bc1               mov      rax, rcx
0000000141fea6e8  48c1e80e             shr      rax, 0xe
0000000141fea6ec  4833c1               xor      rax, rcx
0000000141fea6ef  486bc815             imul     rcx, rax, 0x15
0000000141fea6f3  85d2                 test     edx, edx
0000000141fea6f5  7416                 je       0x141fea70d
0000000141fea6f7  488bc1               mov      rax, rcx
0000000141fea6fa  48c1e81c             shr      rax, 0x1c
0000000141fea6fe  33c1                 xor      eax, ecx
0000000141fea700  69c801000080         imul     ecx, eax, 0x80000001
0000000141fea706  8d42ff               lea      eax, [rdx - 1]
0000000141fea709  23c8                 and      ecx, eax
0000000141fea70b  eb02                 jmp      0x141fea70f
0000000141fea70d  33c9                 xor      ecx, ecx
0000000141fea70f  488b4778             mov      rax, qword ptr [rdi + 0x78]
0000000141fea713  4863c9               movsxd   rcx, ecx
0000000141fea716  488b04c8             mov      rax, qword ptr [rax + rcx*8]
0000000141fea71a  4885c0               test     rax, rax
0000000141fea71d  7413                 je       0x141fea732
0000000141fea71f  90                   nop      
0000000141fea720  48395818             cmp      qword ptr [rax + 0x18], rbx
0000000141fea724  0f84be000000         je       0x141fea7e8
0000000141fea72a  488b00               mov      rax, qword ptr [rax]
0000000141fea72d  4885c0               test     rax, rax
0000000141fea730  75ee                 jne      0x141fea720
0000000141fea732  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000141fea739  ba28000000           mov      edx, 0x28
0000000141fea73e  488b01               mov      rax, qword ptr [rcx]
0000000141fea741  41b808000000         mov      r8d, 8
0000000141fea747  ff5030               call     qword ptr [rax + 0x30]
0000000141fea74a  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
0000000141fea74f  4c8bc8               mov      r9, rax
0000000141fea752  40886820             mov      byte ptr [rax + 0x20], bpl
0000000141fea756  44887021             mov      byte ptr [rax + 0x21], r14b
0000000141fea75a  c60101               mov      byte ptr [rcx], 1
0000000141fea75d  488b4c2458           mov      rcx, qword ptr [rsp + 0x58]
0000000141fea762  c60101               mov      byte ptr [rcx], 1
0000000141fea765  c7476c01000000       mov      dword ptr [rdi + 0x6c], 1
0000000141fea76c  488b16               mov      rdx, qword ptr [rsi]
0000000141fea76f  48895018             mov      qword ptr [rax + 0x18], rdx
0000000141fea773  48c70000000000       mov      qword ptr [rax], 0
0000000141fea77a  48894008             mov      qword ptr [rax + 8], rax
0000000141fea77e  488bc2               mov      rax, rdx
0000000141fea781  48f7d2               not      rdx
0000000141fea784  48c1e015             shl      rax, 0x15
0000000141fea788  4803c2               add      rax, rdx
0000000141fea78b  488bc8               mov      rcx, rax
0000000141fea78e  48c1e918             shr      rcx, 0x18
0000000141fea792  4833c8               xor      rcx, rax
0000000141fea795  4869c109010000       imul     rax, rcx, 0x109
0000000141fea79c  488d4f60             lea      rcx, [rdi + 0x60]
0000000141fea7a0  488bd0               mov      rdx, rax
0000000141fea7a3  48c1ea0e             shr      rdx, 0xe
0000000141fea7a7  4833d0               xor      rdx, rax
0000000141fea7aa  486bc215             imul     rax, rdx, 0x15
0000000141fea7ae  488bd0               mov      rdx, rax
0000000141fea7b1  48c1ea1c             shr      rdx, 0x1c
0000000141fea7b5  4833d0               xor      rdx, rax
0000000141fea7b8  b801000080           mov      eax, 0x80000001
0000000141fea7bd  480fafd0             imul     rdx, rax
0000000141fea7c1  49895110             mov      qword ptr [r9 + 0x10], rdx
0000000141fea7c5  498bd1               mov      rdx, r9
0000000141fea7c8  e88306b0ff           call     0x141aeae50
0000000141fea7cd  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141fea7d2  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000141fea7d7  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000141fea7dc  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000141fea7e1  4883c420             add      rsp, 0x20
0000000141fea7e5  415e                 pop      r14
0000000141fea7e7  c3                   ret      
0000000141fea7e8  488b4808             mov      rcx, qword ptr [rax + 8]
0000000141fea7ec  4885c9               test     rcx, rcx
0000000141fea7ef  0f843dffffff         je       0x141fea732
0000000141fea7f5  4c8b442458           mov      r8, qword ptr [rsp + 0x58]
0000000141fea7fa  488b542450           mov      rdx, qword ptr [rsp + 0x50]
0000000141fea7ff  41c60000             mov      byte ptr [r8], 0
0000000141fea803  c60200               mov      byte ptr [rdx], 0
0000000141fea806  80792000             cmp      byte ptr [rcx + 0x20], 0
0000000141fea80a  740c                 je       0x141fea818
0000000141fea80c  4084ed               test     bpl, bpl
0000000141fea80f  7507                 jne      0x141fea818
0000000141fea811  c60201               mov      byte ptr [rdx], 1
0000000141fea814  40886920             mov      byte ptr [rcx + 0x20], bpl
0000000141fea818  80792100             cmp      byte ptr [rcx + 0x21], 0
0000000141fea81c  74af                 je       0x141fea7cd
0000000141fea81e  4584f6               test     r14b, r14b
0000000141fea821  75aa                 jne      0x141fea7cd
0000000141fea823  0fb64608             movzx    eax, byte ptr [rsi + 8]
0000000141fea827  c0e807               shr      al, 7
0000000141fea82a  2401                 and      al, 1
0000000141fea82c  8802                 mov      byte ptr [rdx], al
0000000141fea82e  41c60001             mov      byte ptr [r8], 1
0000000141fea832  44887121             mov      byte ptr [rcx + 0x21], r14b
0000000141fea836  eb95                 jmp      0x141fea7cd
