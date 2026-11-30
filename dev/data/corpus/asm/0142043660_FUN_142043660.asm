; 0x142043660..0x142044058 linear .pdata disassembly
0000000142043660  4053                 push     rbx
0000000142043662  57                   push     rdi
0000000142043663  4155                 push     r13
0000000142043665  4156                 push     r14
0000000142043667  4883ec68             sub      rsp, 0x68
000000014204366b  488b05ce28a801       mov      rax, qword ptr [rip + 0x1a828ce]
0000000142043672  4833c4               xor      rax, rsp
0000000142043675  4889442458           mov      qword ptr [rsp + 0x58], rax
000000014204367a  80b9b105000000       cmp      byte ptr [rcx + 0x5b1], 0
0000000142043681  4c8be9               mov      r13, rcx
0000000142043684  488b4118             mov      rax, qword ptr [rcx + 0x18]
0000000142043688  c681b305000000       mov      byte ptr [rcx + 0x5b3], 0
000000014204368f  488b9050020000       mov      rdx, qword ptr [rax + 0x250]
0000000142043696  8b82d8060000         mov      eax, dword ptr [rdx + 0x6d8]
000000014204369c  8981a8050000         mov      dword ptr [rcx + 0x5a8], eax
00000001420436a2  740f                 je       0x1420436b3
00000001420436a4  33d2                 xor      edx, edx
00000001420436a6  e845200000           call     0x1420456f0
00000001420436ab  41c685b105000000     mov      byte ptr [r13 + 0x5b1], 0
00000001420436b3  4180bdb205000000     cmp      byte ptr [r13 + 0x5b2], 0
00000001420436bb  4889b424a0000000     mov      qword ptr [rsp + 0xa0], rsi
00000001420436c3  745a                 je       0x14204371f
00000001420436c5  498b4518             mov      rax, qword ptr [r13 + 0x18]
00000001420436c9  488b98a8020000       mov      rbx, qword ptr [rax + 0x2a8]
00000001420436d0  4885db               test     rbx, rbx
00000001420436d3  7442                 je       0x142043717
00000001420436d5  48bfee0bfad39bd6b73c movabs   rdi, 0x3cb7d69bd3fa0bee
00000001420436df  48be1dbe86fb3331be74 movabs   rsi, 0x74be3133fb86be1d
00000001420436e9  0f1f8000000000       nop      dword ptr [rax]
00000001420436f0  488b8b60020000       mov      rcx, qword ptr [rbx + 0x260]
00000001420436f7  482bcf               sub      rcx, rdi
00000001420436fa  4833ce               xor      rcx, rsi
00000001420436fd  48c1c905             ror      rcx, 5
0000000142043701  4885c9               test     rcx, rcx
0000000142043704  7405                 je       0x14204370b
0000000142043706  e815e6ffff           call     0x142041d20
000000014204370b  488b9ba0020000       mov      rbx, qword ptr [rbx + 0x2a0]
0000000142043712  4885db               test     rbx, rbx
0000000142043715  75d9                 jne      0x1420436f0
0000000142043717  41c685b205000000     mov      byte ptr [r13 + 0x5b2], 0
000000014204371f  bb01000000           mov      ebx, 1
0000000142043724  b900040000           mov      ecx, 0x400
0000000142043729  0f1f8000000000       nop      dword ptr [rax]
0000000142043730  418b8530010000       mov      eax, dword ptr [r13 + 0x130]
0000000142043737  90                   nop      
0000000142043738  a900f4ffff           test     eax, 0xfffff400
000000014204373d  0f858f000000         jne      0x1420437d2
0000000142043743  f0410fb18d30010000   lock cmpxchg dword ptr [r13 + 0x130], ecx
000000014204374c  0f8592000000         jne      0x1420437e4
0000000142043752  418bbd98010000       mov      edi, dword ptr [r13 + 0x198]
0000000142043759  83ef01               sub      edi, 1
000000014204375c  4889ac2498000000     mov      qword ptr [rsp + 0x98], rbp
0000000142043764  4c89a424a8000000     mov      qword ptr [rsp + 0xa8], r12
000000014204376c  4c897c2460           mov      qword ptr [rsp + 0x60], r15
0000000142043771  0f8826020000         js       0x14204399d
0000000142043777  4863f7               movsxd   rsi, edi
000000014204377a  4c8d2517b31502       lea      r12, [rip + 0x215b317]
0000000142043781  4c8bf6               mov      r14, rsi
0000000142043784  49c1e604             shl      r14, 4
0000000142043788  4c8d3cf500000000     lea      r15, [rsi*8]
0000000142043790  488d2cb500000000     lea      rbp, [rsi*4]
0000000142043798  0f1f840000000000     nop      dword ptr [rax + rax]
00000001420437a0  498b85f8010000       mov      rax, qword ptr [r13 + 0x1f8]
00000001420437a7  803c0600             cmp      byte ptr [rsi + rax], 0
00000001420437ab  7475                 je       0x142043822
00000001420437ad  4d8b8dc8010000       mov      r9, qword ptr [r13 + 0x1c8]
00000001420437b4  33c9                 xor      ecx, ecx
00000001420437b6  498bc4               mov      rax, r12
00000001420437b9  4b8b1439             mov      rdx, qword ptr [r9 + r15]
00000001420437bd  0f1f00               nop      dword ptr [rax]
00000001420437c0  483b10               cmp      rdx, qword ptr [rax]
00000001420437c3  743c                 je       0x142043801
00000001420437c5  ffc1                 inc      ecx
00000001420437c7  4883c008             add      rax, 8
00000001420437cb  83f902               cmp      ecx, 2
00000001420437ce  72f0                 jb       0x1420437c0
00000001420437d0  eb41                 jmp      0x142043813
00000001420437d2  0fbae00b             bt       eax, 0xb
00000001420437d6  720c                 jb       0x1420437e4
00000001420437d8  f041818d3001000000080000 lock or  dword ptr [r13 + 0x130], 0x800
00000001420437e4  83fb10               cmp      ebx, 0x10
00000001420437e7  7707                 ja       0x1420437f0
00000001420437e9  03db                 add      ebx, ebx
00000001420437eb  e940ffffff           jmp      0x142043730
00000001420437f0  33c9                 xor      ecx, ecx
00000001420437f2  bb01000000           mov      ebx, 1
00000001420437f7  e84451c0ff           call     0x141c48940
00000001420437fc  e923ffffff           jmp      0x142043724
0000000142043801  410fb685b0050000     movzx    eax, byte ptr [r13 + 0x5b0]
0000000142043809  0fb3c8               btr      eax, ecx
000000014204380c  418885b0050000       mov      byte ptr [r13 + 0x5b0], al
0000000142043813  498b14f1             mov      rdx, qword ptr [r9 + rsi*8]
0000000142043817  4533c0               xor      r8d, r8d
000000014204381a  498bcd               mov      rcx, r13
000000014204381d  e89ef4ffff           call     0x142042cc0
0000000142043822  498b85b0010000       mov      rax, qword ptr [r13 + 0x1b0]
0000000142043829  498b9590010000       mov      rdx, qword ptr [r13 + 0x190]
0000000142043830  0fb60c06             movzx    ecx, byte ptr [rsi + rax]
0000000142043834  80f903               cmp      cl, 3
0000000142043837  7545                 jne      0x14204387e
0000000142043839  8b142a               mov      edx, dword ptr [rdx + rbp]
000000014204383c  498bcd               mov      rcx, r13
000000014204383f  e86c2e0000           call     0x1420466b0
0000000142043844  84c0                 test     al, al
0000000142043846  0f8434010000         je       0x142043980
000000014204384c  418b8548010000       mov      eax, dword ptr [r13 + 0x148]
0000000142043853  ffc8                 dec      eax
0000000142043855  3bf8                 cmp      edi, eax
0000000142043857  741c                 je       0x142043875
0000000142043859  49638548010000       movsxd   rax, dword ptr [r13 + 0x148]
0000000142043860  498b8d40010000       mov      rcx, qword ptr [r13 + 0x140]
0000000142043867  4803c0               add      rax, rax
000000014204386a  0f2844c1f0           movaps   xmm0, xmmword ptr [rcx + rax*8 - 0x10]
000000014204386f  66420f7f0431         movdqa   xmmword ptr [rcx + r14], xmm0
0000000142043875  41ff8d48010000       dec      dword ptr [r13 + 0x148]
000000014204387c  eb5a                 jmp      0x1420438d8
000000014204387e  8b14b2               mov      edx, dword ptr [rdx + rsi*4]
0000000142043881  498d9d48010000       lea      rbx, [r13 + 0x148]
0000000142043888  80f902               cmp      cl, 2
000000014204388b  498bcd               mov      rcx, r13
000000014204388e  751c                 jne      0x1420438ac
0000000142043890  4d8b8540010000       mov      r8, qword ptr [r13 + 0x140]
0000000142043897  4d03c6               add      r8, r14
000000014204389a  e821100000           call     0x1420448c0
000000014204389f  418b8548010000       mov      eax, dword ptr [r13 + 0x148]
00000001420438a6  ffc8                 dec      eax
00000001420438a8  3bf8                 cmp      edi, eax
00000001420438aa  eb10                 jmp      0x1420438bc
00000001420438ac  e8ff2d0000           call     0x1420466b0
00000001420438b1  418b8d48010000       mov      ecx, dword ptr [r13 + 0x148]
00000001420438b8  ffc9                 dec      ecx
00000001420438ba  3bf9                 cmp      edi, ecx
00000001420438bc  7418                 je       0x1420438d6
00000001420438be  486303               movsxd   rax, dword ptr [rbx]
00000001420438c1  498b8d40010000       mov      rcx, qword ptr [r13 + 0x140]
00000001420438c8  4803c0               add      rax, rax
00000001420438cb  0f2844c1f0           movaps   xmm0, xmmword ptr [rcx + rax*8 - 0x10]
00000001420438d0  66420f7f0431         movdqa   xmmword ptr [rcx + r14], xmm0
00000001420438d6  ff0b                 dec      dword ptr [rbx]
00000001420438d8  418b8598010000       mov      eax, dword ptr [r13 + 0x198]
00000001420438df  ffc8                 dec      eax
00000001420438e1  3bf8                 cmp      edi, eax
00000001420438e3  7415                 je       0x1420438fa
00000001420438e5  49638598010000       movsxd   rax, dword ptr [r13 + 0x198]
00000001420438ec  498b9590010000       mov      rdx, qword ptr [r13 + 0x190]
00000001420438f3  8b4c82fc             mov      ecx, dword ptr [rdx + rax*4 - 4]
00000001420438f7  890cb2               mov      dword ptr [rdx + rsi*4], ecx
00000001420438fa  41ff8d98010000       dec      dword ptr [r13 + 0x198]
0000000142043901  418b85b8010000       mov      eax, dword ptr [r13 + 0x1b8]
0000000142043908  ffc8                 dec      eax
000000014204390a  3bf8                 cmp      edi, eax
000000014204390c  7416                 je       0x142043924
000000014204390e  498b95b0010000       mov      rdx, qword ptr [r13 + 0x1b0]
0000000142043915  496385b8010000       movsxd   rax, dword ptr [r13 + 0x1b8]
000000014204391c  0fb64c10ff           movzx    ecx, byte ptr [rax + rdx - 1]
0000000142043921  880c32               mov      byte ptr [rdx + rsi], cl
0000000142043924  41ff8db8010000       dec      dword ptr [r13 + 0x1b8]
000000014204392b  418b85d0010000       mov      eax, dword ptr [r13 + 0x1d0]
0000000142043932  ffc8                 dec      eax
0000000142043934  3bf8                 cmp      edi, eax
0000000142043936  7417                 je       0x14204394f
0000000142043938  496385d0010000       movsxd   rax, dword ptr [r13 + 0x1d0]
000000014204393f  498b95c8010000       mov      rdx, qword ptr [r13 + 0x1c8]
0000000142043946  488b4cc2f8           mov      rcx, qword ptr [rdx + rax*8 - 8]
000000014204394b  48890cf2             mov      qword ptr [rdx + rsi*8], rcx
000000014204394f  41ff8dd0010000       dec      dword ptr [r13 + 0x1d0]
0000000142043956  418b8500020000       mov      eax, dword ptr [r13 + 0x200]
000000014204395d  ffc8                 dec      eax
000000014204395f  3bf8                 cmp      edi, eax
0000000142043961  7416                 je       0x142043979
0000000142043963  498b95f8010000       mov      rdx, qword ptr [r13 + 0x1f8]
000000014204396a  49638500020000       movsxd   rax, dword ptr [r13 + 0x200]
0000000142043971  0fb64c10ff           movzx    ecx, byte ptr [rax + rdx - 1]
0000000142043976  880c32               mov      byte ptr [rdx + rsi], cl
0000000142043979  41ff8d00020000       dec      dword ptr [r13 + 0x200]
0000000142043980  48ffce               dec      rsi
0000000142043983  4983ee10             sub      r14, 0x10
0000000142043987  4983c7f8             add      r15, -8
000000014204398b  4883c5fc             add      rbp, -4
000000014204398f  83ef01               sub      edi, 1
0000000142043992  0f8908feffff         jns      0x1420437a0
0000000142043998  b900040000           mov      ecx, 0x400
000000014204399d  33c0                 xor      eax, eax
000000014204399f  bb01000000           mov      ebx, 1
00000001420439a4  41878530010000       xchg     dword ptr [r13 + 0x130], eax
00000001420439ab  0f1f440000           nop      dword ptr [rax + rax]
00000001420439b0  418b4550             mov      eax, dword ptr [r13 + 0x50]
00000001420439b4  90                   nop      
00000001420439b5  a900f4ffff           test     eax, 0xfffff400
00000001420439ba  0f858f000000         jne      0x142043a4f
00000001420439c0  f0410fb14d50         lock cmpxchg dword ptr [r13 + 0x50], ecx
00000001420439c6  0f8592000000         jne      0x142043a5e
00000001420439cc  4533f6               xor      r14d, r14d
00000001420439cf  4539b5b8000000       cmp      dword ptr [r13 + 0xb8], r14d
00000001420439d6  0f8ec0020000         jle      0x142043c9c
00000001420439dc  4d8da510030000       lea      r12, [r13 + 0x310]
00000001420439e3  4533ff               xor      r15d, r15d
00000001420439e6  66660f1f840000000000 nop      word ptr [rax + rax]
00000001420439f0  498b85b0000000       mov      rax, qword ptr [r13 + 0xb0]
00000001420439f7  4d8bc4               mov      r8, r12
00000001420439fa  418b1c07             mov      ebx, dword ptr [r15 + rax]
00000001420439fe  448bdb               mov      r11d, ebx
0000000142043a01  4183e30f             and      r11d, 0xf
0000000142043a05  4d85e4               test     r12, r12
0000000142043a08  0f8455020000         je       0x142043c63
0000000142043a0e  458bcb               mov      r9d, r11d
0000000142043a11  430fb6940380020000   movzx    edx, byte ptr [r11 + r8 + 0x280]
0000000142043a1a  33c9                 xor      ecx, ecx
0000000142043a1c  85d2                 test     edx, edx
0000000142043a1e  741e                 je       0x142043a3e
0000000142043a20  498bc1               mov      rax, r9
0000000142043a23  48c1e005             shl      rax, 5
0000000142043a27  4903c0               add      rax, r8
0000000142043a2a  660f1f440000         nop      word ptr [rax + rax]
0000000142043a30  3918                 cmp      dword ptr [rax], ebx
0000000142043a32  744c                 je       0x142043a80
0000000142043a34  ffc1                 inc      ecx
0000000142043a36  4883c004             add      rax, 4
0000000142043a3a  3bca                 cmp      ecx, edx
0000000142043a3c  72f2                 jb       0x142043a30
0000000142043a3e  4d8b8090020000       mov      r8, qword ptr [r8 + 0x290]
0000000142043a45  4d85c0               test     r8, r8
0000000142043a48  75c7                 jne      0x142043a11
0000000142043a4a  e914020000           jmp      0x142043c63
0000000142043a4f  0fbae00b             bt       eax, 0xb
0000000142043a53  7209                 jb       0x142043a5e
0000000142043a55  f041814d5000080000   lock or  dword ptr [r13 + 0x50], 0x800
0000000142043a5e  83fb10               cmp      ebx, 0x10
0000000142043a61  7707                 ja       0x142043a6a
0000000142043a63  03db                 add      ebx, ebx
0000000142043a65  e946ffffff           jmp      0x1420439b0
0000000142043a6a  33c9                 xor      ecx, ecx
0000000142043a6c  bb01000000           mov      ebx, 1
0000000142043a71  e8ca4ec0ff           call     0x141c48940
0000000142043a76  b900040000           mov      ecx, 0x400
0000000142043a7b  e930ffffff           jmp      0x1420439b0
0000000142043a80  498b85f0020000       mov      rax, qword ptr [r13 + 0x2f0]
0000000142043a87  4903c8               add      rcx, r8
0000000142043a8a  420fb694d900020000   movzx    edx, byte ptr [rcx + r11*8 + 0x200]
0000000142043a93  488b2cd0             mov      rbp, qword ptr [rax + rdx*8]
0000000142043a97  4885ed               test     rbp, rbp
0000000142043a9a  0f84c3010000         je       0x142043c63
0000000142043aa0  4d8bd4               mov      r10, r12
0000000142043aa3  418bf3               mov      esi, r11d
0000000142043aa6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142043ab0  420fb68c1680020000   movzx    ecx, byte ptr [rsi + r10 + 0x280]
0000000142043ab9  4533c9               xor      r9d, r9d
0000000142043abc  4533db               xor      r11d, r11d
0000000142043abf  84c9                 test     cl, cl
0000000142043ac1  7474                 je       0x142043b37
0000000142043ac3  488d3cf500000000     lea      rdi, [rsi*8]
0000000142043acb  4d8d04ba             lea      r8, [r10 + rdi*4]
0000000142043acf  90                   nop      
0000000142043ad0  0fb6c1               movzx    eax, cl
0000000142043ad3  413918               cmp      dword ptr [r8], ebx
0000000142043ad6  754a                 jne      0x142043b22
0000000142043ad8  0fb6d1               movzx    edx, cl
0000000142043adb  8d42ff               lea      eax, [rdx - 1]
0000000142043ade  443bc8               cmp      r9d, eax
0000000142043ae1  7d2e                 jge      0x142043b11
0000000142043ae3  488d0417             lea      rax, [rdi + rdx]
0000000142043ae7  418b4482fc           mov      eax, dword ptr [r10 + rax*4 - 4]
0000000142043aec  418900               mov      dword ptr [r8], eax
0000000142043aef  488d04f500020000     lea      rax, [rsi*8 + 0x200]
0000000142043af7  420fb6941680020000   movzx    edx, byte ptr [rsi + r10 + 0x280]
0000000142043b00  4a8d0c10             lea      rcx, [rax + r10]
0000000142043b04  4803d0               add      rdx, rax
0000000142043b07  420fb64412ff         movzx    eax, byte ptr [rdx + r10 - 1]
0000000142043b0d  42880419             mov      byte ptr [rcx + r11], al
0000000142043b11  42fe8c1680020000     dec      byte ptr [rsi + r10 + 0x280]
0000000142043b19  420fb6841680020000   movzx    eax, byte ptr [rsi + r10 + 0x280]
0000000142043b22  0fb6c8               movzx    ecx, al
0000000142043b25  41ffc1               inc      r9d
0000000142043b28  0fb6c0               movzx    eax, al
0000000142043b2b  49ffc3               inc      r11
0000000142043b2e  4983c004             add      r8, 4
0000000142043b32  443bc8               cmp      r9d, eax
0000000142043b35  7c99                 jl       0x142043ad0
0000000142043b37  4d8b9290020000       mov      r10, qword ptr [r10 + 0x290]
0000000142043b3e  4d85d2               test     r10, r10
0000000142043b41  0f8569ffffff         jne      0x142043ab0
0000000142043b47  0fb695b0000000       movzx    edx, byte ptr [rbp + 0xb0]
0000000142043b4e  32c9                 xor      cl, cl
0000000142043b50  4c8bcd               mov      r9, rbp
0000000142043b53  84d2                 test     dl, dl
0000000142043b55  741f                 je       0x142043b76
0000000142043b57  660f1f840000000000   nop      word ptr [rax + rax]
0000000142043b60  0fb6c1               movzx    eax, cl
0000000142043b63  399c8580000000       cmp      dword ptr [rbp + rax*4 + 0x80], ebx
0000000142043b6a  0f8495000000         je       0x142043c05
0000000142043b70  fec1                 inc      cl
0000000142043b72  3aca                 cmp      cl, dl
0000000142043b74  72ea                 jb       0x142043b60
0000000142043b76  410fb689b1000000     movzx    ecx, byte ptr [r9 + 0xb1]
0000000142043b7e  80f908               cmp      cl, 8
0000000142043b81  7313                 jae      0x142043b96
0000000142043b83  0fb6c1               movzx    eax, cl
0000000142043b86  399c8580000000       cmp      dword ptr [rbp + rax*4 + 0x80], ebx
0000000142043b8d  7476                 je       0x142043c05
0000000142043b8f  fec1                 inc      cl
0000000142043b91  80f908               cmp      cl, 8
0000000142043b94  72ed                 jb       0x142043b83
0000000142043b96  b8ffffffff           mov      eax, 0xffffffff
0000000142043b9b  410fb689b0000000     movzx    ecx, byte ptr [r9 + 0xb0]
0000000142043ba3  3bc1                 cmp      eax, ecx
0000000142043ba5  7363                 jae      0x142043c0a
0000000142043ba7  fec9                 dec      cl
0000000142043ba9  440fb6c1             movzx    r8d, cl
0000000142043bad  458881b0000000       mov      byte ptr [r9 + 0xb0], r8b
0000000142043bb4  413bc0               cmp      eax, r8d
0000000142043bb7  0f84a6000000         je       0x142043c63
0000000142043bbd  8bd0                 mov      edx, eax
0000000142043bbf  418bc8               mov      ecx, r8d
0000000142043bc2  4803c9               add      rcx, rcx
0000000142043bc5  4803c0               add      rax, rax
0000000142043bc8  410f1004c9           movups   xmm0, xmmword ptr [r9 + rcx*8]
0000000142043bcd  410f1104c1           movups   xmmword ptr [r9 + rax*8], xmm0
0000000142043bd2  410fb681b0000000     movzx    eax, byte ptr [r9 + 0xb0]
0000000142043bda  418b8c8180000000     mov      ecx, dword ptr [r9 + rax*4 + 0x80]
0000000142043be2  41898c9180000000     mov      dword ptr [r9 + rdx*4 + 0x80], ecx
0000000142043bea  410fb681b0000000     movzx    eax, byte ptr [r9 + 0xb0]
0000000142043bf2  420fb68c08a0000000   movzx    ecx, byte ptr [rax + r9 + 0xa0]
0000000142043bfb  42888c0aa0000000     mov      byte ptr [rdx + r9 + 0xa0], cl
0000000142043c03  eb5e                 jmp      0x142043c63
0000000142043c05  0fb6c1               movzx    eax, cl
0000000142043c08  eb91                 jmp      0x142043b9b
0000000142043c0a  410fb689b1000000     movzx    ecx, byte ptr [r9 + 0xb1]
0000000142043c12  3bc1                 cmp      eax, ecx
0000000142043c14  724d                 jb       0x142043c63
0000000142043c16  7444                 je       0x142043c5c
0000000142043c18  448bc0               mov      r8d, eax
0000000142043c1b  4803c9               add      rcx, rcx
0000000142043c1e  4803c0               add      rax, rax
0000000142043c21  410f1004c9           movups   xmm0, xmmword ptr [r9 + rcx*8]
0000000142043c26  410f1104c1           movups   xmmword ptr [r9 + rax*8], xmm0
0000000142043c2b  410fb681b1000000     movzx    eax, byte ptr [r9 + 0xb1]
0000000142043c33  418b8c8180000000     mov      ecx, dword ptr [r9 + rax*4 + 0x80]
0000000142043c3b  43898c8180000000     mov      dword ptr [r9 + r8*4 + 0x80], ecx
0000000142043c43  410fb681b1000000     movzx    eax, byte ptr [r9 + 0xb1]
0000000142043c4b  420fb68c08a0000000   movzx    ecx, byte ptr [rax + r9 + 0xa0]
0000000142043c54  43888c08a0000000     mov      byte ptr [r8 + r9 + 0xa0], cl
0000000142043c5c  41fe81b1000000       inc      byte ptr [r9 + 0xb1]
0000000142043c63  4d63ce               movsxd   r9, r14d
0000000142043c66  4533c0               xor      r8d, r8d
0000000142043c69  49c1e104             shl      r9, 4
0000000142043c6d  8bd3                 mov      edx, ebx
0000000142043c6f  4d034d60             add      r9, qword ptr [r13 + 0x60]
0000000142043c73  498bcd               mov      rcx, r13
0000000142043c76  c744242002000000     mov      dword ptr [rsp + 0x20], 2
0000000142043c7e  e8dd030000           call     0x142044060
0000000142043c83  41ffc6               inc      r14d
0000000142043c86  4983c704             add      r15, 4
0000000142043c8a  453bb5b8000000       cmp      r14d, dword ptr [r13 + 0xb8]
0000000142043c91  0f8c59fdffff         jl       0x1420439f0
0000000142043c97  b900040000           mov      ecx, 0x400
0000000142043c9c  33c0                 xor      eax, eax
0000000142043c9e  bb01000000           mov      ebx, 1
0000000142043ca3  41874550             xchg     dword ptr [r13 + 0x50], eax
0000000142043ca7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142043cb0  418b4550             mov      eax, dword ptr [r13 + 0x50]
0000000142043cb4  90                   nop      
0000000142043cb5  a900f4ffff           test     eax, 0xfffff400
0000000142043cba  0f851f010000         jne      0x142043ddf
0000000142043cc0  f0410fb14d50         lock cmpxchg dword ptr [r13 + 0x50], ecx
0000000142043cc6  0f8522010000         jne      0x142043dee
0000000142043ccc  33c0                 xor      eax, eax
0000000142043cce  41c7456800000000     mov      dword ptr [r13 + 0x68], 0
0000000142043cd6  41c785b800000000000000 mov      dword ptr [r13 + 0xb8], 0
0000000142043ce1  41c785d800000000000000 mov      dword ptr [r13 + 0xd8], 0
0000000142043cec  41c785f000000000000000 mov      dword ptr [r13 + 0xf0], 0
0000000142043cf7  41c7852001000000000000 mov      dword ptr [r13 + 0x120], 0
0000000142043d02  41874550             xchg     dword ptr [r13 + 0x50], eax
0000000142043d06  496385f8020000       movsxd   rax, dword ptr [r13 + 0x2f8]
0000000142043d0d  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142043d12  4885c0               test     rax, rax
0000000142043d15  0f8e08030000         jle      0x142044023
0000000142043d1b  4533e4               xor      r12d, r12d
0000000142043d1e  6690                 nop      
0000000142043d20  498b85f0020000       mov      rax, qword ptr [r13 + 0x2f0]
0000000142043d27  4a8b14e0             mov      rdx, qword ptr [rax + r12*8]
0000000142043d2b  80bab300000000       cmp      byte ptr [rdx + 0xb3], 0
0000000142043d32  0f84dd020000         je       0x142044015
0000000142043d38  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142043d3f  4532c9               xor      r9b, r9b
0000000142043d42  44888ab3000000       mov      byte ptr [rdx + 0xb3], r9b
0000000142043d49  4c8d40ff             lea      r8, [rax - 1]
0000000142043d4d  3a82b1000000         cmp      al, byte ptr [rdx + 0xb1]
0000000142043d53  0f8501010000         jne      0x142043e5a
0000000142043d59  4d85c0               test     r8, r8
0000000142043d5c  0f88b3020000         js       0x142044015
0000000142043d62  4c8d9aa0000000       lea      r11, [rdx + 0xa0]
0000000142043d69  4d8bd0               mov      r10, r8
0000000142043d6c  4d03d8               add      r11, r8
0000000142043d6f  49c1e204             shl      r10, 4
0000000142043d73  498d7820             lea      rdi, [r8 + 0x20]
0000000142043d77  4c03d2               add      r10, rdx
0000000142043d7a  488d3cba             lea      rdi, [rdx + rdi*4]
0000000142043d7e  6690                 nop      
0000000142043d80  410fb61b             movzx    ebx, byte ptr [r11]
0000000142043d84  80fb01               cmp      bl, 1
0000000142043d87  0f84b3000000         je       0x142043e40
0000000142043d8d  410f100a             movups   xmm1, xmmword ptr [r10]
0000000142043d91  8b37                 mov      esi, dword ptr [rdi]
0000000142043d93  fe8ab0000000         dec      byte ptr [rdx + 0xb0]
0000000142043d99  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142043da0  4803c0               add      rax, rax
0000000142043da3  0f1004c2             movups   xmm0, xmmword ptr [rdx + rax*8]
0000000142043da7  410f1102             movups   xmmword ptr [r10], xmm0
0000000142043dab  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142043db2  8b8c8280000000       mov      ecx, dword ptr [rdx + rax*4 + 0x80]
0000000142043db9  890f                 mov      dword ptr [rdi], ecx
0000000142043dbb  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142043dc2  0fb68c10a0000000     movzx    ecx, byte ptr [rax + rdx + 0xa0]
0000000142043dca  41880b               mov      byte ptr [r11], cl
0000000142043dcd  80fb04               cmp      bl, 4
0000000142043dd0  753e                 jne      0x142043e10
0000000142043dd2  410fb6c1             movzx    eax, r9b
0000000142043dd6  41fec1               inc      r9b
0000000142043dd9  89748438             mov      dword ptr [rsp + rax*4 + 0x38], esi
0000000142043ddd  eb61                 jmp      0x142043e40
0000000142043ddf  0fbae00b             bt       eax, 0xb
0000000142043de3  7209                 jb       0x142043dee
0000000142043de5  f041814d5000080000   lock or  dword ptr [r13 + 0x50], 0x800
0000000142043dee  83fb10               cmp      ebx, 0x10
0000000142043df1  7707                 ja       0x142043dfa
0000000142043df3  03db                 add      ebx, ebx
0000000142043df5  e9b6feffff           jmp      0x142043cb0
0000000142043dfa  33c9                 xor      ecx, ecx
0000000142043dfc  bb01000000           mov      ebx, 1
0000000142043e01  e83a4bc0ff           call     0x141c48940
0000000142043e06  b900040000           mov      ecx, 0x400
0000000142043e0b  e9a0feffff           jmp      0x142043cb0
0000000142043e10  fe8ab1000000         dec      byte ptr [rdx + 0xb1]
0000000142043e16  0fb682b1000000       movzx    eax, byte ptr [rdx + 0xb1]
0000000142043e1d  4803c0               add      rax, rax
0000000142043e20  0f110cc2             movups   xmmword ptr [rdx + rax*8], xmm1
0000000142043e24  0fb682b1000000       movzx    eax, byte ptr [rdx + 0xb1]
0000000142043e2b  89b48280000000       mov      dword ptr [rdx + rax*4 + 0x80], esi
0000000142043e32  0fb682b1000000       movzx    eax, byte ptr [rdx + 0xb1]
0000000142043e39  889c10a0000000       mov      byte ptr [rax + rdx + 0xa0], bl
0000000142043e40  4883ef04             sub      rdi, 4
0000000142043e44  4983ea10             sub      r10, 0x10
0000000142043e48  49ffcb               dec      r11
0000000142043e4b  4983e801             sub      r8, 1
0000000142043e4f  0f892bffffff         jns      0x142043d80
0000000142043e55  e9cf000000           jmp      0x142043f29
0000000142043e5a  4d85c0               test     r8, r8
0000000142043e5d  0f88b2010000         js       0x142044015
0000000142043e63  4c8d92a0000000       lea      r10, [rdx + 0xa0]
0000000142043e6a  498bd8               mov      rbx, r8
0000000142043e6d  4d03d0               add      r10, r8
0000000142043e70  48c1e304             shl      rbx, 4
0000000142043e74  4d8d5820             lea      r11, [r8 + 0x20]
0000000142043e78  4803da               add      rbx, rdx
0000000142043e7b  4e8d1c9a             lea      r11, [rdx + r11*4]
0000000142043e7f  90                   nop      
0000000142043e80  410fb602             movzx    eax, byte ptr [r10]
0000000142043e84  3c01                 cmp      al, 1
0000000142043e86  0f8488000000         je       0x142043f14
0000000142043e8c  3c04                 cmp      al, 4
0000000142043e8e  7510                 jne      0x142043ea0
0000000142043e90  418b03               mov      eax, dword ptr [r11]
0000000142043e93  410fb6c9             movzx    ecx, r9b
0000000142043e97  41fec1               inc      r9b
0000000142043e9a  89448c38             mov      dword ptr [rsp + rcx*4 + 0x38], eax
0000000142043e9e  eb3a                 jmp      0x142043eda
0000000142043ea0  fe8ab1000000         dec      byte ptr [rdx + 0xb1]
0000000142043ea6  0fb682b1000000       movzx    eax, byte ptr [rdx + 0xb1]
0000000142043ead  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142043eb0  4803c0               add      rax, rax
0000000142043eb3  0f1104c2             movups   xmmword ptr [rdx + rax*8], xmm0
0000000142043eb7  0fb68ab1000000       movzx    ecx, byte ptr [rdx + 0xb1]
0000000142043ebe  418b03               mov      eax, dword ptr [r11]
0000000142043ec1  89848a80000000       mov      dword ptr [rdx + rcx*4 + 0x80], eax
0000000142043ec8  0fb68ab1000000       movzx    ecx, byte ptr [rdx + 0xb1]
0000000142043ecf  410fb602             movzx    eax, byte ptr [r10]
0000000142043ed3  888411a0000000       mov      byte ptr [rcx + rdx + 0xa0], al
0000000142043eda  fe8ab0000000         dec      byte ptr [rdx + 0xb0]
0000000142043ee0  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142043ee7  4803c0               add      rax, rax
0000000142043eea  0f1004c2             movups   xmm0, xmmword ptr [rdx + rax*8]
0000000142043eee  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142043ef1  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142043ef8  8b8c8280000000       mov      ecx, dword ptr [rdx + rax*4 + 0x80]
0000000142043eff  41890b               mov      dword ptr [r11], ecx
0000000142043f02  0fb682b0000000       movzx    eax, byte ptr [rdx + 0xb0]
0000000142043f09  0fb68c10a0000000     movzx    ecx, byte ptr [rax + rdx + 0xa0]
0000000142043f11  41880a               mov      byte ptr [r10], cl
0000000142043f14  4983eb04             sub      r11, 4
0000000142043f18  4883eb10             sub      rbx, 0x10
0000000142043f1c  49ffca               dec      r10
0000000142043f1f  4983e801             sub      r8, 1
0000000142043f23  0f8957ffffff         jns      0x142043e80
0000000142043f29  4180f901             cmp      r9b, 1
0000000142043f2d  0f82e2000000         jb       0x142044015
0000000142043f33  4d8dbd10030000       lea      r15, [r13 + 0x310]
0000000142043f3a  410fb6e9             movzx    ebp, r9b
0000000142043f3e  4c8d742438           lea      r14, [rsp + 0x38]
0000000142043f43  0f1f4000             nop      dword ptr [rax]
0000000142043f47  660f1f840000000000   nop      word ptr [rax + rax]
0000000142043f50  418b36               mov      esi, dword ptr [r14]
0000000142043f53  4d8bd7               mov      r10, r15
0000000142043f56  4d85ff               test     r15, r15
0000000142043f59  0f84a8000000         je       0x142044007
0000000142043f5f  8bde                 mov      ebx, esi
0000000142043f61  83e30f               and      ebx, 0xf
0000000142043f64  0f1f4000             nop      dword ptr [rax]
0000000142043f68  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142043f70  420fb6941380020000   movzx    edx, byte ptr [rbx + r10 + 0x280]
0000000142043f79  4533c0               xor      r8d, r8d
0000000142043f7c  4533db               xor      r11d, r11d
0000000142043f7f  84d2                 test     dl, dl
0000000142043f81  7474                 je       0x142043ff7
0000000142043f83  488d3cdd00000000     lea      rdi, [rbx*8]
0000000142043f8b  4d8d0cba             lea      r9, [r10 + rdi*4]
0000000142043f8f  90                   nop      
0000000142043f90  0fb6c2               movzx    eax, dl
0000000142043f93  413931               cmp      dword ptr [r9], esi
0000000142043f96  754a                 jne      0x142043fe2
0000000142043f98  0fb6ca               movzx    ecx, dl
0000000142043f9b  8d41ff               lea      eax, [rcx - 1]
0000000142043f9e  443bc0               cmp      r8d, eax
0000000142043fa1  7d2e                 jge      0x142043fd1
0000000142043fa3  488d040f             lea      rax, [rdi + rcx]
0000000142043fa7  418b4482fc           mov      eax, dword ptr [r10 + rax*4 - 4]
0000000142043fac  418901               mov      dword ptr [r9], eax
0000000142043faf  488d04dd00020000     lea      rax, [rbx*8 + 0x200]
0000000142043fb7  420fb6941380020000   movzx    edx, byte ptr [rbx + r10 + 0x280]
0000000142043fc0  498d0c03             lea      rcx, [r11 + rax]
0000000142043fc4  4803d0               add      rdx, rax
0000000142043fc7  420fb64412ff         movzx    eax, byte ptr [rdx + r10 - 1]
0000000142043fcd  42880411             mov      byte ptr [rcx + r10], al
0000000142043fd1  42fe8c1380020000     dec      byte ptr [rbx + r10 + 0x280]
0000000142043fd9  420fb6841380020000   movzx    eax, byte ptr [rbx + r10 + 0x280]
0000000142043fe2  41ffc0               inc      r8d
0000000142043fe5  0fb6c8               movzx    ecx, al
0000000142043fe8  49ffc3               inc      r11
0000000142043feb  4983c104             add      r9, 4
0000000142043fef  0fb6d0               movzx    edx, al
0000000142043ff2  443bc1               cmp      r8d, ecx
0000000142043ff5  7c99                 jl       0x142043f90
0000000142043ff7  4d8b9290020000       mov      r10, qword ptr [r10 + 0x290]
0000000142043ffe  4d85d2               test     r10, r10
0000000142044001  0f8569ffffff         jne      0x142043f70
0000000142044007  4983c604             add      r14, 4
000000014204400b  4883ed01             sub      rbp, 1
000000014204400f  0f853bffffff         jne      0x142043f50
0000000142044015  49ffc4               inc      r12
0000000142044018  4c3b642430           cmp      r12, qword ptr [rsp + 0x30]
000000014204401d  0f8cfdfcffff         jl       0x142043d20
0000000142044023  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
0000000142044028  4c8ba424a8000000     mov      r12, qword ptr [rsp + 0xa8]
0000000142044030  488bb424a0000000     mov      rsi, qword ptr [rsp + 0xa0]
0000000142044038  488bac2498000000     mov      rbp, qword ptr [rsp + 0x98]
0000000142044040  488b4c2458           mov      rcx, qword ptr [rsp + 0x58]
0000000142044045  4833cc               xor      rcx, rsp
0000000142044048  e8f3fc6700           call     0x1426c3d40
000000014204404d  4883c468             add      rsp, 0x68
0000000142044051  415e                 pop      r14
0000000142044053  415d                 pop      r13
0000000142044055  5f                   pop      rdi
0000000142044056  5b                   pop      rbx
0000000142044057  c3                   ret      
