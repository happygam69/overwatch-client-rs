; 0x140651f90..0x1406521e8 linear .pdata disassembly
0000000140651f90  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000140651f95  57                   push     rdi
0000000140651f96  4883ec60             sub      rsp, 0x60
0000000140651f9a  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
0000000140651fa4  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
0000000140651fae  48030dc3cf3503       add      rcx, qword ptr [rip + 0x335cfc3]
0000000140651fb5  488bda               mov      rbx, rdx
0000000140651fb8  4833c8               xor      rcx, rax
0000000140651fbb  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
0000000140651fc5  4803c8               add      rcx, rax
0000000140651fc8  0f84b6000000         je       0x140652084
0000000140651fce  488b01               mov      rax, qword ptr [rcx]
0000000140651fd1  ff5068               call     qword ptr [rax + 0x68]
0000000140651fd4  84c0                 test     al, al
0000000140651fd6  0f85a8000000         jne      0x140652084
0000000140651fdc  4885db               test     rbx, rbx
0000000140651fdf  0f849f000000         je       0x140652084
0000000140651fe5  41b801000000         mov      r8d, 1
0000000140651feb  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140651ff0  488bd3               mov      rdx, rbx
0000000140651ff3  e828a84c01           call     0x141b1c820
0000000140651ff8  837c243410           cmp      dword ptr [rsp + 0x34], 0x10
0000000140651ffd  4c8d4c2420           lea      r9, [rsp + 0x20]
0000000140652002  488b0d07d45203       mov      rcx, qword ptr [rip + 0x352d407]
0000000140652009  48bac005000000004002 movabs   rdx, 0x2400000000005c0
0000000140652013  4c0f474c2420         cmova    r9, qword ptr [rsp + 0x20]
0000000140652019  49b8350300000000400a movabs   r8, 0xa40000000000335
0000000140652023  e8e826f3ff           call     0x140584710
0000000140652028  488b0de1d35203       mov      rcx, qword ptr [rip + 0x352d3e1]
000000014065202f  e86ccfffff           call     0x14064efa0
0000000140652034  488d542420           lea      rdx, [rsp + 0x20]
0000000140652039  488bf8               mov      rdi, rax
000000014065203c  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140652041  e88a6b5601           call     0x141bb8bd0
0000000140652046  488d8fc0010000       lea      rcx, [rdi + 0x1c0]
000000014065204d  488bd0               mov      rdx, rax
0000000140652050  488bd8               mov      rbx, rax
0000000140652053  e868855601           call     0x141bba5c0
0000000140652058  488b0f               mov      rcx, qword ptr [rdi]
000000014065205b  488b5120             mov      rdx, qword ptr [rcx + 0x20]
000000014065205f  488bcf               mov      rcx, rdi
0000000140652062  ffd2                 call     rdx
0000000140652064  488bcb               mov      rcx, rbx
0000000140652067  e8346e5601           call     0x141bb8ea0
000000014065206c  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140652071  e82a6e5601           call     0x141bb8ea0
0000000140652076  488b9c2488000000     mov      rbx, qword ptr [rsp + 0x88]
000000014065207e  4883c460             add      rsp, 0x60
0000000140652082  5f                   pop      rdi
0000000140652083  c3                   ret      
0000000140652084  48896c2470           mov      qword ptr [rsp + 0x70], rbp
0000000140652089  33ff                 xor      edi, edi
000000014065208b  40383dc9092003       cmp      byte ptr [rip + 0x32009c9], dil
0000000140652092  488d2d67df9aff       lea      rbp, [rip - 0x652099]
0000000140652099  4889742478           mov      qword ptr [rsp + 0x78], rsi
000000014065209e  743f                 je       0x1406520df
00000001406520a0  f705ae092003ffffff00 test     dword ptr [rip + 0x32009ae], 0xffffff
00000001406520aa  8bd7                 mov      edx, edi
00000001406520ac  762a                 jbe      0x1406520d8
00000001406520ae  6690                 nop      
00000001406520b0  8bc2                 mov      eax, edx
00000001406520b2  ffc2                 inc      edx
00000001406520b4  488d885c2a8503       lea      rcx, [rax + 0x3852a5c]
00000001406520bb  83e007               and      eax, 7
00000001406520be  0fb68428502a8503     movzx    eax, byte ptr [rax + rbp + 0x3852a50]
00000001406520c6  300429               xor      byte ptr [rcx + rbp], al
00000001406520c9  8b0589092003         mov      eax, dword ptr [rip + 0x3200989]
00000001406520cf  25ffffff00           and      eax, 0xffffff
00000001406520d4  3bd0                 cmp      edx, eax
00000001406520d6  72d8                 jb       0x1406520b0
00000001406520d8  40883d7c092003       mov      byte ptr [rip + 0x320097c], dil
00000001406520df  488b0d2ad35203       mov      rcx, qword ptr [rip + 0x352d32a]
00000001406520e6  4c8d0d6f092003       lea      r9, [rip + 0x320096f]
00000001406520ed  48bac005000000004002 movabs   rdx, 0x2400000000005c0
00000001406520f7  49b8350300000000400a movabs   r8, 0xa40000000000335
0000000140652101  e80a26f3ff           call     0x140584710
0000000140652106  488b1d03d35203       mov      rbx, qword ptr [rip + 0x352d303]
000000014065210d  488d8c2480000000     lea      rcx, [rsp + 0x80]
0000000140652115  e896f01500           call     0x1407b11b0
000000014065211a  488b9360010000       mov      rdx, qword ptr [rbx + 0x160]
0000000140652121  48b9a62f19e7c881a93f movabs   rcx, 0x3fa981c8e7192fa6
000000014065212b  4803d1               add      rdx, rcx
000000014065212e  48b98802583a33b48487 movabs   rcx, 0x8784b4333a580288
0000000140652138  48c1ca1f             ror      rdx, 0x1f
000000014065213c  4833d1               xor      rdx, rcx
000000014065213f  0fb608               movzx    ecx, byte ptr [rax]
0000000140652142  48c1ca29             ror      rdx, 0x29
0000000140652146  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
0000000140652150  4803c2               add      rax, rdx
0000000140652153  40383d11092003       cmp      byte ptr [rip + 0x3200911], dil
000000014065215a  488b34c8             mov      rsi, qword ptr [rax + rcx*8]
000000014065215e  743c                 je       0x14065219c
0000000140652160  f705fe082003ffffff00 test     dword ptr [rip + 0x32008fe], 0xffffff
000000014065216a  7629                 jbe      0x140652195
000000014065216c  0f1f4000             nop      dword ptr [rax]
0000000140652170  8bc7                 mov      eax, edi
0000000140652172  83e007               and      eax, 7
0000000140652175  0fb68428602a8503     movzx    eax, byte ptr [rax + rbp + 0x3852a60]
000000014065217d  30842f6c2a8503       xor      byte ptr [rdi + rbp + 0x3852a6c], al
0000000140652184  ffc7                 inc      edi
0000000140652186  8b05dc082003         mov      eax, dword ptr [rip + 0x32008dc]
000000014065218c  25ffffff00           and      eax, 0xffffff
0000000140652191  3bf8                 cmp      edi, eax
0000000140652193  72db                 jb       0x140652170
0000000140652195  c605cf08200300       mov      byte ptr [rip + 0x32008cf], 0
000000014065219c  488d15c9082003       lea      rdx, [rip + 0x32008c9]
00000001406521a3  488d4c2440           lea      rcx, [rsp + 0x40]
00000001406521a8  e8936b5601           call     0x141bb8d40
00000001406521ad  488d8ec0010000       lea      rcx, [rsi + 0x1c0]
00000001406521b4  488bd0               mov      rdx, rax
00000001406521b7  488bd8               mov      rbx, rax
00000001406521ba  e801845601           call     0x141bba5c0
00000001406521bf  488b16               mov      rdx, qword ptr [rsi]
00000001406521c2  488bce               mov      rcx, rsi
00000001406521c5  ff5220               call     qword ptr [rdx + 0x20]
00000001406521c8  488bcb               mov      rcx, rbx
00000001406521cb  e8d06c5601           call     0x141bb8ea0
00000001406521d0  488b742478           mov      rsi, qword ptr [rsp + 0x78]
00000001406521d5  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
00000001406521da  488b9c2488000000     mov      rbx, qword ptr [rsp + 0x88]
00000001406521e2  4883c460             add      rsp, 0x60
00000001406521e6  5f                   pop      rdi
00000001406521e7  c3                   ret      
