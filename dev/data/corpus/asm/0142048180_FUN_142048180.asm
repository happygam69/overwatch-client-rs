; 0x142048180..0x1420481fd linear .pdata disassembly
0000000142048180  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142048185  57                   push     rdi
0000000142048186  4883ec20             sub      rsp, 0x20
000000014204818a  4883ba5002000000     cmp      qword ptr [rdx + 0x250], 0
0000000142048192  488bfa               mov      rdi, rdx
0000000142048195  488bf1               mov      rsi, rcx
0000000142048198  7458                 je       0x1420481f2
000000014204819a  488b4910             mov      rcx, qword ptr [rcx + 0x10]
000000014204819e  48895c2430           mov      qword ptr [rsp + 0x30], rbx
00000001420481a3  4885c9               test     rcx, rcx
00000001420481a6  7417                 je       0x1420481bf
00000001420481a8  e8f38e0800           call     0x1420d10a0
00000001420481ad  488d4ee0             lea      rcx, [rsi - 0x20]
00000001420481b1  e8ea160000           call     0x1420498a0
00000001420481b6  488d4ee0             lea      rcx, [rsi - 0x20]
00000001420481ba  e8812d0000           call     0x14204af40
00000001420481bf  488bd7               mov      rdx, rdi
00000001420481c2  488d4ee0             lea      rcx, [rsi - 0x20]
00000001420481c6  e805120000           call     0x1420493d0
00000001420481cb  33d2                 xor      edx, edx
00000001420481cd  488d4ee0             lea      rcx, [rsi - 0x20]
00000001420481d1  e88a240000           call     0x14204a660
00000001420481d6  488b06               mov      rax, qword ptr [rsi]
00000001420481d9  488bd7               mov      rdx, rdi
00000001420481dc  488bce               mov      rcx, rsi
00000001420481df  ff9090000000         call     qword ptr [rax + 0x90]
00000001420481e5  488bcf               mov      rcx, rdi
00000001420481e8  e8337cfbff           call     0x141fffe20
00000001420481ed  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420481f2  488b742438           mov      rsi, qword ptr [rsp + 0x38]
00000001420481f7  4883c420             add      rsp, 0x20
00000001420481fb  5f                   pop      rdi
00000001420481fc  c3                   ret      
