; 0x142032e80..0x142032f1f linear .pdata disassembly
0000000142032e80  488bc4               mov      rax, rsp
0000000142032e83  4881eca8000000       sub      rsp, 0xa8
0000000142032e8a  4c8b9130080000       mov      r10, qword ptr [rcx + 0x830]
0000000142032e91  4533db               xor      r11d, r11d
0000000142032e94  4c895c2420           mov      qword ptr [rsp + 0x20], r11
0000000142032e99  48895088             mov      qword ptr [rax - 0x78], rdx
0000000142032e9d  4c894080             mov      qword ptr [rax - 0x80], r8
0000000142032ea1  c740a80000803f       mov      dword ptr [rax - 0x58], 0x3f800000
0000000142032ea8  66448958b0           mov      word ptr [rax - 0x50], r11w
0000000142032ead  c740ac01000000       mov      dword ptr [rax - 0x54], 1
0000000142032eb4  4c895090             mov      qword ptr [rax - 0x70], r10
0000000142032eb8  4c894898             mov      qword ptr [rax - 0x68], r9
0000000142032ebc  488b8424d0000000     mov      rax, qword ptr [rsp + 0xd0]
0000000142032ec4  4c89442470           mov      qword ptr [rsp + 0x70], r8
0000000142032ec9  4c8d442460           lea      r8, [rsp + 0x60]
0000000142032ece  4889542460           mov      qword ptr [rsp + 0x60], rdx
0000000142032ed3  488d542420           lea      rdx, [rsp + 0x20]
0000000142032ed8  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000142032edd  4889842488000000     mov      qword ptr [rsp + 0x88], rax
0000000142032ee5  4c895c2468           mov      qword ptr [rsp + 0x68], r11
0000000142032eea  c78424940000000000803f mov      dword ptr [rsp + 0x94], 0x3f800000
0000000142032ef5  44889c2498000000     mov      byte ptr [rsp + 0x98], r11b
0000000142032efd  44899c2490000000     mov      dword ptr [rsp + 0x90], r11d
0000000142032f05  4c89542478           mov      qword ptr [rsp + 0x78], r10
0000000142032f0a  4c898c2480000000     mov      qword ptr [rsp + 0x80], r9
0000000142032f12  e8c9ab0000           call     0x14203dae0
0000000142032f17  4881c4a8000000       add      rsp, 0xa8
0000000142032f1e  c3                   ret      
