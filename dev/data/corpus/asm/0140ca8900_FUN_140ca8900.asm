; 0x140ca8900..0x140ca8a21 linear .pdata disassembly
0000000140ca8900  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140ca8905  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140ca890a  56                   push     rsi
0000000140ca890b  57                   push     rdi
0000000140ca890c  4156                 push     r14
0000000140ca890e  4883ec20             sub      rsp, 0x20
0000000140ca8912  448bb1a8100000       mov      r14d, dword ptr [rcx + 0x10a8]
0000000140ca8919  488bf9               mov      rdi, rcx
0000000140ca891c  8b89ac100000         mov      ecx, dword ptr [rcx + 0x10ac]
0000000140ca8922  41ffc6               inc      r14d
0000000140ca8925  03c9                 add      ecx, ecx
0000000140ca8927  8bda                 mov      ebx, edx
0000000140ca8929  d1f9                 sar      ecx, 1
0000000140ca892b  443bf1               cmp      r14d, ecx
0000000140ca892e  0f8ec3000000         jle      0x140ca89f7
0000000140ca8934  85c9                 test     ecx, ecx
0000000140ca8936  7410                 je       0x140ca8948
0000000140ca8938  8bc1                 mov      eax, ecx
0000000140ca893a  d1f8                 sar      eax, 1
0000000140ca893c  03c8                 add      ecx, eax
0000000140ca893e  413bce               cmp      ecx, r14d
0000000140ca8941  410f4cce             cmovl    ecx, r14d
0000000140ca8945  448bf1               mov      r14d, ecx
0000000140ca8948  428d14b500000000     lea      edx, [r14*4]
0000000140ca8950  41b801000000         mov      r8d, 1
0000000140ca8956  488d0dbb93d502       lea      rcx, [rip + 0x2d593bb]
0000000140ca895d  e82eabf700           call     0x141c23490
0000000140ca8962  33f6                 xor      esi, esi
0000000140ca8964  4885c0               test     rax, rax
0000000140ca8967  8bee                 mov      ebp, esi
0000000140ca8969  410f45ee             cmovne   ebp, r14d
0000000140ca896d  751e                 jne      0x140ca898d
0000000140ca896f  8bb7ac100000         mov      esi, dword ptr [rdi + 0x10ac]
0000000140ca8975  488b87a0100000       mov      rax, qword ptr [rdi + 0x10a0]
0000000140ca897c  8d2c36               lea      ebp, [rsi + rsi]
0000000140ca897f  c1ee1f               shr      esi, 0x1f
0000000140ca8982  d1fd                 sar      ebp, 1
0000000140ca8984  4885c0               test     rax, rax
0000000140ca8987  0f8481000000         je       0x140ca8a0e
0000000140ca898d  448bb7a8100000       mov      r14d, dword ptr [rdi + 0x10a8]
0000000140ca8994  488bc8               mov      rcx, rax
0000000140ca8997  488b97a0100000       mov      rdx, qword ptr [rdi + 0x10a0]
0000000140ca899e  413bee               cmp      ebp, r14d
0000000140ca89a1  4c897c2440           mov      qword ptr [rsp + 0x40], r15
0000000140ca89a6  440f4cf5             cmovl    r14d, ebp
0000000140ca89aa  4d63c6               movsxd   r8, r14d
0000000140ca89ad  49c1e002             shl      r8, 2
0000000140ca89b1  e8fa582502           call     0x142efe2b0
0000000140ca89b6  83bfac10000000       cmp      dword ptr [rdi + 0x10ac], 0
0000000140ca89bd  4c8bf8               mov      r15, rax
0000000140ca89c0  7c13                 jl       0x140ca89d5
0000000140ca89c2  488b97a0100000       mov      rdx, qword ptr [rdi + 0x10a0]
0000000140ca89c9  488d0d4893d502       lea      rcx, [rip + 0x2d59348]
0000000140ca89d0  e8bbf78cff           call     0x140578190
0000000140ca89d5  c1e61f               shl      esi, 0x1f
0000000140ca89d8  0fbaf51f             btr      ebp, 0x1f
0000000140ca89dc  0bf5                 or       esi, ebp
0000000140ca89de  4c89bfa0100000       mov      qword ptr [rdi + 0x10a0], r15
0000000140ca89e5  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
0000000140ca89ea  89b7ac100000         mov      dword ptr [rdi + 0x10ac], esi
0000000140ca89f0  4489b7a8100000       mov      dword ptr [rdi + 0x10a8], r14d
0000000140ca89f7  48638fa8100000       movsxd   rcx, dword ptr [rdi + 0x10a8]
0000000140ca89fe  488b87a0100000       mov      rax, qword ptr [rdi + 0x10a0]
0000000140ca8a05  891c88               mov      dword ptr [rax + rcx*4], ebx
0000000140ca8a08  ff87a8100000         inc      dword ptr [rdi + 0x10a8]
0000000140ca8a0e  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000140ca8a13  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000140ca8a18  4883c420             add      rsp, 0x20
0000000140ca8a1c  415e                 pop      r14
0000000140ca8a1e  5f                   pop      rdi
0000000140ca8a1f  5e                   pop      rsi
0000000140ca8a20  c3                   ret      
