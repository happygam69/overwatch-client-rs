; 0x140cb45e0..0x140cb497d linear .pdata disassembly
0000000140cb45e0  488bc4               mov      rax, rsp
0000000140cb45e3  48895820             mov      qword ptr [rax + 0x20], rbx
0000000140cb45e7  57                   push     rdi
0000000140cb45e8  4881eca0000000       sub      rsp, 0xa0
0000000140cb45ef  f30f109284000000     movss    xmm2, dword ptr [rdx + 0x84]
0000000140cb45f7  0f57c0               xorps    xmm0, xmm0
0000000140cb45fa  0f28c8               movaps   xmm1, xmm0
0000000140cb45fd  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000140cb4601  f30f5fc2             maxss    xmm0, xmm2
0000000140cb4605  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000140cb4609  f30f103d8fd12c02     movss    xmm7, dword ptr [rip + 0x22cd18f]
0000000140cb4611  f30f5dca             minss    xmm1, xmm2
0000000140cb4615  488bda               mov      rbx, rdx
0000000140cb4618  41b811000000         mov      r8d, 0x11
0000000140cb461e  488bf9               mov      rdi, rcx
0000000140cb4621  0f57f6               xorps    xmm6, xmm6
0000000140cb4624  f30f114010           movss    dword ptr [rax + 0x10], xmm0
0000000140cb4629  f30f108280000000     movss    xmm0, dword ptr [rdx + 0x80]
0000000140cb4631  0f57cf               xorps    xmm1, xmm7
0000000140cb4634  0f5405b5642c02       andps    xmm0, xmmword ptr [rip + 0x22c64b5]
0000000140cb463b  488d5010             lea      rdx, [rax + 0x10]
0000000140cb463f  f30f114008           movss    dword ptr [rax + 8], xmm0
0000000140cb4644  f30f114818           movss    dword ptr [rax + 0x18], xmm1
0000000140cb4649  e842f3ffff           call     0x140cb3990
0000000140cb464e  41b812000000         mov      r8d, 0x12
0000000140cb4654  488d9424c0000000     lea      rdx, [rsp + 0xc0]
0000000140cb465c  488bcf               mov      rcx, rdi
0000000140cb465f  e82cf3ffff           call     0x140cb3990
0000000140cb4664  41b813000000         mov      r8d, 0x13
0000000140cb466a  488d9424b0000000     lea      rdx, [rsp + 0xb0]
0000000140cb4672  488bcf               mov      rcx, rdi
0000000140cb4675  e816f3ffff           call     0x140cb3990
0000000140cb467a  f30f108c24b0000000   movss    xmm1, dword ptr [rsp + 0xb0]
0000000140cb4683  0f2fce               comiss   xmm1, xmm6
0000000140cb4686  720c                 jb       0x140cb4694
0000000140cb4688  0f2fb380000000       comiss   xmm6, dword ptr [rbx + 0x80]
0000000140cb468f  7603                 jbe      0x140cb4694
0000000140cb4691  0f57cf               xorps    xmm1, xmm7
0000000140cb4694  0f28c1               movaps   xmm0, xmm1
0000000140cb4697  0f57c9               xorps    xmm1, xmm1
0000000140cb469a  f30f10c8             movss    xmm1, xmm0
0000000140cb469e  f30f108424b8000000   movss    xmm0, dword ptr [rsp + 0xb8]
0000000140cb46a7  f30f5d0d35642c02     minss    xmm1, dword ptr [rip + 0x22c6435]
0000000140cb46af  f30f5c8424c0000000   subss    xmm0, dword ptr [rsp + 0xc0]
0000000140cb46b8  f30f5f0d780a2d02     maxss    xmm1, dword ptr [rip + 0x22d0a78]
0000000140cb46c0  f30f118b80000000     movss    dword ptr [rbx + 0x80], xmm1
0000000140cb46c8  0f28c8               movaps   xmm1, xmm0
0000000140cb46cb  f30f5d0d11642c02     minss    xmm1, dword ptr [rip + 0x22c6411]
0000000140cb46d3  f30f5f0d5d0a2d02     maxss    xmm1, dword ptr [rip + 0x22d0a5d]
0000000140cb46db  f30f118b84000000     movss    dword ptr [rbx + 0x84], xmm1
0000000140cb46e3  83bf6809000000       cmp      dword ptr [rdi + 0x968], 0
0000000140cb46ea  0f8e72020000         jle      0x140cb4962
0000000140cb46f0  0f104340             movups   xmm0, xmmword ptr [rbx + 0x40]
0000000140cb46f4  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cb46f9  f30f104c2428         movss    xmm1, dword ptr [rsp + 0x28]
0000000140cb46ff  f30f10442420         movss    xmm0, dword ptr [rsp + 0x20]
0000000140cb4705  440f29442470         movaps   xmmword ptr [rsp + 0x70], xmm8
0000000140cb470b  f3440f1005bc632c02   movss    xmm8, dword ptr [rip + 0x22c63bc]
0000000140cb4714  f30f59c9             mulss    xmm1, xmm1
0000000140cb4718  c744242400000000     mov      dword ptr [rsp + 0x24], 0
0000000140cb4720  f30f59c0             mulss    xmm0, xmm0
0000000140cb4724  440f29542450         movaps   xmmword ptr [rsp + 0x50], xmm10
0000000140cb472a  440f2815aec04502     movaps   xmm10, xmmword ptr [rip + 0x245c0ae]
0000000140cb4732  f30f58c8             addss    xmm1, xmm0
0000000140cb4736  410f2fc8             comiss   xmm1, xmm8
0000000140cb473a  7234                 jb       0x140cb4770
0000000140cb473c  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000140cb4741  0f28d9               movaps   xmm3, xmm1
0000000140cb4744  0fc6db00             shufps   xmm3, xmm3, 0
0000000140cb4748  410f28d2             movaps   xmm2, xmm10
0000000140cb474c  0f52cb               rsqrtps  xmm1, xmm3
0000000140cb474f  0f28c1               movaps   xmm0, xmm1
0000000140cb4752  0f59c1               mulps    xmm0, xmm1
0000000140cb4755  0f590da4c04502       mulps    xmm1, xmmword ptr [rip + 0x245c0a4]
0000000140cb475c  0f59c3               mulps    xmm0, xmm3
0000000140cb475f  0f5cd0               subps    xmm2, xmm0
0000000140cb4762  0f59d1               mulps    xmm2, xmm1
0000000140cb4765  0f59fa               mulps    xmm7, xmm2
0000000140cb4768  0f59d3               mulps    xmm2, xmm3
0000000140cb476b  0f2fd6               comiss   xmm2, xmm6
0000000140cb476e  7307                 jae      0x140cb4777
0000000140cb4770  0f283d69865d02       movaps   xmm7, xmmword ptr [rip + 0x25d8669]
0000000140cb4777  41b802000000         mov      r8d, 2
0000000140cb477d  660f7f7c2420         movdqa   xmmword ptr [rsp + 0x20], xmm7
0000000140cb4783  488d542420           lea      rdx, [rsp + 0x20]
0000000140cb4788  488bcf               mov      rcx, rdi
0000000140cb478b  e880f3ffff           call     0x140cb3b10
0000000140cb4790  84c0                 test     al, al
0000000140cb4792  0f84be010000         je       0x140cb4956
0000000140cb4798  f30f10542420         movss    xmm2, dword ptr [rsp + 0x20]
0000000140cb479e  0f2efa               ucomiss  xmm7, xmm2
0000000140cb47a1  f30f104c2428         movss    xmm1, dword ptr [rsp + 0x28]
0000000140cb47a7  440f294c2460         movaps   xmmword ptr [rsp + 0x60], xmm9
0000000140cb47ad  440f28cf             movaps   xmm9, xmm7
0000000140cb47b1  440fc6cfaa           shufps   xmm9, xmm7, 0xaa
0000000140cb47b6  7518                 jne      0x140cb47d0
0000000140cb47b8  0f28c7               movaps   xmm0, xmm7
0000000140cb47bb  0fc6c755             shufps   xmm0, xmm7, 0x55
0000000140cb47bf  0f2e442424           ucomiss  xmm0, dword ptr [rsp + 0x24]
0000000140cb47c4  750a                 jne      0x140cb47d0
0000000140cb47c6  440f2ec9             ucomiss  xmm9, xmm1
0000000140cb47ca  0f8480010000         je       0x140cb4950
0000000140cb47d0  f30f59c9             mulss    xmm1, xmm1
0000000140cb47d4  c744242400000000     mov      dword ptr [rsp + 0x24], 0
0000000140cb47dc  f30f59d2             mulss    xmm2, xmm2
0000000140cb47e0  440f295c2440         movaps   xmmword ptr [rsp + 0x40], xmm11
0000000140cb47e6  440f29642430         movaps   xmmword ptr [rsp + 0x30], xmm12
0000000140cb47ec  f30f58ca             addss    xmm1, xmm2
0000000140cb47f0  410f2fc8             comiss   xmm1, xmm8
0000000140cb47f4  7249                 jb       0x140cb483f
0000000140cb47f6  0f28d9               movaps   xmm3, xmm1
0000000140cb47f9  410f28d2             movaps   xmm2, xmm10
0000000140cb47fd  0fc6db00             shufps   xmm3, xmm3, 0
0000000140cb4801  0f52cb               rsqrtps  xmm1, xmm3
0000000140cb4804  0f28c1               movaps   xmm0, xmm1
0000000140cb4807  0f59c1               mulps    xmm0, xmm1
0000000140cb480a  0f590defbf4502       mulps    xmm1, xmmword ptr [rip + 0x245bfef]
0000000140cb4811  0f59c3               mulps    xmm0, xmm3
0000000140cb4814  0f5cd0               subps    xmm2, xmm0
0000000140cb4817  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000140cb481c  0f59d1               mulps    xmm2, xmm1
0000000140cb481f  0f59c2               mulps    xmm0, xmm2
0000000140cb4822  0f59d3               mulps    xmm2, xmm3
0000000140cb4825  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cb482a  0f2fd6               comiss   xmm2, xmm6
0000000140cb482d  7210                 jb       0x140cb483f
0000000140cb482f  f3440f105c2428       movss    xmm11, dword ptr [rsp + 0x28]
0000000140cb4836  f3440f10642420       movss    xmm12, dword ptr [rsp + 0x20]
0000000140cb483d  eb12                 jmp      0x140cb4851
0000000140cb483f  f3440f102598855d02   movss    xmm12, dword ptr [rip + 0x25d8598]
0000000140cb4848  f3440f101d97855d02   movss    xmm11, dword ptr [rip + 0x25d8597]
0000000140cb4851  f30f109b80000000     movss    xmm3, dword ptr [rbx + 0x80]
0000000140cb4859  f30f10a384000000     movss    xmm4, dword ptr [rbx + 0x84]
0000000140cb4861  0f28c3               movaps   xmm0, xmm3
0000000140cb4864  0f28cc               movaps   xmm1, xmm4
0000000140cb4867  f30f59c3             mulss    xmm0, xmm3
0000000140cb486b  f30f59cc             mulss    xmm1, xmm4
0000000140cb486f  f30f58c8             addss    xmm1, xmm0
0000000140cb4873  410f2fc8             comiss   xmm1, xmm8
0000000140cb4877  7706                 ja       0x140cb487f
0000000140cb4879  450f57c0             xorps    xmm8, xmm8
0000000140cb487d  eb34                 jmp      0x140cb48b3
0000000140cb487f  0f28c1               movaps   xmm0, xmm1
0000000140cb4882  0f28d0               movaps   xmm2, xmm0
0000000140cb4885  440f28c0             movaps   xmm8, xmm0
0000000140cb4889  f30f52d2             rsqrtss  xmm2, xmm2
0000000140cb488d  410f28c8             movaps   xmm1, xmm8
0000000140cb4891  0f28c2               movaps   xmm0, xmm2
0000000140cb4894  f30f59c2             mulss    xmm0, xmm2
0000000140cb4898  f30f591560bf4502     mulss    xmm2, dword ptr [rip + 0x245bf60]
0000000140cb48a0  f30f59c8             mulss    xmm1, xmm0
0000000140cb48a4  f3440f5cd1           subss    xmm10, xmm1
0000000140cb48a9  f3440f59d2           mulss    xmm10, xmm2
0000000140cb48ae  f3450f59c2           mulss    xmm8, xmm10
0000000140cb48b3  0f2ede               ucomiss  xmm3, xmm6
0000000140cb48b6  750b                 jne      0x140cb48c3
0000000140cb48b8  0f2ee6               ucomiss  xmm4, xmm6
0000000140cb48bb  7506                 jne      0x140cb48c3
0000000140cb48bd  450f57d2             xorps    xmm10, xmm10
0000000140cb48c1  eb0f                 jmp      0x140cb48d2
0000000140cb48c3  0f28cc               movaps   xmm1, xmm4
0000000140cb48c6  0f28c3               movaps   xmm0, xmm3
0000000140cb48c9  e81699a101           call     0x1426ce1e4
0000000140cb48ce  440f28d0             movaps   xmm10, xmm0
0000000140cb48d2  0f2efe               ucomiss  xmm7, xmm6
0000000140cb48d5  750b                 jne      0x140cb48e2
0000000140cb48d7  440f2ece             ucomiss  xmm9, xmm6
0000000140cb48db  7505                 jne      0x140cb48e2
0000000140cb48dd  0f57ff               xorps    xmm7, xmm7
0000000140cb48e0  eb0f                 jmp      0x140cb48f1
0000000140cb48e2  410f28c9             movaps   xmm1, xmm9
0000000140cb48e6  0f28c7               movaps   xmm0, xmm7
0000000140cb48e9  e8f698a101           call     0x1426ce1e4
0000000140cb48ee  0f28f8               movaps   xmm7, xmm0
0000000140cb48f1  440f2ee6             ucomiss  xmm12, xmm6
0000000140cb48f5  7506                 jne      0x140cb48fd
0000000140cb48f7  440f2ede             ucomiss  xmm11, xmm6
0000000140cb48fb  7410                 je       0x140cb490d
0000000140cb48fd  410f28cb             movaps   xmm1, xmm11
0000000140cb4901  410f28c4             movaps   xmm0, xmm12
0000000140cb4905  e8da98a101           call     0x1426ce1e4
0000000140cb490a  0f28f0               movaps   xmm6, xmm0
0000000140cb490d  f30f5cf7             subss    xmm6, xmm7
0000000140cb4911  0f57c0               xorps    xmm0, xmm0
0000000140cb4914  f3440f5cd6           subss    xmm10, xmm6
0000000140cb4919  f3410f10c2           movss    xmm0, xmm10
0000000140cb491e  e8cdf7a001           call     0x1426c40f0
0000000140cb4923  440f28642430         movaps   xmm12, xmmword ptr [rsp + 0x30]
0000000140cb4929  0f28c8               movaps   xmm1, xmm0
0000000140cb492c  440f285c2440         movaps   xmm11, xmmword ptr [rsp + 0x40]
0000000140cb4932  0fc6c001             shufps   xmm0, xmm0, 1
0000000140cb4936  f3410f59c8           mulss    xmm1, xmm8
0000000140cb493b  f3410f59c0           mulss    xmm0, xmm8
0000000140cb4940  f30f118b80000000     movss    dword ptr [rbx + 0x80], xmm1
0000000140cb4948  f30f118384000000     movss    dword ptr [rbx + 0x84], xmm0
0000000140cb4950  440f284c2460         movaps   xmm9, xmmword ptr [rsp + 0x60]
0000000140cb4956  440f28442470         movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000140cb495c  440f28542450         movaps   xmm10, xmmword ptr [rsp + 0x50]
0000000140cb4962  4c8d9c24a0000000     lea      r11, [rsp + 0xa0]
0000000140cb496a  498b5b28             mov      rbx, qword ptr [r11 + 0x28]
0000000140cb496e  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000140cb4973  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000140cb4978  498be3               mov      rsp, r11
0000000140cb497b  5f                   pop      rdi
0000000140cb497c  c3                   ret      
