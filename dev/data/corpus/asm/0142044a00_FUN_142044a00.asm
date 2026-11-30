; 0x142044a00..0x142044c1a linear .pdata disassembly
0000000142044a00  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142044a05  56                   push     rsi
0000000142044a06  4883ec50             sub      rsp, 0x50
0000000142044a0a  488b01               mov      rax, qword ptr [rcx]
0000000142044a0d  4c8d4c2440           lea      r9, [rsp + 0x40]
0000000142044a12  498bd8               mov      rbx, r8
0000000142044a15  c7442440000080bf     mov      dword ptr [rsp + 0x40], 0xbf800000
0000000142044a1d  41b8e60a0000         mov      r8d, 0xae6
0000000142044a23  488bf2               mov      rsi, rdx
0000000142044a26  ff5008               call     qword ptr [rax + 8]
0000000142044a29  f30f104c2440         movss    xmm1, dword ptr [rsp + 0x40]
0000000142044a2f  0f57c0               xorps    xmm0, xmm0
0000000142044a32  0f2fc8               comiss   xmm1, xmm0
0000000142044a35  0f83cb010000         jae      0x142044c06
0000000142044a3b  4885f6               test     rsi, rsi
0000000142044a3e  0f84ac010000         je       0x142044bf0
0000000142044a44  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000142044a49  48897c2468           mov      qword ptr [rsp + 0x68], rdi
0000000142044a4e  4c8d442478           lea      r8, [rsp + 0x78]
0000000142044a53  488d542430           lea      rdx, [rsp + 0x30]
0000000142044a58  488d4c2428           lea      rcx, [rsp + 0x28]
0000000142044a5d  e81ed5fbff           call     0x142001f80
0000000142044a62  448b442460           mov      r8d, dword ptr [rsp + 0x60]
0000000142044a67  8b4c2478             mov      ecx, dword ptr [rsp + 0x78]
0000000142044a6b  4a8b94c610010000     mov      rdx, qword ptr [rsi + r8*8 + 0x110]
0000000142044a73  488bfa               mov      rdi, rdx
0000000142044a76  4823542430           and      rdx, qword ptr [rsp + 0x30]
0000000142044a7b  48237c2428           and      rdi, qword ptr [rsp + 0x28]
0000000142044a80  488bc2               mov      rax, rdx
0000000142044a83  48d1e8               shr      rax, 1
0000000142044a86  48d3ef               shr      rdi, cl
0000000142044a89  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142044a93  4823c1               and      rax, rcx
0000000142044a96  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142044aa0  482bd0               sub      rdx, rax
0000000142044aa3  488bc2               mov      rax, rdx
0000000142044aa6  4823d1               and      rdx, rcx
0000000142044aa9  48c1e802             shr      rax, 2
0000000142044aad  4823c1               and      rax, rcx
0000000142044ab0  4803c2               add      rax, rdx
0000000142044ab3  488bc8               mov      rcx, rax
0000000142044ab6  48c1e904             shr      rcx, 4
0000000142044aba  4803c8               add      rcx, rax
0000000142044abd  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142044ac7  4823c8               and      rcx, rax
0000000142044aca  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142044ad4  480fafc8             imul     rcx, rax
0000000142044ad8  410fb6843030010000   movzx    eax, byte ptr [r8 + rsi + 0x130]
0000000142044ae1  48c1e938             shr      rcx, 0x38
0000000142044ae5  4803c8               add      rcx, rax
0000000142044ae8  488b8680000000       mov      rax, qword ptr [rsi + 0x80]
0000000142044aef  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142044af3  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142044afd  48c1ca38             ror      rdx, 0x38
0000000142044b01  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142044b06  4803d0               add      rdx, rax
0000000142044b09  488b05884ab301       mov      rax, qword ptr [rip + 0x1b34a88]
0000000142044b10  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142044b17  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142044b21  4833d0               xor      rdx, rax
0000000142044b24  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142044b2e  482bd0               sub      rdx, rax
0000000142044b31  0fb605bb358001       movzx    eax, byte ptr [rip + 0x18035bb]
0000000142044b38  4833d0               xor      rdx, rax
0000000142044b3b  4889542420           mov      qword ptr [rsp + 0x20], rdx
0000000142044b40  e8fbe84ffe           call     0x140543440
0000000142044b45  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142044b50  771b                 ja       0x142044b6d
0000000142044b52  86db                 xchg     bl, bl
0000000142044b54  7611                 jbe      0x142044b67
0000000142044b56  f6d8                 neg      al
0000000142044b58  56                   push     rsi
0000000142044b59  80ebc3               sub      bl, 0xc3
0000000142044b5c  80eb69               sub      bl, 0x69
0000000142044b5f  80c6ee               add      dh, 0xee
0000000142044b62  80c186               add      cl, 0x86
0000000142044b65  c7c1eb0c3b1b         mov      ecx, 0x1b3b0ceb
0000000142044b6b  0f89771c0100         jns      0x1420567e8
0000000142044b71  81eefb217614         sub      esi, 0x147621fb
0000000142044b77  c6c220               mov      dl, 0x20
0000000142044b7a  83c6bd               add      esi, -0x43
0000000142044b7d  81eb802f0f88         sub      ebx, 0x880f2f80
0000000142044b83  735a                 jae      0x142044bdf
0000000142044b85  f6a48b446dc648       mul      byte ptr [rbx + rcx*4 + 0x48c66d44]
0000000142044b8c  8b442420             mov      eax, dword ptr [rsp + 0x20]
0000000142044b90  f7df                 neg      edi
0000000142044b92  488bc8               mov      rcx, rax
0000000142044b95  48c1e815             shr      rax, 0x15
0000000142044b99  48c1e12b             shl      rcx, 0x2b
0000000142044b9d  480bc8               or       rcx, rax
0000000142044ba0  4863c7               movsxd   rax, edi
0000000142044ba3  488b7c2468           mov      rdi, qword ptr [rsp + 0x68]
0000000142044ba8  4823c8               and      rcx, rax
0000000142044bab  7443                 je       0x142044bf0
0000000142044bad  488b8130020000       mov      rax, qword ptr [rcx + 0x230]
0000000142044bb4  48a900040001         test     rax, 0x1000400
0000000142044bba  7416                 je       0x142044bd2
0000000142044bbc  c70300000000         mov      dword ptr [rbx], 0
0000000142044bc2  b801000000           mov      eax, 1
0000000142044bc7  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142044bcc  4883c450             add      rsp, 0x50
0000000142044bd0  5e                   pop      rsi
0000000142044bd1  c3                   ret      
0000000142044bd2  48a900080002         test     rax, 0x2000800
0000000142044bd8  7416                 je       0x142044bf0
0000000142044bda  c7030000803f         mov      dword ptr [rbx], 0x3f800000
0000000142044be0  b801000000           mov      eax, 1
0000000142044be5  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142044bea  4883c450             add      rsp, 0x50
0000000142044bee  5e                   pop      rsi
0000000142044bef  c3                   ret      
0000000142044bf0  c70300000040         mov      dword ptr [rbx], 0x40000000
0000000142044bf6  b801000000           mov      eax, 1
0000000142044bfb  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142044c00  4883c450             add      rsp, 0x50
0000000142044c04  5e                   pop      rsi
0000000142044c05  c3                   ret      
0000000142044c06  f30f110b             movss    dword ptr [rbx], xmm1
0000000142044c0a  b801000000           mov      eax, 1
0000000142044c0f  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142044c14  4883c450             add      rsp, 0x50
0000000142044c18  5e                   pop      rsi
0000000142044c19  c3                   ret      
