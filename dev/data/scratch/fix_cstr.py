import re

p = "crates/ow-casc/src/inflate.rs"
s = open(p, encoding="utf-8").read()

pat = re.compile(r'b"([^"\n]*)\\0"\.as_ptr\(\)')
s, n = pat.subn(lambda m: 'c"' + m.group(1) + '".as_ptr() as *const u8', s)
print("c-string replacements:", n)

s = s.replace("    let mut mask: u32 = used - 1;", "    let mask: u32 = used - 1;")
s = s.replace("    let mut out = left;\n    let mut ret = Z_OK;", "    let out = left;\n    let mut ret = Z_OK;")

open(p, "w", encoding="utf-8", newline="").write(s)
print("written")
