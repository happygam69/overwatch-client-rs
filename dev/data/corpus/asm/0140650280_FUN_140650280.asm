; 0x140650280..0x14065031b linear .pdata disassembly
0000000140650280  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140650285  57                   push     rdi
0000000140650286  4883ec50             sub      rsp, 0x50
000000014065028a  83b99806000000       cmp      dword ptr [rcx + 0x698], 0
0000000140650291  488bd9               mov      rbx, rcx
0000000140650294  746b                 je       0x140650301
0000000140650296  488d4c2430           lea      rcx, [rsp + 0x30]
000000014065029b  e850c96500           call     0x140cacbf0
00000001406502a0  83781410             cmp      dword ptr [rax + 0x14], 0x10
00000001406502a4  7603                 jbe      0x1406502a9
00000001406502a6  488b00               mov      rax, qword ptr [rax]
00000001406502a9  4c8d8360060000       lea      r8, [rbx + 0x660]
00000001406502b0  4183781410           cmp      dword ptr [r8 + 0x14], 0x10
00000001406502b5  7603                 jbe      0x1406502ba
00000001406502b7  4d8b00               mov      r8, qword ptr [r8]
00000001406502ba  488d8b88060000       lea      rcx, [rbx + 0x688]
00000001406502c1  83791410             cmp      dword ptr [rcx + 0x14], 0x10
00000001406502c5  7603                 jbe      0x1406502ca
00000001406502c7  488b09               mov      rcx, qword ptr [rcx]
00000001406502ca  4889442428           mov      qword ptr [rsp + 0x28], rax
00000001406502cf  33ff                 xor      edi, edi
00000001406502d1  4533c9               xor      r9d, r9d
00000001406502d4  897c2420             mov      dword ptr [rsp + 0x20], edi
00000001406502d8  33d2                 xor      edx, edx
00000001406502da  e851846c01           call     0x141d18730
00000001406502df  488d4c2430           lea      rcx, [rsp + 0x30]
00000001406502e4  e8b78b5601           call     0x141bb8ea0
00000001406502e9  4889bb78070000       mov      qword ptr [rbx + 0x778], rdi
00000001406502f0  89bb80070000         mov      dword ptr [rbx + 0x780], edi
00000001406502f6  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
00000001406502fb  4883c450             add      rsp, 0x50
00000001406502ff  5f                   pop      rdi
0000000140650300  c3                   ret      
0000000140650301  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140650306  33ff                 xor      edi, edi
0000000140650308  4889b978070000       mov      qword ptr [rcx + 0x778], rdi
000000014065030f  89b980070000         mov      dword ptr [rcx + 0x780], edi
0000000140650315  4883c450             add      rsp, 0x50
0000000140650319  5f                   pop      rdi
000000014065031a  c3                   ret      
