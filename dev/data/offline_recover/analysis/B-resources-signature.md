# B — resources and Authenticode signature of the recovered image

Target: `E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin`
(PE32+ x86-64, image base `0x140000000`), read with `00-artifact-facts.md` in
hand. All RVAs below are current-image RVAs (`file offset == RVA` in the flat
file); absolute address = `0x140000000 + RVA`.

Every claim is tagged **[observed]** (read directly from bytes) or
**[inferred]** (concluded from a pattern). Nothing was written outside
`analysis/`.

**Headline correction to the brief (Part 4).** The certificate-table directory
entry (index 4) holds `0x3ea1400` / `0x28d0`, but in PE semantics that entry is a
**file offset in the on-disk file**, not an RVA. In `module_offline.bin` the
bytes at `0x3ea1400` are 10,448 **zeros**: that RVA lands inside `.data`'s BSS
tail (`.data` raw ends at RVA `0x3b79600`, virtual ends at `0x450a3bc`), and the
flat file is exactly `SizeOfImage` = `0x4838000` bytes long, so the certificate
blob — which lives *outside* all sections, at the end of the original file — was
never carried into it. **[observed]**

The genuine signature bytes do exist, at file offset `0x3ea1400` of the sibling
normal-layout file `Overwatch_clean.exe` (65,682,640 bytes, sha256
`e02f89fd1df5512b329498780db9f99164f6bb676ea9ecdf1feffa74d63e5037`). Part 4
is therefore measured there, and the flat file is checked against it.

---

## Part 1 — `.rsrc` inventory

Resource directory: RVA `0x477c000`, size `0xd0b0` (53,424 bytes), inside
`.rsrc` (RVA `0x477c000`, VirtualSize `0xd0b0`). The section is accounted for to
the byte: directory structures occupy `0x477c000..0x477c2e0` (736 bytes), the
13 payloads run `0x477c2e0..0x47890ae`, and 2 trailing pad bytes end the
section. **[observed]**

Root directory `@0x477c000`: Characteristics `0`, TimeDateStamp `0`,
MajorVersion/MinorVersion `0.0`, 0 named entries, **4 ID entries** — no named
(custom string) resource types at all. **[observed]**

| type id | type | type dir RVA |
|---|---|---|
| 3 | `RT_ICON` | `0x477c030` |
| 14 | `RT_GROUP_ICON` | `0x477c088` |
| 16 | `RT_VERSION` | `0x477c0a8` |
| 24 | `RT_MANIFEST` | `0x477c0c0` |

Name-level directories: RT_ICON ids 1..9 at `0x477c0d8` (stride `0x18`),
RT_GROUP_ICON 101/102 at `0x477c1b0`/`0x477c1c8`, RT_VERSION 1 at `0x477c1e0`,
RT_MANIFEST 1 at `0x477c1f8`. Every entry is language **1033** (en-US), every
data entry has CodePage `0` (meaning "use the type's default"; for
RT_VERSION/RT_MANIFEST the payload is UTF-16LE / UTF-8 respectively) and
Reserved `0`.

| # | type | name/id | lang | data entry RVA | data RVA | size | sha256 of payload |
|---|---|---|---|---|---|---|---|
| 1 | RT_ICON | 1 | 1033 | 0x477c210 | 0x477c2e0 | 1128 | `d70a11328f0d0007b4f95e765d2a017caca1a7a973e70a0d216a1e0e003dc726` |
| 2 | RT_ICON | 2 | 1033 | 0x477c220 | 0x477c748 | 2440 | `25dea2b6a0b6d429f4d8e0fa175a5ac78353eb0db640e409686cbee82ebb79a1` |
| 3 | RT_ICON | 3 | 1033 | 0x477c230 | 0x477d0d0 | 4264 | `1c3a40556b02f4e0fad2f84fae92064313b0fe68e0ebcc2fc2ff9807c8def8b6` |
| 4 | RT_ICON | 4 | 1033 | 0x477c240 | 0x477e178 | 9640 | `d6efd18a77daf586cf24df0f652a445104e74c7ce9a3177f9dc42cf8d831bbc5` |
| 5 | RT_ICON | 5 | 1033 | 0x477c250 | 0x4780720 | 16241 | `3d97b2b939487140cebfce724e7e7f2f12b98e1a83412beb3007dd6010620576` |
| 6 | RT_ICON | 6 | 1033 | 0x477c260 | 0x47846e8 | 1128 | `730ba349e268337b565c99b8df4d656b082679895181ed2c79b12578dd14971c` |
| 7 | RT_ICON | 7 | 1033 | 0x477c270 | 0x4784b50 | 2440 | `a6c5b6e2318a39cedafae0d84d94c77f8caf79d6c6c90218317f858eb595a8ca` |
| 8 | RT_ICON | 8 | 1033 | 0x477c280 | 0x47854d8 | 4264 | `85ec62d869a1e131cc948774b03e1bbcd7926ae4094dc784b7e11f1de9e1a8b4` |
| 9 | RT_ICON | 9 | 1033 | 0x477c290 | 0x4786580 | 9640 | `f6c4b34552f4ff0057f361dddcd647cda3d1af369768c4aa5e3ca2e2afba4680` |
| 10 | RT_GROUP_ICON | 101 | 1033 | 0x477c2a0 | 0x4784698 | 76 | `1cb12a8609d0bdb0865c96314dd2847522dc5632742bfb2052313b337f68a520` |
| 11 | RT_GROUP_ICON | 102 | 1033 | 0x477c2b0 | 0x4788b28 | 62 | `a507d6322a65055cf33b4c9d0d7e754eda78a7ebcb8640c7fa8015e028f7d455` |
| 12 | RT_VERSION | 1 | 1033 | 0x477c2c0 | 0x4788b68 | 684 | `5929dfaa413b378222674d1d6a418f60e4abae7eab4ce3236ef20f17ecf8c29b` |
| 13 | RT_MANIFEST | 1 | 1033 | 0x477c2d0 | 0x4788e18 | 662 | `f7c9eac732ea81a1b8454ae8b2f518abc7ea203761adaa4c3ea7947e5c4ab02f` |

Counts: **13 data entries**, **4 resource types**, **9 RT_ICON**, **2
RT_GROUP_ICON**, **1 RT_VERSION**, **1 RT_MANIFEST**. **[observed]**

Absent (checked by walking the tree, not assumed): `RT_CURSOR` (1), `RT_BITMAP`
(2), `RT_DIALOG` (5), `RT_STRING` (6), `RT_FONTDIR`/`RT_FONT` (7/8),
`RT_ACCELERATOR` (9), `RT_RCDATA` (10), `RT_MESSAGETABLE` (11), `RT_HTML` (23),
and any string-named (custom) type. There is **no** RT_STRING table, no menu, no
dialog, no version-neutral duplicate. **[observed]**

Gaps between payloads (alignment padding, zero-filled): 7 bytes before
RT_GROUP_ICON/101, 4 before RT_ICON/6, 2 before RT_VERSION/1, 4 before
RT_MANIFEST/1. **[observed]**

The whole `.rsrc` section (`0x477c000..0x47890b0`) is **byte-identical** in
`module_offline.bin` (at that RVA) and in `Overwatch_clean.exe` (at file offset
`0x3de7000`). **[observed]**

---

## Part 2 — VS_VERSIONINFO (RT_VERSION/1 @ RVA `0x4788b68`, 684 bytes)

Nesting: `VS_VERSIONINFO` (`wLength` `0x2ac` = 684, `wValueLength` `0x34` = 52,
`wType` 0 = binary) -> `StringFileInfo` (`0x4788bc4`) -> one string table
`040904b0` (`0x4788be8`) -> `VarFileInfo` (`0x4788dd0`) -> `Translation`
(`0x4788df0`). **[observed]**

### Fixed file info (`VS_FIXEDFILEINFO`, 52 bytes at `0x4788b90`)

| field | raw | decoded |
|---|---|---|
| `dwSignature` | `0xfEEF04BD` | valid `VS_FFI_SIGNATURE` |
| `dwStrucVersion` | `0x00010000` | 1.0 |
| `dwFileVersionMS` / `dwFileVersionLS` | `0x00020019` / `0x00005b88` | **2.25.0.23432** (2.25, build 0, revision 23432) |
| `dwProductVersionMS` / `dwProductVersionLS` | `0x00000000` / `0x00000000` | **0.0.0.0** |
| `dwFileFlagsMask` | `0x0000003f` | all six `VS_FF_*` bits meaningful |
| `dwFileFlags` | `0x00000002` | `VS_FF_PRERELEASE` (`VS_FF_DEBUG` 0x1, `VS_FF_PATCHED` 0x4, `VS_FF_PRIVATEBUILD` 0x8, `VS_FF_INFOINFERRED` 0x10, `VS_FF_SPECIALBUILD` 0x20 all clear) |
| `dwFileOS` | `0x00000000` | `VOS_UNKNOWN` (not `VOS_NT_WINDOWS32` = 0x40004) |
| `dwFileType` | `0x00000001` | `VFT_APP` |
| `dwFileSubtype` | `0x00000000` | 0 — correct for `VFT_APP` |
| `dwFileDateMS` / `dwFileDateLS` | `0x00000000` / `0x00000000` | not set |

### StringFileInfo — table key `040904b0` (lang 0x0409 en-US, code page 0x04b0 = 1200, UTF-16)

Six string entries, in this exact order and with these exact values
(`wValueLength` counts WCHARs including the terminating NUL):

| key | `wLength` | `wValueLength` | value (verbatim) |
|---|---|---|---|
| `CompanyName` | 78 | 23 | `Blizzard Entertainment` |
| `FileDescription` | 84 | 22 | `Overwatch Application` |
| `InternalName` | 60 | 14 | `Overwatch.exe` |
| `LegalCopyright` | 120 | 42 | `Copyright (C) 2026 Blizzard Entertainment` |
| `OriginalFilename` | 68 | 14 | `Overwatch.exe` |
| `ProductName` | 52 | 10 | `Overwatch` |

**Not present** in the string table: `FileVersion`, `ProductVersion`,
`LegalTrademarks`, `Comments`, `PrivateBuild`, `SpecialBuild`,
`Assembly Version`, `BuildNumber`, `BuildVersion`. No second language table, no
further `StringFileInfo`. So Explorer/task-manager shows the *fixed* version
2.25.0.23432, and nothing else. **[observed]**

### VarFileInfo

`Translation` = one `VS_VAR`, `wType` 0, `wValueLength` 4, raw bytes
`00 00 09 04` — two WORDs `0x0000` (neutral) and `0x0409` (en-US). Note the
order actually written: the string-table key is `0409`/`04b0`, but the
`Translation` pair is `0x0000`/`0x0409`, i.e. "neutral, en-US", not
"en-US, Unicode". **[observed]**

Net: the only machine-readable version is fixed-info **2.25.0.23432**, it is
flagged **pre-release**, and the product version is **0.0.0.0**.

---

## Part 3 — named payloads

### RT_MANIFEST/1 @ RVA `0x4788e18`, 662 bytes — full text

The payload starts with a UTF-8 BOM (`ef bb bf`) and is one unwrapped line
(single `\n` at the end). Verbatim (`analysis/B-payloads/manifest.xml`, BOM
stripped there):

```xml
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<assembly xmlns="urn:schemas-microsoft-com:asm.v1" manifestVersion="1.0"><trustInfo xmlns="urn:schemas-microsoft-com:asm.v3"><security><requestedPrivileges><requestedExecutionLevel level="asInvoker" uiAccess="false"></requestedExecutionLevel></requestedPrivileges></security></trustInfo><application xmlns="urn:schemas-microsoft-com:asm.v3"><windowsSettings><dpiAware xmlns="http://schemas.microsoft.com/SMI/2005/WindowsSettings">true</dpiAware><dpiAwareness xmlns="http://schemas.microsoft.com/SMI/2016/WindowsSettings">PerMonitorV2,PerMonitor</dpiAwareness></windowsSettings></application></assembly>
```

Decoded facts **[observed]**:

| element | value |
|---|---|
| `requestedExecutionLevel/@level` | `asInvoker` — no elevation requested |
| `requestedExecutionLevel/@uiAccess` | `false` |
| `dpiAware` (2005 WindowsSettings) | `true` |
| `dpiAwareness` (2016 WindowsSettings) | `PerMonitorV2,PerMonitor` (V2 preferred, V1 fallback) |
| `assemblyIdentity` (name/version/processorArchitecture) | **absent** |
| `<compatibility>` section / `supportedOS` GUIDs | **absent** — no Win10/11 `{8e0f7a12-bfb3-4fe8-b9a5-48fd50a15a9a}` or any other GUID |
| side-by-side dependencies (`<dependency>`, `<dependentAssembly>`) | **absent** |
| `longPathAware`, `activeCodePage`, `gdiScaling`, `heapType`, `maxversiontested`, `printerDriver`, `autoElevate` | **absent** |
| Blizzard/Battle.net/product-specific or custom elements | **none** |

This is the boilerplate manifest an MSVC build gets from a two-element
`<dpiAwareness>` snippet. It carries **no** product name, no build/channel
string, no association with Overwatch or Battle.net.

### RT_GROUP_ICON/101 @ RVA `0x4784698`, 76 bytes (`GRPICONDIR` + `GRPICONDIRENTRY[]`)

Header: `reserved` = 0, `type` = 1 (icon), `count` = **5**. **[observed]**

| # | width | height | colorCount | planes | bitCount | bytesInRes | icon id |
|---|---|---|---|---|---|---|---|
| 0 | 16 | 16 | 0 | 1 | 32 | 1128 | 1 |
| 1 | 24 | 24 | 0 | 1 | 32 | 2440 | 2 |
| 2 | 32 | 32 | 0 | 1 | 32 | 4264 | 3 |
| 3 | 48 | 48 | 0 | 1 | 32 | 9640 | 4 |
| 4 | 0 (=256) | 0 (=256) | 0 | 1 | 32 | 16241 | 5 |

### RT_GROUP_ICON/102 @ RVA `0x4788b28`, 62 bytes

Header: `reserved` = 0, `type` = 1, `count` = **4**. **[observed]**

| # | width | height | colorCount | planes | bitCount | bytesInRes | icon id |
|---|---|---|---|---|---|---|---|
| 0 | 16 | 16 | 0 | 1 | 32 | 1128 | 6 |
| 1 | 24 | 24 | 0 | 1 | 32 | 2440 | 7 |
| 2 | 32 | 32 | 0 | 1 | 32 | 4264 | 8 |
| 3 | 48 | 48 | 0 | 1 | 32 | 9640 | 9 |

Total icon images in the file: **9** — 5 in group 101, 4 in group 102, no image
shared between groups. Every `bytesInRes` equals the corresponding RT_ICON data
entry's size exactly. **[observed]**

### RT_ICON payload format

Icons 1–4 and 6–9 are raw DIBs (no `BITMAPFILEHEADER`, as RT_ICON requires);
icon 5 is a PNG (Vista-and-later form). All DIB headers are
`BITMAPINFOHEADER` (`biSize` 40), `biPlanes` 1, `biBitCount` 32,
`biCompression` BI_RGB (0), `biSizeImage` 0, `biXPelsPerMeter`/`biYPelsPerMeter`
0, `biClrUsed`/`biClrImportant` 0; `biHeight` is the doubled height (colour
plane + 1-bit AND mask). **[observed]**

| id | data RVA | size | form | logical w x h | bpp | pixel bytes | AND-mask bytes | 40+pixels+mask |
|---|---|---|---|---|---|---|---|---|
| 1 | 0x477c2e0 | 1128 | DIB | 16x16 | 32 | 1024 | 64 | 1128 OK |
| 2 | 0x477c748 | 2440 | DIB | 24x24 | 32 | 2304 | 96 | 2440 OK |
| 3 | 0x477d0d0 | 4264 | DIB | 32x32 | 32 | 4096 | 128 | 4264 OK |
| 4 | 0x477e178 | 9640 | DIB | 48x48 | 32 | 9216 | 384 | 9640 OK |
| 5 | 0x4780720 | 16241 | PNG | 256x256 | 8-bit RGBA (colour type 6) | 16241 | n/a | — |
| 6 | 0x47846e8 | 1128 | DIB | 16x16 | 32 | 1024 | 64 | 1128 OK |
| 7 | 0x4784b50 | 2440 | DIB | 24x24 | 32 | 2304 | 96 | 2440 OK |
| 8 | 0x47854d8 | 4264 | DIB | 32x32 | 32 | 4096 | 128 | 4264 OK |
| 9 | 0x4786580 | 9640 | DIB | 48x48 | 32 | 9216 | 384 | 9640 OK |

Alpha is a real 8-bit channel (79 distinct alpha values in icon 4), not just
0/255 — a proper gradient/antialiased icon set. **[observed]**

### What the two icon families actually show (observed by rendering them)

* **Group 101 (icons 1–5) — the main programme icon:** the Overwatch 2 mark.
  Dark navy disc `#333e48`, white ring and white "W" glyph, orange arc `#ed6516`
  across the top, small registered-trademark glyph. Rendered from RT_ICON/5
  (the 256x256 PNG) it is unambiguous; icon 4's palette is `#ffffff` x1021,
  `#333e48` x642, `#ed6516` x144 of 2304 px.
* **Group 102 (icons 6–9) — a second, different icon:** a cartoon mascot (white
  face, pale head, green lower body, purple accents) — palette `#ffffff` x1083,
  `#f0d5a8` x490, `#8bd454` x229, `#fe55ae` x23 of 2304 px. It is **not** the
  Overwatch mark and shares no pixels with group 101 (all 256 px of the 16x16
  pair differ). Which window/taskbar role it serves is **not** deducible from
  the resources themselves.

Renders written for inspection: `analysis/B-payloads/icon5_256.png` (verbatim
payload) plus `icon4_48.png`, `icon9_48.png`, `icon1_16.png` (DIBs re-encoded as
PNG only to be viewable — the raw bytes are kept unmodified in
`analysis/B-payloads/rsrc/`).

### RT_STRING / other text resources

Nothing to decode: the image contains no `RT_STRING` table, no
`RT_MESSAGETABLE`, no `RT_RCDATA`, no dialog or menu resource. The manifest is
the only text payload besides VERSIONINFO. **[observed]**

---

## Part 4 — Authenticode

### 4.1 Where the signature actually is

| location | bytes at offset/RVA `0x3ea1400` | verdict |
|---|---|---|
| `module_offline.bin` (RVA-flat) | `00000000 00000000 ...` (10,448 zeros) | **no signature bytes here** |
| `Overwatch_clean.exe` (normal layout, *file offset* `0x3ea1400`) | `d0 28 00 00 00 02 02 00 30 82 28 bf 06 09 2a 86 ...` | the real `WIN_CERTIFICATE` |

Why the flat file has nothing there: RVA `0x3ea1400` falls inside `.data`'s BSS
tail (`00-artifact-facts.md` §3: `.data` raw data ends at RVA `0x3b79600`,
virtual end `0x450a3bc`), and the flat file stops exactly at `SizeOfImage`
(`0x4838000`), so the post-image certificate blob was never copied in.
`Overwatch_clean.exe` is 65,682,640 bytes `= 0x3ea1400 + 0x28d0` exactly — the
certificate table is the last thing in that file, with no overlay. **[observed]**

### 4.2 `WIN_CERTIFICATE` header (read from `Overwatch_clean.exe`)

| field | value |
|---|---|
| `dwLength` | `0x28d0` = 10,448 |
| `wRevision` | `0x0200` = `WIN_CERT_REVISION_2_0` |
| `wCertificateType` | `0x0002` = `WIN_CERT_TYPE_PKCS_SIGNED_DATA` |
| alignment | 10448 mod 8 = 0, so no padding after the entry |
| DER blob (after the 8-byte header) | 10,440 bytes |

Extracted artefacts: `analysis/B-payloads/win_certificate_table.bin` (the whole
10,448-byte table) and `analysis/B-payloads/authenticode.der` (the 10,440-byte
PKCS#7 blob).

### 4.3 PKCS#7 `SignedData` structure (hand-walked; cross-checked with `openssl asn1parse`)

```
SEQUENCE                                            -- ContentInfo
  OID 1.2.840.113549.1.7.2                          -- pkcs7-signedData
  [0] SEQUENCE                                      -- SignedData
    INTEGER 1                                       -- version
    SET { SEQUENCE { OID 2.16.840.1.101.3.4.2.1, NULL } }     -- digestAlgorithms: sha256 ONLY
    SEQUENCE                                        -- encapContentInfo
      OID 1.3.6.1.4.1.311.2.1.4                     -- SPC_INDIRECT_DATA_OBJID
      [0] SEQUENCE                                  -- SpcIndirectDataContent
        SEQUENCE                                    -- SpcAttributeTypeAndOptionalValue
          OID 1.3.6.1.4.1.311.2.1.15                -- SPC_PE_IMAGE_DATA_OBJID
          SEQUENCE                                  -- SpcPeImageData
            BIT STRING committed=00 (empty)         -- flags: no SPC_PE_IMAGE_DATA bits set
            [0] { [2] { [0] } }                      -- file = SpcLink/file = SpcString/unicode = "" (present but EMPTY)
        SEQUENCE                                    -- DigestInfo
          SEQUENCE { OID 2.16.840.1.101.3.4.2.1, NULL }     -- sha256
          OCTET STRING (32) = 236a2df51cf7a4ec6354f085bee21966bcc2d47c949b4ba567bdf292739cff7d
    [0] SEQUENCE                                    -- certificates (2)
    SET { SEQUENCE                                  -- signerInfos (1)
      INTEGER 1
      SEQUENCE { issuerAndSerialNumber }            -- serial 0B7F0A14843C78184302C686A91294D5
      SEQUENCE { OID 2.16.840.1.101.3.4.2.1, NULL } -- digestAlgorithm sha256
      [0] { 4 signed attributes }                   -- see 4.5
      SEQUENCE { OID 1.2.840.113549.1.1.1, NULL }   -- rsaEncryption
      OCTET STRING (384)                            -- the signature
      [1] { 1 unsigned attribute }                  -- RFC3161 timestamp, see 4.5
    }
```

`DigestInfo` digest = **`236a2df5 1cf7a4ec 6354f085 bee21966 bcc2d47c 949b4ba5
67bdf292 739cff7d`** — the SHA-256 Authenticode PE image hash the signature
covers (see 4.7). **[observed]**

`SPC_SP_OPUS_INFO` (`1.3.6.1.4.1.311.2.1.12`) is present but its value is an
**empty SEQUENCE**: **no program name, no `moreInfo` URL, no publisher link**.
The `SPC_PE_IMAGE_DATA` file link is likewise an empty string. So the signature
carries no product string of its own — the only strings in the certificate
material are the certificate names in 4.4. **[observed]**

### 4.4 Certificates

Outer `SignedData` carries **2** certificates (leaf + issuing intermediate; the
root is not included). The nested RFC3161 token carries **3** (responder + TSA
intermediate + a cross-signed root). DER copies are in `B-payloads/`.

| # | role | subject (exact string) |
|---|---|---|
| outer 0 | code-signing intermediate | `C=US, O=DigiCert, Inc., CN=DigiCert Trusted G4 Code Signing RSA4096 SHA384 2021 CA1` |
| outer 1 | **signer (leaf)** | `jurisdictionC=US, jurisdictionST=Delaware, businessCategory=Private Organization, serialNumber=3876899, C=US, ST=California, L=Irvine, O=Blizzard Entertainment, Inc., CN=Blizzard Entertainment, Inc.` |
| ts 0 | timestamp responder | `C=US, O=DigiCert, Inc., CN=DigiCert SHA256 RSA4096 Timestamp Responder 2026 1` |
| ts 1 | TSA intermediate | `C=US, O=DigiCert, Inc., CN=DigiCert Trusted G4 TimeStamping RSA4096 SHA256 2025 CA1` |
| ts 2 | root (cross-signed copy) | `C=US, O=DigiCert Inc, OU=www.digicert.com, CN=DigiCert Trusted Root G4` |

| # | issuer (exact string) | serial | notBefore | notAfter | key | cert sig alg | sha256 fingerprint |
|---|---|---|---|---|---|---|---|
| outer 0 | `C=US, O=DigiCert Inc, OU=www.digicert.com, CN=DigiCert Trusted Root G4` | `08AD40B260D29C4C9F5ECDA9BD93AED9` | 2021-04-29 00:00:00Z | 2036-04-28 23:59:59Z | RSA 4096, e=65537 | sha384WithRSAEncryption | `46011ede1c147eb2bc731a539b7c047b7ee93e48b9d3c3ba710ce132bbdfac6b` |
| outer 1 | `C=US, O=DigiCert, Inc., CN=DigiCert Trusted G4 Code Signing RSA4096 SHA384 2021 CA1` | `0B7F0A14843C78184302C686A91294D5` | 2026-09-30 00:00:00Z | 2028-01-01 23:59:59Z | RSA 3072, e=65537 | sha256WithRSAEncryption | `9925079a1f314000f9ae53abfb8565218c9ca89ff4996a34230a81ae498577a9` |
| ts 0 | `C=US, O=DigiCert, Inc., CN=DigiCert Trusted G4 TimeStamping RSA4096 SHA256 2025 CA1` | `084FDC334F7E454EDBC30F8FF9921835` | 2026-08-05 00:00:00Z | 2037-11-04 23:59:59Z | RSA 4096 | sha256WithRSAEncryption | `2da09da7f4131f9fe72db6c5e6e9c9656755af043f1ea742cc0d2120e141ebfc` |
| ts 1 | `C=US, O=DigiCert Inc, OU=www.digicert.com, CN=DigiCert Trusted Root G4` | `0DC7AC5705FF21992E4043220C3A4986` | 2025-05-07 00:00:00Z | 2038-01-14 23:59:59Z | RSA 4096 | sha256WithRSAEncryption | `ca0b1554ecd901ea19dcad8749e9f2648c8d6dfcea1add9d2c2109415bb82ccd` |
| ts 2 | `C=US, O=DigiCert Inc, OU=www.digicert.com, CN=DigiCert Assured ID Root CA` | `0E9B188EF9D02DE7EFDB50E20840185A` | 2022-08-01 00:00:00Z | 2031-11-09 23:59:59Z | RSA 4096 | sha384WithRSAEncryption | `33846b545a49c9be4903c60e01713c1bd4e4ef31ea65cd95d69e62794f30b941` |

Extensions observed:

* **outer 1 (the signer)** — KeyUsage critical `Digital Signature`;
  ExtendedKeyUsage `Code Signing`; BasicConstraints `CA:FALSE`;
  certificatePolicies `2.23.140.1.3` (CA/B Forum *EV* code-signing policy) with
  CPS `http://www.digicert.com/CPS`; CRL distribution points
  `http://crl3.digicert.com/DigiCertTrustedG4CodeSigningRSA4096SHA3842021CA1.crl`
  and `http://crl4.digicert.com/...`; AIA `http://ocsp.digicert.com` and
  `http://cacerts.digicert.com/DigiCertTrustedG4CodeSigningRSA4096SHA3842021CA1.crt`;
  SKI `90:5E:C5:94:CB:8D:DC:09:B1:58:3D:F9:B6:6B:3F:95:BF:03:96:E5`;
  AKI `68:37:E0:EB:B6:3B:F8:5F:11:86:FB:FE:61:7B:08:88:65:F4:4E:42`.
* **outer 0 (intermediate)** — BasicConstraints critical `CA:TRUE, pathlen:0`;
  KeyUsage critical `Digital Signature, Certificate Sign, CRL Sign`;
  EKU `Code Signing`; policies `2.23.140.1.3` + `2.23.140.1.4.1`;
  SKI `68:37:E0:EB:B6:3B:F8:5F:11:86:FB:FE:61:7B:08:88:65:F4:4E:42` — equal to
  the leaf's AKI, so the chain is correctly linked.
* **ts 0 (responder)** — KU `Digital Signature`, EKU `Time Stamping`,
  policies `2.23.140.1.4.2` + `2.16.840.1.114412.7.1`.
* **ts 1 / ts 2** — `CA:TRUE` (`pathlen:0` for ts 1), KU `Certificate Sign`,
  `CRL Sign`, EKU `Time Stamping`.

### 4.5 SignerInfo, signed/unsigned attributes, timestamp

Outer SignerInfo: version 1; `issuerAndSerialNumber` with serial
`0B7F0A14843C78184302C686A91294D5` (= the Blizzard leaf); digestAlgorithm
**sha256**; signatureAlgorithm **`rsaEncryption`** (`1.2.840.113549.1.1.1`);
signature 384 bytes (a 3072-bit key). Exactly **four** signed attributes, in order:

| attribute OID | meaning | value |
|---|---|---|
| `1.3.6.1.4.1.311.2.1.12` | `SPC_SP_OPUS_INFO` | empty `SEQUENCE` (no name / URL) |
| `1.2.840.113549.1.9.3` | `contentType` | `1.3.6.1.4.1.311.2.1.4` (spcIndirectData) |
| `1.3.6.1.4.1.311.2.1.11` | `SPC_STATEMENT_TYPE` | `SET { SEQUENCE { OID 1.3.6.1.4.1.311.2.1.21 } }` — 1.3.6.1.4.1.311.2.1.21 is what `openssl` labels **"Microsoft Individual Code Signing"** (`SPC_INDIVIDUAL_SP_KEY_PURPOSE`) |
| `1.2.840.113549.1.9.4` | `messageDigest` | `587d152a21a3bf5234eed89b2b0f9be8b4a2e9de5784e9419b47c85e285a8da5` |

There is **no** `signingTime` attribute in the outer SignerInfo (normal for
Authenticode — the time comes from the timestamp), no `SPC_AGENCY_INFO`
(1.3.6.1.4.1.311.2.1.10), and no `SPC_NESTED_SIGNATURE` (1.3.6.1.4.1.311.2.4.1),
i.e. no dual SHA-1/SHA-256 signing. **[observed]**

Unsigned attributes hold exactly one entry: `1.3.6.1.4.1.311.3.3.1` (Microsoft
RFC3161 timestamp), whose value is a complete nested PKCS#7 `SignedData`
(5,986 bytes → `analysis/B-payloads/timestamp_token.der`). Its `TSTInfo`
(a 102-byte OCTET STRING) decodes to: **[observed]**

| TSTInfo field | value |
|---|---|
| version | 1 |
| policy OID | `1.3.6.1.4.1.311.3.3.1` (Microsoft timestamp policy) |
| messageImprint.hashAlgorithm | sha256 |
| messageImprint.hashedMessage | `23ed5effdb9f1c5e91231a30d05bb7052cd08887d07d04c34c06b3377b07ab9c` |
| serialNumber | `7D5BA631DF41E6455A0F419F6649BD68` |
| **genTime** | **`20261008014101Z` = 2026-10-08 01:41:01 UTC** |
| accuracy / ordering | absent |

The token's own SignerInfo carries `signingTime` `261008014101Z` (the same
second), `signingCertificate` (ESSCertID v1)
`51d9abda034973d84f4266aca48248e6b369c439`, and `signingCertificateV2`
(ESSCertIDv2)
`2da09da7f4131f9fe72db6c5e6e9c9656755af043f1ea742cc0d2120e141ebfc` — the latter
equals **sha256 of ts 0** (recomputed here; matches), so the token correctly
names its own signer certificate.

### 4.6 Verification results (all recomputed in this session)

| check | result |
|---|---|
| `sha256(signature_outer.bin)` vs TSTInfo `messageImprint` | **MATCH** — both `23ed5eff…7b07ab9c`; the timestamp is bound to *this* signature |
| RSA verify of the outer signature over `signedAttrs` (re-tagged `SET`) against the Blizzard leaf public key | **`Verified OK`** |
| RSA verify of the timestamp SignerInfo signature against ts 0's public key | **`Verified OK`** |
| leaf signed by outer 0 (`openssl verify -partial_chain`) | **OK** |
| ts 0 signed by ts 1; ts 1 signed by ts 2 (`-partial_chain`) | **OK**, **OK** |
| ts 2 self-signature | not checkable — the copy included is the *cross-signed* one (issuer `DigiCert Assured ID Root CA`), so `openssl verify` says "unable to get local issuer certificate". Expected, not a defect. |

So the PKCS#7 block is internally consistent and cryptographically genuine: real
DigiCert/Blizzard signature material, not a fabricated blob. **[observed]**

### 4.7 The Authenticode PE image hash — and why it cannot match this file

The signature covers a **file**, not an image. The digest is SHA-256 over, in
this order: headers `0 .. offset-of-CheckSum` (`0x210`); the 4-byte `CheckSum`
field is skipped; `0x214 .. SizeOfHeaders` (`0x400`); then each section's
`SizeOfRawData` bytes at its `PointerToRawData`, sections in ascending
`PointerToRawData` order; then any bytes past the last section, stopping at the
certificate table. (`analysis/B-authhash.py`.)

| file | what the recipe actually reads | SHA-256 produced |
|---|---|---|
| `Overwatch_clean.exe` (faithful normal-layout rebuild) | headers `0..0x210`, skip 4, `0x214..0x400`, then `.text`@`0x400` (0x2f2b400), `.rdata`@`0x2f2b800` (0x919000), `.data`@`0x3844800` (0x333600), `.pdata`@`0x3b77e00` (0x24da00), `_RDATA`@`0x3dc5800` (0x20400), `.rodata`@`0x3de5c00` (0x1400), `.rsrc`@`0x3de7000` (0xd200), `.reloc`@`0x3df4200` (0xad200); no tail — the last section ends exactly at the certificate table | `d0ed61e1832e95a377d051807090a4e55f1ffefd4c5f8e1a29ef933be195e21e` |
| `module_offline.bin` (RVA-flat) | the same numbers taken as offsets **into the flat file**, where they point at unrelated data (`.text`@`0x400` is header padding, `.rdata`@`0x2f2b800` is mid-`.text`, …) — a meaningless digest | `857a5066072dd416a6e34cef30e4b5a758dd199439df96dd74a6bd68b5838210` |
| **digest embedded in the signature** | — | **`236a2df51cf7a4ec6354f085bee21966bcc2d47c949b4ba567bdf292739cff7d`** |

**Neither matches**, and this is not a hashing mistake on my side: the file's
own PE checksum disagrees with its contents in exactly the same direction.

| file | stored `CheckSum` (opt+64) | recomputed PE checksum | verdict |
|---|---|---|---|
| `module_offline.bin` | `0x03ead3e6` | `0x04841844` | mismatch (expected — flat layout, wrong length) |
| `Overwatch_clean.exe` | `0x03ead3e6` | `0x03eb1c61` | **mismatch** |

Both the stored PE checksum and the stored Authenticode digest were computed by
Blizzard over the **original on-disk `Overwatch.exe`**. `Overwatch_clean.exe`
reuses the original header block (`0x0..0x400` is byte-identical to the flat
file's) *and* the original section table (`PointerToRawData`, `SizeOfRawData`),
so the *hashing recipe* and the *layout* are right — the *content* is not. Per
`00-artifact-facts.md`, the sections here come from a decrypted runtime image and
16 bytes at RVA `0x540ff0` are admittedly unknown; one changed byte anywhere in
the headers or sections breaks the digest, so the mismatch is expected and not
repairable from this material.

**What it would validate against instead:** the byte-exact file Blizzard
produced — the original `Overwatch.exe`, whose PE `TimeDateStamp` is
`0x6ac6f464` = **2026-10-08 01:39:48 UTC** and which was timestamped **73
seconds later** at **2026-10-08 01:41:01 UTC**. Nothing in this analysis folder
is that file. The certificate table is in fact the *only* part of the original
file preserved bit-exactly (copied verbatim into `Overwatch_clean.exe`). To make
the hash land on `236a2df5…` you would need the signed image itself — a
re-layout, a decryption, or a one-byte repair all fail by construction.

What still holds: the DER blob is bit-exact from the original file, its RSA
signatures verify up the DigiCert chain, and its timestamp binds
`sha256(signature)` at 2026-10-08T01:41:01Z. So the *provenance* claim
("Blizzard signed a PE image under this certificate, and DigiCert attested that
signature at that instant") is intact even though the *integrity* claim ("these
bytes are that image") fails. **[observed for the measurements; inferred for the
claim that the PE timestamp and the token genTime describe one build event]**

---

## Part 5 — Provenance synthesis

### What the file claims, and how strong each claim is

| claim | source | class | strength |
|---|---|---|---|
| It is `Overwatch.exe` | `RT_VERSION` `InternalName` and `OriginalFilename`; **and** the export directory's module-name field (RVA `0x3840704`) = `Overwatch.exe` | observed | three independent self-declarations, one of them in a place a repackager normally forgets to touch |
| Publisher is `Blizzard Entertainment` | `CompanyName` = `Blizzard Entertainment`; `LegalCopyright` = `Copyright (C) 2026 Blizzard Entertainment` | observed | self-declaration |
| It is an application, not a DLL | `dwFileType` = `VFT_APP` (1); PE `Subsystem` = 2 (GUI) | observed | self-declaration |
| Build = `2.25.0.23432` | `dwFileVersionMS/LS` | observed | self-declaration (see caveats) |
| It is a **pre-release** build | `dwFileFlags` bit `VS_FF_PRERELEASE` with mask `0x3f` | observed | self-declaration |
| Product version `0.0.0.0`, `VOS_UNKNOWN` | fixed file info | observed | self-declaration — typical of a game exe whose "product version" is unused |
| Built by the toolchain at 2026-10-08 01:39:48Z | PE `TimeDateStamp` `0x6ac6f464` | observed | trivially forgeable alone; **corroborated** by the timestamp 73 s later |
| Code-signed by *Blizzard Entertainment, Inc.* (DigiCert EV) and RFC3161-timestamped by DigiCert at 2026-10-08 01:41:01Z | PKCS#7 | observed (signature, chain and ESS binding all verify) | **strong** — but it authenticates *the original file*, not these bytes |
| It presents the Overwatch 2 mark | RT_ICON/5 (256x256) and group 101 | observed | an asset claim, not a code claim |
| Owning entity: Blizzard Entertainment, Inc., Irvine CA, US; Delaware-registered; registration `3876899`; EV policy `2.23.140.1.3` | signer certificate subject | observed | **strongest identity evidence in the file**, again about the original binary |

### What it does *not* claim

* **No channel string anywhere.** No "retail"/"live"/"PTR"/"beta"/"dev"/"xbox"/
  "steam" token in VERSIONINFO, in the manifest, in the resources, or in the
  certificate. The only channel-ish signal is the single `VS_FF_PRERELEASE` flag
  bit **[observed]**, which is *not* proof of a public beta channel — reading it
  as "PTR" would be an invention. Treat "pre-release" as **declared, not proven**.
* The manifest declares no `supportedOS` GUIDs, no `assemblyIdentity`, no
  side-by-side dependencies and nothing product-specific; it neither confirms nor
  denies Overwatch.
* The signature's `SpcSpOpusInfo` is empty, so there is no signed program-name or
  URL string to cross-check "Overwatch" against.
* Two icon families exist (the Overwatch mark, and a cartoon mascot). The
  resources do not say which window uses which; the second is most likely a
  secondary/crash/launcher icon **[inferred]**.

### Shipped game client, or a shim?

**It is not a shim, wrapper, patch stub or repackaging layer.** All observed:

1. `.text` is 49.46 MB of code from RVA `0x1000`, with 2.41 MB of `.pdata`
   unwind info describing that code — a monolithic game executable, not a
   launcher. A shim has neither.
2. The export directory (RVA `0x3840330`, name `Overwatch.exe`, 94 functions /
   76 names, base 1) exports exactly the symbol sets you get when **AMD AGS**,
   **NVIDIA NGX** and the D3D12 SDK are statically linked into the exe:
   `agsInitialize`/`agsDeInitialize`/`agsDriverExtensionsDX11_*`/`DX12_*` (24),
   `NVSDK_NGX_D3D11_*`/`D3D12_*`/`NVSDK_NGX_Parameter_*` (29),
   `NvOptimusEnablement`, `AmdPowerXpressRequestHighPerformance`,
   `D3D12SDKPath`, `D3D12SDKVersion`, `g_pAKPluginList` (Audiokinetic Wwise).
   A wrapper has no reason to re-export vendor SDK internals; a game that links
   them statically has no choice.
3. Both VERSIONINFO and the export module name say `Overwatch.exe`, and the
   256x256 icon is the Overwatch 2 mark.
4. The certificate is a corporate EV code-signing certificate in Blizzard
   Entertainment, Inc.'s name, issued 2026-09-30 and used 2026-10-08 — consistent
   with a build machine signing each nightly/retail build.
5. The single import descriptor is `Overwatch_loader.dll` with one thunk
   (ordinal 1) — **[inferred]** consistent with Blizzard splitting the game
   module from a small loader/anti-tamper host that provides the real entry
   point. Read as "this exe is the payload half", not as "shim": everything else
   (code volume, exports, resources, signature) says the opposite.

### Verdict

**Observed:** a Windows GUI application that self-identifies as `Overwatch` /
`Overwatch.exe`, file version **2.25.0.23432**, flagged `VS_FF_PRERELEASE`,
copyright 2026 `Blizzard Entertainment`, carrying the Overwatch 2 icon,
`TimeDateStamp` 2026-10-08 01:39:48Z, Authenticode-signed by *Blizzard
Entertainment, Inc.* (DigiCert EV code-signing, serial
`0B7F0A14843C78184302C686A91294D5`) and RFC3161-timestamped by DigiCert's
"DigiCert SHA256 RSA4096 Timestamp Responder 2026 1" at 2026-10-08 01:41:01Z.

**Inferred:** this is a genuine Blizzard build of the Overwatch 2 game client at
version 2.25.0.23432, pre-release-flagged, statically linking AMD AGS and NVIDIA
NGX, hosted by `Overwatch_loader.dll`.

**What the resources and signature cannot establish:** that *these bytes* are the
bytes Blizzard signed. They are not — the embedded Authenticode digest
(`236a2df5…`) reproduces from neither file here, `Overwatch_clean.exe` fails its
own stored PE checksum, and 16 bytes at RVA `0x540ff0` are admitted unknown. The
signature and the version block are **authentic attestations about the original
binary**, carried inside a faithful but modified copy. Use them to name the
product, the build and the signer; do not use them to claim byte-level
authenticity of `module_offline.bin`.

---

## Artefacts written (everything under `analysis/`)

| file | contents |
|---|---|
| `B-resources-signature.md` | this report |
| `B-resource-tree.json` | full parsed tree (root/type/name/lang dirs, data entries, RVAs, sizes, per-payload sha256, payload file names) |
| `B-versioninfo.json` | parsed VS_VERSIONINFO node list (offsets, lengths, values, fixed info) |
| `B-payloads/rsrc/*.bin` | the 13 resource payloads, verbatim — hashes in the Part 1 table |
| `B-payloads/manifest.xml` | manifest text, BOM stripped — sha256 `6b8f9cb07e265d4644c30e96eaeb0434f8a95d380e9f03d60ec2eecb0c824845`, 663 B |
| `B-payloads/icon5_256.png` | RT_ICON/5 verbatim (already PNG) — sha256 `3d97b2b9…0620576`, 16241 B |
| `B-payloads/icon4_48.png`, `icon9_48.png`, `icon1_16.png` | DIBs re-encoded as PNG for viewing only — `6f603af4…`, `e97af58d…`, `75686cb1…` |
| `B-payloads/win_certificate_table.bin` | whole 10,448-byte cert table from `Overwatch_clean.exe` — sha256 `1b1f9758d8486260896dae77c09d5fb47b1c5567d40957214656190c806f85c4` |
| `B-payloads/authenticode.der` | the 10,440-byte PKCS#7 blob — sha256 `e8c5a5bdb5d9f17a016d42a79927a0fa522d6ba62d42e82b117dfcd2e58fef23` |
| `B-payloads/timestamp_token.der` | nested RFC3161 token — sha256 `b3a30d20d9ee8b8ce3bd36b88c60621140cebbf9ef165f575a9f029cb44f5a32`, 5986 B |
| `B-payloads/cert_outer_{0,1}.der`, `cert_outer_{0,1}.pem`, `ts_cert_{0,1,2}.pem` | the five certificates — `46011ede…`, `9925079a…`, `1c51443c…`, `9d481507…`, `6a709d32…` |
| `B-payloads/signedattrs_outer.der` / `signedattrs_ts.der` / `signature_outer.bin` / `signature_ts.bin` | the exact byte ranges fed to the RSA verifications — `8dbc3093…`, `7da87497…`, `23ed5eff…` (note: equals the TSA messageImprint), `0db99511…` |
| `B-payloads/asn1parse.txt`, `B-payloads/ts_asn1.txt`, `B-payloads/certs.txt` | `openssl` cross-check dumps |

### Scripts (rerun any number as-is)

```sh
cd E:/overwatch-client-rs/dev/data/offline_recover
python analysis/B-rsrc_walk.py       # raw 3-level resource walk
python analysis/B-rsrc_dump.py       # Part 1 table + B-resource-tree.json
python analysis/B-versioninfo.py     # Part 2 nested VS_VERSIONINFO + B-versioninfo.json
python analysis/B-der.py 6           # generic DER dump of B-payloads/authenticode.der
python analysis/B-authenticode.py    # Part 4 structure walk; extracts certs + timestamp token
python analysis/B-verify-sig.py      # extracts signedAttrs/signature for the RSA checks
python analysis/B-authhash.py        # Part 4.7 Authenticode image hash + messageImprint check
```

### Not tested / open

* **Not tested:** validation of the signature against the signed original — that
  file is not present. "The signature is valid for `Overwatch.exe` 2.25.0.23432"
  is therefore *unproven*; only "the signature block is internally valid" is
  proven.
* **Not tested:** revocation (CRL/OCSP) — no network was used. The URLs are
  recorded above if that check is wanted later.
* **Not tested:** whether `Overwatch_clean.exe`'s `.text` differs from the signed
  original only in the entry-point page; that needs the original file.
* `module_offline.bin` carries **no** signature bytes at all, so any future
  Authenticode work must read `Overwatch_clean.exe` (or its certificate table at
  *file offset* `0x3ea1400`). This corrects the brief's premise for Part 4.

### Cross-check note for the lead

**Applied:** `F0-artifact-forensics.md` §1 now reads `0x4838000`, and `F1` now
records the true file version (`2.25.0.23432`, `VS_FF_PRERELEASE`) and the fact
that the certificate blob is not in the flat artifact.

`analysis/F0-artifact-forensics.md` §1 listed `SizeOfImage` as `0x4837000`. The
header field at `opt+56` reads **`0x4838000`**, and that is the only value
consistent with `.reloc` ending at RVA `0x483718c` rounded up to
`SectionAlignment` `0x1000`, and with the flat file's exact length. F0's number
looks like a round-down typo; my Part 4.1 argument (flat file == `SizeOfImage`,
so the certificate blob was never carried in) depends on the `0x4838000` reading.
Also note F0 §1 repeats `0x3ead3e6` for the checksum field, matching my Part 4.7.
