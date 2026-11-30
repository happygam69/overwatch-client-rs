; 0x14204c960..0x14204cb39 linear .pdata disassembly
000000014204c960  4053                 push     rbx
000000014204c962  56                   push     rsi
000000014204c963  57                   push     rdi
000000014204c964  4883ec40             sub      rsp, 0x40
000000014204c968  488bf1               mov      rsi, rcx
000000014204c96b  c644242800           mov      byte ptr [rsp + 0x28], 0
000000014204c970  4881c1e4000000       add      rcx, 0xe4
000000014204c977  0fb64678             movzx    eax, byte ptr [rsi + 0x78]
000000014204c97b  f30f109e88000000     movss    xmm3, dword ptr [rsi + 0x88]
000000014204c983  f30f109684000000     movss    xmm2, dword ptr [rsi + 0x84]
000000014204c98b  8b9680000000         mov      edx, dword ptr [rsi + 0x80]
000000014204c991  88442420             mov      byte ptr [rsp + 0x20], al
000000014204c995  e8f6d3acff           call     0x141b19d90
000000014204c99a  488b5e08             mov      rbx, qword ptr [rsi + 8]
000000014204c99e  4c8d4c2460           lea      r9, [rsp + 0x60]
000000014204c9a3  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204c9ad  4c8d442468           lea      r8, [rsp + 0x68]
000000014204c9b2  4803d8               add      rbx, rax
000000014204c9b5  488d542430           lea      rdx, [rsp + 0x30]
000000014204c9ba  48c1cb22             ror      rbx, 0x22
000000014204c9be  488d4c2478           lea      rcx, [rsp + 0x78]
000000014204c9c3  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204c9cd  4833d8               xor      rbx, rax
000000014204c9d0  48c1cb2b             ror      rbx, 0x2b
000000014204c9d4  e8a755fbff           call     0x142001f80
000000014204c9d9  448b442460           mov      r8d, dword ptr [rsp + 0x60]
000000014204c9de  8b4c2468             mov      ecx, dword ptr [rsp + 0x68]
000000014204c9e2  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204c9ea  488bfa               mov      rdi, rdx
000000014204c9ed  4823542430           and      rdx, qword ptr [rsp + 0x30]
000000014204c9f2  48237c2478           and      rdi, qword ptr [rsp + 0x78]
000000014204c9f7  488bc2               mov      rax, rdx
000000014204c9fa  48d1e8               shr      rax, 1
000000014204c9fd  48d3ef               shr      rdi, cl
000000014204ca00  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204ca0a  4823c1               and      rax, rcx
000000014204ca0d  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204ca17  482bd0               sub      rdx, rax
000000014204ca1a  488bc2               mov      rax, rdx
000000014204ca1d  4823d1               and      rdx, rcx
000000014204ca20  48c1e802             shr      rax, 2
000000014204ca24  4823c1               and      rax, rcx
000000014204ca27  4803c2               add      rax, rdx
000000014204ca2a  488bc8               mov      rcx, rax
000000014204ca2d  48c1e904             shr      rcx, 4
000000014204ca31  4803c8               add      rcx, rax
000000014204ca34  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204ca3e  4823c8               and      rcx, rax
000000014204ca41  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204ca4b  480fafc8             imul     rcx, rax
000000014204ca4f  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204ca58  48c1e938             shr      rcx, 0x38
000000014204ca5c  4803c8               add      rcx, rax
000000014204ca5f  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204ca66  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204ca6a  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204ca74  48c1ca38             ror      rdx, 0x38
000000014204ca78  488d4c2470           lea      rcx, [rsp + 0x70]
000000014204ca7d  4803d0               add      rdx, rax
000000014204ca80  488b0511cbb201       mov      rax, qword ptr [rip + 0x1b2cb11]
000000014204ca87  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204ca8e  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204ca98  4833d0               xor      rdx, rax
000000014204ca9b  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204caa5  482bd0               sub      rdx, rax
000000014204caa8  0fb60544b67f01       movzx    eax, byte ptr [rip + 0x17fb644]
000000014204caaf  4833d0               xor      rdx, rax
000000014204cab2  4889542470           mov      qword ptr [rsp + 0x70], rdx
000000014204cab7  e884694ffe           call     0x140543440
000000014204cabc  0f1f4000             nop      dword ptr [rax]
000000014204cac0  780c                 js       0x14204cace
000000014204cac2  8af6                 mov      dh, dh
000000014204cac4  792a                 jns      0x14204caf0
000000014204cac6  90                   nop      
000000014204cac7  90                   nop      
000000014204cac8  6690                 nop      
000000014204caca  c7c0ea1d782b         mov      eax, 0x2b781dea
000000014204cad0  53                   push     rbx
000000014204cad1  81ed0e653d17         sub      ebp, 0x173d650e
000000014204cad7  83c26c               add      edx, 0x6c
000000014204cada  f6dd                 neg      ch
000000014204cadc  c6c56c               mov      ch, 0x6c
000000014204cadf  0f8079180100         jo       0x14205e35e
000000014204cae5  7838                 js       0x14204cb1f
000000014204cae7  c7c6fc77bf16         mov      esi, 0x16bf77fc
000000014204caed  81e9d779efc8         sub      ecx, 0xc8ef79d7
000000014204caf3  80b2592bcb26d4       xor      byte ptr [rdx + 0x26cb2b59], 0xd4
000000014204cafa  3f                   .byte    0x3f
000000014204cafb  ff8638010000         inc      dword ptr [rsi + 0x138]
000000014204cb01  f7df                 neg      edi
000000014204cb03  488b442470           mov      rax, qword ptr [rsp + 0x70]
000000014204cb08  488bc8               mov      rcx, rax
000000014204cb0b  48c1e815             shr      rax, 0x15
000000014204cb0f  48c1e12b             shl      rcx, 0x2b
000000014204cb13  480bc8               or       rcx, rax
000000014204cb16  4863c7               movsxd   rax, edi
000000014204cb19  4823c8               and      rcx, rax
000000014204cb1c  488bd1               mov      rdx, rcx
000000014204cb1f  ff81e4010000         inc      dword ptr [rcx + 0x1e4]
000000014204cb25  488b8958020000       mov      rcx, qword ptr [rcx + 0x258]
000000014204cb2c  e88fd9e2ff           call     0x141e7a4c0
000000014204cb31  4883c440             add      rsp, 0x40
000000014204cb35  5f                   pop      rdi
000000014204cb36  5e                   pop      rsi
000000014204cb37  5b                   pop      rbx
000000014204cb38  c3                   ret      
