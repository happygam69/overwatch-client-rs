# 0x142cc7740 4-simplex reduction: decoded region table

Scratch (gitignored). Source: `dev/data/notes/s4_compact.asm`, decoded with
`dev/data/notes/trace_s4c.py` (per-block register trace; output
`dev/data/notes/s4_blocks.txt`). Function extent `0x142cc7740..0x142cc8d72`
(`0x1632` bytes, 1231 instructions). Callers: `0x142cc9b28` (inside the GJK
`0x142cc9460`, simplex count 4) and `0x142cc6d21`.

Contract: `(out: &mut Quad /* rcx */, s: &mut Simplex /* rdx */) -> bool`.
`Simplex` = 4 records of `0x50` bytes + `i32 count` at `0x140`; record layout
`+0x00 dw`, `+0x10 p`, `+0x20 w`, `+0x30 bary`, `+0x40 index[2]`, `+0x48 pad`.
The caller negates `out` to get the reduced direction.

Constants: `0x142f84a00` = 0.0 splat, `0x142f817a0` = 0x80000000 sign mask,
`0x14306ad20` = 1.0 splat.

## Orientation fix-up (0x142cc77f3)

`orient = dot3(rot3(rot3(c-a)*(b-a) - rot3(b-a)*(c-a)), a-d)`  (that inner
`rot3(...)` is `cross3(c-a, b-a)`). If `orient < 0` on all four lanes, swap
records 1 and 2 (whole records) before reading the four `dw` values.

## Terms (computed once, after the swap)

Vertices `a=v0.dw`, `b=v1.dw`, `c=v2.dw`, `d=v3.dw`.
Edges `ba=b-a`, `ca=c-a`, `da=d-a`, `cb=c-b`, `db=d-b`, `dc=d-c`.

Twelve signed dots, each a `dot3` splat; `nd_*` are the sign-mask-negated form:

| name | expression | name | expression |
|---|---|---|---|
| nd_ba_a | `-dot3(ba,a)` | d_ba_b | `dot3(ba,b)` |
| nd_ca_a | `-dot3(ca,a)` | d_ca_c | `dot3(ca,c)` |
| nd_da_a | `-dot3(da,a)` | d_da_d | `dot3(da,d)` |
| nd_cb_b | `-dot3(cb,b)` | d_cb_c | `dot3(cb,c)` |
| nd_db_b | `-dot3(db,b)` | d_db_d | `dot3(db,d)` |
| nd_dc_c | `-dot3(dc,c)` | d_dc_d | `dot3(dc,d)` |

Four face normals, `RC(u,v) = rot3(rot3(u)*v - rot3(v)*u)`:

| name | expression |
|---|---|
| N_bcd | `RC(cb, db)` |
| N_acd | `RC(da, ca)` |
| N_abd | `RC(ba, da)` |
| N_abc | `RC(ca, ba)` (also the prologue's `[rsp+0x2a0]`) |

Face weight terms (three per face, each `dot3(RC(x,y), N)`):

| face | terms |
|---|---|
| bcd | `t_bc=dot3(RC(b,c),N_bcd)`, `t_cd=dot3(RC(c,d),N_bcd)`, `t_db=dot3(RC(d,b),N_bcd)` |
| acd | `t_ad=dot3(RC(a,d),N_acd)`, `t_dc=dot3(RC(d,c),N_acd)`, `t_ca=dot3(RC(c,a),N_acd)` |
| abd | `t_ab=dot3(RC(a,b),N_abd)`, `t_bd=dot3(RC(b,d),N_abd)`, `t_da=dot3(RC(d,a),N_abd)` |
| abc | `t_ac=dot3(RC(a,c),N_abc)`, `t_cb=dot3(RC(c,b),N_abc)`, `t_ba=dot3(RC(b,a),N_abc)` |

Face plane tests (the "sum" term, in the client's add order):

| face | sum | test |
|---|---|---|
| bcd | `(c+b)+d` | `dot3(sum,N_bcd) <= 0` |
| acd | `(c+a)+d` | `dot3(sum,N_acd) <= 0` |
| abd | `(d+a)+b` | `dot3(sum,N_abd) <= 0` |
| abc | `(b+a)+c` | `dot3(sum,N_abc) <= 0` |

Edge plane tests (`<= 0` on the second-level triple product):

| edge | test 1 | test 2 |
|---|---|---|
| ab | `dot3(RC(b,a), RC(ca,ba))` | `dot3(RC(a,b), RC(ba,da))` |
| ac | `dot3(RC(a,c), RC(ca,ba))` | `dot3(RC(c,a), RC(da,ca))` |
| ad | `dot3(RC(a,d), RC(da,ca))` | `dot3(RC(d,a), RC(ba,da))` |
| bc | `dot3(RC(c,b), RC(ca,ba))` | `dot3(RC(b,c), RC(cb,db))` |
| bd | `dot3(RC(b,d), RC(ba,da))` | `dot3(RC(d,b), RC(cb,db))` |
| cd | `dot3(RC(d,c), RC(da,ca))` | `dot3(RC(c,d), RC(cb,db))` |

## Region chain (address order; first match wins)

1. `0x142cc7fdd` vertex a: `nd_ba_a<=0 && nd_ca_a<=0 && nd_da_a<=0`;
   `v0.bary=1`, count 1, out `-a`.
2. `0x142cc8044` vertex b: `d_ba_b<=0 && nd_cb_b<=0 && nd_db_b<=0`;
   `v1.bary=1`, `v0=v1`, count 1, out `-b`.
3. `0x142cc80da` vertex c: `d_ca_c<=0 && d_cb_c<=0 && nd_dc_c<=0`;
   `v2.bary=1`, `v0=v2`, count 1, out `-c`.
4. `0x142cc817b` vertex d: `d_da_d<=0 && d_db_d<=0 && d_dc_d<=0`;
   `v3.bary=1`, `v0=v3`, count 1, out `-d`.
5. `0x142cc8215` edge ab: `0<d_ba_b && 0<nd_ba_a &&` both ab plane tests;
   `inv=1/(nd_ba_a + d_ba_b)`, `v1.bary=inv*nd_ba_a`, `v0.bary=inv*d_ba_b`,
   count 2, out `R(t*R(u) - R(t)*u)` with `t=R(S*R(u) - R(S)*u)`, `S=b+a`, `u=ba`.
6. `0x142cc82ec` edge ac: `0<d_ca_c && 0<nd_ca_a &&` ac plane tests;
   `inv=1/(nd_ca_a + d_ca_c)`, `v2.bary=inv*nd_ca_a`, `v0.bary=inv*d_ca_c`,
   `v1=v2`, count 2, out as (5) with `S=c+a`, `u=ca`.
7. `0x142cc83fc` edge ad: `0<d_da_d && 0<nd_da_a &&` ad plane tests;
   `inv=1/(nd_da_a + d_da_d)`, `v3.bary=inv*nd_da_a`, `v0.bary=inv*d_da_d`,
   `v1=v3`, count 2, out `RC(u, RC(u, S))`, `S=d+a`, `u=da`.
8. `0x142cc8515` edge bc: `0<d_cb_c && 0<nd_cb_b &&` bc plane tests;
   `inv=1/(nd_cb_b + d_cb_c)`, `v2.bary=inv*nd_cb_b`, `v1.bary=inv*d_cb_c`,
   `v0=v2`, count 2, out `RC(u, RC(u, S))`, `S=c+b`, `u=cb`.
9. `0x142cc8637` edge bd: `0<d_db_d && 0<nd_db_b &&` bd plane tests;
   `inv=1/(nd_db_b + d_db_d)`, `v3.bary=inv*nd_db_b`, `v1.bary=inv*d_db_d`,
   `v0=v3`, count 2, out as (5) with `S=d+b`, `u=db`.
10. `0x142cc8761` edge cd: `0<d_dc_d && 0<nd_dc_c &&` cd plane tests;
    `inv=1/(nd_dc_c + d_dc_d)`, `v3.bary=inv*nd_dc_c`, `v2.bary=inv*d_dc_d`,
    `v0=v2`, `v1=v3`, count 2, out `R(N*R(u) - R(N)*u)` with `N=RC(u,S)`,
    `S=d+c`, `u=dc`.
11. `0x142cc88ab` face bcd: `dot3((c+b)+d,N_bcd)<=0 && 0<t_cd && 0<t_bc && 0<t_db`;
    `inv=1/((t_bc + t_cd) + t_db)`, `v3.bary=inv*t_bc`, `v1.bary=inv*t_cd`,
    `v2.bary=inv*t_db`, `v0=v3`, count 3;
    out = `if 0 < -dot3(sum,N_bcd) { N_bcd } else { -N_bcd }`.
12. `0x142cc89f3` face acd: `dot3((c+a)+d,N_acd)<=0 && 0<t_dc && 0<t_ad && 0<t_ca`;
    `inv=1/((t_ad + t_dc) + t_ca)`, `v0.bary=inv*t_dc`, `v2.bary=inv*t_ad`,
    `v3.bary=inv*t_ca`, `v1=v3`, count 3; out = select on `N_acd`.
13. `0x142cc8af6` face abd: `dot3((d+a)+b,N_abd)<=0 && 0<t_bd && 0<t_ab && 0<t_da`;
    `inv=1/((t_ab + t_bd) + t_da)`, `v3.bary=inv*t_ab`, `v0.bary=inv*t_bd`,
    `v2=v3`, `v1.bary=inv*t_da`, count 3; out = select on `N_abd`.
14. `0x142cc8bf3` face abc: `dot3((b+a)+c,N_abc)<=0 && 0<t_cb && 0<t_ac && 0<t_ba`;
    `inv=1/((t_ac + t_cb) + t_ba)`, `v0.bary=inv*t_cb`, `v1.bary=inv*t_ac`,
    `v2.bary=inv*t_ba`, count 3; out = select on `N_abc`.
    Then a fifth test: if NOT `0 < -dot3((b+a)+c, N_abc)` fall into 15.
15. `0x142cc8cb9` interior: `t1=dot3((c+a)+d,N_acd)`,
    `t2=dot3((c+b)+d,N_bcd)`, `t3=dot3((d+a)+b,N_abd)`,
    `t4=dot3((b+a)+c,N_abc)`; `sum=((t1+t2)+t3)+t4`;
    if `sum <= 0` on all lanes -> return false (count untouched);
    `inv=1/sum`, `v0.bary=inv*t2`, `v1.bary=inv*t1`, `v2.bary=inv*t3`,
    `v3.bary=inv*t4`, count 4, out = 0.

Every dot is `(x*x' + y*y') + z*z'` splatted (`dot3`). Every test needs all four
lanes (`cmp eax, 0xf`), so a NaN lane fails the test.

Witness shapes used, verbatim per edge:
- (5)(6)(9): `t = R(S*R(u) - R(S)*u)`, `out = R(t*R(u) - R(t)*u)`.
- (7)(8): `out = RC(u, RC(u, S))`.
- (10): `out = R(RC(u,S)*R(u) - R(RC(u,S))*u)`.
