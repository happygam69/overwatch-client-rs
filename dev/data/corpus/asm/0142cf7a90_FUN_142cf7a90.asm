; 0x142cf7a90..0x142cf7c0a linear .pdata disassembly
0000000142cf7a90  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf7a95  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cf7a9a  57                   push     rdi
0000000142cf7a9b  4883ec40             sub      rsp, 0x40
0000000142cf7a9f  4c8b4a40             mov      r9, qword ptr [rdx + 0x40]
0000000142cf7aa3  488bf1               mov      rsi, rcx
0000000142cf7aa6  4c8909               mov      qword ptr [rcx], r9
0000000142cf7aa9  488bfa               mov      rdi, rdx
0000000142cf7aac  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cf7aaf  498d9990000000       lea      rbx, [r9 + 0x90]
0000000142cf7ab6  0f114150             movups   xmmword ptr [rcx + 0x50], xmm0
0000000142cf7aba  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000142cf7abe  0f114960             movups   xmmword ptr [rcx + 0x60], xmm1
0000000142cf7ac2  0f104220             movups   xmm0, xmmword ptr [rdx + 0x20]
0000000142cf7ac6  0f114170             movups   xmmword ptr [rcx + 0x70], xmm0
0000000142cf7aca  0f104a30             movups   xmm1, xmmword ptr [rdx + 0x30]
0000000142cf7ace  0f118980000000       movups   xmmword ptr [rcx + 0x80], xmm1
0000000142cf7ad5  448b4250             mov      r8d, dword ptr [rdx + 0x50]
0000000142cf7ad9  448981c0000000       mov      dword ptr [rcx + 0xc0], r8d
0000000142cf7ae0  8b4a60               mov      ecx, dword ptr [rdx + 0x60]
0000000142cf7ae3  898ec8000000         mov      dword ptr [rsi + 0xc8], ecx
0000000142cf7ae9  8b4270               mov      eax, dword ptr [rdx + 0x70]
0000000142cf7aec  8986c4000000         mov      dword ptr [rsi + 0xc4], eax
0000000142cf7af2  8d1408               lea      edx, [rax + rcx]
0000000142cf7af5  488bcb               mov      rcx, rbx
0000000142cf7af8  4103d0               add      edx, r8d
0000000142cf7afb  c1e202               shl      edx, 2
0000000142cf7afe  e8dd65ffff           call     0x142cee0e0
0000000142cf7b03  48638ec0000000       movsxd   rcx, dword ptr [rsi + 0xc0]
0000000142cf7b0a  48898690000000       mov      qword ptr [rsi + 0x90], rax
0000000142cf7b11  4c8d048d00000000     lea      r8, [rcx*4]
0000000142cf7b19  498d0c00             lea      rcx, [r8 + rax]
0000000142cf7b1d  48898e98000000       mov      qword ptr [rsi + 0x98], rcx
0000000142cf7b24  48638ec8000000       movsxd   rcx, dword ptr [rsi + 0xc8]
0000000142cf7b2b  498d1488             lea      rdx, [r8 + rcx*4]
0000000142cf7b2f  488bc8               mov      rcx, rax
0000000142cf7b32  4803d0               add      rdx, rax
0000000142cf7b35  488996a0000000       mov      qword ptr [rsi + 0xa0], rdx
0000000142cf7b3c  488b5748             mov      rdx, qword ptr [rdi + 0x48]
0000000142cf7b40  e86b672000           call     0x142efe2b0
0000000142cf7b45  4c6386c8000000       movsxd   r8, dword ptr [rsi + 0xc8]
0000000142cf7b4c  488b5758             mov      rdx, qword ptr [rdi + 0x58]
0000000142cf7b50  488b8e98000000       mov      rcx, qword ptr [rsi + 0x98]
0000000142cf7b57  49c1e002             shl      r8, 2
0000000142cf7b5b  e850672000           call     0x142efe2b0
0000000142cf7b60  4c6386c4000000       movsxd   r8, dword ptr [rsi + 0xc4]
0000000142cf7b67  488b5768             mov      rdx, qword ptr [rdi + 0x68]
0000000142cf7b6b  488b8ea0000000       mov      rcx, qword ptr [rsi + 0xa0]
0000000142cf7b72  49c1e002             shl      r8, 2
0000000142cf7b76  e835672000           call     0x142efe2b0
0000000142cf7b7b  8b96c0000000         mov      edx, dword ptr [rsi + 0xc0]
0000000142cf7b81  488bcb               mov      rcx, rbx
0000000142cf7b84  c1e205               shl      edx, 5
0000000142cf7b87  e85465ffff           call     0x142cee0e0
0000000142cf7b8c  8b96c0000000         mov      edx, dword ptr [rsi + 0xc0]
0000000142cf7b92  488bcb               mov      rcx, rbx
0000000142cf7b95  c1e205               shl      edx, 5
0000000142cf7b98  488986a8000000       mov      qword ptr [rsi + 0xa8], rax
0000000142cf7b9f  e83c65ffff           call     0x142cee0e0
0000000142cf7ba4  8b96c0000000         mov      edx, dword ptr [rsi + 0xc0]
0000000142cf7baa  488bcb               mov      rcx, rbx
0000000142cf7bad  c1e206               shl      edx, 6
0000000142cf7bb0  488986b0000000       mov      qword ptr [rsi + 0xb0], rax
0000000142cf7bb7  e82465ffff           call     0x142cee0e0
0000000142cf7bbc  488986b8000000       mov      qword ptr [rsi + 0xb8], rax
0000000142cf7bc3  488d4e08             lea      rcx, [rsi + 8]
0000000142cf7bc7  488b4740             mov      rax, qword ptr [rdi + 0x40]
0000000142cf7bcb  488d542420           lea      rdx, [rsp + 0x20]
0000000142cf7bd0  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cf7bd5  4c8bc3               mov      r8, rbx
0000000142cf7bd8  488b8698000000       mov      rax, qword ptr [rsi + 0x98]
0000000142cf7bdf  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cf7be4  8b86c8000000         mov      eax, dword ptr [rsi + 0xc8]
0000000142cf7bea  89442430             mov      dword ptr [rsp + 0x30], eax
0000000142cf7bee  e89d240200           call     0x142d1a090
0000000142cf7bf3  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142cf7bf8  c686d800000001       mov      byte ptr [rsi + 0xd8], 1
0000000142cf7bff  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000142cf7c04  4883c440             add      rsp, 0x40
0000000142cf7c08  5f                   pop      rdi
0000000142cf7c09  c3                   ret      
