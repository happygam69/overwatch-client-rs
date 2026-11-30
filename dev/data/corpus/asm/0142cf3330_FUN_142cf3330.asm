; 0x142cf3330..0x142cf3385 linear .pdata disassembly
0000000142cf3330  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf3335  57                   push     rdi
0000000142cf3336  4883ec20             sub      rsp, 0x20
0000000142cf333a  488bf9               mov      rdi, rcx
0000000142cf333d  ba0a000000           mov      edx, 0xa
0000000142cf3342  4883c130             add      rcx, 0x30
0000000142cf3346  e8958cfcff           call     0x142cbbfe0
0000000142cf334b  488d8f80000000       lea      rcx, [rdi + 0x80]
0000000142cf3352  ba04000000           mov      edx, 4
0000000142cf3357  e8848cfcff           call     0x142cbbfe0
0000000142cf335c  488d4f58             lea      rcx, [rdi + 0x58]
0000000142cf3360  ba04000000           mov      edx, 4
0000000142cf3365  e8768cfcff           call     0x142cbbfe0
0000000142cf336a  488d8fa8000000       lea      rcx, [rdi + 0xa8]
0000000142cf3371  ba04000000           mov      edx, 4
0000000142cf3376  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf337b  4883c420             add      rsp, 0x20
0000000142cf337f  5f                   pop      rdi
0000000142cf3380  e95b8cfcff           jmp      0x142cbbfe0
