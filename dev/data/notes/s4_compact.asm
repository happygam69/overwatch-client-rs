cc7740 mov rax, rsp
cc7743 sub rsp, 0x358
cc774a movups xmm5, [rdx]
cc774d movaps [rax - 0x18], xmm6
cc7751 movaps [rax - 0x28], xmm7
cc7755 movups xmm7, [rdx + 0x50]
cc7759 movaps [rax - 0x38], xmm8
cc775e movaps xmm1, xmm7
cc7761 movaps [rax - 0x48], xmm9
cc7766 subps xmm1, xmm5
cc7769 movaps [rax - 0x58], xmm10
cc776e movaps [rax - 0x68], xmm11
cc7773 movups xmm11, [rdx + 0xf0]
cc777b movaps [rax - 0x78], xmm12
cc7780 movaps [rax - 0x88], xmm13
cc7788 movaps xmm0, xmm1
cc778b shufps xmm0, xmm1, 0xc9
cc778f movaps [rax - 0x98], xmm14
cc7797 movaps [rax - 0xa8], xmm15
cc779f movups xmm15, [rdx + 0xa0]
cc77a7 movaps xmm2, xmm15
cc77ab movaps [rsp + 0x70], xmm5
cc77b0 subps xmm2, xmm5
cc77b3 movaps [rsp + 0x50], xmm7
cc77b8 movaps [rsp + 0x60], xmm15
cc77be mulps xmm0, xmm2
cc77c1 shufps xmm2, xmm2, 0xc9
cc77c5 mulps xmm2, xmm1
cc77c8 subps xmm2, xmm0
cc77cb movaps xmm0, xmm5
cc77ce subps xmm0, xmm11
cc77d2 shufps xmm2, xmm2, 0xc9
cc77d6 mulps xmm2, xmm0
cc77d9 movaps xmm1, xmm2
cc77dc shufps xmm1, xmm2, 0x99
cc77e0 addss xmm2, xmm1
cc77e4 movaps xmm0, xmm1
cc77e7 shufps xmm0, xmm1, 0x55
cc77eb addss xmm2, xmm0
cc77ef shufps xmm2, xmm2, 0
cc77f3 cmpltps xmm2, [rip + 0x2bd205]   ; [0x142f84a00] = +0
cc77fb movmskps eax, xmm2
cc77fe cmp eax, 0xf
cc7801 jne 0x142cc7897
cc7807 movups xmm5, [rdx + 0x80]
cc780e movaps xmm0, xmm15
cc7812 movups xmm3, [rdx + 0x60]
cc7816 movaps xmm2, xmm7
cc7819 movups xmm4, [rdx + 0x70]
cc781d movups xmm6, [rdx + 0x90]
cc7824 movups [rdx + 0x50], xmm0
cc7828 movups xmm1, [rdx + 0xb0]
cc782f movups [rdx + 0x60], xmm1
cc7833 movups xmm0, [rdx + 0xc0]
cc783a movups [rdx + 0x70], xmm0
cc783e movups xmm1, [rdx + 0xd0]
cc7845 movups [rdx + 0x80], xmm1
cc784c movups xmm0, [rdx + 0xe0]
cc7853 movups [rdx + 0x90], xmm0
cc785a movaps xmm0, xmm7
cc785d movups [rdx + 0xa0], xmm7
cc7864 movaps xmm7, xmm15
cc7868 movups [rdx + 0xb0], xmm3
cc786f movaps xmm15, xmm0
cc7873 movups [rdx + 0xc0], xmm4
cc787a movups [rdx + 0xd0], xmm5
cc7881 movaps xmm5, [rsp + 0x70]
cc7886 movups [rdx + 0xe0], xmm6
cc788d movaps [rsp + 0x50], xmm7
cc7892 movaps [rsp + 0x60], xmm0
cc7897 movdqa xmm12, [rip + 0x2b9f00]   ; [0x142f817a0] = +0
cc78a0 movaps xmm2, xmm7
cc78a3 subps xmm2, xmm5
cc78a6 movaps xmm10, xmm15
cc78aa subps xmm10, xmm5
cc78ae movaps xmm4, xmm15
cc78b2 subps xmm4, xmm7
cc78b5 movaps xmm3, xmm2
cc78b8 movaps [rsp + 0xe0], xmm2
cc78c0 mulps xmm2, xmm7
cc78c3 mulps xmm3, xmm5
cc78c6 movaps [rsp + 0x100], xmm10
cc78cf movaps [rsp + 0x1c0], xmm4
cc78d7 movaps xmm1, xmm3
cc78da shufps xmm1, xmm3, 0x99
cc78de addss xmm3, xmm1
cc78e2 movaps xmm0, xmm1
cc78e5 shufps xmm0, xmm1, 0x55
cc78e9 movaps xmm1, xmm2
cc78ec shufps xmm1, xmm2, 0x99
cc78f0 addss xmm2, xmm1
cc78f4 addss xmm3, xmm0
cc78f8 movaps xmm0, xmm1
cc78fb shufps xmm0, xmm1, 0x55
cc78ff addss xmm2, xmm0
cc7903 shufps xmm3, xmm3, 0
cc7907 xorps xmm3, xmm12
cc790b movaps [rsp + 0xd0], xmm3
cc7913 movaps xmm3, xmm10
cc7917 shufps xmm2, xmm2, 0
cc791b movaps [rsp + 0x1f0], xmm2
cc7923 movaps xmm2, xmm10
cc7927 mulps xmm2, xmm5
cc792a mulps xmm3, xmm15
cc792e movaps xmm1, xmm2
cc7931 shufps xmm1, xmm2, 0x99
cc7935 addss xmm2, xmm1
cc7939 movaps xmm0, xmm1
cc793c shufps xmm0, xmm1, 0x55
cc7940 movaps xmm1, xmm3
cc7943 shufps xmm1, xmm3, 0x99
cc7947 addss xmm3, xmm1
cc794b addss xmm2, xmm0
cc794f movaps xmm0, xmm1
cc7952 shufps xmm0, xmm1, 0x55
cc7956 addss xmm3, xmm0
cc795a shufps xmm2, xmm2, 0
cc795e xorps xmm2, xmm12
cc7962 movaps [rsp + 0x120], xmm2
cc796a shufps xmm3, xmm3, 0
cc796e movaps [rsp + 0x200], xmm3
cc7976 movaps xmm3, xmm11
cc797a subps xmm3, xmm5
cc797d movaps xmm2, xmm3
cc7980 movaps [rsp + 0xf0], xmm3
cc7988 mulps xmm2, xmm5
cc798b mulps xmm3, xmm11
cc798f movaps xmm1, xmm2
cc7992 shufps xmm1, xmm2, 0x99
cc7996 addss xmm2, xmm1
cc799a movaps xmm0, xmm1
cc799d shufps xmm0, xmm1, 0x55
cc79a1 movaps xmm1, xmm3
cc79a4 shufps xmm1, xmm3, 0x99
cc79a8 addss xmm3, xmm1
cc79ac addss xmm2, xmm0
cc79b0 movaps xmm0, xmm1
cc79b3 shufps xmm0, xmm1, 0x55
cc79b7 addss xmm3, xmm0
cc79bb shufps xmm2, xmm2, 0
cc79bf xorps xmm2, xmm12
cc79c3 movaps [rsp + 0xc0], xmm2
cc79cb movaps xmm2, xmm4
cc79ce mulps xmm2, xmm7
cc79d1 shufps xmm3, xmm3, 0
cc79d5 movaps [rsp + 0x140], xmm3
cc79dd movaps xmm1, xmm2
cc79e0 shufps xmm1, xmm2, 0x99
cc79e4 movaps xmm0, xmm1
cc79e7 addss xmm2, xmm1
cc79eb shufps xmm0, xmm1, 0x55
cc79ef addss xmm2, xmm0
cc79f3 movaps xmm3, xmm4
cc79f6 mulps xmm3, xmm15
cc79fa movaps xmm13, xmm4
cc79fe movaps xmm6, xmm11
cc7a02 shufps xmm13, xmm4, 0xc9
cc7a07 subps xmm6, xmm7
cc7a0a movaps xmm14, xmm11
cc7a0e shufps xmm2, xmm2, 0
cc7a12 subps xmm14, xmm15
cc7a16 movaps xmm1, xmm3
cc7a19 xorps xmm2, xmm12
cc7a1d shufps xmm1, xmm3, 0x99
cc7a21 movaps xmm9, xmm13
cc7a25 addss xmm3, xmm1
cc7a29 movaps [rsp + 0x160], xmm2
cc7a31 movaps xmm0, xmm1
cc7a34 mulps xmm9, xmm6
cc7a38 shufps xmm0, xmm1, 0x55
cc7a3c movaps xmm2, xmm6
cc7a3f mulps xmm2, xmm7
cc7a42 movaps xmm8, xmm15
cc7a46 addss xmm3, xmm0
cc7a4a shufps xmm8, xmm15, 0xc9
cc7a4f movaps [rsp + 0x210], xmm6
cc7a57 movaps xmm1, xmm2
cc7a5a shufps xmm1, xmm2, 0x99
cc7a5e addss xmm2, xmm1
cc7a62 shufps xmm3, xmm3, 0
cc7a66 movaps [rsp + 0x150], xmm3
cc7a6e movaps xmm0, xmm1
cc7a71 shufps xmm0, xmm1, 0x55
cc7a75 movaps xmm3, xmm6
cc7a78 mulps xmm3, xmm11
cc7a7c addss xmm2, xmm0
cc7a80 movaps xmm1, xmm3
cc7a83 shufps xmm1, xmm3, 0x99
cc7a87 addss xmm3, xmm1
cc7a8b shufps xmm2, xmm2, 0
cc7a8f xorps xmm2, xmm12
cc7a93 movaps xmm0, xmm1
cc7a96 shufps xmm0, xmm1, 0x55
cc7a9a movaps [rsp + 0x180], xmm2
cc7aa2 movaps xmm2, xmm14
cc7aa6 mulps xmm2, xmm15
cc7aaa addss xmm3, xmm0
cc7aae movaps xmm1, xmm2
cc7ab1 shufps xmm1, xmm2, 0x99
cc7ab5 shufps xmm3, xmm3, 0
cc7ab9 addss xmm2, xmm1
cc7abd movaps [rsp + 0x170], xmm3
cc7ac5 movaps xmm0, xmm1
cc7ac8 shufps xmm0, xmm1, 0x55
cc7acc movaps xmm3, xmm14
cc7ad0 mulps xmm3, xmm11
cc7ad4 addss xmm2, xmm0
cc7ad8 movaps xmm1, xmm3
cc7adb shufps xmm1, xmm3, 0x99
cc7adf addss xmm3, xmm1
cc7ae3 shufps xmm2, xmm2, 0
cc7ae7 xorps xmm2, xmm12
cc7aeb movaps xmm0, xmm1
cc7aee shufps xmm0, xmm1, 0x55
cc7af2 movaps [rsp + 0x1a0], xmm2
cc7afa movaps xmm2, xmm8
cc7afe mulps xmm2, xmm11
cc7b02 addss xmm3, xmm0
cc7b06 movaps xmm0, xmm6
cc7b09 shufps xmm0, xmm6, 0xc9
cc7b0d movaps [rsp + 0x220], xmm0
cc7b15 mulps xmm0, xmm4
cc7b18 movaps xmm4, xmm11
cc7b1c shufps xmm3, xmm3, 0
cc7b20 shufps xmm4, xmm11, 0xc9
cc7b25 movaps [rsp + 0x190], xmm3
cc7b2d movaps xmm3, xmm2
cc7b30 subps xmm9, xmm0
cc7b34 movaps xmm0, xmm4
cc7b37 mulps xmm0, xmm15
cc7b3b shufps xmm9, xmm9, 0xc9
cc7b40 movaps [rsp + 0x20], xmm0
cc7b45 subps xmm3, xmm0
cc7b48 shufps xmm3, xmm3, 0xc9
cc7b4c mulps xmm3, xmm9
cc7b50 movaps xmm1, xmm3
cc7b53 shufps xmm1, xmm3, 0x99
cc7b57 addss xmm3, xmm1
cc7b5b movaps xmm0, xmm1
cc7b5e shufps xmm0, xmm1, 0x55
cc7b62 movaps xmm1, xmm8
cc7b66 mulps xmm1, xmm7
cc7b69 addss xmm3, xmm0
cc7b6d movaps [rsp + 0x40], xmm1
cc7b72 shufps xmm3, xmm3, 0
cc7b76 movaps [rsp + 0x80], xmm3
cc7b7e movaps xmm3, xmm7
cc7b81 shufps xmm3, xmm7, 0xc9
cc7b85 movaps xmm6, xmm3
cc7b88 movaps [rsp + 0xa0], xmm3
cc7b90 mulps xmm6, xmm15
cc7b94 movaps xmm15, xmm6
cc7b98 subps xmm15, xmm1
cc7b9c shufps xmm15, xmm15, 0xc9
cc7ba1 mulps xmm15, xmm9
cc7ba5 movaps xmm1, xmm15
cc7ba9 shufps xmm1, xmm15, 0x99
cc7bae addss xmm15, xmm1
cc7bb3 movaps xmm0, xmm1
cc7bb6 shufps xmm0, xmm1, 0x55
cc7bba addss xmm15, xmm0
cc7bbf movaps xmm0, xmm3
cc7bc2 mulps xmm0, xmm11
cc7bc6 movaps xmm3, xmm4
cc7bc9 mulps xmm3, xmm7
cc7bcc shufps xmm15, xmm15, 0
cc7bd1 movaps [rsp + 0x10], xmm0
cc7bd6 movaps [rsp + 0x1b0], xmm15
cc7bdf movaps xmm7, xmm3
cc7be2 mulps xmm4, xmm5
cc7be5 subps xmm7, xmm0
cc7be8 movaps [rsp], xmm4
cc7bec movaps xmm4, xmm5
cc7bef shufps xmm4, xmm5, 0xc9
cc7bf3 shufps xmm7, xmm7, 0xc9
cc7bf7 mulps xmm7, xmm9
cc7bfb movaps xmm1, xmm7
cc7bfe shufps xmm1, xmm7, 0x99
cc7c02 addss xmm7, xmm1
cc7c06 movaps xmm0, xmm1
cc7c09 shufps xmm0, xmm1, 0x55
cc7c0d movaps xmm1, [rsp + 0xf0]
cc7c15 movaps xmm15, xmm1
cc7c19 shufps xmm15, xmm1, 0xc9
cc7c1e addss xmm7, xmm0
cc7c22 movaps xmm0, xmm10
cc7c26 shufps xmm0, xmm10, 0xc9
cc7c2b movaps [rsp + 0x110], xmm0
cc7c33 mulps xmm0, xmm1
cc7c36 shufps xmm7, xmm7, 0
cc7c3a movaps [rsp + 0xb0], xmm7
cc7c42 movaps xmm7, xmm15
cc7c46 mulps xmm7, xmm10
cc7c4a subps xmm7, xmm0
cc7c4d movaps xmm0, [rsp + 0x20]
cc7c52 subps xmm0, xmm2
cc7c55 shufps xmm7, xmm7, 0xc9
cc7c59 movaps xmm2, xmm0
cc7c5c movaps [rsp + 0x20], xmm0
cc7c61 shufps xmm2, xmm2, 0xc9
cc7c65 mulps xmm2, xmm7
cc7c68 movaps xmm1, xmm2
cc7c6b shufps xmm1, xmm2, 0x99
cc7c6f addss xmm2, xmm1
cc7c73 movaps xmm0, xmm1
cc7c76 shufps xmm0, xmm1, 0x55
cc7c7a addss xmm2, xmm0
cc7c7e shufps xmm2, xmm2, 0
cc7c82 movaps [rsp + 0x20], xmm2
cc7c87 movaps xmm2, xmm4
cc7c8a mulps xmm2, xmm11
cc7c8e movaps xmm0, xmm2
cc7c91 subps xmm0, [rsp]
cc7c95 shufps xmm0, xmm0, 0xc9
cc7c99 mulps xmm0, xmm7
cc7c9c mulps xmm8, xmm5
cc7ca0 movaps [rsp + 0x30], xmm0
cc7ca5 movaps xmm1, xmm0
cc7ca8 movaps xmm10, [rsp + 0x30]
cc7cae shufps xmm1, xmm0, 0x99
cc7cb2 movaps xmm5, xmm8
cc7cb6 addss xmm10, xmm1
cc7cbb movaps xmm0, xmm1
cc7cbe shufps xmm0, xmm1, 0x55
cc7cc2 movaps xmm1, xmm10
cc7cc6 movaps [rsp + 0x30], xmm10
cc7ccc addss xmm1, xmm0
cc7cd0 movaps xmm0, xmm4
cc7cd3 mulps xmm0, [rsp + 0x60]
cc7cd8 mulps xmm4, [rsp + 0x50]
cc7cdd shufps xmm1, xmm1, 0
cc7ce1 subps xmm5, xmm0
cc7ce4 movaps [rsp + 0x90], xmm0
cc7cec movaps [rsp + 0x30], xmm1
cc7cf1 movaps xmm10, xmm4
cc7cf5 shufps xmm5, xmm5, 0xc9
cc7cf9 mulps xmm5, xmm7
cc7cfc movaps xmm1, xmm5
cc7cff shufps xmm1, xmm5, 0x99
cc7d03 addss xmm5, xmm1
cc7d07 movaps xmm0, xmm1
cc7d0a shufps xmm0, xmm1, 0x55
cc7d0e movaps xmm1, [rsp + 0xe0]
cc7d16 addss xmm5, xmm0
cc7d1a movaps xmm0, xmm15
cc7d1e mulps xmm0, xmm1
cc7d21 shufps xmm5, xmm5, 0
cc7d25 movaps [rsp + 0x270], xmm0
cc7d2d movaps [rsp + 0x1d0], xmm5
cc7d35 movaps xmm5, xmm1
cc7d38 shufps xmm5, xmm1, 0xc9
cc7d3c movaps xmm1, xmm5
cc7d3f movaps [rsp + 0x130], xmm5
cc7d47 mulps xmm1, [rsp + 0xf0]
cc7d4f movaps xmm5, xmm1
cc7d52 movaps [rsp + 0x280], xmm1
cc7d5a subps xmm5, xmm0
cc7d5d movaps xmm0, [rsp + 0x10]
cc7d62 subps xmm0, xmm3
cc7d65 shufps xmm5, xmm5, 0xc9
cc7d69 movaps xmm3, xmm0
cc7d6c movaps [rsp + 0x10], xmm0
cc7d71 shufps xmm3, xmm3, 0xc9
cc7d75 mulps xmm3, xmm5
cc7d78 movaps xmm1, xmm3
cc7d7b shufps xmm1, xmm3, 0x99
cc7d7f addss xmm3, xmm1
cc7d83 movaps xmm0, xmm1
cc7d86 shufps xmm0, xmm1, 0x55
cc7d8a addss xmm3, xmm0
cc7d8e shufps xmm3, xmm3, 0
cc7d92 movaps [rsp + 0x10], xmm3
cc7d97 movaps xmm3, [rsp + 0xa0]
cc7d9f mulps xmm3, [rsp + 0x70]
cc7da4 subps xmm10, xmm3
cc7da8 shufps xmm10, xmm10, 0xc9
cc7dad mulps xmm10, xmm5
cc7db1 movaps xmm1, xmm10
cc7db5 shufps xmm1, xmm10, 0x99
cc7dba addss xmm10, xmm1
cc7dbf movaps xmm0, xmm1
cc7dc2 shufps xmm0, xmm1, 0x55
cc7dc6 addss xmm10, xmm0
cc7dcb movaps xmm0, [rsp]
cc7dcf subps xmm0, xmm2
cc7dd2 shufps xmm10, xmm10, 0
cc7dd7 movaps xmm2, xmm0
cc7dda movaps [rsp], xmm0
cc7dde shufps xmm2, xmm2, 0xc9
cc7de2 mulps xmm2, xmm5
cc7de5 movaps [rsp + 0x1e0], xmm10
cc7dee movaps xmm1, xmm2
cc7df1 shufps xmm1, xmm2, 0x99
cc7df5 movaps xmm0, xmm1
cc7df8 addss xmm2, xmm1
cc7dfc movaps xmm10, [rsp + 0x110]
cc7e05 mulps xmm10, [rsp + 0xe0]
cc7e0e subps xmm3, xmm4
cc7e11 movaps xmm4, [rsp + 0x50]
cc7e16 shufps xmm0, xmm1, 0x55
cc7e1a addss xmm2, xmm0
cc7e1e movaps xmm0, [rsp + 0x130]
cc7e26 mulps xmm0, [rsp + 0x100]
cc7e2e shufps xmm3, xmm3, 0xc9
cc7e32 shufps xmm2, xmm2, 0
cc7e36 movaps [rsp], xmm2
cc7e3a subps xmm10, xmm0
cc7e3e movaps xmm2, [rsp + 0x40]
cc7e43 subps xmm2, xmm6
cc7e46 movaps xmm6, [rsp + 0x60]
cc7e4b shufps xmm10, xmm10, 0xc9
cc7e50 mulps xmm3, xmm10
cc7e54 shufps xmm2, xmm2, 0xc9
cc7e58 mulps xmm2, xmm10
cc7e5c movaps [rsp + 0x2a0], xmm10
cc7e65 movaps xmm1, xmm2
cc7e68 shufps xmm1, xmm2, 0x99
cc7e6c addss xmm2, xmm1
cc7e70 movaps xmm0, xmm1
cc7e73 shufps xmm0, xmm1, 0x55
cc7e77 addss xmm2, xmm0
cc7e7b shufps xmm2, xmm2, 0
cc7e7f movaps [rsp + 0x40], xmm2
cc7e84 movaps xmm2, [rsp + 0x90]
cc7e8c subps xmm2, xmm8
cc7e90 movaps xmm8, [rsp + 0x70]
cc7e96 shufps xmm2, xmm2, 0xc9
cc7e9a mulps xmm2, xmm10
cc7e9e movaps xmm1, xmm2
cc7ea1 shufps xmm1, xmm2, 0x99
cc7ea5 addss xmm2, xmm1
cc7ea9 movaps xmm0, xmm1
cc7eac shufps xmm0, xmm1, 0x55
cc7eb0 movaps xmm1, xmm3
cc7eb3 shufps xmm1, xmm3, 0x99
cc7eb7 addss xmm3, xmm1
cc7ebb addss xmm2, xmm0
cc7ebf movaps xmm0, xmm1
cc7ec2 shufps xmm0, xmm1, 0x55
cc7ec6 addss xmm3, xmm0
cc7eca movaps xmm0, xmm6
cc7ecd addps xmm0, xmm4
cc7ed0 shufps xmm2, xmm2, 0
cc7ed4 movaps [rsp + 0x90], xmm2
cc7edc shufps xmm3, xmm3, 0
cc7ee0 movaps [rsp + 0x50], xmm0
cc7ee5 addps xmm0, xmm11
cc7ee9 movaps [rsp + 0xa0], xmm3
cc7ef1 movaps xmm2, xmm0
cc7ef4 movaps [rsp + 0x230], xmm0
cc7efc mulps xmm2, xmm9
cc7f00 movaps xmm1, xmm2
cc7f03 shufps xmm1, xmm2, 0x99
cc7f07 addss xmm2, xmm1
cc7f0b movaps xmm0, xmm1
cc7f0e shufps xmm0, xmm1, 0x55
cc7f12 addss xmm2, xmm0
cc7f16 shufps xmm2, xmm2, 0
cc7f1a movaps [rsp + 0x60], xmm2
cc7f1f movaps xmm2, xmm6
cc7f22 addps xmm2, xmm8
cc7f26 movaps xmm0, xmm2
cc7f29 addps xmm0, xmm11
cc7f2d movaps xmm3, xmm0
cc7f30 movaps [rsp + 0x250], xmm0
cc7f38 mulps xmm3, xmm7
cc7f3b movaps xmm1, xmm3
cc7f3e shufps xmm1, xmm3, 0x99
cc7f42 addss xmm3, xmm1
cc7f46 movaps xmm0, xmm1
cc7f49 shufps xmm0, xmm1, 0x55
cc7f4d addss xmm3, xmm0
cc7f51 movaps xmm0, xmm11
cc7f55 shufps xmm3, xmm3, 0
cc7f59 movaps [rsp + 0x240], xmm3
cc7f61 movaps xmm7, [rsp + 0x120]
cc7f69 addps xmm0, xmm8
cc7f6d movaps xmm9, [rsp + 0xc0]
cc7f76 movaps xmm3, xmm0
cc7f79 movaps [rsp + 0x70], xmm0
cc7f7e addps xmm3, xmm4
cc7f81 mulps xmm3, xmm5
cc7f84 movaps xmm1, xmm3
cc7f87 shufps xmm1, xmm3, 0x99
cc7f8b addss xmm3, xmm1
cc7f8f movaps xmm0, xmm1
cc7f92 shufps xmm0, xmm1, 0x55
cc7f96 addss xmm3, xmm0
cc7f9a shufps xmm3, xmm3, 0
cc7f9e movaps [rsp + 0x260], xmm3
cc7fa6 movaps xmm3, xmm4
cc7fa9 addps xmm3, xmm8
cc7fad movaps xmm5, xmm3
cc7fb0 addps xmm5, xmm6
cc7fb3 mulps xmm5, xmm10
cc7fb7 movaps xmm10, [rip + 0x2bca41]   ; [0x142f84a00] = +0
cc7fbf movaps xmm1, xmm5
cc7fc2 shufps xmm1, xmm5, 0x99
cc7fc6 addss xmm5, xmm1
cc7fca movaps xmm0, xmm1
cc7fcd shufps xmm0, xmm1, 0x55
cc7fd1 addss xmm5, xmm0
cc7fd5 movaps xmm0, [rsp + 0xd0]
cc7fdd cmpleps xmm0, xmm10
cc7fe2 movmskps eax, xmm0
cc7fe5 shufps xmm5, xmm5, 0
cc7fe9 movaps [rsp + 0x290], xmm5
cc7ff1 cmp eax, 0xf
cc7ff4 jne 0x142cc8039
cc7ff6 movaps xmm0, xmm7
cc7ff9 cmpleps xmm0, xmm10
cc7ffe movmskps eax, xmm0
cc8001 cmp eax, 0xf
cc8004 jne 0x142cc8039
cc8006 movaps xmm0, xmm9
cc800a cmpleps xmm0, xmm10
cc800f movmskps eax, xmm0
cc8012 cmp eax, 0xf
cc8015 jne 0x142cc8039
cc8017 movaps xmm0, [rip + 0x3a2d02]   ; [0x14306ad20] = 1.0 splat
cc801e xorps xmm12, xmm8
cc8022 movups [rdx + 0x30], xmm0
cc8026 mov d[rdx + 0x140], 1
cc8030 movups [rcx], xmm12
cc8034 jmp 0x142cc8d29
cc8039 movaps xmm5, [rsp + 0x1f0]
cc8041 movaps xmm0, xmm5
cc8044 cmpleps xmm0, xmm10
cc8049 movmskps eax, xmm0
cc804c cmp eax, 0xf
cc804f jne 0x142cc80cd
cc8051 movaps xmm0, [rsp + 0x160]
cc8059 cmpleps xmm0, xmm10
cc805e movmskps eax, xmm0
cc8061 cmp eax, 0xf
cc8064 jne 0x142cc80cd
cc8066 movaps xmm0, [rsp + 0x180]
cc806e cmpleps xmm0, xmm10
cc8073 movmskps eax, xmm0
cc8076 cmp eax, 0xf
cc8079 jne 0x142cc80cd
cc807b movaps xmm0, [rip + 0x3a2c9e]   ; [0x14306ad20] = 1.0 splat
cc8082 xorps xmm12, xmm4
cc8086 movups [rdx + 0x80], xmm0
cc808d movups xmm0, [rdx + 0x50]
cc8091 mov d[rdx + 0x140], 1
cc809b movups xmm1, [rdx + 0x60]
cc809f movups [rdx], xmm0
cc80a2 movups xmm0, [rdx + 0x70]
cc80a6 movups [rdx + 0x10], xmm1
cc80aa movups xmm1, [rdx + 0x80]
cc80b1 movups [rdx + 0x20], xmm0
cc80b5 movups xmm0, [rdx + 0x90]
cc80bc movups [rdx + 0x30], xmm1
cc80c0 movups [rdx + 0x40], xmm0
cc80c4 movups [rcx], xmm12
cc80c8 jmp 0x142cc8d29
cc80cd movaps xmm8, [rsp + 0x200]
cc80d6 movaps xmm0, xmm8
cc80da cmpleps xmm0, xmm10
cc80df movmskps eax, xmm0
cc80e2 cmp eax, 0xf
cc80e5 jne 0x142cc8170
cc80eb movaps xmm0, [rsp + 0x150]
cc80f3 cmpleps xmm0, xmm10
cc80f8 movmskps eax, xmm0
cc80fb cmp eax, 0xf
cc80fe jne 0x142cc8170
cc8100 movaps xmm0, [rsp + 0x1a0]
cc8108 cmpleps xmm0, xmm10
cc810d movmskps eax, xmm0
cc8110 cmp eax, 0xf
cc8113 jne 0x142cc8170
cc8115 movaps xmm0, [rip + 0x3a2c04]   ; [0x14306ad20] = 1.0 splat
cc811c xorps xmm12, xmm6
cc8120 movups [rdx + 0xd0], xmm0
cc8127 movups xmm0, [rdx + 0xa0]
cc812e mov d[rdx + 0x140], 1
cc8138 movups xmm1, [rdx + 0xb0]
cc813f movups [rdx], xmm0
cc8142 movups xmm0, [rdx + 0xc0]
cc8149 movups [rdx + 0x10], xmm1
cc814d movups xmm1, [rdx + 0xd0]
cc8154 movups [rdx + 0x20], xmm0
cc8158 movups xmm0, [rdx + 0xe0]
cc815f movups [rdx + 0x30], xmm1
cc8163 movups [rdx + 0x40], xmm0
cc8167 movups [rcx], xmm12
cc816b jmp 0x142cc8d29
cc8170 movaps xmm1, [rsp + 0x140]
cc8178 movaps xmm0, xmm1
cc817b cmpleps xmm0, xmm10
cc8180 movmskps eax, xmm0
cc8183 cmp eax, 0xf
cc8186 jne 0x142cc8211
cc818c movaps xmm0, [rsp + 0x170]
cc8194 cmpleps xmm0, xmm10
cc8199 movmskps eax, xmm0
cc819c cmp eax, 0xf
cc819f jne 0x142cc8211
cc81a1 movaps xmm0, [rsp + 0x190]
cc81a9 cmpleps xmm0, xmm10
cc81ae movmskps eax, xmm0
cc81b1 cmp eax, 0xf
cc81b4 jne 0x142cc8211
cc81b6 movaps xmm0, [rip + 0x3a2b63]   ; [0x14306ad20] = 1.0 splat
cc81bd xorps xmm12, xmm11
cc81c1 movups [rdx + 0x120], xmm0
cc81c8 movups xmm0, [rdx + 0xf0]
cc81cf mov d[rdx + 0x140], 1
cc81d9 movups xmm1, [rdx + 0x100]
cc81e0 movups [rdx], xmm0
cc81e3 movups xmm0, [rdx + 0x110]
cc81ea movups [rdx + 0x10], xmm1
cc81ee movups xmm1, [rdx + 0x120]
cc81f5 movups [rdx + 0x20], xmm0
cc81f9 movups xmm0, [rdx + 0x130]
cc8200 movups [rdx + 0x30], xmm1
cc8204 movups [rdx + 0x40], xmm0
cc8208 movups [rcx], xmm12
cc820c jmp 0x142cc8d29
cc8211 movaps xmm0, xmm10
cc8215 cmpltps xmm0, xmm5
cc8219 movmskps eax, xmm0
cc821c cmp eax, 0xf
cc821f jne 0x142cc82e8
cc8225 movaps xmm0, xmm10
cc8229 cmpltps xmm0, [rsp + 0xd0]
cc8232 movmskps eax, xmm0
cc8235 cmp eax, 0xf
cc8238 jne 0x142cc82e8
cc823e movaps xmm0, [rsp + 0xa0]
cc8246 cmpleps xmm0, xmm10
cc824b movmskps eax, xmm0
cc824e cmp eax, 0xf
cc8251 jne 0x142cc82e8
cc8257 movaps xmm0, [rsp + 0x1e0]
cc825f cmpleps xmm0, xmm10
cc8264 movmskps eax, xmm0
cc8267 cmp eax, 0xf
cc826a jne 0x142cc82e8
cc826c movaps xmm1, [rip + 0x3a2aad]   ; [0x14306ad20] = 1.0 splat
cc8273 movaps xmm0, [rsp + 0xd0]
cc827b addps xmm0, xmm5
cc827e mov d[rdx + 0x140], 2
cc8288 divps xmm1, xmm0
cc828b movaps xmm0, xmm1
cc828e mulps xmm1, [rsp + 0xd0]
cc8296 mulps xmm0, xmm5
cc8299 movups [rdx + 0x80], xmm1
cc82a0 movups [rdx + 0x30], xmm0
cc82a4 movaps xmm0, xmm3
cc82a7 shufps xmm0, xmm3, 0xc9
cc82ab mulps xmm3, [rsp + 0x130]
cc82b3 mulps xmm0, [rsp + 0xe0]
cc82bb subps xmm3, xmm0
cc82be shufps xmm3, xmm3, 0xc9
cc82c2 movaps xmm0, xmm3
cc82c5 shufps xmm0, xmm3, 0xc9
cc82c9 mulps xmm3, [rsp + 0x130]
cc82d1 mulps xmm0, [rsp + 0xe0]
cc82d9 subps xmm3, xmm0
cc82dc shufps xmm3, xmm3, 0xc9
cc82e0 movups [rcx], xmm3
cc82e3 jmp 0x142cc8d29
cc82e8 movaps xmm0, xmm10
cc82ec cmpltps xmm0, xmm8
cc82f1 movmskps eax, xmm0
cc82f4 cmp eax, 0xf
cc82f7 jne 0x142cc83f4
cc82fd movaps xmm0, xmm10
cc8301 cmpltps xmm0, xmm7
cc8305 movmskps eax, xmm0
cc8308 cmp eax, 0xf
cc830b jne 0x142cc83f4
cc8311 movaps xmm0, [rsp + 0x90]
cc8319 cmpleps xmm0, xmm10
cc831e movmskps eax, xmm0
cc8321 cmp eax, 0xf
cc8324 jne 0x142cc83f4
cc832a movaps xmm0, [rsp + 0x1d0]
cc8332 cmpleps xmm0, xmm10
cc8337 movmskps eax, xmm0
cc833a cmp eax, 0xf
cc833d jne 0x142cc83f4
cc8343 movaps xmm1, [rip + 0x3a29d6]   ; [0x14306ad20] = 1.0 splat
cc834a movaps xmm0, xmm7
cc834d addps xmm0, xmm8
cc8351 mov d[rdx + 0x140], 2
cc835b divps xmm1, xmm0
cc835e movaps xmm0, xmm1
cc8361 mulps xmm1, xmm7
cc8364 mulps xmm0, xmm8
cc8368 movups [rdx + 0xd0], xmm1
cc836f movups xmm1, [rdx + 0xb0]
cc8376 movups [rdx + 0x30], xmm0
cc837a movups xmm0, [rdx + 0xa0]
cc8381 movups [rdx + 0x50], xmm0
cc8385 movups xmm0, [rdx + 0xc0]
cc838c movups [rdx + 0x60], xmm1
cc8390 movups xmm1, [rdx + 0xd0]
cc8397 movups [rdx + 0x70], xmm0
cc839b movups xmm0, [rdx + 0xe0]
cc83a2 movups [rdx + 0x80], xmm1
cc83a9 movaps xmm1, xmm2
cc83ac shufps xmm1, xmm2, 0xc9
cc83b0 mulps xmm2, [rsp + 0x110]
cc83b8 mulps xmm1, [rsp + 0x100]
cc83c0 movups [rdx + 0x90], xmm0
cc83c7 subps xmm2, xmm1
cc83ca shufps xmm2, xmm2, 0xc9
cc83ce movaps xmm0, xmm2
cc83d1 shufps xmm0, xmm2, 0xc9
cc83d5 mulps xmm2, [rsp + 0x110]
cc83dd mulps xmm0, [rsp + 0x100]
cc83e5 subps xmm2, xmm0
cc83e8 shufps xmm2, xmm2, 0xc9
cc83ec movups [rcx], xmm2
cc83ef jmp 0x142cc8d29
cc83f4 movaps xmm7, [rsp]
cc83f8 movaps xmm0, xmm10
cc83fc cmpltps xmm0, xmm1
cc8400 movmskps eax, xmm0
cc8403 cmp eax, 0xf
cc8406 jne 0x142cc8504
cc840c movaps xmm0, xmm10
cc8410 cmpltps xmm0, xmm9
cc8415 movmskps eax, xmm0
cc8418 cmp eax, 0xf
cc841b jne 0x142cc8504
cc8421 movaps xmm0, [rsp + 0x30]
cc8426 cmpleps xmm0, xmm10
cc842b movmskps eax, xmm0
cc842e cmp eax, 0xf
cc8431 jne 0x142cc8504
cc8437 movaps xmm0, xmm7
cc843a cmpleps xmm0, xmm10
cc843f movmskps eax, xmm0
cc8442 cmp eax, 0xf
cc8445 jne 0x142cc8504
cc844b movaps xmm3, [rsp + 0x70]
cc8450 movaps xmm0, xmm9
cc8454 addps xmm0, xmm1
cc8457 movaps xmm2, xmm15
cc845b movaps xmm1, [rip + 0x3a28be]   ; [0x14306ad20] = 1.0 splat
cc8462 mulps xmm2, xmm3
cc8465 mov d[rdx + 0x140], 2
cc846f divps xmm1, xmm0
cc8472 movaps xmm0, xmm1
cc8475 mulps xmm1, xmm9
cc8479 mulps xmm0, [rsp + 0x140]
cc8481 movups [rdx + 0x120], xmm1
cc8488 movups xmm1, [rdx + 0x100]
cc848f movups [rdx + 0x30], xmm0
cc8493 movups xmm0, [rdx + 0xf0]
cc849a movups [rdx + 0x50], xmm0
cc849e movups xmm0, [rdx + 0x110]
cc84a5 movups [rdx + 0x60], xmm1
cc84a9 movups xmm1, [rdx + 0x120]
cc84b0 movups [rdx + 0x70], xmm0
cc84b4 movups xmm0, [rdx + 0x130]
cc84bb movups [rdx + 0x80], xmm1
cc84c2 movups [rdx + 0x90], xmm0
cc84c9 movaps xmm1, xmm3
cc84cc shufps xmm1, xmm3, 0xc9
cc84d0 mulps xmm1, [rsp + 0xf0]
cc84d8 subps xmm2, xmm1
cc84db shufps xmm2, xmm2, 0xc9
cc84df mulps xmm15, xmm2
cc84e3 movaps xmm0, xmm2
cc84e6 shufps xmm0, xmm2, 0xc9
cc84ea mulps xmm0, [rsp + 0xf0]
cc84f2 subps xmm15, xmm0
cc84f6 shufps xmm15, xmm15, 0xc9
cc84fb movups [rcx], xmm15
cc84ff jmp 0x142cc8d29
cc8504 movaps xmm5, [rsp + 0x150]
cc850c movaps xmm0, xmm10
cc8510 movaps xmm1, [rsp + 0x40]
cc8515 cmpltps xmm0, xmm5
cc8519 movmskps eax, xmm0
cc851c cmp eax, 0xf
cc851f jne 0x142cc861c
cc8525 movaps xmm2, [rsp + 0x160]
cc852d movaps xmm0, xmm10
cc8531 cmpltps xmm0, xmm2
cc8535 movmskps eax, xmm0
cc8538 cmp eax, 0xf
cc853b jne 0x142cc861c
cc8541 movaps xmm0, xmm1
cc8544 cmpleps xmm0, xmm10
cc8549 movmskps eax, xmm0
cc854c cmp eax, 0xf
cc854f jne 0x142cc861c
cc8555 movaps xmm0, [rsp + 0x1b0]
cc855d cmpleps xmm0, xmm10
cc8562 movmskps eax, xmm0
cc8565 cmp eax, 0xf
cc8568 jne 0x142cc861c
cc856e movaps xmm1, [rip + 0x3a27ab]   ; [0x14306ad20] = 1.0 splat
cc8575 movaps xmm0, xmm2
cc8578 movaps xmm3, [rsp + 0x50]
cc857d addps xmm0, xmm5
cc8580 mov d[rdx + 0x140], 2
cc858a divps xmm1, xmm0
cc858d movaps xmm0, xmm1
cc8590 mulps xmm1, xmm2
cc8593 mulps xmm0, xmm5
cc8596 movaps xmm2, xmm13
cc859a mulps xmm2, xmm3
cc859d movups [rdx + 0xd0], xmm1
cc85a4 movups xmm1, [rdx + 0xb0]
cc85ab movups [rdx + 0x80], xmm0
cc85b2 movups xmm0, [rdx + 0xa0]
cc85b9 movups [rdx], xmm0
cc85bc movups xmm0, [rdx + 0xc0]
cc85c3 movups [rdx + 0x10], xmm1
cc85c7 movups xmm1, [rdx + 0xd0]
cc85ce movups [rdx + 0x20], xmm0
cc85d2 movups xmm0, [rdx + 0xe0]
cc85d9 movups [rdx + 0x30], xmm1
cc85dd movups [rdx + 0x40], xmm0
cc85e1 movaps xmm1, xmm3
cc85e4 shufps xmm1, xmm3, 0xc9
cc85e8 mulps xmm1, [rsp + 0x1c0]
cc85f0 subps xmm2, xmm1
cc85f3 shufps xmm2, xmm2, 0xc9
cc85f7 mulps xmm13, xmm2
cc85fb movaps xmm0, xmm2
cc85fe shufps xmm0, xmm2, 0xc9
cc8602 mulps xmm0, [rsp + 0x1c0]
cc860a subps xmm13, xmm0
cc860e shufps xmm13, xmm13, 0xc9
cc8613 movups [rcx], xmm13
cc8617 jmp 0x142cc8d29
cc861c movaps xmm5, [rsp + 0x170]
cc8624 movaps xmm0, xmm10
cc8628 movaps xmm8, [rsp + 0x10]
cc862e movaps xmm9, [rsp + 0xb0]
cc8637 cmpltps xmm0, xmm5
cc863b movmskps eax, xmm0
cc863e cmp eax, 0xf
cc8641 jne 0x142cc8747
cc8647 movaps xmm2, [rsp + 0x180]
cc864f movaps xmm0, xmm10
cc8653 cmpltps xmm0, xmm2
cc8657 movmskps eax, xmm0
cc865a cmp eax, 0xf
cc865d jne 0x142cc8747
cc8663 movaps xmm0, xmm8
cc8667 cmpleps xmm0, xmm10
cc866c movmskps eax, xmm0
cc866f cmp eax, 0xf
cc8672 jne 0x142cc8747
cc8678 movaps xmm0, xmm9
cc867c cmpleps xmm0, xmm10
cc8681 movmskps eax, xmm0
cc8684 cmp eax, 0xf
cc8687 jne 0x142cc8747
cc868d movaps xmm1, [rip + 0x3a268c]   ; [0x14306ad20] = 1.0 splat
cc8694 addps xmm11, xmm4
cc8698 movaps xmm0, xmm2
cc869b mov d[rdx + 0x140], 2
cc86a5 addps xmm0, xmm5
cc86a8 divps xmm1, xmm0
cc86ab movaps xmm0, xmm1
cc86ae mulps xmm1, xmm2
cc86b1 mulps xmm0, xmm5
cc86b4 movups [rdx + 0x120], xmm1
cc86bb movups xmm1, [rdx + 0x100]
cc86c2 movups [rdx + 0x80], xmm0
cc86c9 movups xmm0, [rdx + 0xf0]
cc86d0 movups [rdx], xmm0
cc86d3 movups xmm0, [rdx + 0x110]
cc86da movups [rdx + 0x10], xmm1
cc86de movups xmm1, [rdx + 0x120]
cc86e5 movups [rdx + 0x20], xmm0
cc86e9 movups xmm0, [rdx + 0x130]
cc86f0 movups [rdx + 0x30], xmm1
cc86f4 movups [rdx + 0x40], xmm0
cc86f8 movaps xmm0, xmm11
cc86fc shufps xmm0, xmm11, 0xc9
cc8701 mulps xmm11, [rsp + 0x220]
cc870a mulps xmm0, [rsp + 0x210]
cc8712 subps xmm11, xmm0
cc8716 shufps xmm11, xmm11, 0xc9
cc871b movaps xmm0, xmm11
cc871f shufps xmm0, xmm11, 0xc9
cc8724 mulps xmm11, [rsp + 0x220]
cc872d mulps xmm0, [rsp + 0x210]
cc8735 subps xmm11, xmm0
cc8739 shufps xmm11, xmm11, 0xc9
cc873e movups [rcx], xmm11
cc8742 jmp 0x142cc8d29
cc8747 movaps xmm15, [rsp + 0x190]
cc8750 movaps xmm0, xmm10
cc8754 movaps xmm5, [rsp + 0x20]
cc8759 movaps xmm4, [rsp + 0x80]
cc8761 cmpltps xmm0, xmm15
cc8766 movmskps eax, xmm0
cc8769 cmp eax, 0xf
cc876c jne 0x142cc88a1
cc8772 movaps xmm2, [rsp + 0x1a0]
cc877a movaps xmm0, xmm10
cc877e cmpltps xmm0, xmm2
cc8782 movmskps eax, xmm0
cc8785 cmp eax, 0xf
cc8788 jne 0x142cc88a1
cc878e movaps xmm0, xmm5
cc8791 cmpleps xmm0, xmm10
cc8796 movmskps eax, xmm0
cc8799 cmp eax, 0xf
cc879c jne 0x142cc88a1
cc87a2 movaps xmm0, xmm4
cc87a5 cmpleps xmm0, xmm10
cc87aa movmskps eax, xmm0
cc87ad cmp eax, 0xf
cc87b0 jne 0x142cc88a1
cc87b6 movaps xmm1, [rip + 0x3a2563]   ; [0x14306ad20] = 1.0 splat
cc87bd addps xmm11, xmm6
cc87c1 movaps xmm0, xmm2
cc87c4 mov d[rdx + 0x140], 2
cc87ce addps xmm0, xmm15
cc87d2 divps xmm1, xmm0
cc87d5 movaps xmm0, xmm1
cc87d8 mulps xmm1, xmm2
cc87db mulps xmm0, xmm15
cc87df movaps xmm2, xmm14
cc87e3 shufps xmm2, xmm14, 0xc9
cc87e8 movups [rdx + 0x120], xmm1
cc87ef movups [rdx + 0xd0], xmm0
cc87f6 movups xmm0, [rdx + 0xa0]
cc87fd movups xmm1, [rdx + 0xb0]
cc8804 movups [rdx], xmm0
cc8807 movups xmm0, [rdx + 0xc0]
cc880e movups [rdx + 0x10], xmm1
cc8812 movups xmm1, [rdx + 0xd0]
cc8819 movups [rdx + 0x20], xmm0
cc881d movups xmm0, [rdx + 0xe0]
cc8824 movups [rdx + 0x30], xmm1
cc8828 movups xmm1, [rdx + 0x100]
cc882f movups [rdx + 0x40], xmm0
cc8833 movups xmm0, [rdx + 0xf0]
cc883a movups [rdx + 0x50], xmm0
cc883e movups xmm0, [rdx + 0x110]
cc8845 movups [rdx + 0x60], xmm1
cc8849 movups xmm1, [rdx + 0x120]
cc8850 movups [rdx + 0x70], xmm0
cc8854 movups xmm0, [rdx + 0x130]
cc885b movups [rdx + 0x80], xmm1
cc8862 movups [rdx + 0x90], xmm0
cc8869 movaps xmm0, xmm11
cc886d movaps xmm1, xmm2
cc8870 mulps xmm1, xmm11
cc8874 shufps xmm0, xmm11, 0xc9
cc8879 mulps xmm0, xmm14
cc887d subps xmm1, xmm0
cc8880 shufps xmm1, xmm1, 0xc9
cc8884 movaps xmm0, xmm1
cc8887 shufps xmm0, xmm1, 0xc9
cc888b mulps xmm1, xmm2
cc888e mulps xmm0, xmm14
cc8892 subps xmm1, xmm0
cc8895 shufps xmm1, xmm1, 0xc9
cc8899 movups [rcx], xmm1
cc889c jmp 0x142cc8d29
cc88a1 movaps xmm15, [rsp + 0x60]
cc88a7 movaps xmm0, xmm15
cc88ab cmpleps xmm0, xmm10
cc88b0 movmskps eax, xmm0
cc88b3 cmp eax, 0xf
cc88b6 jne 0x142cc89e6
cc88bc movaps xmm0, xmm10
cc88c0 cmpltps xmm0, xmm4
cc88c4 movmskps eax, xmm0
cc88c7 cmp eax, 0xf
cc88ca jne 0x142cc89e6
cc88d0 movaps xmm6, [rsp + 0x1b0]
cc88d8 movaps xmm0, xmm10
cc88dc cmpltps xmm0, xmm6
cc88e0 movmskps eax, xmm0
cc88e3 cmp eax, 0xf
cc88e6 jne 0x142cc89e6
cc88ec movaps xmm0, xmm10
cc88f0 cmpltps xmm0, xmm9
cc88f5 movmskps eax, xmm0
cc88f8 cmp eax, 0xf
cc88fb jne 0x142cc89e6
cc8901 movaps xmm2, [rip + 0x3a2418]   ; [0x14306ad20] = 1.0 splat
cc8908 movaps xmm0, xmm6
cc890b addps xmm0, xmm4
cc890e mulps xmm13, xmm14
cc8912 addps xmm0, xmm9
cc8916 divps xmm2, xmm0
cc8919 movaps xmm0, xmm2
cc891c movaps xmm1, xmm2
cc891f mulps xmm0, xmm4
cc8922 movaps xmm4, xmm14
cc8926 mulps xmm1, xmm6
cc8929 shufps xmm4, xmm14, 0xc9
cc892e mulps xmm4, [rsp + 0x1c0]
cc8936 movups [rdx + 0x120], xmm1
cc893d movups xmm1, [rdx + 0x100]
cc8944 movups [rdx + 0x80], xmm0
cc894b subps xmm4, xmm13
cc894f movups xmm0, [rdx + 0xf0]
cc8956 mulps xmm2, xmm9
cc895a movups [rdx], xmm0
cc895d movups xmm0, [rdx + 0x110]
cc8964 movups [rdx + 0x10], xmm1
cc8968 movups xmm1, [rdx + 0x120]
cc896f movups [rdx + 0x20], xmm0
cc8973 movups xmm0, [rdx + 0x130]
cc897a shufps xmm4, xmm4, 0xc9
cc897e movaps xmm3, xmm4
cc8981 movups [rdx + 0xd0], xmm2
cc8988 mulps xmm3, [rsp + 0x230]
cc8990 movups [rdx + 0x30], xmm1
cc8994 movups [rdx + 0x40], xmm0
cc8998 movaps xmm1, xmm3
cc899b mov d[rdx + 0x140], 3
cc89a5 movaps xmm2, [rip + 0x2bc054]   ; [0x142f84a00] = +0
cc89ac shufps xmm1, xmm3, 0x99
cc89b0 addss xmm3, xmm1
cc89b4 movaps xmm0, xmm1
cc89b7 shufps xmm0, xmm1, 0x55
cc89bb addss xmm3, xmm0
cc89bf movaps xmm0, xmm4
cc89c2 xorps xmm0, xmm12
cc89c6 shufps xmm3, xmm3, 0
cc89ca xorps xmm3, xmm12
cc89ce cmpltps xmm2, xmm3
cc89d2 movaps xmm1, xmm2
cc89d5 andps xmm2, xmm4
cc89d8 andnps xmm1, xmm0
cc89db orps xmm1, xmm2
cc89de movups [rcx], xmm1
cc89e1 jmp 0x142cc8d29
cc89e6 movaps xmm9, [rsp + 0x240]
cc89ef movaps xmm0, xmm9
cc89f3 cmpleps xmm0, xmm10
cc89f8 movmskps eax, xmm0
cc89fb cmp eax, 0xf
cc89fe jne 0x142cc8aeb
cc8a04 movaps xmm0, xmm10
cc8a08 cmpltps xmm0, xmm5
cc8a0c movmskps eax, xmm0
cc8a0f cmp eax, 0xf
cc8a12 jne 0x142cc8aeb
cc8a18 movaps xmm4, [rsp + 0x30]
cc8a1d movaps xmm0, xmm10
cc8a21 cmpltps xmm0, xmm4
cc8a25 movmskps eax, xmm0
cc8a28 cmp eax, 0xf
cc8a2b jne 0x142cc8aeb
cc8a31 movaps xmm6, [rsp + 0x1d0]
cc8a39 movaps xmm0, xmm10
cc8a3d cmpltps xmm0, xmm6
cc8a41 movmskps eax, xmm0
cc8a44 cmp eax, 0xf
cc8a47 jne 0x142cc8aeb
cc8a4d movaps xmm2, [rip + 0x3a22cc]   ; [0x14306ad20] = 1.0 splat
cc8a54 movaps xmm0, xmm4
cc8a57 addps xmm0, xmm5
cc8a5a addps xmm0, xmm6
cc8a5d divps xmm2, xmm0
cc8a60 movaps xmm0, xmm2
cc8a63 movaps xmm1, xmm2
cc8a66 mulps xmm1, xmm4
cc8a69 movaps xmm4, xmm14
cc8a6d mulps xmm0, xmm5
cc8a70 shufps xmm4, xmm14, 0xc9
cc8a75 mulps xmm4, [rsp + 0x100]
cc8a7d movups [rdx + 0x30], xmm0
cc8a81 mulps xmm2, xmm6
cc8a84 movups [rdx + 0xd0], xmm1
cc8a8b movups [rdx + 0x120], xmm2
cc8a92 movups xmm0, [rdx + 0xf0]
cc8a99 movups xmm1, [rdx + 0x100]
cc8aa0 movups [rdx + 0x50], xmm0
cc8aa4 movups xmm0, [rdx + 0x110]
cc8aab movups [rdx + 0x60], xmm1
cc8aaf movups [rdx + 0x70], xmm0
cc8ab3 movups xmm0, [rdx + 0x130]
cc8aba movups [rdx + 0x80], xmm2
cc8ac1 movups [rdx + 0x90], xmm0
cc8ac8 movaps xmm0, [rsp + 0x110]
cc8ad0 mulps xmm0, xmm14
cc8ad4 subps xmm4, xmm0
cc8ad7 shufps xmm4, xmm4, 0xc9
cc8adb movaps xmm3, xmm4
cc8ade mulps xmm3, [rsp + 0x250]
cc8ae6 jmp 0x142cc8998
cc8aeb movaps xmm6, [rsp + 0x260]
cc8af3 movaps xmm0, xmm6
cc8af6 cmpleps xmm0, xmm10
cc8afb movmskps eax, xmm0
cc8afe cmp eax, 0xf
cc8b01 jne 0x142cc8be8
cc8b07 movaps xmm0, xmm10
cc8b0b cmpltps xmm0, xmm8
cc8b10 movmskps eax, xmm0
cc8b13 cmp eax, 0xf
cc8b16 jne 0x142cc8be8
cc8b1c movaps xmm4, [rsp + 0x1e0]
cc8b24 movaps xmm0, xmm10
cc8b28 cmpltps xmm0, xmm4
cc8b2c movmskps eax, xmm0
cc8b2f cmp eax, 0xf
cc8b32 jne 0x142cc8be8
cc8b38 movaps xmm0, xmm10
cc8b3c cmpltps xmm0, xmm7
cc8b40 movmskps eax, xmm0
cc8b43 cmp eax, 0xf
cc8b46 jne 0x142cc8be8
cc8b4c movaps xmm2, [rip + 0x3a21cd]   ; [0x14306ad20] = 1.0 splat
cc8b53 addps xmm3, xmm11
cc8b57 movaps xmm0, xmm4
cc8b5a addps xmm0, xmm8
cc8b5e addps xmm0, xmm7
cc8b61 divps xmm2, xmm0
cc8b64 movaps xmm0, xmm2
cc8b67 movaps xmm1, xmm2
cc8b6a mulps xmm1, xmm4
cc8b6d movaps xmm4, [rsp + 0x270]
cc8b75 subps xmm4, [rsp + 0x280]
cc8b7d mulps xmm0, xmm8
cc8b81 movups [rdx + 0x120], xmm1
cc8b88 movups xmm1, [rdx + 0x100]
cc8b8f movups [rdx + 0x30], xmm0
cc8b93 movups xmm0, [rdx + 0xf0]
cc8b9a mulps xmm2, xmm7
cc8b9d movups [rdx + 0xa0], xmm0
cc8ba4 movups xmm0, [rdx + 0x110]
cc8bab movups [rdx + 0xb0], xmm1
cc8bb2 movups xmm1, [rdx + 0x120]
cc8bb9 movups [rdx + 0xc0], xmm0
cc8bc0 movups xmm0, [rdx + 0x130]
cc8bc7 shufps xmm4, xmm4, 0xc9
cc8bcb movups [rdx + 0xd0], xmm1
cc8bd2 movups [rdx + 0xe0], xmm0
cc8bd9 movups [rdx + 0x80], xmm2
cc8be0 mulps xmm3, xmm4
cc8be3 jmp 0x142cc8998
cc8be8 movaps xmm3, [rsp + 0x290]
cc8bf0 movaps xmm0, xmm3
cc8bf3 cmpleps xmm0, xmm10
cc8bf8 movmskps eax, xmm0
cc8bfb cmp eax, 0xf
cc8bfe jne 0x142cc8cb9
cc8c04 movaps xmm0, xmm10
cc8c08 cmpltps xmm0, xmm1
cc8c0c movmskps eax, xmm0
cc8c0f cmp eax, 0xf
cc8c12 jne 0x142cc8cb9
cc8c18 movaps xmm5, [rsp + 0x90]
cc8c20 movaps xmm0, xmm10
cc8c24 cmpltps xmm0, xmm5
cc8c28 movmskps eax, xmm0
cc8c2b cmp eax, 0xf
cc8c2e jne 0x142cc8cb9
cc8c34 movaps xmm4, [rsp + 0xa0]
cc8c3c movaps xmm0, xmm10
cc8c40 cmpltps xmm0, xmm4
cc8c44 movmskps eax, xmm0
cc8c47 cmp eax, 0xf
cc8c4a jne 0x142cc8cb9
cc8c4c movaps xmm2, [rip + 0x3a20cd]   ; [0x14306ad20] = 1.0 splat
cc8c53 movaps xmm0, xmm5
cc8c56 addps xmm0, xmm1
cc8c59 mov d[rdx + 0x140], 3
cc8c63 addps xmm0, xmm4
cc8c66 divps xmm2, xmm0
cc8c69 movaps xmm0, xmm2
cc8c6c mulps xmm0, xmm1
cc8c6f movaps xmm1, xmm2
cc8c72 mulps xmm1, xmm5
cc8c75 mulps xmm2, xmm4
cc8c78 movups [rdx + 0x30], xmm0
cc8c7c movaps xmm0, xmm12
cc8c80 xorps xmm12, [rsp + 0x2a0]
cc8c89 xorps xmm0, xmm3
cc8c8c movups [rdx + 0x80], xmm1
cc8c93 movups [rdx + 0xd0], xmm2
cc8c9a movaps xmm1, [rip + 0x2bbd5f]   ; [0x142f84a00] = +0
cc8ca1 cmpltps xmm1, xmm0
cc8ca5 movaps xmm0, xmm1
cc8ca8 andps xmm1, [rsp + 0x2a0]
cc8cb0 andnps xmm0, xmm12
cc8cb4 orps xmm0, xmm1
cc8cb7 jmp 0x142cc8d26
cc8cb9 movaps xmm1, xmm9
cc8cbd addps xmm1, xmm15
cc8cc1 addps xmm1, xmm6
cc8cc4 addps xmm1, xmm3
cc8cc7 movaps xmm0, xmm1
cc8cca cmpleps xmm0, xmm10
cc8ccf movmskps eax, xmm0
cc8cd2 cmp eax, 0xf
cc8cd5 jne 0x142cc8cdb
cc8cd7 xor al, al
cc8cd9 jmp 0x142cc8d2b
cc8cdb movaps xmm2, [rip + 0x3a203e]   ; [0x14306ad20] = 1.0 splat
cc8ce2 divps xmm2, xmm1
cc8ce5 mov d[rdx + 0x140], 4
cc8cef movaps xmm0, xmm2
cc8cf2 movaps xmm1, xmm2
cc8cf5 mulps xmm0, xmm15
cc8cf9 mulps xmm1, xmm9
cc8cfd movups [rdx + 0x30], xmm0
cc8d01 movaps xmm0, xmm2
cc8d04 mulps xmm0, xmm6
cc8d07 mulps xmm2, xmm3
cc8d0a movups [rdx + 0x80], xmm1
cc8d11 movups [rdx + 0xd0], xmm0
cc8d18 movups [rdx + 0x120], xmm2
cc8d1f movaps xmm0, [rip + 0x2bbcda]   ; [0x142f84a00] = +0
cc8d26 movups [rcx], xmm0
cc8d29 mov al, 1
cc8d2b lea r11, [rsp + 0x358]
cc8d33 movaps xmm6, [r11 - 0x18]
cc8d38 movaps xmm7, [r11 - 0x28]
cc8d3d movaps xmm8, [r11 - 0x38]
cc8d42 movaps xmm9, [r11 - 0x48]
cc8d47 movaps xmm10, [r11 - 0x58]
cc8d4c movaps xmm11, [r11 - 0x68]
cc8d51 movaps xmm12, [r11 - 0x78]
cc8d56 movaps xmm13, [r11 - 0x88]
cc8d5e movaps xmm14, [r11 - 0x98]
cc8d66 movaps xmm15, [r11 - 0xa8]
cc8d6e mov rsp, r11
