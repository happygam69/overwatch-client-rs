; 0x140cc20c0..0x140cc228a linear .pdata disassembly
0000000140cc20c0  4885c9               test     rcx, rcx
0000000140cc20c3  0f84c0010000         je       0x140cc2289
0000000140cc20c9  57                   push     rdi
0000000140cc20ca  4883ec40             sub      rsp, 0x40
0000000140cc20ce  83b9141b000000       cmp      dword ptr [rcx + 0x1b14], 0
0000000140cc20d5  488bfa               mov      rdi, rdx
0000000140cc20d8  0f8fa6010000         jg       0x140cc2284
0000000140cc20de  48895c2438           mov      qword ptr [rsp + 0x38], rbx
0000000140cc20e3  4c8d4c2450           lea      r9, [rsp + 0x50]
0000000140cc20e8  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000140cc20ec  4c8d442460           lea      r8, [rsp + 0x60]
0000000140cc20f1  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cc20fb  4889742430           mov      qword ptr [rsp + 0x30], rsi
0000000140cc2100  4803d8               add      rbx, rax
0000000140cc2103  488d542428           lea      rdx, [rsp + 0x28]
0000000140cc2108  48c1cb22             ror      rbx, 0x22
0000000140cc210c  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cc2111  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cc211b  4833d8               xor      rbx, rax
0000000140cc211e  48c1cb2b             ror      rbx, 0x2b
0000000140cc2122  e839a8feff           call     0x140cac960
0000000140cc2127  448b442450           mov      r8d, dword ptr [rsp + 0x50]
0000000140cc212c  8b4c2460             mov      ecx, dword ptr [rsp + 0x60]
0000000140cc2130  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cc2138  488bf2               mov      rsi, rdx
0000000140cc213b  4823542428           and      rdx, qword ptr [rsp + 0x28]
0000000140cc2140  4823742420           and      rsi, qword ptr [rsp + 0x20]
0000000140cc2145  488bc2               mov      rax, rdx
0000000140cc2148  48d1e8               shr      rax, 1
0000000140cc214b  48d3ee               shr      rsi, cl
0000000140cc214e  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cc2158  4823c1               and      rax, rcx
0000000140cc215b  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cc2165  482bd0               sub      rdx, rax
0000000140cc2168  488bc2               mov      rax, rdx
0000000140cc216b  4823d1               and      rdx, rcx
0000000140cc216e  48c1e802             shr      rax, 2
0000000140cc2172  4823c1               and      rax, rcx
0000000140cc2175  4803c2               add      rax, rdx
0000000140cc2178  488bc8               mov      rcx, rax
0000000140cc217b  48c1e904             shr      rcx, 4
0000000140cc217f  4803c8               add      rcx, rax
0000000140cc2182  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cc218c  4823c8               and      rcx, rax
0000000140cc218f  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cc2199  480fafc8             imul     rcx, rax
0000000140cc219d  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cc21a6  48c1e938             shr      rcx, 0x38
0000000140cc21aa  4803c8               add      rcx, rax
0000000140cc21ad  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cc21b4  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cc21b8  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cc21c2  48c1ca38             ror      rdx, 0x38
0000000140cc21c6  488d4c2468           lea      rcx, [rsp + 0x68]
0000000140cc21cb  4803d0               add      rdx, rax
0000000140cc21ce  488b05c373eb02       mov      rax, qword ptr [rip + 0x2eb73c3]
0000000140cc21d5  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cc21dc  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cc21e6  4833d0               xor      rdx, rax
0000000140cc21e9  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cc21f3  482bd0               sub      rdx, rax
0000000140cc21f6  0fb605f65eb802       movzx    eax, byte ptr [rip + 0x2b85ef6]
0000000140cc21fd  4833d0               xor      rdx, rax
0000000140cc2200  4889542468           mov      qword ptr [rsp + 0x68], rdx
0000000140cc2205  e8361288ff           call     0x140543440
0000000140cc220a  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000140cc220f  90                   nop      
0000000140cc2210  a8f3                 test     al, 0xf3
0000000140cc2212  7323                 jae      0x140cc2237
0000000140cc2214  6690                 nop      
0000000140cc2216  6690                 nop      
0000000140cc2218  80c57e               add      ch, 0x7e
0000000140cc221b  e885790100           call     0x140cd9ba5
0000000140cc2220  83c043               add      eax, 0x43
0000000140cc2223  7bf6                 jnp      0x140cc221b
0000000140cc2225  80ef7c               sub      bh, 0x7c
0000000140cc2228  81efac1aae6c         sub      edi, 0x6cae1aac
0000000140cc222e  81e826af583a         sub      eax, 0x3a58af26
0000000140cc2234  59                   pop      rcx
0000000140cc2235  c7c5907311b7         mov      ebp, 0xb7117390
0000000140cc223b  f6d9                 neg      cl
0000000140cc223d  0f8eea820100         jle      0x140cda52d
0000000140cc2243  83a875dbd2478e       sub      dword ptr [rax + 0x47d2db75], -0x72
0000000140cc224a  1f                   .byte    0x1f
0000000140cc224b  488b4c2468           mov      rcx, qword ptr [rsp + 0x68]
0000000140cc2250  f7de                 neg      esi
0000000140cc2252  488bc1               mov      rax, rcx
0000000140cc2255  48c1e915             shr      rcx, 0x15
0000000140cc2259  48c1e02b             shl      rax, 0x2b
0000000140cc225d  480bc1               or       rax, rcx
0000000140cc2260  4863ce               movsxd   rcx, esi
0000000140cc2263  488b742430           mov      rsi, qword ptr [rsp + 0x30]
0000000140cc2268  4823c1               and      rax, rcx
0000000140cc226b  7417                 je       0x140cc2284
0000000140cc226d  f6405810             test     byte ptr [rax + 0x58], 0x10
0000000140cc2271  7411                 je       0x140cc2284
0000000140cc2273  66c747080000         mov      word ptr [rdi + 8], 0
0000000140cc2279  c7470c00000000       mov      dword ptr [rdi + 0xc], 0
0000000140cc2280  c6471000             mov      byte ptr [rdi + 0x10], 0
0000000140cc2284  4883c440             add      rsp, 0x40
0000000140cc2288  5f                   pop      rdi
0000000140cc2289  c3                   ret      
