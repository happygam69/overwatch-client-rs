; 0x140653570..0x1406535d9 linear .pdata disassembly
0000000140653570  4053                 push     rbx
0000000140653572  4883ec20             sub      rsp, 0x20
0000000140653576  8b0dac5fbd03         mov      ecx, dword ptr [rip + 0x3bd5fac]
000000014065357c  488bda               mov      rbx, rdx
000000014065357f  65488b042558000000   mov      rax, qword ptr gs:[0x58]
0000000140653588  ba50000000           mov      edx, 0x50
000000014065358d  488b04c8             mov      rax, qword ptr [rax + rcx*8]
0000000140653591  8b0402               mov      eax, dword ptr [rdx + rax]
0000000140653594  3905ba2b5303         cmp      dword ptr [rip + 0x3532bba], eax
000000014065359a  7f13                 jg       0x1406535af
000000014065359c  c70301000000         mov      dword ptr [rbx], 1
00000001406535a2  488d05a72b5303       lea      rax, [rip + 0x3532ba7]
00000001406535a9  4883c420             add      rsp, 0x20
00000001406535ad  5b                   pop      rbx
00000001406535ae  c3                   ret      
00000001406535af  488d0d9e2b5303       lea      rcx, [rip + 0x3532b9e]
00000001406535b6  e811060702           call     0x1426c3bcc
00000001406535bb  833d922b5303ff       cmp      dword ptr [rip + 0x3532b92], -1
00000001406535c2  75d8                 jne      0x14065359c
00000001406535c4  488d0d892b5303       lea      rcx, [rip + 0x3532b89]
00000001406535cb  c6057e2b530323       mov      byte ptr [rip + 0x3532b7e], 0x23
00000001406535d2  e889050702           call     0x1426c3b60
00000001406535d7  ebc3                 jmp      0x14065359c
