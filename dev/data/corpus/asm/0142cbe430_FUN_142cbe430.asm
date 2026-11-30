; 0x142cbe430..0x142cbe5f2 linear .pdata disassembly
0000000142cbe430  85d2                 test     edx, edx
0000000142cbe432  0f88b9010000         js       0x142cbe5f1
0000000142cbe438  53                   push     rbx
0000000142cbe439  57                   push     rdi
0000000142cbe43a  4156                 push     r14
0000000142cbe43c  4883ec30             sub      rsp, 0x30
0000000142cbe440  8b81c4020000         mov      eax, dword ptr [rcx + 0x2c4]
0000000142cbe446  4c8bf2               mov      r14, rdx
0000000142cbe449  498bf8               mov      rdi, r8
0000000142cbe44c  488bd9               mov      rbx, rcx
0000000142cbe44f  413bc6               cmp      eax, r14d
0000000142cbe452  0f8e91010000         jle      0x142cbe5e9
0000000142cbe458  85ff                 test     edi, edi
0000000142cbe45a  0f8889010000         js       0x142cbe5e9
0000000142cbe460  3bc7                 cmp      eax, edi
0000000142cbe462  0f8e81010000         jle      0x142cbe5e9
0000000142cbe468  488b91b8020000       mov      rdx, qword ptr [rcx + 0x2b8]
0000000142cbe46f  48896c2450           mov      qword ptr [rsp + 0x50], rbp
0000000142cbe474  4889742460           mov      qword ptr [rsp + 0x60], rsi
0000000142cbe479  4c89642468           mov      qword ptr [rsp + 0x68], r12
0000000142cbe47e  4963c6               movsxd   rax, r14d
0000000142cbe481  4c896c2428           mov      qword ptr [rsp + 0x28], r13
0000000142cbe486  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000142cbe48b  488d3440             lea      rsi, [rax + rax*2]
0000000142cbe48f  4863c7               movsxd   rax, edi
0000000142cbe492  48c1e606             shl      rsi, 6
0000000142cbe496  4803f2               add      rsi, rdx
0000000142cbe499  488d2c40             lea      rbp, [rax + rax*2]
0000000142cbe49d  48c1e506             shl      rbp, 6
0000000142cbe4a1  0fb686b0000000       movzx    eax, byte ptr [rsi + 0xb0]
0000000142cbe4a8  4803ea               add      rbp, rdx
0000000142cbe4ab  4c637e50             movsxd   r15, dword ptr [rsi + 0x50]
0000000142cbe4af  88442458             mov      byte ptr [rsp + 0x58], al
0000000142cbe4b3  440fb6adb0000000     movzx    r13d, byte ptr [rbp + 0xb0]
0000000142cbe4bb  4c636550             movsxd   r12, dword ptr [rbp + 0x50]
0000000142cbe4bf  413ac5               cmp      al, r13b
0000000142cbe4c2  7509                 jne      0x142cbe4cd
0000000142cbe4c4  453bfc               cmp      r15d, r12d
0000000142cbe4c7  0f8403010000         je       0x142cbe5d0
0000000142cbe4cd  488d9598000000       lea      rdx, [rbp + 0x98]
0000000142cbe4d4  488d8e98000000       lea      rcx, [rsi + 0x98]
0000000142cbe4db  e810ceffff           call     0x142cbb2f0
0000000142cbe4e0  84c0                 test     al, al
0000000142cbe4e2  0f84e8000000         je       0x142cbe5d0
0000000142cbe4e8  8b464c               mov      eax, dword ptr [rsi + 0x4c]
0000000142cbe4eb  39454c               cmp      dword ptr [rbp + 0x4c], eax
0000000142cbe4ee  7f55                 jg       0x142cbe545
0000000142cbe4f0  8b4d48               mov      ecx, dword ptr [rbp + 0x48]
0000000142cbe4f3  83f9ff               cmp      ecx, -1
0000000142cbe4f6  0f8492000000         je       0x142cbe58e
0000000142cbe4fc  4c8b8348030000       mov      r8, qword ptr [rbx + 0x348]
0000000142cbe503  0f1f4000             nop      dword ptr [rax]
0000000142cbe507  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cbe510  4863c1               movsxd   rax, ecx
0000000142cbe513  48d1f8               sar      rax, 1
0000000142cbe516  486bd058             imul     rdx, rax, 0x58
0000000142cbe51a  8bc1                 mov      eax, ecx
0000000142cbe51c  83e001               and      eax, 1
0000000142cbe51f  4903d0               add      rdx, r8
0000000142cbe522  488d0c40             lea      rcx, [rax + rax*2]
0000000142cbe526  488bc2               mov      rax, rdx
0000000142cbe529  48c1e102             shl      rcx, 2
0000000142cbe52d  482bc1               sub      rax, rcx
0000000142cbe530  44397020             cmp      dword ptr [rax + 0x20], r14d
0000000142cbe534  0f8496000000         je       0x142cbe5d0
0000000142cbe53a  8b4c111c             mov      ecx, dword ptr [rcx + rdx + 0x1c]
0000000142cbe53e  83f9ff               cmp      ecx, -1
0000000142cbe541  75cd                 jne      0x142cbe510
0000000142cbe543  eb49                 jmp      0x142cbe58e
0000000142cbe545  8b4e48               mov      ecx, dword ptr [rsi + 0x48]
0000000142cbe548  83f9ff               cmp      ecx, -1
0000000142cbe54b  7441                 je       0x142cbe58e
0000000142cbe54d  4c8b8348030000       mov      r8, qword ptr [rbx + 0x348]
0000000142cbe554  0f1f4000             nop      dword ptr [rax]
0000000142cbe558  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cbe560  4863c1               movsxd   rax, ecx
0000000142cbe563  48d1f8               sar      rax, 1
0000000142cbe566  486bd058             imul     rdx, rax, 0x58
0000000142cbe56a  8bc1                 mov      eax, ecx
0000000142cbe56c  83e001               and      eax, 1
0000000142cbe56f  4903d0               add      rdx, r8
0000000142cbe572  488d0c40             lea      rcx, [rax + rax*2]
0000000142cbe576  488bc2               mov      rax, rdx
0000000142cbe579  48c1e102             shl      rcx, 2
0000000142cbe57d  482bc1               sub      rax, rcx
0000000142cbe580  397820               cmp      dword ptr [rax + 0x20], edi
0000000142cbe583  744b                 je       0x142cbe5d0
0000000142cbe585  8b4c111c             mov      ecx, dword ptr [rcx + rdx + 0x1c]
0000000142cbe589  83f9ff               cmp      ecx, -1
0000000142cbe58c  75d2                 jne      0x142cbe560
0000000142cbe58e  807c245801           cmp      byte ptr [rsp + 0x58], 1
0000000142cbe593  752d                 jne      0x142cbe5c2
0000000142cbe595  4180fd01             cmp      r13b, 1
0000000142cbe599  7527                 jne      0x142cbe5c2
0000000142cbe59b  488b8b88020000       mov      rcx, qword ptr [rbx + 0x288]
0000000142cbe5a2  4d69c4c0010000       imul     r8, r12, 0x1c0
0000000142cbe5a9  4969d7c0010000       imul     rdx, r15, 0x1c0
0000000142cbe5b0  4c03c1               add      r8, rcx
0000000142cbe5b3  4803d1               add      rdx, rcx
0000000142cbe5b6  488bcb               mov      rcx, rbx
0000000142cbe5b9  e85241ffff           call     0x142cb2710
0000000142cbe5be  84c0                 test     al, al
0000000142cbe5c0  740e                 je       0x142cbe5d0
0000000142cbe5c2  448bc7               mov      r8d, edi
0000000142cbe5c5  418bd6               mov      edx, r14d
0000000142cbe5c8  488bcb               mov      rcx, rbx
0000000142cbe5cb  e8001b0000           call     0x142cc00d0
0000000142cbe5d0  4c8b6c2428           mov      r13, qword ptr [rsp + 0x28]
0000000142cbe5d5  4c8b642468           mov      r12, qword ptr [rsp + 0x68]
0000000142cbe5da  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142cbe5df  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000142cbe5e4  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000142cbe5e9  4883c430             add      rsp, 0x30
0000000142cbe5ed  415e                 pop      r14
0000000142cbe5ef  5f                   pop      rdi
0000000142cbe5f0  5b                   pop      rbx
0000000142cbe5f1  c3                   ret      
