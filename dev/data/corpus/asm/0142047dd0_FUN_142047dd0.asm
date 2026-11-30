; 0x142047dd0..0x142047f6a linear .pdata disassembly
0000000142047dd0  4053                 push     rbx
0000000142047dd2  56                   push     rsi
0000000142047dd3  57                   push     rdi
0000000142047dd4  4883ec30             sub      rsp, 0x30
0000000142047dd8  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000142047ddc  4c8d4c2450           lea      r9, [rsp + 0x50]
0000000142047de1  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000142047deb  4c8d442458           lea      r8, [rsp + 0x58]
0000000142047df0  4803d8               add      rbx, rax
0000000142047df3  488d542420           lea      rdx, [rsp + 0x20]
0000000142047df8  48c1cb22             ror      rbx, 0x22
0000000142047dfc  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000142047e06  4833d8               xor      rbx, rax
0000000142047e09  488bf1               mov      rsi, rcx
0000000142047e0c  488d4c2468           lea      rcx, [rsp + 0x68]
0000000142047e11  48c1cb2b             ror      rbx, 0x2b
0000000142047e15  e866a1fbff           call     0x142001f80
0000000142047e1a  448b442450           mov      r8d, dword ptr [rsp + 0x50]
0000000142047e1f  8b4c2458             mov      ecx, dword ptr [rsp + 0x58]
0000000142047e23  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000142047e2b  488bfa               mov      rdi, rdx
0000000142047e2e  4823542420           and      rdx, qword ptr [rsp + 0x20]
0000000142047e33  48237c2468           and      rdi, qword ptr [rsp + 0x68]
0000000142047e38  488bc2               mov      rax, rdx
0000000142047e3b  48d1e8               shr      rax, 1
0000000142047e3e  48d3ef               shr      rdi, cl
0000000142047e41  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142047e4b  4823c1               and      rax, rcx
0000000142047e4e  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142047e58  482bd0               sub      rdx, rax
0000000142047e5b  488bc2               mov      rax, rdx
0000000142047e5e  4823d1               and      rdx, rcx
0000000142047e61  48c1e802             shr      rax, 2
0000000142047e65  4823c1               and      rax, rcx
0000000142047e68  4803c2               add      rax, rdx
0000000142047e6b  488bc8               mov      rcx, rax
0000000142047e6e  48c1e904             shr      rcx, 4
0000000142047e72  4803c8               add      rcx, rax
0000000142047e75  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142047e7f  4823c8               and      rcx, rax
0000000142047e82  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142047e8c  480fafc8             imul     rcx, rax
0000000142047e90  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000142047e99  48c1e938             shr      rcx, 0x38
0000000142047e9d  4803c8               add      rcx, rax
0000000142047ea0  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142047ea7  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142047eab  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142047eb5  48c1ca38             ror      rdx, 0x38
0000000142047eb9  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142047ebe  4803d0               add      rdx, rax
0000000142047ec1  488b05d016b301       mov      rax, qword ptr [rip + 0x1b316d0]
0000000142047ec8  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142047ecf  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142047ed9  4833d0               xor      rdx, rax
0000000142047edc  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142047ee6  482bd0               sub      rdx, rax
0000000142047ee9  0fb60503028001       movzx    eax, byte ptr [rip + 0x1800203]
0000000142047ef0  4833d0               xor      rdx, rax
0000000142047ef3  4889542460           mov      qword ptr [rsp + 0x60], rdx
0000000142047ef8  e843b54ffe           call     0x140543440
0000000142047efd  0f1f00               nop      dword ptr [rax]
0000000142047f00  f9                   stc      
0000000142047f01  7621                 jbe      0x142047f24
0000000142047f03  90                   nop      
0000000142047f04  90                   nop      
0000000142047f05  6690                 nop      
0000000142047f07  c7c17630256e         mov      ecx, 0x6e253076
0000000142047f0d  e8d5f60000           call     0x1420575e7
0000000142047f12  6a04                 push     4
0000000142047f14  0f82ebf10100         jb       0x142067105
0000000142047f1a  5e                   pop      rsi
0000000142047f1b  0f8641220100         jbe      0x14205a162
0000000142047f21  68bf0176f0           push     -0xf89fe41
0000000142047f26  80c696               add      dh, 0x96
0000000142047f29  80ed29               sub      ch, 0x29
0000000142047f2c  f6db                 neg      bl
0000000142047f2e  80ee9e               sub      dh, 0x9e
0000000142047f31  54                   push     rsp
0000000142047f32  5a                   pop      rdx
0000000142047f33  6ba251755397f5       imul     esp, dword ptr [rdx - 0x68ac8aaf], -0xb
0000000142047f3a  67488b442460         mov      rax, qword ptr [esp + 0x60]
0000000142047f40  f7df                 neg      edi
0000000142047f42  488bc8               mov      rcx, rax
0000000142047f45  48c1e815             shr      rax, 0x15
0000000142047f49  48c1e12b             shl      rcx, 0x2b
0000000142047f4d  480bc8               or       rcx, rax
0000000142047f50  4863c7               movsxd   rax, edi
0000000142047f53  4823c8               and      rcx, rax
0000000142047f56  e8c57efbff           call     0x141fffe20
0000000142047f5b  814e7000800000       or       dword ptr [rsi + 0x70], 0x8000
0000000142047f62  4883c430             add      rsp, 0x30
0000000142047f66  5f                   pop      rdi
0000000142047f67  5e                   pop      rsi
0000000142047f68  5b                   pop      rbx
0000000142047f69  c3                   ret      
