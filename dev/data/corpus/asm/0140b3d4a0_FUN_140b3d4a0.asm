; 0x140b3d4a0..0x140b3d637 linear .pdata disassembly
0000000140b3d4a0  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140b3d4a5  57                   push     rdi
0000000140b3d4a6  4883ec40             sub      rsp, 0x40
0000000140b3d4aa  488bfa               mov      rdi, rdx
0000000140b3d4ad  33d2                 xor      edx, edx
0000000140b3d4af  e8ccf41100           call     0x140c5c980
0000000140b3d4b4  488bf0               mov      rsi, rax
0000000140b3d4b7  4885c0               test     rax, rax
0000000140b3d4ba  0f846c010000         je       0x140b3d62c
0000000140b3d4c0  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000140b3d4c5  48895c2450           mov      qword ptr [rsp + 0x50], rbx
0000000140b3d4ca  4c8d442468           lea      r8, [rsp + 0x68]
0000000140b3d4cf  488d542430           lea      rdx, [rsp + 0x30]
0000000140b3d4d4  488d4c2428           lea      rcx, [rsp + 0x28]
0000000140b3d4d9  e862c9c4ff           call     0x140789e40
0000000140b3d4de  448b442460           mov      r8d, dword ptr [rsp + 0x60]
0000000140b3d4e3  8b4c2468             mov      ecx, dword ptr [rsp + 0x68]
0000000140b3d4e7  4a8b94c610010000     mov      rdx, qword ptr [rsi + r8*8 + 0x110]
0000000140b3d4ef  488bda               mov      rbx, rdx
0000000140b3d4f2  4823542430           and      rdx, qword ptr [rsp + 0x30]
0000000140b3d4f7  48235c2428           and      rbx, qword ptr [rsp + 0x28]
0000000140b3d4fc  488bc2               mov      rax, rdx
0000000140b3d4ff  48d1e8               shr      rax, 1
0000000140b3d502  48d3eb               shr      rbx, cl
0000000140b3d505  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140b3d50f  4823c1               and      rax, rcx
0000000140b3d512  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140b3d51c  482bd0               sub      rdx, rax
0000000140b3d51f  488bc2               mov      rax, rdx
0000000140b3d522  4823d1               and      rdx, rcx
0000000140b3d525  48c1e802             shr      rax, 2
0000000140b3d529  4823c1               and      rax, rcx
0000000140b3d52c  4803c2               add      rax, rdx
0000000140b3d52f  488bc8               mov      rcx, rax
0000000140b3d532  48c1e904             shr      rcx, 4
0000000140b3d536  4803c8               add      rcx, rax
0000000140b3d539  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140b3d543  4823c8               and      rcx, rax
0000000140b3d546  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140b3d550  480fafc8             imul     rcx, rax
0000000140b3d554  410fb6843030010000   movzx    eax, byte ptr [r8 + rsi + 0x130]
0000000140b3d55d  48c1e938             shr      rcx, 0x38
0000000140b3d561  4803c8               add      rcx, rax
0000000140b3d564  488b8680000000       mov      rax, qword ptr [rsi + 0x80]
0000000140b3d56b  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140b3d56f  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140b3d579  48c1ca38             ror      rdx, 0x38
0000000140b3d57d  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140b3d582  4803d0               add      rdx, rax
0000000140b3d585  488b050cc00303       mov      rax, qword ptr [rip + 0x303c00c]
0000000140b3d58c  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140b3d593  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140b3d59d  4833d0               xor      rdx, rax
0000000140b3d5a0  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140b3d5aa  482bd0               sub      rdx, rax
0000000140b3d5ad  0fb6053fabd002       movzx    eax, byte ptr [rip + 0x2d0ab3f]
0000000140b3d5b4  4833d0               xor      rdx, rax
0000000140b3d5b7  4889542420           mov      qword ptr [rsp + 0x20], rdx
0000000140b3d5bc  e87f5ea0ff           call     0x140543440
0000000140b3d5c1  f9                   stc      
0000000140b3d5c2  8ad2                 mov      dl, dl
0000000140b3d5c4  7636                 jbe      0x140b3d5fc
0000000140b3d5c6  6690                 nop      
0000000140b3d5c8  6690                 nop      
0000000140b3d5ca  81c7a65eafeb         add      edi, 0xebaf5ea6
0000000140b3d5d0  68712a9d19           push     0x199d2a71
0000000140b3d5d5  f6da                 neg      dl
0000000140b3d5d7  e892fd0000           call     0x140b4d36e
0000000140b3d5dc  e8530f0000           call     0x140b3e534
0000000140b3d5e1  73fe                 jae      0x140b3d5e1
0000000140b3d5e3  81efa6cda265         sub      edi, 0x65a2cda6
0000000140b3d5e9  81c6213dc57a         add      esi, 0x7ac53d21
0000000140b3d5ef  80c0b0               add      al, 0xb0
0000000140b3d5f2  e856210100           call     0x140b4f74d
0000000140b3d5f7  6b9496fc6c488b44     imul     edx, dword ptr [rsi + rdx*4 - 0x74b79304], 0x44
0000000140b3d5ff  2420                 and      al, 0x20
0000000140b3d601  f7db                 neg      ebx
0000000140b3d603  488bc8               mov      rcx, rax
0000000140b3d606  48c1e815             shr      rax, 0x15
0000000140b3d60a  48c1e12b             shl      rcx, 0x2b
0000000140b3d60e  480bc8               or       rcx, rax
0000000140b3d611  4863c3               movsxd   rax, ebx
0000000140b3d614  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000140b3d619  4823c8               and      rcx, rax
0000000140b3d61c  740e                 je       0x140b3d62c
0000000140b3d61e  f30f105704           movss    xmm2, dword ptr [rdi + 4]
0000000140b3d623  f30f100f             movss    xmm1, dword ptr [rdi]
0000000140b3d627  e834b5c4ff           call     0x140788b60
0000000140b3d62c  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000140b3d631  4883c440             add      rsp, 0x40
0000000140b3d635  5f                   pop      rdi
0000000140b3d636  c3                   ret      
