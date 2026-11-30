; 0x140cb4150..0x140cb45d9 linear .pdata disassembly
0000000140cb4150  488bc4               mov      rax, rsp
0000000140cb4153  48895810             mov      qword ptr [rax + 0x10], rbx
0000000140cb4157  48896818             mov      qword ptr [rax + 0x18], rbp
0000000140cb415b  48897020             mov      qword ptr [rax + 0x20], rsi
0000000140cb415f  57                   push     rdi
0000000140cb4160  4881ece0000000       sub      rsp, 0xe0
0000000140cb4167  498bf0               mov      rsi, r8
0000000140cb416a  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000140cb416e  4c8d442450           lea      r8, [rsp + 0x50]
0000000140cb4173  440f296c2460         movaps   xmmword ptr [rsp + 0x60], xmm13
0000000140cb4179  4c8d4808             lea      r9, [rax + 8]
0000000140cb417d  488bea               mov      rbp, rdx
0000000140cb4180  488bd9               mov      rbx, rcx
0000000140cb4183  e828100000           call     0x140cb51b0
0000000140cb4188  488bcb               mov      rcx, rbx
0000000140cb418b  e82031ffff           call     0x140ca72b0
0000000140cb4190  f30f10b3e8050000     movss    xmm6, dword ptr [rbx + 0x5e8]
0000000140cb4198  488dbbd0100000       lea      rdi, [rbx + 0x10d0]
0000000140cb419f  8b07                 mov      eax, dword ptr [rdi]
0000000140cb41a1  440f28e8             movaps   xmm13, xmm0
0000000140cb41a5  a90c008000           test     eax, 0x80000c
0000000140cb41aa  7418                 je       0x140cb41c4
0000000140cb41ac  0fbae011             bt       eax, 0x11
0000000140cb41b0  730a                 jae      0x140cb41bc
0000000140cb41b2  f30f10b3f0050000     movss    xmm6, dword ptr [rbx + 0x5f0]
0000000140cb41ba  eb08                 jmp      0x140cb41c4
0000000140cb41bc  f30f10b3ec050000     movss    xmm6, dword ptr [rbx + 0x5ec]
0000000140cb41c4  f30f59b3d0050000     mulss    xmm6, dword ptr [rbx + 0x5d0]
0000000140cb41cc  a880                 test     al, 0x80
0000000140cb41ce  488d83f0110000       lea      rax, [rbx + 0x11f0]
0000000140cb41d5  b900000000           mov      ecx, 0
0000000140cb41da  480f44c1             cmove    rax, rcx
0000000140cb41de  4885c0               test     rax, rax
0000000140cb41e1  0f84e4000000         je       0x140cb42cb
0000000140cb41e7  0fb64820             movzx    ecx, byte ptr [rax + 0x20]
0000000140cb41eb  80f904               cmp      cl, 4
0000000140cb41ee  7414                 je       0x140cb4204
0000000140cb41f0  8d41fe               lea      eax, [rcx - 2]
0000000140cb41f3  a8fc                 test     al, 0xfc
0000000140cb41f5  0f85d0000000         jne      0x140cb42cb
0000000140cb41fb  80f904               cmp      cl, 4
0000000140cb41fe  0f84c7000000         je       0x140cb42cb
0000000140cb4204  488d542440           lea      rdx, [rsp + 0x40]
0000000140cb4209  488bcf               mov      rcx, rdi
0000000140cb420c  e8efb0feff           call     0x140c9f300
0000000140cb4211  0f285c2450           movaps   xmm3, xmmword ptr [rsp + 0x50]
0000000140cb4216  0f1010               movups   xmm2, xmmword ptr [rax]
0000000140cb4219  0f5c5520             subps    xmm2, xmmword ptr [rbp + 0x20]
0000000140cb421d  0f59d3               mulps    xmm2, xmm3
0000000140cb4220  0f28ca               movaps   xmm1, xmm2
0000000140cb4223  0f28c2               movaps   xmm0, xmm2
0000000140cb4226  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb422a  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb422e  0f58c8               addps    xmm1, xmm0
0000000140cb4231  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb4235  f30f108424f0000000   movss    xmm0, dword ptr [rsp + 0xf0]
0000000140cb423e  0f58ca               addps    xmm1, xmm2
0000000140cb4241  0f57d2               xorps    xmm2, xmm2
0000000140cb4244  f30f5cc1             subss    xmm0, xmm1
0000000140cb4248  0f2fc2               comiss   xmm0, xmm2
0000000140cb424b  760c                 jbe      0x140cb4259
0000000140cb424d  f3410f59f5           mulss    xmm6, xmm13
0000000140cb4252  0f28d6               movaps   xmm2, xmm6
0000000140cb4255  f30f5dd0             minss    xmm2, xmm0
0000000140cb4259  0f28f2               movaps   xmm6, xmm2
0000000140cb425c  488d542430           lea      rdx, [rsp + 0x30]
0000000140cb4261  0fc6f600             shufps   xmm6, xmm6, 0
0000000140cb4265  488bcf               mov      rcx, rdi
0000000140cb4268  0f59f3               mulps    xmm6, xmm3
0000000140cb426b  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140cb4270  e88bb0feff           call     0x140c9f300
0000000140cb4275  0f28642430           movaps   xmm4, xmmword ptr [rsp + 0x30]
0000000140cb427a  488d542430           lea      rdx, [rsp + 0x30]
0000000140cb427f  f30f5936             mulss    xmm6, dword ptr [rsi]
0000000140cb4283  488bcf               mov      rcx, rdi
0000000140cb4286  f30f104c2424         movss    xmm1, dword ptr [rsp + 0x24]
0000000140cb428c  0f28542420           movaps   xmm2, xmmword ptr [rsp + 0x20]
0000000140cb4291  f30f594e04           mulss    xmm1, dword ptr [rsi + 4]
0000000140cb4296  f30f10d6             movss    xmm2, xmm6
0000000140cb429a  f30f105c2428         movss    xmm3, dword ptr [rsp + 0x28]
0000000140cb42a0  f30f595e08           mulss    xmm3, dword ptr [rsi + 8]
0000000140cb42a5  0fc6d2e1             shufps   xmm2, xmm2, 0xe1
0000000140cb42a9  f30f10d1             movss    xmm2, xmm1
0000000140cb42ad  0fc6d2c6             shufps   xmm2, xmm2, 0xc6
0000000140cb42b1  f30f10d3             movss    xmm2, xmm3
0000000140cb42b5  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000140cb42b9  0f58e2               addps    xmm4, xmm2
0000000140cb42bc  0f29642430           movaps   xmmword ptr [rsp + 0x30], xmm4
0000000140cb42c1  e87ae4feff           call     0x140ca2740
0000000140cb42c6  e9eb020000           jmp      0x140cb45b6
0000000140cb42cb  440f298424b0000000   movaps   xmmword ptr [rsp + 0xb0], xmm8
0000000140cb42d4  488d542440           lea      rdx, [rsp + 0x40]
0000000140cb42d9  440f298c24a0000000   movaps   xmmword ptr [rsp + 0xa0], xmm9
0000000140cb42e2  488bcf               mov      rcx, rdi
0000000140cb42e5  440f29942490000000   movaps   xmmword ptr [rsp + 0x90], xmm10
0000000140cb42ee  440f299c2480000000   movaps   xmmword ptr [rsp + 0x80], xmm11
0000000140cb42f7  440f29642470         movaps   xmmword ptr [rsp + 0x70], xmm12
0000000140cb42fd  e8feaffeff           call     0x140c9f300
0000000140cb4302  0f109bc0000000       movups   xmm3, xmmword ptr [rbx + 0xc0]
0000000140cb4309  0f286c2440           movaps   xmm5, xmmword ptr [rsp + 0x40]
0000000140cb430e  0f28d3               movaps   xmm2, xmm3
0000000140cb4311  440f2825c7c44502     movaps   xmm12, xmmword ptr [rip + 0x245c4c7]
0000000140cb4319  0f59d5               mulps    xmm2, xmm5
0000000140cb431c  0f28ca               movaps   xmm1, xmm2
0000000140cb431f  0f28c2               movaps   xmm0, xmm2
0000000140cb4322  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb4326  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb432a  0f58c1               addps    xmm0, xmm1
0000000140cb432d  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb4331  0f58c2               addps    xmm0, xmm2
0000000140cb4334  0f28c0               movaps   xmm0, xmm0
0000000140cb4337  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb433b  0f59c3               mulps    xmm0, xmm3
0000000140cb433e  f30f101d8a672c02     movss    xmm3, dword ptr [rip + 0x22c678a]
0000000140cb4346  0f5ce8               subps    xmm5, xmm0
0000000140cb4349  0f28d5               movaps   xmm2, xmm5
0000000140cb434c  0f296c2440           movaps   xmmword ptr [rsp + 0x40], xmm5
0000000140cb4351  0fc6d555             shufps   xmm2, xmm5, 0x55
0000000140cb4355  0f28c5               movaps   xmm0, xmm5
0000000140cb4358  f30f59d2             mulss    xmm2, xmm2
0000000140cb435c  0f28cd               movaps   xmm1, xmm5
0000000140cb435f  f30f59c5             mulss    xmm0, xmm5
0000000140cb4363  0fc6cdaa             shufps   xmm1, xmm5, 0xaa
0000000140cb4367  f30f59c9             mulss    xmm1, xmm1
0000000140cb436b  f30f58d0             addss    xmm2, xmm0
0000000140cb436f  f30f58d1             addss    xmm2, xmm1
0000000140cb4373  0f2fd3               comiss   xmm2, xmm3
0000000140cb4376  730a                 jae      0x140cb4382
0000000140cb4378  f30f1025b80d2d02     movss    xmm4, dword ptr [rip + 0x22d0db8]
0000000140cb4380  eb2a                 jmp      0x140cb43ac
0000000140cb4382  0f28e2               movaps   xmm4, xmm2
0000000140cb4385  410f28d4             movaps   xmm2, xmm12
0000000140cb4389  0fc6e400             shufps   xmm4, xmm4, 0
0000000140cb438d  0f52cc               rsqrtps  xmm1, xmm4
0000000140cb4390  0f28c1               movaps   xmm0, xmm1
0000000140cb4393  0f59c1               mulps    xmm0, xmm1
0000000140cb4396  0f590d63c44502       mulps    xmm1, xmmword ptr [rip + 0x245c463]
0000000140cb439d  0f59c4               mulps    xmm0, xmm4
0000000140cb43a0  0f5cd0               subps    xmm2, xmm0
0000000140cb43a3  0f59d1               mulps    xmm2, xmm1
0000000140cb43a6  0f59ea               mulps    xmm5, xmm2
0000000140cb43a9  0f59e2               mulps    xmm4, xmm2
0000000140cb43ac  f3440f108424f0000000 movss    xmm8, dword ptr [rsp + 0xf0]
0000000140cb43b6  450f57c9             xorps    xmm9, xmm9
0000000140cb43ba  450f2fc1             comiss   xmm8, xmm9
0000000140cb43be  7614                 jbe      0x140cb43d4
0000000140cb43c0  410f28c8             movaps   xmm1, xmm8
0000000140cb43c4  0f57d2               xorps    xmm2, xmm2
0000000140cb43c7  f30f10d4             movss    xmm2, xmm4
0000000140cb43cb  440f28c2             movaps   xmm8, xmm2
0000000140cb43cf  f3440f5fc1           maxss    xmm8, xmm1
0000000140cb43d4  440f28d4             movaps   xmm10, xmm4
0000000140cb43d8  450f28d8             movaps   xmm11, xmm8
0000000140cb43dc  450fc6db00           shufps   xmm11, xmm11, 0
0000000140cb43e1  450fc6d200           shufps   xmm10, xmm10, 0
0000000140cb43e6  440f59d5             mulps    xmm10, xmm5
0000000140cb43ea  0f286c2450           movaps   xmm5, xmmword ptr [rsp + 0x50]
0000000140cb43ef  440f59dd             mulps    xmm11, xmm5
0000000140cb43f3  450f5cda             subps    xmm11, xmm10
0000000140cb43f7  410f28cb             movaps   xmm1, xmm11
0000000140cb43fb  410f59cb             mulps    xmm1, xmm11
0000000140cb43ff  0f28d1               movaps   xmm2, xmm1
0000000140cb4402  0f28c1               movaps   xmm0, xmm1
0000000140cb4405  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb4409  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb440d  0f58d0               addps    xmm2, xmm0
0000000140cb4410  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb4414  0f58d1               addps    xmm2, xmm1
0000000140cb4417  0f2fd3               comiss   xmm2, xmm3
0000000140cb441a  0f866c010000         jbe      0x140cb458c
0000000140cb4420  0f29bc24c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm7
0000000140cb4428  0f57ff               xorps    xmm7, xmm7
0000000140cb442b  f30f10fa             movss    xmm7, xmm2
0000000140cb442f  410f28d4             movaps   xmm2, xmm12
0000000140cb4433  0f28df               movaps   xmm3, xmm7
0000000140cb4436  0f28cf               movaps   xmm1, xmm7
0000000140cb4439  f30f52df             rsqrtss  xmm3, xmm7
0000000140cb443d  0f28c3               movaps   xmm0, xmm3
0000000140cb4440  f30f59c3             mulss    xmm0, xmm3
0000000140cb4444  f30f591db4c34502     mulss    xmm3, dword ptr [rip + 0x245c3b4]
0000000140cb444c  f30f59c8             mulss    xmm1, xmm0
0000000140cb4450  f30f5cd1             subss    xmm2, xmm1
0000000140cb4454  f30f59d3             mulss    xmm2, xmm3
0000000140cb4458  f30f59fa             mulss    xmm7, xmm2
0000000140cb445c  410f2ff9             comiss   xmm7, xmm9
0000000140cb4460  0f861e010000         jbe      0x140cb4584
0000000140cb4466  450f2fc1             comiss   xmm8, xmm9
0000000140cb446a  0f8614010000         jbe      0x140cb4584
0000000140cb4470  0f2f2509d32c02       comiss   xmm4, dword ptr [rip + 0x22cd309]
0000000140cb4477  f3410f59f5           mulss    xmm6, xmm13
0000000140cb447c  0f28c6               movaps   xmm0, xmm6
0000000140cb447f  f30f5ec7             divss    xmm0, xmm7
0000000140cb4483  0f28d8               movaps   xmm3, xmm0
0000000140cb4486  0f57c0               xorps    xmm0, xmm0
0000000140cb4489  f30f5d1d53662c02     minss    xmm3, dword ptr [rip + 0x22c6653]
0000000140cb4491  f30f5fd8             maxss    xmm3, xmm0
0000000140cb4495  0f28fb               movaps   xmm7, xmm3
0000000140cb4498  0fc6ff00             shufps   xmm7, xmm7, 0
0000000140cb449c  410f59fb             mulps    xmm7, xmm11
0000000140cb44a0  410f58fa             addps    xmm7, xmm10
0000000140cb44a4  7677                 jbe      0x140cb451d
0000000140cb44a6  410f59ea             mulps    xmm5, xmm10
0000000140cb44aa  0f28cd               movaps   xmm1, xmm5
0000000140cb44ad  0f28c5               movaps   xmm0, xmm5
0000000140cb44b0  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000140cb44b4  0fc6c500             shufps   xmm0, xmm5, 0
0000000140cb44b8  0f58c8               addps    xmm1, xmm0
0000000140cb44bb  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000140cb44bf  0f58cd               addps    xmm1, xmm5
0000000140cb44c2  410f2fc9             comiss   xmm1, xmm9
0000000140cb44c6  7655                 jbe      0x140cb451d
0000000140cb44c8  0f28cf               movaps   xmm1, xmm7
0000000140cb44cb  f3440f5cc4           subss    xmm8, xmm4
0000000140cb44d0  0f59cf               mulps    xmm1, xmm7
0000000140cb44d3  0f28d1               movaps   xmm2, xmm1
0000000140cb44d6  0f28c1               movaps   xmm0, xmm1
0000000140cb44d9  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb44dd  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb44e1  0f58d0               addps    xmm2, xmm0
0000000140cb44e4  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb44e8  0f58d1               addps    xmm2, xmm1
0000000140cb44eb  0f52ca               rsqrtps  xmm1, xmm2
0000000140cb44ee  0f28c1               movaps   xmm0, xmm1
0000000140cb44f1  0f59c1               mulps    xmm0, xmm1
0000000140cb44f4  0f590d05c34502       mulps    xmm1, xmmword ptr [rip + 0x245c305]
0000000140cb44fb  0f59c2               mulps    xmm0, xmm2
0000000140cb44fe  440f5ce0             subps    xmm12, xmm0
0000000140cb4502  0f28c6               movaps   xmm0, xmm6
0000000140cb4505  f3410f5dc0           minss    xmm0, xmm8
0000000140cb450a  440f59e1             mulps    xmm12, xmm1
0000000140cb450e  f30f58c4             addss    xmm0, xmm4
0000000140cb4512  410f59fc             mulps    xmm7, xmm12
0000000140cb4516  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb451a  0f59f8               mulps    xmm7, xmm0
0000000140cb451d  410f5cfa             subps    xmm7, xmm10
0000000140cb4521  488bcf               mov      rcx, rdi
0000000140cb4524  488d542430           lea      rdx, [rsp + 0x30]
0000000140cb4529  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000140cb452e  e8cdadfeff           call     0x140c9f300
0000000140cb4533  0f28642430           movaps   xmm4, xmmword ptr [rsp + 0x30]
0000000140cb4538  488d542430           lea      rdx, [rsp + 0x30]
0000000140cb453d  f30f593e             mulss    xmm7, dword ptr [rsi]
0000000140cb4541  488bcf               mov      rcx, rdi
0000000140cb4544  f30f104c2424         movss    xmm1, dword ptr [rsp + 0x24]
0000000140cb454a  0f28542420           movaps   xmm2, xmmword ptr [rsp + 0x20]
0000000140cb454f  f30f594e04           mulss    xmm1, dword ptr [rsi + 4]
0000000140cb4554  f30f10d7             movss    xmm2, xmm7
0000000140cb4558  f30f105c2428         movss    xmm3, dword ptr [rsp + 0x28]
0000000140cb455e  f30f595e08           mulss    xmm3, dword ptr [rsi + 8]
0000000140cb4563  0fc6d2e1             shufps   xmm2, xmm2, 0xe1
0000000140cb4567  f30f10d1             movss    xmm2, xmm1
0000000140cb456b  0fc6d2c6             shufps   xmm2, xmm2, 0xc6
0000000140cb456f  f30f10d3             movss    xmm2, xmm3
0000000140cb4573  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000140cb4577  0f58e2               addps    xmm4, xmm2
0000000140cb457a  0f29642430           movaps   xmmword ptr [rsp + 0x30], xmm4
0000000140cb457f  e8bce1feff           call     0x140ca2740
0000000140cb4584  0f28bc24c0000000     movaps   xmm7, xmmword ptr [rsp + 0xc0]
0000000140cb458c  440f28942490000000   movaps   xmm10, xmmword ptr [rsp + 0x90]
0000000140cb4595  440f288c24a0000000   movaps   xmm9, xmmword ptr [rsp + 0xa0]
0000000140cb459e  440f288424b0000000   movaps   xmm8, xmmword ptr [rsp + 0xb0]
0000000140cb45a7  440f289c2480000000   movaps   xmm11, xmmword ptr [rsp + 0x80]
0000000140cb45b0  440f28642470         movaps   xmm12, xmmword ptr [rsp + 0x70]
0000000140cb45b6  4c8d9c24e0000000     lea      r11, [rsp + 0xe0]
0000000140cb45be  498b5b18             mov      rbx, qword ptr [r11 + 0x18]
0000000140cb45c2  498b6b20             mov      rbp, qword ptr [r11 + 0x20]
0000000140cb45c6  498b7328             mov      rsi, qword ptr [r11 + 0x28]
0000000140cb45ca  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000140cb45cf  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000140cb45d4  498be3               mov      rsp, r11
0000000140cb45d7  5f                   pop      rdi
0000000140cb45d8  c3                   ret      
