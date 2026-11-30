0000000142cc7740 mov      rax, rsp
0000000142cc7743 sub      rsp, 0x358
0000000142cc774a movups   xmm5, xmmword ptr [rdx]
0000000142cc774d movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cc7751 movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cc7755 movups   xmm7, xmmword ptr [rdx + 0x50]
0000000142cc7759 movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cc775e movaps   xmm1, xmm7
0000000142cc7761 movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cc7766 subps    xmm1, xmm5
0000000142cc7769 movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cc776e movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cc7773 movups   xmm11, xmmword ptr [rdx + 0xf0]
0000000142cc777b movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cc7780 movaps   xmmword ptr [rax - 0x88], xmm13
0000000142cc7788 movaps   xmm0, xmm1
0000000142cc778b shufps   xmm0, xmm1, 0xc9
0000000142cc778f movaps   xmmword ptr [rax - 0x98], xmm14
0000000142cc7797 movaps   xmmword ptr [rax - 0xa8], xmm15
0000000142cc779f movups   xmm15, xmmword ptr [rdx + 0xa0]
0000000142cc77a7 movaps   xmm2, xmm15
0000000142cc77ab movaps   xmmword ptr [rsp + 0x70], xmm5
0000000142cc77b0 subps    xmm2, xmm5
0000000142cc77b3 movaps   xmmword ptr [rsp + 0x50], xmm7
0000000142cc77b8 movaps   xmmword ptr [rsp + 0x60], xmm15
0000000142cc77be mulps    xmm0, xmm2
0000000142cc77c1 shufps   xmm2, xmm2, 0xc9
0000000142cc77c5 mulps    xmm2, xmm1
0000000142cc77c8 subps    xmm2, xmm0
0000000142cc77cb movaps   xmm0, xmm5
0000000142cc77ce subps    xmm0, xmm11
0000000142cc77d2 shufps   xmm2, xmm2, 0xc9
0000000142cc77d6 mulps    xmm2, xmm0
0000000142cc77d9 movaps   xmm1, xmm2
0000000142cc77dc shufps   xmm1, xmm2, 0x99
0000000142cc77e0 addss    xmm2, xmm1
0000000142cc77e4 movaps   xmm0, xmm1
0000000142cc77e7 shufps   xmm0, xmm1, 0x55
0000000142cc77eb addss    xmm2, xmm0
0000000142cc77ef shufps   xmm2, xmm2, 0
0000000142cc77f3 cmpltps  xmm2, xmmword ptr [rip + 0x2bd205]   ; [0x142f84a00] = +0
0000000142cc77fb movmskps eax, xmm2
0000000142cc77fe cmp      eax, 0xf
0000000142cc7801 jne      0x142cc7897
0000000142cc7807 movups   xmm5, xmmword ptr [rdx + 0x80]
0000000142cc780e movaps   xmm0, xmm15
0000000142cc7812 movups   xmm3, xmmword ptr [rdx + 0x60]
0000000142cc7816 movaps   xmm2, xmm7
0000000142cc7819 movups   xmm4, xmmword ptr [rdx + 0x70]
0000000142cc781d movups   xmm6, xmmword ptr [rdx + 0x90]
0000000142cc7824 movups   xmmword ptr [rdx + 0x50], xmm0
0000000142cc7828 movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc782f movups   xmmword ptr [rdx + 0x60], xmm1
0000000142cc7833 movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc783a movups   xmmword ptr [rdx + 0x70], xmm0
0000000142cc783e movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc7845 movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc784c movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc7853 movups   xmmword ptr [rdx + 0x90], xmm0
0000000142cc785a movaps   xmm0, xmm7
0000000142cc785d movups   xmmword ptr [rdx + 0xa0], xmm7
0000000142cc7864 movaps   xmm7, xmm15
0000000142cc7868 movups   xmmword ptr [rdx + 0xb0], xmm3
0000000142cc786f movaps   xmm15, xmm0
0000000142cc7873 movups   xmmword ptr [rdx + 0xc0], xmm4
0000000142cc787a movups   xmmword ptr [rdx + 0xd0], xmm5
0000000142cc7881 movaps   xmm5, xmmword ptr [rsp + 0x70]
0000000142cc7886 movups   xmmword ptr [rdx + 0xe0], xmm6
0000000142cc788d movaps   xmmword ptr [rsp + 0x50], xmm7
0000000142cc7892 movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cc7897 movdqa   xmm12, xmmword ptr [rip + 0x2b9f00]   ; [0x142f817a0] = +0
0000000142cc78a0 movaps   xmm2, xmm7
0000000142cc78a3 subps    xmm2, xmm5
0000000142cc78a6 movaps   xmm10, xmm15
0000000142cc78aa subps    xmm10, xmm5
0000000142cc78ae movaps   xmm4, xmm15
0000000142cc78b2 subps    xmm4, xmm7
0000000142cc78b5 movaps   xmm3, xmm2
0000000142cc78b8 movaps   xmmword ptr [rsp + 0xe0], xmm2
0000000142cc78c0 mulps    xmm2, xmm7
0000000142cc78c3 mulps    xmm3, xmm5
0000000142cc78c6 movaps   xmmword ptr [rsp + 0x100], xmm10
0000000142cc78cf movaps   xmmword ptr [rsp + 0x1c0], xmm4
0000000142cc78d7 movaps   xmm1, xmm3
0000000142cc78da shufps   xmm1, xmm3, 0x99
0000000142cc78de addss    xmm3, xmm1
0000000142cc78e2 movaps   xmm0, xmm1
0000000142cc78e5 shufps   xmm0, xmm1, 0x55
0000000142cc78e9 movaps   xmm1, xmm2
0000000142cc78ec shufps   xmm1, xmm2, 0x99
0000000142cc78f0 addss    xmm2, xmm1
0000000142cc78f4 addss    xmm3, xmm0
0000000142cc78f8 movaps   xmm0, xmm1
0000000142cc78fb shufps   xmm0, xmm1, 0x55
0000000142cc78ff addss    xmm2, xmm0
0000000142cc7903 shufps   xmm3, xmm3, 0
0000000142cc7907 xorps    xmm3, xmm12
0000000142cc790b movaps   xmmword ptr [rsp + 0xd0], xmm3
0000000142cc7913 movaps   xmm3, xmm10
0000000142cc7917 shufps   xmm2, xmm2, 0
0000000142cc791b movaps   xmmword ptr [rsp + 0x1f0], xmm2
0000000142cc7923 movaps   xmm2, xmm10
0000000142cc7927 mulps    xmm2, xmm5
0000000142cc792a mulps    xmm3, xmm15
0000000142cc792e movaps   xmm1, xmm2
0000000142cc7931 shufps   xmm1, xmm2, 0x99
0000000142cc7935 addss    xmm2, xmm1
0000000142cc7939 movaps   xmm0, xmm1
0000000142cc793c shufps   xmm0, xmm1, 0x55
0000000142cc7940 movaps   xmm1, xmm3
0000000142cc7943 shufps   xmm1, xmm3, 0x99
0000000142cc7947 addss    xmm3, xmm1
0000000142cc794b addss    xmm2, xmm0
0000000142cc794f movaps   xmm0, xmm1
0000000142cc7952 shufps   xmm0, xmm1, 0x55
0000000142cc7956 addss    xmm3, xmm0
0000000142cc795a shufps   xmm2, xmm2, 0
0000000142cc795e xorps    xmm2, xmm12
0000000142cc7962 movaps   xmmword ptr [rsp + 0x120], xmm2
0000000142cc796a shufps   xmm3, xmm3, 0
0000000142cc796e movaps   xmmword ptr [rsp + 0x200], xmm3
0000000142cc7976 movaps   xmm3, xmm11
0000000142cc797a subps    xmm3, xmm5
0000000142cc797d movaps   xmm2, xmm3
0000000142cc7980 movaps   xmmword ptr [rsp + 0xf0], xmm3
0000000142cc7988 mulps    xmm2, xmm5
0000000142cc798b mulps    xmm3, xmm11
0000000142cc798f movaps   xmm1, xmm2
0000000142cc7992 shufps   xmm1, xmm2, 0x99
0000000142cc7996 addss    xmm2, xmm1
0000000142cc799a movaps   xmm0, xmm1
0000000142cc799d shufps   xmm0, xmm1, 0x55
0000000142cc79a1 movaps   xmm1, xmm3
0000000142cc79a4 shufps   xmm1, xmm3, 0x99
0000000142cc79a8 addss    xmm3, xmm1
0000000142cc79ac addss    xmm2, xmm0
0000000142cc79b0 movaps   xmm0, xmm1
0000000142cc79b3 shufps   xmm0, xmm1, 0x55
0000000142cc79b7 addss    xmm3, xmm0
0000000142cc79bb shufps   xmm2, xmm2, 0
0000000142cc79bf xorps    xmm2, xmm12
0000000142cc79c3 movaps   xmmword ptr [rsp + 0xc0], xmm2
0000000142cc79cb movaps   xmm2, xmm4
0000000142cc79ce mulps    xmm2, xmm7
0000000142cc79d1 shufps   xmm3, xmm3, 0
0000000142cc79d5 movaps   xmmword ptr [rsp + 0x140], xmm3
0000000142cc79dd movaps   xmm1, xmm2
0000000142cc79e0 shufps   xmm1, xmm2, 0x99
0000000142cc79e4 movaps   xmm0, xmm1
0000000142cc79e7 addss    xmm2, xmm1
0000000142cc79eb shufps   xmm0, xmm1, 0x55
0000000142cc79ef addss    xmm2, xmm0
0000000142cc79f3 movaps   xmm3, xmm4
0000000142cc79f6 mulps    xmm3, xmm15
0000000142cc79fa movaps   xmm13, xmm4
0000000142cc79fe movaps   xmm6, xmm11
0000000142cc7a02 shufps   xmm13, xmm4, 0xc9
0000000142cc7a07 subps    xmm6, xmm7
0000000142cc7a0a movaps   xmm14, xmm11
0000000142cc7a0e shufps   xmm2, xmm2, 0
0000000142cc7a12 subps    xmm14, xmm15
0000000142cc7a16 movaps   xmm1, xmm3
0000000142cc7a19 xorps    xmm2, xmm12
0000000142cc7a1d shufps   xmm1, xmm3, 0x99
0000000142cc7a21 movaps   xmm9, xmm13
0000000142cc7a25 addss    xmm3, xmm1
0000000142cc7a29 movaps   xmmword ptr [rsp + 0x160], xmm2
0000000142cc7a31 movaps   xmm0, xmm1
0000000142cc7a34 mulps    xmm9, xmm6
0000000142cc7a38 shufps   xmm0, xmm1, 0x55
0000000142cc7a3c movaps   xmm2, xmm6
0000000142cc7a3f mulps    xmm2, xmm7
0000000142cc7a42 movaps   xmm8, xmm15
0000000142cc7a46 addss    xmm3, xmm0
0000000142cc7a4a shufps   xmm8, xmm15, 0xc9
0000000142cc7a4f movaps   xmmword ptr [rsp + 0x210], xmm6
0000000142cc7a57 movaps   xmm1, xmm2
0000000142cc7a5a shufps   xmm1, xmm2, 0x99
0000000142cc7a5e addss    xmm2, xmm1
0000000142cc7a62 shufps   xmm3, xmm3, 0
0000000142cc7a66 movaps   xmmword ptr [rsp + 0x150], xmm3
0000000142cc7a6e movaps   xmm0, xmm1
0000000142cc7a71 shufps   xmm0, xmm1, 0x55
0000000142cc7a75 movaps   xmm3, xmm6
0000000142cc7a78 mulps    xmm3, xmm11
0000000142cc7a7c addss    xmm2, xmm0
0000000142cc7a80 movaps   xmm1, xmm3
0000000142cc7a83 shufps   xmm1, xmm3, 0x99
0000000142cc7a87 addss    xmm3, xmm1
0000000142cc7a8b shufps   xmm2, xmm2, 0
0000000142cc7a8f xorps    xmm2, xmm12
0000000142cc7a93 movaps   xmm0, xmm1
0000000142cc7a96 shufps   xmm0, xmm1, 0x55
0000000142cc7a9a movaps   xmmword ptr [rsp + 0x180], xmm2
0000000142cc7aa2 movaps   xmm2, xmm14
0000000142cc7aa6 mulps    xmm2, xmm15
0000000142cc7aaa addss    xmm3, xmm0
0000000142cc7aae movaps   xmm1, xmm2
0000000142cc7ab1 shufps   xmm1, xmm2, 0x99
0000000142cc7ab5 shufps   xmm3, xmm3, 0
0000000142cc7ab9 addss    xmm2, xmm1
0000000142cc7abd movaps   xmmword ptr [rsp + 0x170], xmm3
0000000142cc7ac5 movaps   xmm0, xmm1
0000000142cc7ac8 shufps   xmm0, xmm1, 0x55
0000000142cc7acc movaps   xmm3, xmm14
0000000142cc7ad0 mulps    xmm3, xmm11
0000000142cc7ad4 addss    xmm2, xmm0
0000000142cc7ad8 movaps   xmm1, xmm3
0000000142cc7adb shufps   xmm1, xmm3, 0x99
0000000142cc7adf addss    xmm3, xmm1
0000000142cc7ae3 shufps   xmm2, xmm2, 0
0000000142cc7ae7 xorps    xmm2, xmm12
0000000142cc7aeb movaps   xmm0, xmm1
0000000142cc7aee shufps   xmm0, xmm1, 0x55
0000000142cc7af2 movaps   xmmword ptr [rsp + 0x1a0], xmm2
0000000142cc7afa movaps   xmm2, xmm8
0000000142cc7afe mulps    xmm2, xmm11
0000000142cc7b02 addss    xmm3, xmm0
0000000142cc7b06 movaps   xmm0, xmm6
0000000142cc7b09 shufps   xmm0, xmm6, 0xc9
0000000142cc7b0d movaps   xmmword ptr [rsp + 0x220], xmm0
0000000142cc7b15 mulps    xmm0, xmm4
0000000142cc7b18 movaps   xmm4, xmm11
0000000142cc7b1c shufps   xmm3, xmm3, 0
0000000142cc7b20 shufps   xmm4, xmm11, 0xc9
0000000142cc7b25 movaps   xmmword ptr [rsp + 0x190], xmm3
0000000142cc7b2d movaps   xmm3, xmm2
0000000142cc7b30 subps    xmm9, xmm0
0000000142cc7b34 movaps   xmm0, xmm4
0000000142cc7b37 mulps    xmm0, xmm15
0000000142cc7b3b shufps   xmm9, xmm9, 0xc9
0000000142cc7b40 movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cc7b45 subps    xmm3, xmm0
0000000142cc7b48 shufps   xmm3, xmm3, 0xc9
0000000142cc7b4c mulps    xmm3, xmm9
0000000142cc7b50 movaps   xmm1, xmm3
0000000142cc7b53 shufps   xmm1, xmm3, 0x99
0000000142cc7b57 addss    xmm3, xmm1
0000000142cc7b5b movaps   xmm0, xmm1
0000000142cc7b5e shufps   xmm0, xmm1, 0x55
0000000142cc7b62 movaps   xmm1, xmm8
0000000142cc7b66 mulps    xmm1, xmm7
0000000142cc7b69 addss    xmm3, xmm0
0000000142cc7b6d movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cc7b72 shufps   xmm3, xmm3, 0
0000000142cc7b76 movaps   xmmword ptr [rsp + 0x80], xmm3
0000000142cc7b7e movaps   xmm3, xmm7
0000000142cc7b81 shufps   xmm3, xmm7, 0xc9
0000000142cc7b85 movaps   xmm6, xmm3
0000000142cc7b88 movaps   xmmword ptr [rsp + 0xa0], xmm3
0000000142cc7b90 mulps    xmm6, xmm15
0000000142cc7b94 movaps   xmm15, xmm6
0000000142cc7b98 subps    xmm15, xmm1
0000000142cc7b9c shufps   xmm15, xmm15, 0xc9
0000000142cc7ba1 mulps    xmm15, xmm9
0000000142cc7ba5 movaps   xmm1, xmm15
0000000142cc7ba9 shufps   xmm1, xmm15, 0x99
0000000142cc7bae addss    xmm15, xmm1
0000000142cc7bb3 movaps   xmm0, xmm1
0000000142cc7bb6 shufps   xmm0, xmm1, 0x55
0000000142cc7bba addss    xmm15, xmm0
0000000142cc7bbf movaps   xmm0, xmm3
0000000142cc7bc2 mulps    xmm0, xmm11
0000000142cc7bc6 movaps   xmm3, xmm4
0000000142cc7bc9 mulps    xmm3, xmm7
0000000142cc7bcc shufps   xmm15, xmm15, 0
0000000142cc7bd1 movaps   xmmword ptr [rsp + 0x10], xmm0
0000000142cc7bd6 movaps   xmmword ptr [rsp + 0x1b0], xmm15
0000000142cc7bdf movaps   xmm7, xmm3
0000000142cc7be2 mulps    xmm4, xmm5
0000000142cc7be5 subps    xmm7, xmm0
0000000142cc7be8 movaps   xmmword ptr [rsp], xmm4
0000000142cc7bec movaps   xmm4, xmm5
0000000142cc7bef shufps   xmm4, xmm5, 0xc9
0000000142cc7bf3 shufps   xmm7, xmm7, 0xc9
0000000142cc7bf7 mulps    xmm7, xmm9
0000000142cc7bfb movaps   xmm1, xmm7
0000000142cc7bfe shufps   xmm1, xmm7, 0x99
0000000142cc7c02 addss    xmm7, xmm1
0000000142cc7c06 movaps   xmm0, xmm1
0000000142cc7c09 shufps   xmm0, xmm1, 0x55
0000000142cc7c0d movaps   xmm1, xmmword ptr [rsp + 0xf0]
0000000142cc7c15 movaps   xmm15, xmm1
0000000142cc7c19 shufps   xmm15, xmm1, 0xc9
0000000142cc7c1e addss    xmm7, xmm0
0000000142cc7c22 movaps   xmm0, xmm10
0000000142cc7c26 shufps   xmm0, xmm10, 0xc9
0000000142cc7c2b movaps   xmmword ptr [rsp + 0x110], xmm0
0000000142cc7c33 mulps    xmm0, xmm1
0000000142cc7c36 shufps   xmm7, xmm7, 0
0000000142cc7c3a movaps   xmmword ptr [rsp + 0xb0], xmm7
0000000142cc7c42 movaps   xmm7, xmm15
0000000142cc7c46 mulps    xmm7, xmm10
0000000142cc7c4a subps    xmm7, xmm0
0000000142cc7c4d movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cc7c52 subps    xmm0, xmm2
0000000142cc7c55 shufps   xmm7, xmm7, 0xc9
0000000142cc7c59 movaps   xmm2, xmm0
0000000142cc7c5c movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cc7c61 shufps   xmm2, xmm2, 0xc9
0000000142cc7c65 mulps    xmm2, xmm7
0000000142cc7c68 movaps   xmm1, xmm2
0000000142cc7c6b shufps   xmm1, xmm2, 0x99
0000000142cc7c6f addss    xmm2, xmm1
0000000142cc7c73 movaps   xmm0, xmm1
0000000142cc7c76 shufps   xmm0, xmm1, 0x55
0000000142cc7c7a addss    xmm2, xmm0
0000000142cc7c7e shufps   xmm2, xmm2, 0
0000000142cc7c82 movaps   xmmword ptr [rsp + 0x20], xmm2
0000000142cc7c87 movaps   xmm2, xmm4
0000000142cc7c8a mulps    xmm2, xmm11
0000000142cc7c8e movaps   xmm0, xmm2
0000000142cc7c91 subps    xmm0, xmmword ptr [rsp]
0000000142cc7c95 shufps   xmm0, xmm0, 0xc9
0000000142cc7c99 mulps    xmm0, xmm7
0000000142cc7c9c mulps    xmm8, xmm5
0000000142cc7ca0 movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cc7ca5 movaps   xmm1, xmm0
0000000142cc7ca8 movaps   xmm10, xmmword ptr [rsp + 0x30]
0000000142cc7cae shufps   xmm1, xmm0, 0x99
0000000142cc7cb2 movaps   xmm5, xmm8
0000000142cc7cb6 addss    xmm10, xmm1
0000000142cc7cbb movaps   xmm0, xmm1
0000000142cc7cbe shufps   xmm0, xmm1, 0x55
0000000142cc7cc2 movaps   xmm1, xmm10
0000000142cc7cc6 movaps   xmmword ptr [rsp + 0x30], xmm10
0000000142cc7ccc addss    xmm1, xmm0
0000000142cc7cd0 movaps   xmm0, xmm4
0000000142cc7cd3 mulps    xmm0, xmmword ptr [rsp + 0x60]
0000000142cc7cd8 mulps    xmm4, xmmword ptr [rsp + 0x50]
0000000142cc7cdd shufps   xmm1, xmm1, 0
0000000142cc7ce1 subps    xmm5, xmm0
0000000142cc7ce4 movaps   xmmword ptr [rsp + 0x90], xmm0
0000000142cc7cec movaps   xmmword ptr [rsp + 0x30], xmm1
0000000142cc7cf1 movaps   xmm10, xmm4
0000000142cc7cf5 shufps   xmm5, xmm5, 0xc9
0000000142cc7cf9 mulps    xmm5, xmm7
0000000142cc7cfc movaps   xmm1, xmm5
0000000142cc7cff shufps   xmm1, xmm5, 0x99
0000000142cc7d03 addss    xmm5, xmm1
0000000142cc7d07 movaps   xmm0, xmm1
0000000142cc7d0a shufps   xmm0, xmm1, 0x55
0000000142cc7d0e movaps   xmm1, xmmword ptr [rsp + 0xe0]
0000000142cc7d16 addss    xmm5, xmm0
0000000142cc7d1a movaps   xmm0, xmm15
0000000142cc7d1e mulps    xmm0, xmm1
0000000142cc7d21 shufps   xmm5, xmm5, 0
0000000142cc7d25 movaps   xmmword ptr [rsp + 0x270], xmm0
0000000142cc7d2d movaps   xmmword ptr [rsp + 0x1d0], xmm5
0000000142cc7d35 movaps   xmm5, xmm1
0000000142cc7d38 shufps   xmm5, xmm1, 0xc9
0000000142cc7d3c movaps   xmm1, xmm5
0000000142cc7d3f movaps   xmmword ptr [rsp + 0x130], xmm5
0000000142cc7d47 mulps    xmm1, xmmword ptr [rsp + 0xf0]
0000000142cc7d4f movaps   xmm5, xmm1
0000000142cc7d52 movaps   xmmword ptr [rsp + 0x280], xmm1
0000000142cc7d5a subps    xmm5, xmm0
0000000142cc7d5d movaps   xmm0, xmmword ptr [rsp + 0x10]
0000000142cc7d62 subps    xmm0, xmm3
0000000142cc7d65 shufps   xmm5, xmm5, 0xc9
0000000142cc7d69 movaps   xmm3, xmm0
0000000142cc7d6c movaps   xmmword ptr [rsp + 0x10], xmm0
0000000142cc7d71 shufps   xmm3, xmm3, 0xc9
0000000142cc7d75 mulps    xmm3, xmm5
0000000142cc7d78 movaps   xmm1, xmm3
0000000142cc7d7b shufps   xmm1, xmm3, 0x99
0000000142cc7d7f addss    xmm3, xmm1
0000000142cc7d83 movaps   xmm0, xmm1
0000000142cc7d86 shufps   xmm0, xmm1, 0x55
0000000142cc7d8a addss    xmm3, xmm0
0000000142cc7d8e shufps   xmm3, xmm3, 0
0000000142cc7d92 movaps   xmmword ptr [rsp + 0x10], xmm3
0000000142cc7d97 movaps   xmm3, xmmword ptr [rsp + 0xa0]
0000000142cc7d9f mulps    xmm3, xmmword ptr [rsp + 0x70]
0000000142cc7da4 subps    xmm10, xmm3
0000000142cc7da8 shufps   xmm10, xmm10, 0xc9
0000000142cc7dad mulps    xmm10, xmm5
0000000142cc7db1 movaps   xmm1, xmm10
0000000142cc7db5 shufps   xmm1, xmm10, 0x99
0000000142cc7dba addss    xmm10, xmm1
0000000142cc7dbf movaps   xmm0, xmm1
0000000142cc7dc2 shufps   xmm0, xmm1, 0x55
0000000142cc7dc6 addss    xmm10, xmm0
0000000142cc7dcb movaps   xmm0, xmmword ptr [rsp]
0000000142cc7dcf subps    xmm0, xmm2
0000000142cc7dd2 shufps   xmm10, xmm10, 0
0000000142cc7dd7 movaps   xmm2, xmm0
0000000142cc7dda movaps   xmmword ptr [rsp], xmm0
0000000142cc7dde shufps   xmm2, xmm2, 0xc9
0000000142cc7de2 mulps    xmm2, xmm5
0000000142cc7de5 movaps   xmmword ptr [rsp + 0x1e0], xmm10
0000000142cc7dee movaps   xmm1, xmm2
0000000142cc7df1 shufps   xmm1, xmm2, 0x99
0000000142cc7df5 movaps   xmm0, xmm1
0000000142cc7df8 addss    xmm2, xmm1
0000000142cc7dfc movaps   xmm10, xmmword ptr [rsp + 0x110]
0000000142cc7e05 mulps    xmm10, xmmword ptr [rsp + 0xe0]
0000000142cc7e0e subps    xmm3, xmm4
0000000142cc7e11 movaps   xmm4, xmmword ptr [rsp + 0x50]
0000000142cc7e16 shufps   xmm0, xmm1, 0x55
0000000142cc7e1a addss    xmm2, xmm0
0000000142cc7e1e movaps   xmm0, xmmword ptr [rsp + 0x130]
0000000142cc7e26 mulps    xmm0, xmmword ptr [rsp + 0x100]
0000000142cc7e2e shufps   xmm3, xmm3, 0xc9
0000000142cc7e32 shufps   xmm2, xmm2, 0
0000000142cc7e36 movaps   xmmword ptr [rsp], xmm2
0000000142cc7e3a subps    xmm10, xmm0
0000000142cc7e3e movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000142cc7e43 subps    xmm2, xmm6
0000000142cc7e46 movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000142cc7e4b shufps   xmm10, xmm10, 0xc9
0000000142cc7e50 mulps    xmm3, xmm10
0000000142cc7e54 shufps   xmm2, xmm2, 0xc9
0000000142cc7e58 mulps    xmm2, xmm10
0000000142cc7e5c movaps   xmmword ptr [rsp + 0x2a0], xmm10
0000000142cc7e65 movaps   xmm1, xmm2
0000000142cc7e68 shufps   xmm1, xmm2, 0x99
0000000142cc7e6c addss    xmm2, xmm1
0000000142cc7e70 movaps   xmm0, xmm1
0000000142cc7e73 shufps   xmm0, xmm1, 0x55
0000000142cc7e77 addss    xmm2, xmm0
0000000142cc7e7b shufps   xmm2, xmm2, 0
0000000142cc7e7f movaps   xmmword ptr [rsp + 0x40], xmm2
0000000142cc7e84 movaps   xmm2, xmmword ptr [rsp + 0x90]
0000000142cc7e8c subps    xmm2, xmm8
0000000142cc7e90 movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000142cc7e96 shufps   xmm2, xmm2, 0xc9
0000000142cc7e9a mulps    xmm2, xmm10
0000000142cc7e9e movaps   xmm1, xmm2
0000000142cc7ea1 shufps   xmm1, xmm2, 0x99
0000000142cc7ea5 addss    xmm2, xmm1
0000000142cc7ea9 movaps   xmm0, xmm1
0000000142cc7eac shufps   xmm0, xmm1, 0x55
0000000142cc7eb0 movaps   xmm1, xmm3
0000000142cc7eb3 shufps   xmm1, xmm3, 0x99
0000000142cc7eb7 addss    xmm3, xmm1
0000000142cc7ebb addss    xmm2, xmm0
0000000142cc7ebf movaps   xmm0, xmm1
0000000142cc7ec2 shufps   xmm0, xmm1, 0x55
0000000142cc7ec6 addss    xmm3, xmm0
0000000142cc7eca movaps   xmm0, xmm6
0000000142cc7ecd addps    xmm0, xmm4
0000000142cc7ed0 shufps   xmm2, xmm2, 0
0000000142cc7ed4 movaps   xmmword ptr [rsp + 0x90], xmm2
0000000142cc7edc shufps   xmm3, xmm3, 0
0000000142cc7ee0 movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cc7ee5 addps    xmm0, xmm11
0000000142cc7ee9 movaps   xmmword ptr [rsp + 0xa0], xmm3
0000000142cc7ef1 movaps   xmm2, xmm0
0000000142cc7ef4 movaps   xmmword ptr [rsp + 0x230], xmm0
0000000142cc7efc mulps    xmm2, xmm9
0000000142cc7f00 movaps   xmm1, xmm2
0000000142cc7f03 shufps   xmm1, xmm2, 0x99
0000000142cc7f07 addss    xmm2, xmm1
0000000142cc7f0b movaps   xmm0, xmm1
0000000142cc7f0e shufps   xmm0, xmm1, 0x55
0000000142cc7f12 addss    xmm2, xmm0
0000000142cc7f16 shufps   xmm2, xmm2, 0
0000000142cc7f1a movaps   xmmword ptr [rsp + 0x60], xmm2
0000000142cc7f1f movaps   xmm2, xmm6
0000000142cc7f22 addps    xmm2, xmm8
0000000142cc7f26 movaps   xmm0, xmm2
0000000142cc7f29 addps    xmm0, xmm11
0000000142cc7f2d movaps   xmm3, xmm0
0000000142cc7f30 movaps   xmmword ptr [rsp + 0x250], xmm0
0000000142cc7f38 mulps    xmm3, xmm7
0000000142cc7f3b movaps   xmm1, xmm3
0000000142cc7f3e shufps   xmm1, xmm3, 0x99
0000000142cc7f42 addss    xmm3, xmm1
0000000142cc7f46 movaps   xmm0, xmm1
0000000142cc7f49 shufps   xmm0, xmm1, 0x55
0000000142cc7f4d addss    xmm3, xmm0
0000000142cc7f51 movaps   xmm0, xmm11
0000000142cc7f55 shufps   xmm3, xmm3, 0
0000000142cc7f59 movaps   xmmword ptr [rsp + 0x240], xmm3
0000000142cc7f61 movaps   xmm7, xmmword ptr [rsp + 0x120]
0000000142cc7f69 addps    xmm0, xmm8
0000000142cc7f6d movaps   xmm9, xmmword ptr [rsp + 0xc0]
0000000142cc7f76 movaps   xmm3, xmm0
0000000142cc7f79 movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cc7f7e addps    xmm3, xmm4
0000000142cc7f81 mulps    xmm3, xmm5
0000000142cc7f84 movaps   xmm1, xmm3
0000000142cc7f87 shufps   xmm1, xmm3, 0x99
0000000142cc7f8b addss    xmm3, xmm1
0000000142cc7f8f movaps   xmm0, xmm1
0000000142cc7f92 shufps   xmm0, xmm1, 0x55
0000000142cc7f96 addss    xmm3, xmm0
0000000142cc7f9a shufps   xmm3, xmm3, 0
0000000142cc7f9e movaps   xmmword ptr [rsp + 0x260], xmm3
0000000142cc7fa6 movaps   xmm3, xmm4
0000000142cc7fa9 addps    xmm3, xmm8
0000000142cc7fad movaps   xmm5, xmm3
0000000142cc7fb0 addps    xmm5, xmm6
0000000142cc7fb3 mulps    xmm5, xmm10
0000000142cc7fb7 movaps   xmm10, xmmword ptr [rip + 0x2bca41]   ; [0x142f84a00] = +0
0000000142cc7fbf movaps   xmm1, xmm5
0000000142cc7fc2 shufps   xmm1, xmm5, 0x99
0000000142cc7fc6 addss    xmm5, xmm1
0000000142cc7fca movaps   xmm0, xmm1
0000000142cc7fcd shufps   xmm0, xmm1, 0x55
0000000142cc7fd1 addss    xmm5, xmm0
0000000142cc7fd5 movaps   xmm0, xmmword ptr [rsp + 0xd0]
0000000142cc7fdd cmpleps  xmm0, xmm10
0000000142cc7fe2 movmskps eax, xmm0
0000000142cc7fe5 shufps   xmm5, xmm5, 0
0000000142cc7fe9 movaps   xmmword ptr [rsp + 0x290], xmm5
0000000142cc7ff1 cmp      eax, 0xf
0000000142cc7ff4 jne      0x142cc8039
0000000142cc7ff6 movaps   xmm0, xmm7
0000000142cc7ff9 cmpleps  xmm0, xmm10
0000000142cc7ffe movmskps eax, xmm0
0000000142cc8001 cmp      eax, 0xf
0000000142cc8004 jne      0x142cc8039
0000000142cc8006 movaps   xmm0, xmm9
0000000142cc800a cmpleps  xmm0, xmm10
0000000142cc800f movmskps eax, xmm0
0000000142cc8012 cmp      eax, 0xf
0000000142cc8015 jne      0x142cc8039
0000000142cc8017 movaps   xmm0, xmmword ptr [rip + 0x3a2d02]   ; [0x14306ad20] = 1.0 splat
0000000142cc801e xorps    xmm12, xmm8
0000000142cc8022 movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8026 mov      dword ptr [rdx + 0x140], 1
0000000142cc8030 movups   xmmword ptr [rcx], xmm12
0000000142cc8034 jmp      0x142cc8d29
0000000142cc8039 movaps   xmm5, xmmword ptr [rsp + 0x1f0]
0000000142cc8041 movaps   xmm0, xmm5
0000000142cc8044 cmpleps  xmm0, xmm10
0000000142cc8049 movmskps eax, xmm0
0000000142cc804c cmp      eax, 0xf
0000000142cc804f jne      0x142cc80cd
0000000142cc8051 movaps   xmm0, xmmword ptr [rsp + 0x160]
0000000142cc8059 cmpleps  xmm0, xmm10
0000000142cc805e movmskps eax, xmm0
0000000142cc8061 cmp      eax, 0xf
0000000142cc8064 jne      0x142cc80cd
0000000142cc8066 movaps   xmm0, xmmword ptr [rsp + 0x180]
0000000142cc806e cmpleps  xmm0, xmm10
0000000142cc8073 movmskps eax, xmm0
0000000142cc8076 cmp      eax, 0xf
0000000142cc8079 jne      0x142cc80cd
0000000142cc807b movaps   xmm0, xmmword ptr [rip + 0x3a2c9e]   ; [0x14306ad20] = 1.0 splat
0000000142cc8082 xorps    xmm12, xmm4
0000000142cc8086 movups   xmmword ptr [rdx + 0x80], xmm0
0000000142cc808d movups   xmm0, xmmword ptr [rdx + 0x50]
0000000142cc8091 mov      dword ptr [rdx + 0x140], 1
0000000142cc809b movups   xmm1, xmmword ptr [rdx + 0x60]
0000000142cc809f movups   xmmword ptr [rdx], xmm0
0000000142cc80a2 movups   xmm0, xmmword ptr [rdx + 0x70]
0000000142cc80a6 movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc80aa movups   xmm1, xmmword ptr [rdx + 0x80]
0000000142cc80b1 movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc80b5 movups   xmm0, xmmword ptr [rdx + 0x90]
0000000142cc80bc movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc80c0 movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc80c4 movups   xmmword ptr [rcx], xmm12
0000000142cc80c8 jmp      0x142cc8d29
0000000142cc80cd movaps   xmm8, xmmword ptr [rsp + 0x200]
0000000142cc80d6 movaps   xmm0, xmm8
0000000142cc80da cmpleps  xmm0, xmm10
0000000142cc80df movmskps eax, xmm0
0000000142cc80e2 cmp      eax, 0xf
0000000142cc80e5 jne      0x142cc8170
0000000142cc80eb movaps   xmm0, xmmword ptr [rsp + 0x150]
0000000142cc80f3 cmpleps  xmm0, xmm10
0000000142cc80f8 movmskps eax, xmm0
0000000142cc80fb cmp      eax, 0xf
0000000142cc80fe jne      0x142cc8170
0000000142cc8100 movaps   xmm0, xmmword ptr [rsp + 0x1a0]
0000000142cc8108 cmpleps  xmm0, xmm10
0000000142cc810d movmskps eax, xmm0
0000000142cc8110 cmp      eax, 0xf
0000000142cc8113 jne      0x142cc8170
0000000142cc8115 movaps   xmm0, xmmword ptr [rip + 0x3a2c04]   ; [0x14306ad20] = 1.0 splat
0000000142cc811c xorps    xmm12, xmm6
0000000142cc8120 movups   xmmword ptr [rdx + 0xd0], xmm0
0000000142cc8127 movups   xmm0, xmmword ptr [rdx + 0xa0]
0000000142cc812e mov      dword ptr [rdx + 0x140], 1
0000000142cc8138 movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc813f movups   xmmword ptr [rdx], xmm0
0000000142cc8142 movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc8149 movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc814d movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc8154 movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc8158 movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc815f movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc8163 movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc8167 movups   xmmword ptr [rcx], xmm12
0000000142cc816b jmp      0x142cc8d29
0000000142cc8170 movaps   xmm1, xmmword ptr [rsp + 0x140]
0000000142cc8178 movaps   xmm0, xmm1
0000000142cc817b cmpleps  xmm0, xmm10
0000000142cc8180 movmskps eax, xmm0
0000000142cc8183 cmp      eax, 0xf
0000000142cc8186 jne      0x142cc8211
0000000142cc818c movaps   xmm0, xmmword ptr [rsp + 0x170]
0000000142cc8194 cmpleps  xmm0, xmm10
0000000142cc8199 movmskps eax, xmm0
0000000142cc819c cmp      eax, 0xf
0000000142cc819f jne      0x142cc8211
0000000142cc81a1 movaps   xmm0, xmmword ptr [rsp + 0x190]
0000000142cc81a9 cmpleps  xmm0, xmm10
0000000142cc81ae movmskps eax, xmm0
0000000142cc81b1 cmp      eax, 0xf
0000000142cc81b4 jne      0x142cc8211
0000000142cc81b6 movaps   xmm0, xmmword ptr [rip + 0x3a2b63]   ; [0x14306ad20] = 1.0 splat
0000000142cc81bd xorps    xmm12, xmm11
0000000142cc81c1 movups   xmmword ptr [rdx + 0x120], xmm0
0000000142cc81c8 movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc81cf mov      dword ptr [rdx + 0x140], 1
0000000142cc81d9 movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc81e0 movups   xmmword ptr [rdx], xmm0
0000000142cc81e3 movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc81ea movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc81ee movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc81f5 movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc81f9 movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc8200 movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc8204 movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc8208 movups   xmmword ptr [rcx], xmm12
0000000142cc820c jmp      0x142cc8d29
0000000142cc8211 movaps   xmm0, xmm10
0000000142cc8215 cmpltps  xmm0, xmm5
0000000142cc8219 movmskps eax, xmm0
0000000142cc821c cmp      eax, 0xf
0000000142cc821f jne      0x142cc82e8
0000000142cc8225 movaps   xmm0, xmm10
0000000142cc8229 cmpltps  xmm0, xmmword ptr [rsp + 0xd0]
0000000142cc8232 movmskps eax, xmm0
0000000142cc8235 cmp      eax, 0xf
0000000142cc8238 jne      0x142cc82e8
0000000142cc823e movaps   xmm0, xmmword ptr [rsp + 0xa0]
0000000142cc8246 cmpleps  xmm0, xmm10
0000000142cc824b movmskps eax, xmm0
0000000142cc824e cmp      eax, 0xf
0000000142cc8251 jne      0x142cc82e8
0000000142cc8257 movaps   xmm0, xmmword ptr [rsp + 0x1e0]
0000000142cc825f cmpleps  xmm0, xmm10
0000000142cc8264 movmskps eax, xmm0
0000000142cc8267 cmp      eax, 0xf
0000000142cc826a jne      0x142cc82e8
0000000142cc826c movaps   xmm1, xmmword ptr [rip + 0x3a2aad]   ; [0x14306ad20] = 1.0 splat
0000000142cc8273 movaps   xmm0, xmmword ptr [rsp + 0xd0]
0000000142cc827b addps    xmm0, xmm5
0000000142cc827e mov      dword ptr [rdx + 0x140], 2
0000000142cc8288 divps    xmm1, xmm0
0000000142cc828b movaps   xmm0, xmm1
0000000142cc828e mulps    xmm1, xmmword ptr [rsp + 0xd0]
0000000142cc8296 mulps    xmm0, xmm5
0000000142cc8299 movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc82a0 movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc82a4 movaps   xmm0, xmm3
0000000142cc82a7 shufps   xmm0, xmm3, 0xc9
0000000142cc82ab mulps    xmm3, xmmword ptr [rsp + 0x130]
0000000142cc82b3 mulps    xmm0, xmmword ptr [rsp + 0xe0]
0000000142cc82bb subps    xmm3, xmm0
0000000142cc82be shufps   xmm3, xmm3, 0xc9
0000000142cc82c2 movaps   xmm0, xmm3
0000000142cc82c5 shufps   xmm0, xmm3, 0xc9
0000000142cc82c9 mulps    xmm3, xmmword ptr [rsp + 0x130]
0000000142cc82d1 mulps    xmm0, xmmword ptr [rsp + 0xe0]
0000000142cc82d9 subps    xmm3, xmm0
0000000142cc82dc shufps   xmm3, xmm3, 0xc9
0000000142cc82e0 movups   xmmword ptr [rcx], xmm3
0000000142cc82e3 jmp      0x142cc8d29
0000000142cc82e8 movaps   xmm0, xmm10
0000000142cc82ec cmpltps  xmm0, xmm8
0000000142cc82f1 movmskps eax, xmm0
0000000142cc82f4 cmp      eax, 0xf
0000000142cc82f7 jne      0x142cc83f4
0000000142cc82fd movaps   xmm0, xmm10
0000000142cc8301 cmpltps  xmm0, xmm7
0000000142cc8305 movmskps eax, xmm0
0000000142cc8308 cmp      eax, 0xf
0000000142cc830b jne      0x142cc83f4
0000000142cc8311 movaps   xmm0, xmmword ptr [rsp + 0x90]
0000000142cc8319 cmpleps  xmm0, xmm10
0000000142cc831e movmskps eax, xmm0
0000000142cc8321 cmp      eax, 0xf
0000000142cc8324 jne      0x142cc83f4
0000000142cc832a movaps   xmm0, xmmword ptr [rsp + 0x1d0]
0000000142cc8332 cmpleps  xmm0, xmm10
0000000142cc8337 movmskps eax, xmm0
0000000142cc833a cmp      eax, 0xf
0000000142cc833d jne      0x142cc83f4
0000000142cc8343 movaps   xmm1, xmmword ptr [rip + 0x3a29d6]   ; [0x14306ad20] = 1.0 splat
0000000142cc834a movaps   xmm0, xmm7
0000000142cc834d addps    xmm0, xmm8
0000000142cc8351 mov      dword ptr [rdx + 0x140], 2
0000000142cc835b divps    xmm1, xmm0
0000000142cc835e movaps   xmm0, xmm1
0000000142cc8361 mulps    xmm1, xmm7
0000000142cc8364 mulps    xmm0, xmm8
0000000142cc8368 movups   xmmword ptr [rdx + 0xd0], xmm1
0000000142cc836f movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc8376 movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc837a movups   xmm0, xmmword ptr [rdx + 0xa0]
0000000142cc8381 movups   xmmword ptr [rdx + 0x50], xmm0
0000000142cc8385 movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc838c movups   xmmword ptr [rdx + 0x60], xmm1
0000000142cc8390 movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc8397 movups   xmmword ptr [rdx + 0x70], xmm0
0000000142cc839b movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc83a2 movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc83a9 movaps   xmm1, xmm2
0000000142cc83ac shufps   xmm1, xmm2, 0xc9
0000000142cc83b0 mulps    xmm2, xmmword ptr [rsp + 0x110]
0000000142cc83b8 mulps    xmm1, xmmword ptr [rsp + 0x100]
0000000142cc83c0 movups   xmmword ptr [rdx + 0x90], xmm0
0000000142cc83c7 subps    xmm2, xmm1
0000000142cc83ca shufps   xmm2, xmm2, 0xc9
0000000142cc83ce movaps   xmm0, xmm2
0000000142cc83d1 shufps   xmm0, xmm2, 0xc9
0000000142cc83d5 mulps    xmm2, xmmword ptr [rsp + 0x110]
0000000142cc83dd mulps    xmm0, xmmword ptr [rsp + 0x100]
0000000142cc83e5 subps    xmm2, xmm0
0000000142cc83e8 shufps   xmm2, xmm2, 0xc9
0000000142cc83ec movups   xmmword ptr [rcx], xmm2
0000000142cc83ef jmp      0x142cc8d29
0000000142cc83f4 movaps   xmm7, xmmword ptr [rsp]
0000000142cc83f8 movaps   xmm0, xmm10
0000000142cc83fc cmpltps  xmm0, xmm1
0000000142cc8400 movmskps eax, xmm0
0000000142cc8403 cmp      eax, 0xf
0000000142cc8406 jne      0x142cc8504
0000000142cc840c movaps   xmm0, xmm10
0000000142cc8410 cmpltps  xmm0, xmm9
0000000142cc8415 movmskps eax, xmm0
0000000142cc8418 cmp      eax, 0xf
0000000142cc841b jne      0x142cc8504
0000000142cc8421 movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000142cc8426 cmpleps  xmm0, xmm10
0000000142cc842b movmskps eax, xmm0
0000000142cc842e cmp      eax, 0xf
0000000142cc8431 jne      0x142cc8504
0000000142cc8437 movaps   xmm0, xmm7
0000000142cc843a cmpleps  xmm0, xmm10
0000000142cc843f movmskps eax, xmm0
0000000142cc8442 cmp      eax, 0xf
0000000142cc8445 jne      0x142cc8504
0000000142cc844b movaps   xmm3, xmmword ptr [rsp + 0x70]
0000000142cc8450 movaps   xmm0, xmm9
0000000142cc8454 addps    xmm0, xmm1
0000000142cc8457 movaps   xmm2, xmm15
0000000142cc845b movaps   xmm1, xmmword ptr [rip + 0x3a28be]   ; [0x14306ad20] = 1.0 splat
0000000142cc8462 mulps    xmm2, xmm3
0000000142cc8465 mov      dword ptr [rdx + 0x140], 2
0000000142cc846f divps    xmm1, xmm0
0000000142cc8472 movaps   xmm0, xmm1
0000000142cc8475 mulps    xmm1, xmm9
0000000142cc8479 mulps    xmm0, xmmword ptr [rsp + 0x140]
0000000142cc8481 movups   xmmword ptr [rdx + 0x120], xmm1
0000000142cc8488 movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc848f movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8493 movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc849a movups   xmmword ptr [rdx + 0x50], xmm0
0000000142cc849e movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc84a5 movups   xmmword ptr [rdx + 0x60], xmm1
0000000142cc84a9 movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc84b0 movups   xmmword ptr [rdx + 0x70], xmm0
0000000142cc84b4 movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc84bb movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc84c2 movups   xmmword ptr [rdx + 0x90], xmm0
0000000142cc84c9 movaps   xmm1, xmm3
0000000142cc84cc shufps   xmm1, xmm3, 0xc9
0000000142cc84d0 mulps    xmm1, xmmword ptr [rsp + 0xf0]
0000000142cc84d8 subps    xmm2, xmm1
0000000142cc84db shufps   xmm2, xmm2, 0xc9
0000000142cc84df mulps    xmm15, xmm2
0000000142cc84e3 movaps   xmm0, xmm2
0000000142cc84e6 shufps   xmm0, xmm2, 0xc9
0000000142cc84ea mulps    xmm0, xmmword ptr [rsp + 0xf0]
0000000142cc84f2 subps    xmm15, xmm0
0000000142cc84f6 shufps   xmm15, xmm15, 0xc9
0000000142cc84fb movups   xmmword ptr [rcx], xmm15
0000000142cc84ff jmp      0x142cc8d29
0000000142cc8504 movaps   xmm5, xmmword ptr [rsp + 0x150]
0000000142cc850c movaps   xmm0, xmm10
0000000142cc8510 movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142cc8515 cmpltps  xmm0, xmm5
0000000142cc8519 movmskps eax, xmm0
0000000142cc851c cmp      eax, 0xf
0000000142cc851f jne      0x142cc861c
0000000142cc8525 movaps   xmm2, xmmword ptr [rsp + 0x160]
0000000142cc852d movaps   xmm0, xmm10
0000000142cc8531 cmpltps  xmm0, xmm2
0000000142cc8535 movmskps eax, xmm0
0000000142cc8538 cmp      eax, 0xf
0000000142cc853b jne      0x142cc861c
0000000142cc8541 movaps   xmm0, xmm1
0000000142cc8544 cmpleps  xmm0, xmm10
0000000142cc8549 movmskps eax, xmm0
0000000142cc854c cmp      eax, 0xf
0000000142cc854f jne      0x142cc861c
0000000142cc8555 movaps   xmm0, xmmword ptr [rsp + 0x1b0]
0000000142cc855d cmpleps  xmm0, xmm10
0000000142cc8562 movmskps eax, xmm0
0000000142cc8565 cmp      eax, 0xf
0000000142cc8568 jne      0x142cc861c
0000000142cc856e movaps   xmm1, xmmword ptr [rip + 0x3a27ab]   ; [0x14306ad20] = 1.0 splat
0000000142cc8575 movaps   xmm0, xmm2
0000000142cc8578 movaps   xmm3, xmmword ptr [rsp + 0x50]
0000000142cc857d addps    xmm0, xmm5
0000000142cc8580 mov      dword ptr [rdx + 0x140], 2
0000000142cc858a divps    xmm1, xmm0
0000000142cc858d movaps   xmm0, xmm1
0000000142cc8590 mulps    xmm1, xmm2
0000000142cc8593 mulps    xmm0, xmm5
0000000142cc8596 movaps   xmm2, xmm13
0000000142cc859a mulps    xmm2, xmm3
0000000142cc859d movups   xmmword ptr [rdx + 0xd0], xmm1
0000000142cc85a4 movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc85ab movups   xmmword ptr [rdx + 0x80], xmm0
0000000142cc85b2 movups   xmm0, xmmword ptr [rdx + 0xa0]
0000000142cc85b9 movups   xmmword ptr [rdx], xmm0
0000000142cc85bc movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc85c3 movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc85c7 movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc85ce movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc85d2 movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc85d9 movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc85dd movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc85e1 movaps   xmm1, xmm3
0000000142cc85e4 shufps   xmm1, xmm3, 0xc9
0000000142cc85e8 mulps    xmm1, xmmword ptr [rsp + 0x1c0]
0000000142cc85f0 subps    xmm2, xmm1
0000000142cc85f3 shufps   xmm2, xmm2, 0xc9
0000000142cc85f7 mulps    xmm13, xmm2
0000000142cc85fb movaps   xmm0, xmm2
0000000142cc85fe shufps   xmm0, xmm2, 0xc9
0000000142cc8602 mulps    xmm0, xmmword ptr [rsp + 0x1c0]
0000000142cc860a subps    xmm13, xmm0
0000000142cc860e shufps   xmm13, xmm13, 0xc9
0000000142cc8613 movups   xmmword ptr [rcx], xmm13
0000000142cc8617 jmp      0x142cc8d29
0000000142cc861c movaps   xmm5, xmmword ptr [rsp + 0x170]
0000000142cc8624 movaps   xmm0, xmm10
0000000142cc8628 movaps   xmm8, xmmword ptr [rsp + 0x10]
0000000142cc862e movaps   xmm9, xmmword ptr [rsp + 0xb0]
0000000142cc8637 cmpltps  xmm0, xmm5
0000000142cc863b movmskps eax, xmm0
0000000142cc863e cmp      eax, 0xf
0000000142cc8641 jne      0x142cc8747
0000000142cc8647 movaps   xmm2, xmmword ptr [rsp + 0x180]
0000000142cc864f movaps   xmm0, xmm10
0000000142cc8653 cmpltps  xmm0, xmm2
0000000142cc8657 movmskps eax, xmm0
0000000142cc865a cmp      eax, 0xf
0000000142cc865d jne      0x142cc8747
0000000142cc8663 movaps   xmm0, xmm8
0000000142cc8667 cmpleps  xmm0, xmm10
0000000142cc866c movmskps eax, xmm0
0000000142cc866f cmp      eax, 0xf
0000000142cc8672 jne      0x142cc8747
0000000142cc8678 movaps   xmm0, xmm9
0000000142cc867c cmpleps  xmm0, xmm10
0000000142cc8681 movmskps eax, xmm0
0000000142cc8684 cmp      eax, 0xf
0000000142cc8687 jne      0x142cc8747
0000000142cc868d movaps   xmm1, xmmword ptr [rip + 0x3a268c]   ; [0x14306ad20] = 1.0 splat
0000000142cc8694 addps    xmm11, xmm4
0000000142cc8698 movaps   xmm0, xmm2
0000000142cc869b mov      dword ptr [rdx + 0x140], 2
0000000142cc86a5 addps    xmm0, xmm5
0000000142cc86a8 divps    xmm1, xmm0
0000000142cc86ab movaps   xmm0, xmm1
0000000142cc86ae mulps    xmm1, xmm2
0000000142cc86b1 mulps    xmm0, xmm5
0000000142cc86b4 movups   xmmword ptr [rdx + 0x120], xmm1
0000000142cc86bb movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc86c2 movups   xmmword ptr [rdx + 0x80], xmm0
0000000142cc86c9 movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc86d0 movups   xmmword ptr [rdx], xmm0
0000000142cc86d3 movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc86da movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc86de movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc86e5 movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc86e9 movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc86f0 movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc86f4 movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc86f8 movaps   xmm0, xmm11
0000000142cc86fc shufps   xmm0, xmm11, 0xc9
0000000142cc8701 mulps    xmm11, xmmword ptr [rsp + 0x220]
0000000142cc870a mulps    xmm0, xmmword ptr [rsp + 0x210]
0000000142cc8712 subps    xmm11, xmm0
0000000142cc8716 shufps   xmm11, xmm11, 0xc9
0000000142cc871b movaps   xmm0, xmm11
0000000142cc871f shufps   xmm0, xmm11, 0xc9
0000000142cc8724 mulps    xmm11, xmmword ptr [rsp + 0x220]
0000000142cc872d mulps    xmm0, xmmword ptr [rsp + 0x210]
0000000142cc8735 subps    xmm11, xmm0
0000000142cc8739 shufps   xmm11, xmm11, 0xc9
0000000142cc873e movups   xmmword ptr [rcx], xmm11
0000000142cc8742 jmp      0x142cc8d29
0000000142cc8747 movaps   xmm15, xmmword ptr [rsp + 0x190]
0000000142cc8750 movaps   xmm0, xmm10
0000000142cc8754 movaps   xmm5, xmmword ptr [rsp + 0x20]
0000000142cc8759 movaps   xmm4, xmmword ptr [rsp + 0x80]
0000000142cc8761 cmpltps  xmm0, xmm15
0000000142cc8766 movmskps eax, xmm0
0000000142cc8769 cmp      eax, 0xf
0000000142cc876c jne      0x142cc88a1
0000000142cc8772 movaps   xmm2, xmmword ptr [rsp + 0x1a0]
0000000142cc877a movaps   xmm0, xmm10
0000000142cc877e cmpltps  xmm0, xmm2
0000000142cc8782 movmskps eax, xmm0
0000000142cc8785 cmp      eax, 0xf
0000000142cc8788 jne      0x142cc88a1
0000000142cc878e movaps   xmm0, xmm5
0000000142cc8791 cmpleps  xmm0, xmm10
0000000142cc8796 movmskps eax, xmm0
0000000142cc8799 cmp      eax, 0xf
0000000142cc879c jne      0x142cc88a1
0000000142cc87a2 movaps   xmm0, xmm4
0000000142cc87a5 cmpleps  xmm0, xmm10
0000000142cc87aa movmskps eax, xmm0
0000000142cc87ad cmp      eax, 0xf
0000000142cc87b0 jne      0x142cc88a1
0000000142cc87b6 movaps   xmm1, xmmword ptr [rip + 0x3a2563]   ; [0x14306ad20] = 1.0 splat
0000000142cc87bd addps    xmm11, xmm6
0000000142cc87c1 movaps   xmm0, xmm2
0000000142cc87c4 mov      dword ptr [rdx + 0x140], 2
0000000142cc87ce addps    xmm0, xmm15
0000000142cc87d2 divps    xmm1, xmm0
0000000142cc87d5 movaps   xmm0, xmm1
0000000142cc87d8 mulps    xmm1, xmm2
0000000142cc87db mulps    xmm0, xmm15
0000000142cc87df movaps   xmm2, xmm14
0000000142cc87e3 shufps   xmm2, xmm14, 0xc9
0000000142cc87e8 movups   xmmword ptr [rdx + 0x120], xmm1
0000000142cc87ef movups   xmmword ptr [rdx + 0xd0], xmm0
0000000142cc87f6 movups   xmm0, xmmword ptr [rdx + 0xa0]
0000000142cc87fd movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc8804 movups   xmmword ptr [rdx], xmm0
0000000142cc8807 movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc880e movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc8812 movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc8819 movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc881d movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc8824 movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc8828 movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc882f movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc8833 movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc883a movups   xmmword ptr [rdx + 0x50], xmm0
0000000142cc883e movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc8845 movups   xmmword ptr [rdx + 0x60], xmm1
0000000142cc8849 movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc8850 movups   xmmword ptr [rdx + 0x70], xmm0
0000000142cc8854 movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc885b movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc8862 movups   xmmword ptr [rdx + 0x90], xmm0
0000000142cc8869 movaps   xmm0, xmm11
0000000142cc886d movaps   xmm1, xmm2
0000000142cc8870 mulps    xmm1, xmm11
0000000142cc8874 shufps   xmm0, xmm11, 0xc9
0000000142cc8879 mulps    xmm0, xmm14
0000000142cc887d subps    xmm1, xmm0
0000000142cc8880 shufps   xmm1, xmm1, 0xc9
0000000142cc8884 movaps   xmm0, xmm1
0000000142cc8887 shufps   xmm0, xmm1, 0xc9
0000000142cc888b mulps    xmm1, xmm2
0000000142cc888e mulps    xmm0, xmm14
0000000142cc8892 subps    xmm1, xmm0
0000000142cc8895 shufps   xmm1, xmm1, 0xc9
0000000142cc8899 movups   xmmword ptr [rcx], xmm1
0000000142cc889c jmp      0x142cc8d29
0000000142cc88a1 movaps   xmm15, xmmword ptr [rsp + 0x60]
0000000142cc88a7 movaps   xmm0, xmm15
0000000142cc88ab cmpleps  xmm0, xmm10
0000000142cc88b0 movmskps eax, xmm0
0000000142cc88b3 cmp      eax, 0xf
0000000142cc88b6 jne      0x142cc89e6
0000000142cc88bc movaps   xmm0, xmm10
0000000142cc88c0 cmpltps  xmm0, xmm4
0000000142cc88c4 movmskps eax, xmm0
0000000142cc88c7 cmp      eax, 0xf
0000000142cc88ca jne      0x142cc89e6
0000000142cc88d0 movaps   xmm6, xmmword ptr [rsp + 0x1b0]
0000000142cc88d8 movaps   xmm0, xmm10
0000000142cc88dc cmpltps  xmm0, xmm6
0000000142cc88e0 movmskps eax, xmm0
0000000142cc88e3 cmp      eax, 0xf
0000000142cc88e6 jne      0x142cc89e6
0000000142cc88ec movaps   xmm0, xmm10
0000000142cc88f0 cmpltps  xmm0, xmm9
0000000142cc88f5 movmskps eax, xmm0
0000000142cc88f8 cmp      eax, 0xf
0000000142cc88fb jne      0x142cc89e6
0000000142cc8901 movaps   xmm2, xmmword ptr [rip + 0x3a2418]   ; [0x14306ad20] = 1.0 splat
0000000142cc8908 movaps   xmm0, xmm6
0000000142cc890b addps    xmm0, xmm4
0000000142cc890e mulps    xmm13, xmm14
0000000142cc8912 addps    xmm0, xmm9
0000000142cc8916 divps    xmm2, xmm0
0000000142cc8919 movaps   xmm0, xmm2
0000000142cc891c movaps   xmm1, xmm2
0000000142cc891f mulps    xmm0, xmm4
0000000142cc8922 movaps   xmm4, xmm14
0000000142cc8926 mulps    xmm1, xmm6
0000000142cc8929 shufps   xmm4, xmm14, 0xc9
0000000142cc892e mulps    xmm4, xmmword ptr [rsp + 0x1c0]
0000000142cc8936 movups   xmmword ptr [rdx + 0x120], xmm1
0000000142cc893d movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc8944 movups   xmmword ptr [rdx + 0x80], xmm0
0000000142cc894b subps    xmm4, xmm13
0000000142cc894f movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc8956 mulps    xmm2, xmm9
0000000142cc895a movups   xmmword ptr [rdx], xmm0
0000000142cc895d movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc8964 movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc8968 movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc896f movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc8973 movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc897a shufps   xmm4, xmm4, 0xc9
0000000142cc897e movaps   xmm3, xmm4
0000000142cc8981 movups   xmmword ptr [rdx + 0xd0], xmm2
0000000142cc8988 mulps    xmm3, xmmword ptr [rsp + 0x230]
0000000142cc8990 movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc8994 movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc8998 movaps   xmm1, xmm3
0000000142cc899b mov      dword ptr [rdx + 0x140], 3
0000000142cc89a5 movaps   xmm2, xmmword ptr [rip + 0x2bc054]   ; [0x142f84a00] = +0
0000000142cc89ac shufps   xmm1, xmm3, 0x99
0000000142cc89b0 addss    xmm3, xmm1
0000000142cc89b4 movaps   xmm0, xmm1
0000000142cc89b7 shufps   xmm0, xmm1, 0x55
0000000142cc89bb addss    xmm3, xmm0
0000000142cc89bf movaps   xmm0, xmm4
0000000142cc89c2 xorps    xmm0, xmm12
0000000142cc89c6 shufps   xmm3, xmm3, 0
0000000142cc89ca xorps    xmm3, xmm12
0000000142cc89ce cmpltps  xmm2, xmm3
0000000142cc89d2 movaps   xmm1, xmm2
0000000142cc89d5 andps    xmm2, xmm4
0000000142cc89d8 andnps   xmm1, xmm0
0000000142cc89db orps     xmm1, xmm2
0000000142cc89de movups   xmmword ptr [rcx], xmm1
0000000142cc89e1 jmp      0x142cc8d29
0000000142cc89e6 movaps   xmm9, xmmword ptr [rsp + 0x240]
0000000142cc89ef movaps   xmm0, xmm9
0000000142cc89f3 cmpleps  xmm0, xmm10
0000000142cc89f8 movmskps eax, xmm0
0000000142cc89fb cmp      eax, 0xf
0000000142cc89fe jne      0x142cc8aeb
0000000142cc8a04 movaps   xmm0, xmm10
0000000142cc8a08 cmpltps  xmm0, xmm5
0000000142cc8a0c movmskps eax, xmm0
0000000142cc8a0f cmp      eax, 0xf
0000000142cc8a12 jne      0x142cc8aeb
0000000142cc8a18 movaps   xmm4, xmmword ptr [rsp + 0x30]
0000000142cc8a1d movaps   xmm0, xmm10
0000000142cc8a21 cmpltps  xmm0, xmm4
0000000142cc8a25 movmskps eax, xmm0
0000000142cc8a28 cmp      eax, 0xf
0000000142cc8a2b jne      0x142cc8aeb
0000000142cc8a31 movaps   xmm6, xmmword ptr [rsp + 0x1d0]
0000000142cc8a39 movaps   xmm0, xmm10
0000000142cc8a3d cmpltps  xmm0, xmm6
0000000142cc8a41 movmskps eax, xmm0
0000000142cc8a44 cmp      eax, 0xf
0000000142cc8a47 jne      0x142cc8aeb
0000000142cc8a4d movaps   xmm2, xmmword ptr [rip + 0x3a22cc]   ; [0x14306ad20] = 1.0 splat
0000000142cc8a54 movaps   xmm0, xmm4
0000000142cc8a57 addps    xmm0, xmm5
0000000142cc8a5a addps    xmm0, xmm6
0000000142cc8a5d divps    xmm2, xmm0
0000000142cc8a60 movaps   xmm0, xmm2
0000000142cc8a63 movaps   xmm1, xmm2
0000000142cc8a66 mulps    xmm1, xmm4
0000000142cc8a69 movaps   xmm4, xmm14
0000000142cc8a6d mulps    xmm0, xmm5
0000000142cc8a70 shufps   xmm4, xmm14, 0xc9
0000000142cc8a75 mulps    xmm4, xmmword ptr [rsp + 0x100]
0000000142cc8a7d movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8a81 mulps    xmm2, xmm6
0000000142cc8a84 movups   xmmword ptr [rdx + 0xd0], xmm1
0000000142cc8a8b movups   xmmword ptr [rdx + 0x120], xmm2
0000000142cc8a92 movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc8a99 movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc8aa0 movups   xmmword ptr [rdx + 0x50], xmm0
0000000142cc8aa4 movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc8aab movups   xmmword ptr [rdx + 0x60], xmm1
0000000142cc8aaf movups   xmmword ptr [rdx + 0x70], xmm0
0000000142cc8ab3 movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc8aba movups   xmmword ptr [rdx + 0x80], xmm2
0000000142cc8ac1 movups   xmmword ptr [rdx + 0x90], xmm0
0000000142cc8ac8 movaps   xmm0, xmmword ptr [rsp + 0x110]
0000000142cc8ad0 mulps    xmm0, xmm14
0000000142cc8ad4 subps    xmm4, xmm0
0000000142cc8ad7 shufps   xmm4, xmm4, 0xc9
0000000142cc8adb movaps   xmm3, xmm4
0000000142cc8ade mulps    xmm3, xmmword ptr [rsp + 0x250]
0000000142cc8ae6 jmp      0x142cc8998
0000000142cc8aeb movaps   xmm6, xmmword ptr [rsp + 0x260]
0000000142cc8af3 movaps   xmm0, xmm6
0000000142cc8af6 cmpleps  xmm0, xmm10
0000000142cc8afb movmskps eax, xmm0
0000000142cc8afe cmp      eax, 0xf
0000000142cc8b01 jne      0x142cc8be8
0000000142cc8b07 movaps   xmm0, xmm10
0000000142cc8b0b cmpltps  xmm0, xmm8
0000000142cc8b10 movmskps eax, xmm0
0000000142cc8b13 cmp      eax, 0xf
0000000142cc8b16 jne      0x142cc8be8
0000000142cc8b1c movaps   xmm4, xmmword ptr [rsp + 0x1e0]
0000000142cc8b24 movaps   xmm0, xmm10
0000000142cc8b28 cmpltps  xmm0, xmm4
0000000142cc8b2c movmskps eax, xmm0
0000000142cc8b2f cmp      eax, 0xf
0000000142cc8b32 jne      0x142cc8be8
0000000142cc8b38 movaps   xmm0, xmm10
0000000142cc8b3c cmpltps  xmm0, xmm7
0000000142cc8b40 movmskps eax, xmm0
0000000142cc8b43 cmp      eax, 0xf
0000000142cc8b46 jne      0x142cc8be8
0000000142cc8b4c movaps   xmm2, xmmword ptr [rip + 0x3a21cd]   ; [0x14306ad20] = 1.0 splat
0000000142cc8b53 addps    xmm3, xmm11
0000000142cc8b57 movaps   xmm0, xmm4
0000000142cc8b5a addps    xmm0, xmm8
0000000142cc8b5e addps    xmm0, xmm7
0000000142cc8b61 divps    xmm2, xmm0
0000000142cc8b64 movaps   xmm0, xmm2
0000000142cc8b67 movaps   xmm1, xmm2
0000000142cc8b6a mulps    xmm1, xmm4
0000000142cc8b6d movaps   xmm4, xmmword ptr [rsp + 0x270]
0000000142cc8b75 subps    xmm4, xmmword ptr [rsp + 0x280]
0000000142cc8b7d mulps    xmm0, xmm8
0000000142cc8b81 movups   xmmword ptr [rdx + 0x120], xmm1
0000000142cc8b88 movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc8b8f movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8b93 movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc8b9a mulps    xmm2, xmm7
0000000142cc8b9d movups   xmmword ptr [rdx + 0xa0], xmm0
0000000142cc8ba4 movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc8bab movups   xmmword ptr [rdx + 0xb0], xmm1
0000000142cc8bb2 movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc8bb9 movups   xmmword ptr [rdx + 0xc0], xmm0
0000000142cc8bc0 movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc8bc7 shufps   xmm4, xmm4, 0xc9
0000000142cc8bcb movups   xmmword ptr [rdx + 0xd0], xmm1
0000000142cc8bd2 movups   xmmword ptr [rdx + 0xe0], xmm0
0000000142cc8bd9 movups   xmmword ptr [rdx + 0x80], xmm2
0000000142cc8be0 mulps    xmm3, xmm4
0000000142cc8be3 jmp      0x142cc8998
0000000142cc8be8 movaps   xmm3, xmmword ptr [rsp + 0x290]
0000000142cc8bf0 movaps   xmm0, xmm3
0000000142cc8bf3 cmpleps  xmm0, xmm10
0000000142cc8bf8 movmskps eax, xmm0
0000000142cc8bfb cmp      eax, 0xf
0000000142cc8bfe jne      0x142cc8cb9
0000000142cc8c04 movaps   xmm0, xmm10
0000000142cc8c08 cmpltps  xmm0, xmm1
0000000142cc8c0c movmskps eax, xmm0
0000000142cc8c0f cmp      eax, 0xf
0000000142cc8c12 jne      0x142cc8cb9
0000000142cc8c18 movaps   xmm5, xmmword ptr [rsp + 0x90]
0000000142cc8c20 movaps   xmm0, xmm10
0000000142cc8c24 cmpltps  xmm0, xmm5
0000000142cc8c28 movmskps eax, xmm0
0000000142cc8c2b cmp      eax, 0xf
0000000142cc8c2e jne      0x142cc8cb9
0000000142cc8c34 movaps   xmm4, xmmword ptr [rsp + 0xa0]
0000000142cc8c3c movaps   xmm0, xmm10
0000000142cc8c40 cmpltps  xmm0, xmm4
0000000142cc8c44 movmskps eax, xmm0
0000000142cc8c47 cmp      eax, 0xf
0000000142cc8c4a jne      0x142cc8cb9
0000000142cc8c4c movaps   xmm2, xmmword ptr [rip + 0x3a20cd]   ; [0x14306ad20] = 1.0 splat
0000000142cc8c53 movaps   xmm0, xmm5
0000000142cc8c56 addps    xmm0, xmm1
0000000142cc8c59 mov      dword ptr [rdx + 0x140], 3
0000000142cc8c63 addps    xmm0, xmm4
0000000142cc8c66 divps    xmm2, xmm0
0000000142cc8c69 movaps   xmm0, xmm2
0000000142cc8c6c mulps    xmm0, xmm1
0000000142cc8c6f movaps   xmm1, xmm2
0000000142cc8c72 mulps    xmm1, xmm5
0000000142cc8c75 mulps    xmm2, xmm4
0000000142cc8c78 movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8c7c movaps   xmm0, xmm12
0000000142cc8c80 xorps    xmm12, xmmword ptr [rsp + 0x2a0]
0000000142cc8c89 xorps    xmm0, xmm3
0000000142cc8c8c movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc8c93 movups   xmmword ptr [rdx + 0xd0], xmm2
0000000142cc8c9a movaps   xmm1, xmmword ptr [rip + 0x2bbd5f]   ; [0x142f84a00] = +0
0000000142cc8ca1 cmpltps  xmm1, xmm0
0000000142cc8ca5 movaps   xmm0, xmm1
0000000142cc8ca8 andps    xmm1, xmmword ptr [rsp + 0x2a0]
0000000142cc8cb0 andnps   xmm0, xmm12
0000000142cc8cb4 orps     xmm0, xmm1
0000000142cc8cb7 jmp      0x142cc8d26
0000000142cc8cb9 movaps   xmm1, xmm9
0000000142cc8cbd addps    xmm1, xmm15
0000000142cc8cc1 addps    xmm1, xmm6
0000000142cc8cc4 addps    xmm1, xmm3
0000000142cc8cc7 movaps   xmm0, xmm1
0000000142cc8cca cmpleps  xmm0, xmm10
0000000142cc8ccf movmskps eax, xmm0
0000000142cc8cd2 cmp      eax, 0xf
0000000142cc8cd5 jne      0x142cc8cdb
0000000142cc8cd7 xor      al, al
0000000142cc8cd9 jmp      0x142cc8d2b
0000000142cc8cdb movaps   xmm2, xmmword ptr [rip + 0x3a203e]   ; [0x14306ad20] = 1.0 splat
0000000142cc8ce2 divps    xmm2, xmm1
0000000142cc8ce5 mov      dword ptr [rdx + 0x140], 4
0000000142cc8cef movaps   xmm0, xmm2
0000000142cc8cf2 movaps   xmm1, xmm2
0000000142cc8cf5 mulps    xmm0, xmm15
0000000142cc8cf9 mulps    xmm1, xmm9
0000000142cc8cfd movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8d01 movaps   xmm0, xmm2
0000000142cc8d04 mulps    xmm0, xmm6
0000000142cc8d07 mulps    xmm2, xmm3
0000000142cc8d0a movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc8d11 movups   xmmword ptr [rdx + 0xd0], xmm0
0000000142cc8d18 movups   xmmword ptr [rdx + 0x120], xmm2
0000000142cc8d1f movaps   xmm0, xmmword ptr [rip + 0x2bbcda]   ; [0x142f84a00] = +0
0000000142cc8d26 movups   xmmword ptr [rcx], xmm0
0000000142cc8d29 mov      al, 1
0000000142cc8d2b lea      r11, [rsp + 0x358]
0000000142cc8d33 movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cc8d38 movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cc8d3d movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cc8d42 movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cc8d47 movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142cc8d4c movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cc8d51 movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cc8d56 movaps   xmm13, xmmword ptr [r11 - 0x88]
0000000142cc8d5e movaps   xmm14, xmmword ptr [r11 - 0x98]
0000000142cc8d66 movaps   xmm15, xmmword ptr [r11 - 0xa8]
0000000142cc8d6e mov      rsp, r11
0000000142cc8d71 ret      
