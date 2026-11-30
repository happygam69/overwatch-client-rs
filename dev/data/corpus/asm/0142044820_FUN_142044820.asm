; 0x142044820..0x1420448a4 linear .pdata disassembly
0000000142044820  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142044825  448bda               mov      r11d, edx
0000000142044828  4c8d8910030000       lea      r9, [rcx + 0x310]
000000014204482f  4183e30f             and      r11d, 0xf
0000000142044833  488bd9               mov      rbx, rcx
0000000142044836  4d85c9               test     r9, r9
0000000142044839  7441                 je       0x14204487c
000000014204483b  458bd3               mov      r10d, r11d
000000014204483e  6690                 nop      
0000000142044840  430fb68c0b80020000   movzx    ecx, byte ptr [r11 + r9 + 0x280]
0000000142044849  4533c0               xor      r8d, r8d
000000014204484c  85c9                 test     ecx, ecx
000000014204484e  7420                 je       0x142044870
0000000142044850  498bc2               mov      rax, r10
0000000142044853  48c1e005             shl      rax, 5
0000000142044857  4903c1               add      rax, r9
000000014204485a  660f1f440000         nop      word ptr [rax + rax]
0000000142044860  3910                 cmp      dword ptr [rax], edx
0000000142044862  7420                 je       0x142044884
0000000142044864  41ffc0               inc      r8d
0000000142044867  4883c004             add      rax, 4
000000014204486b  443bc1               cmp      r8d, ecx
000000014204486e  72f0                 jb       0x142044860
0000000142044870  4d8b8990020000       mov      r9, qword ptr [r9 + 0x290]
0000000142044877  4d85c9               test     r9, r9
000000014204487a  75c4                 jne      0x142044840
000000014204487c  33c0                 xor      eax, eax
000000014204487e  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142044883  c3                   ret      
0000000142044884  488b83f0020000       mov      rax, qword ptr [rbx + 0x2f0]
000000014204488b  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142044890  418bc8               mov      ecx, r8d
0000000142044893  4903c9               add      rcx, r9
0000000142044896  420fb694d900020000   movzx    edx, byte ptr [rcx + r11*8 + 0x200]
000000014204489f  488b04d0             mov      rax, qword ptr [rax + rdx*8]
00000001420448a3  c3                   ret      
