; 0x142cc3050..0x142cc321b linear .pdata disassembly
0000000142cc3050  488bc4               mov      rax, rsp
0000000142cc3053  48895818             mov      qword ptr [rax + 0x18], rbx
0000000142cc3057  48896820             mov      qword ptr [rax + 0x20], rbp
0000000142cc305b  56                   push     rsi
0000000142cc305c  57                   push     rdi
0000000142cc305d  4156                 push     r14
0000000142cc305f  4883ec70             sub      rsp, 0x70
0000000142cc3063  488bd9               mov      rbx, rcx
0000000142cc3066  0f2970d8             movaps   xmmword ptr [rax - 0x28], xmm6
0000000142cc306a  488d4810             lea      rcx, [rax + 0x10]
0000000142cc306e  418bf1               mov      esi, r9d
0000000142cc3071  418be8               mov      ebp, r8d
0000000142cc3074  4c8bf2               mov      r14, rdx
0000000142cc3077  e844a10300           call     0x142cfd1c0
0000000142cc307c  80bb9001000000       cmp      byte ptr [rbx + 0x190], 0
0000000142cc3083  7423                 je       0x142cc30a8
0000000142cc3085  488d8c2490000000     lea      rcx, [rsp + 0x90]
0000000142cc308d  e82ea10300           call     0x142cfd1c0
0000000142cc3092  488bd3               mov      rdx, rbx
0000000142cc3095  488d8bb0010000       lea      rcx, [rbx + 0x1b0]
0000000142cc309c  e8cfc8feff           call     0x142caf970
0000000142cc30a1  c6839001000000       mov      byte ptr [rbx + 0x190], 0
0000000142cc30a8  410f1036             movups   xmm6, xmmword ptr [r14]
0000000142cc30ac  488d8c2490000000     lea      rcx, [rsp + 0x90]
0000000142cc30b4  660f6f05347a2b00     movdqa   xmm0, xmmword ptr [rip + 0x2b7a34]
0000000142cc30bc  660f6f0d6cdf6c00     movdqa   xmm1, xmmword ptr [rip + 0x6cdf6c]
0000000142cc30c4  0f54c6               andps    xmm0, xmm6
0000000142cc30c7  0fb68424b0000000     movzx    eax, byte ptr [rsp + 0xb0]
0000000142cc30cf  0fc2c801             cmpltps  xmm1, xmm0
0000000142cc30d3  660f6f0515322e00     movdqa   xmm0, xmmword ptr [rip + 0x2e3215]
0000000142cc30db  0f5ec6               divps    xmm0, xmm6
0000000142cc30de  8844245a             mov      byte ptr [rsp + 0x5a], al
0000000142cc30e2  0fb683c5040000       movzx    eax, byte ptr [rbx + 0x4c5]
0000000142cc30e9  896c2450             mov      dword ptr [rsp + 0x50], ebp
0000000142cc30ed  89742454             mov      dword ptr [rsp + 0x54], esi
0000000142cc30f1  c644245900           mov      byte ptr [rsp + 0x59], 0
0000000142cc30f6  88442458             mov      byte ptr [rsp + 0x58], al
0000000142cc30fa  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000142cc30ff  0f54c1               andps    xmm0, xmm1
0000000142cc3102  0f550df7182c00       andnps   xmm1, xmmword ptr [rip + 0x2c18f7]
0000000142cc3109  0f56c1               orps     xmm0, xmm1
0000000142cc310c  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cc3111  f30f108398010000     movss    xmm0, dword ptr [rbx + 0x198]
0000000142cc3119  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc311d  0f59c6               mulps    xmm0, xmm6
0000000142cc3120  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cc3125  e896a00300           call     0x142cfd1c0
0000000142cc312a  488bcb               mov      rcx, rbx
0000000142cc312d  e86eb8ffff           call     0x142cbe9a0
0000000142cc3132  488d8c2490000000     lea      rcx, [rsp + 0x90]
0000000142cc313a  e8a1a00300           call     0x142cfd1e0
0000000142cc313f  80bb9201000000       cmp      byte ptr [rbx + 0x192], 0
0000000142cc3146  0f280db3182c00       movaps   xmm1, xmmword ptr [rip + 0x2c18b3]
0000000142cc314d  7442                 je       0x142cc3191
0000000142cc314f  0f28c1               movaps   xmm0, xmm1
0000000142cc3152  0fc2c601             cmpltps  xmm0, xmm6
0000000142cc3156  0f50c0               movmskps eax, xmm0
0000000142cc3159  83f80f               cmp      eax, 0xf
0000000142cc315c  7533                 jne      0x142cc3191
0000000142cc315e  488d8c2490000000     lea      rcx, [rsp + 0x90]
0000000142cc3166  e855a00300           call     0x142cfd1c0
0000000142cc316b  488d542420           lea      rdx, [rsp + 0x20]
0000000142cc3170  488bcb               mov      rcx, rbx
0000000142cc3173  e848e7ffff           call     0x142cc18c0
0000000142cc3178  488d8c2490000000     lea      rcx, [rsp + 0x90]
0000000142cc3180  e85ba00300           call     0x142cfd1e0
0000000142cc3185  0f280d74182c00       movaps   xmm1, xmmword ptr [rip + 0x2c1874]
0000000142cc318c  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000142cc3191  80bbc604000000       cmp      byte ptr [rbx + 0x4c6], 0
0000000142cc3198  7442                 je       0x142cc31dc
0000000142cc319a  0f28c1               movaps   xmm0, xmm1
0000000142cc319d  0fc2c601             cmpltps  xmm0, xmm6
0000000142cc31a1  0f50c0               movmskps eax, xmm0
0000000142cc31a4  83f80f               cmp      eax, 0xf
0000000142cc31a7  7533                 jne      0x142cc31dc
0000000142cc31a9  488d8c2490000000     lea      rcx, [rsp + 0x90]
0000000142cc31b1  e80aa00300           call     0x142cfd1c0
0000000142cc31b6  488d542420           lea      rdx, [rsp + 0x20]
0000000142cc31bb  488bcb               mov      rcx, rbx
0000000142cc31be  e81df9ffff           call     0x142cc2ae0
0000000142cc31c3  488d8c2490000000     lea      rcx, [rsp + 0x90]
0000000142cc31cb  e810a00300           call     0x142cfd1e0
0000000142cc31d0  0f280d29182c00       movaps   xmm1, xmmword ptr [rip + 0x2c1829]
0000000142cc31d7  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000142cc31dc  0fc2ce01             cmpltps  xmm1, xmm6
0000000142cc31e0  0f50c1               movmskps eax, xmm1
0000000142cc31e3  83f80f               cmp      eax, 0xf
0000000142cc31e6  750d                 jne      0x142cc31f5
0000000142cc31e8  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000142cc31ed  f30f118398010000     movss    dword ptr [rbx + 0x198], xmm0
0000000142cc31f5  488d8bb0010000       lea      rcx, [rbx + 0x1b0]
0000000142cc31fc  e82f010300           call     0x142cf3330
0000000142cc3201  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000142cc3206  4c8d5c2470           lea      r11, [rsp + 0x70]
0000000142cc320b  498b5b30             mov      rbx, qword ptr [r11 + 0x30]
0000000142cc320f  498b6b38             mov      rbp, qword ptr [r11 + 0x38]
0000000142cc3213  498be3               mov      rsp, r11
0000000142cc3216  415e                 pop      r14
0000000142cc3218  5f                   pop      rdi
0000000142cc3219  5e                   pop      rsi
0000000142cc321a  c3                   ret      
