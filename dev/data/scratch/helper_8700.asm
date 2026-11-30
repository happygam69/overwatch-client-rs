000142528700  push     rbp
000142528702  push     rbx
000142528703  push     rdi
000142528704  push     r12
000142528706  push     r14
000142528708  push     r15
00014252870a  lea      rbp, [rsp - 0x1f]
00014252870f  sub      rsp, 0xc8
000142528716  mov      rax, qword ptr [rip + 0x159d823]
00014252871d  xor      rax, rsp
000142528720  mov      qword ptr [rbp + 7], rax
000142528724  mov      r10, qword ptr [rbp + 0x77]
000142528728  mov      rbx, r9
00014252872b  mov      r14, qword ptr [rbp + 0x7f]
00014252872f  xor      r12d, r12d
000142528732  mov      qword ptr [rbp - 0x51], rbx
000142528736  mov      r9d, r12d
000142528739  mov      qword ptr [rbp - 0x41], r10
00014252873d  mov      r15, rdx
000142528740  mov      qword ptr [rbp - 0x59], r14
000142528744  mov      edi, ecx
000142528746  mov      r11d, r8d
000142528749  mov      qword ptr [rbp - 0x49], rdx
00014252874d  mov      dword ptr [rbp - 0x75], ecx
000142528750  mov      eax, r9d
000142528753  add      rax, rax
000142528756  cmp      rax, 0x20
00014252875a  jae      0x142528cb6
000142528760  inc      r9d
000142528763  mov      word ptr [rbp + rax - 0x39], r12w
000142528769  cmp      r9d, 0xf
00014252876d  jbe      0x142528750
00014252876f  test     r8d, r8d
000142528772  je       0x142528792
000142528774  mov      rcx, r15
000142528777  mov      rdx, r11
00014252877a  nop      word ptr [rax + rax]
000142528780  movzx    eax, word ptr [rcx]
000142528783  lea      rcx, [rcx + 2]
000142528787  inc      word ptr [rbp + rax*2 - 0x39]
00014252878c  sub      rdx, 1
000142528790  jne      0x142528780
000142528792  mov      r8d, dword ptr [r10]
000142528795  mov      edx, 0xd
00014252879a  mov      r9d, 0xf
0001425287a0  mov      eax, r9d
0001425287a3  cmp      word ptr [rbp + rax*2 - 0x39], r12w
0001425287a9  jne      0x1425287fa
0001425287ab  lea      eax, [rdx + 1]
0001425287ae  cmp      word ptr [rbp + rax*2 - 0x39], r12w
0001425287b4  jne      0x1425287f7
0001425287b6  mov      eax, edx
0001425287b8  cmp      word ptr [rbp + rax*2 - 0x39], r12w
0001425287be  jne      0x1425287f1
0001425287c0  lea      eax, [rdx - 1]
0001425287c3  cmp      word ptr [rbp + rax*2 - 0x39], r12w
0001425287c9  jne      0x1425287eb
0001425287cb  lea      eax, [rdx - 2]
0001425287ce  cmp      word ptr [rbp + rax*2 - 0x39], r12w
0001425287d4  jne      0x1425287e5
0001425287d6  add      r9d, -5
0001425287da  add      edx, -5
0001425287dd  cmp      r9d, 1
0001425287e1  jae      0x1425287a0
0001425287e3  jmp      0x1425287fa
0001425287e5  add      r9d, -4
0001425287e9  jmp      0x1425287fa
0001425287eb  add      r9d, -3
0001425287ef  jmp      0x1425287fa
0001425287f1  add      r9d, -2
0001425287f5  jmp      0x1425287fa
0001425287f7  dec      r9d
0001425287fa  cmp      r8d, r9d
0001425287fd  mov      ecx, r9d
000142528800  cmovbe   ecx, r8d
000142528804  test     r9d, r9d
000142528807  jne      0x142528835
000142528809  mov      rcx, qword ptr [rbx]
00014252880c  mov      dword ptr [rsp + 0x20], 0x140
000142528814  mov      eax, dword ptr [rsp + 0x20]
000142528818  mov      dword ptr [rcx], eax
00014252881a  add      qword ptr [rbx], 4
00014252881e  mov      rcx, qword ptr [rbx]
000142528821  mov      dword ptr [rcx], eax
000142528823  add      qword ptr [rbx], 4
000142528827  xor      eax, eax
000142528829  mov      dword ptr [r10], 1
000142528830  jmp      0x142528c8b
000142528835  mov      r10d, 1
