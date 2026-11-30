"""Minimal MSVC RTTI type-name demangler for `.?AV/?AU/?AT/?AW4<qname>`.

Grammar exercised by all 79 RTTI names in module_offline.bin:

  name     := '.?A' kind qname            kind: V=class U=struct T=union W4=enum
  qname    := { comp '@' }* ['@']         components left-to-right, outermost LAST
  comp     := ident | '?$' ident '@' arglist
  arglist  := { type }* ['@']
  type     := 'V'|'U'|'T'|'W4' qname
            | 'P' ['E'|'6'] ['A'|'B'] type        pointer (__ptr64 / const pointee)
            | 'A'|'B' type                        reference / const reference
            | 'H' 'I' 'J' 'K' 'M' 'N' 'D' 'C' 'E' 'F' 'G' 'X'  primitives
            | '_N' '_J' '_K'                      bool, __int64, unsigned __int64
            | '$0' digits '@'                     literal integer template argument

Two ambiguities are resolved by construction, not by guessing:
  * a template argument list may or may not be closed by an extra '@' before the
    enclosing qname terminator; the parser only requires that the whole mangled
    string is consumed exactly.
  * literal digits are decoded base-16 with 'A'..'P' == 0..15 (MSVC convention).
    That alphabet is taken from the ABI, it cannot be verified inside this image,
    so numbers are reported as decoded and the mangled spelling is always kept
    alongside in the inventory.

Failure -> DemangleError; the caller keeps the mangled spelling verbatim.
"""
class DemangleError(Exception):
    pass

KIND = {"V": "class", "U": "struct", "T": "union", "W": "enum"}
PRIM = {"H": "int", "I": "unsigned int", "J": "long", "K": "unsigned long",
        "M": "float", "N": "double", "D": "char", "C": "signed char",
        "E": "unsigned char", "F": "short", "G": "unsigned short",
        "X": "void", "_N": "bool", "_J": "__int64", "_K": "unsigned __int64"}
HEXD = "0123456789ABCDEFGHIJKLMNOP"


class Parser:
    def __init__(self, s):
        self.s = s
        self.i = 0

    def peek(self):
        return self.s[self.i] if self.i < len(self.s) else ""

    def qname(self):
        comps = []
        while self.i < len(self.s):
            c = self.s[self.i]
            if c == "@":
                self.i += 1
                break
            comps.append(self.template() if c == "?" else self.ident())
        if not comps:
            raise DemangleError("empty qualified name at %d" % self.i)
        return "::".join(reversed(comps))

    def ident(self):
        j = self.s.find("@", self.i)
        if j <= self.i:
            raise DemangleError("bad identifier at %d" % self.i)
        name = self.s[self.i:j]
        self.i = j + 1
        return name

    def template(self):
        if not self.s.startswith("?$", self.i):
            raise DemangleError("expected '?$' at %d" % self.i)
        self.i += 2
        fn = self.ident()
        args = []
        while self.i < len(self.s):
            if self.s[self.i] == "@":
                self.i += 1
                break
            args.append(self.type())
        return "%s<%s>" % (fn, ", ".join(args))

    def type(self):
        c = self.peek()
        if not c:
            raise DemangleError("eof in type")
        if c in "VUT":
            self.i += 1
            return self.qname()
        if c == "W":
            self.i += 1
            if self.peek() == "4":
                self.i += 1
            return "enum " + self.qname()
        if c == "P":
            self.i += 1
            const = False
            if self.peek() in ("E", "6"):
                self.i += 1
            if self.peek() == "B":
                const = True
                self.i += 1
            elif self.peek() == "A":
                self.i += 1
            inner = self.type()
            return "const %s *" % inner if const else "%s *" % inner
        if c in "AB":
            self.i += 1
            inner = self.type()
            return "const %s &" % inner if c == "B" else "%s &" % inner
        if c == "$":
            self.i += 1
            if self.peek() == "0":
                self.i += 1
            j = self.s.find("@", self.i)
            if j < 0:
                raise DemangleError("unterminated literal at %d" % self.i)
            tok = self.s[self.i:j]
            self.i = j + 1
            if not tok or any(ch not in HEXD for ch in tok):
                raise DemangleError("literal %r not decodable" % tok)
            val = 0
            for ch in tok:
                val = val * 16 + (int(ch) if ch in "0123456789" else ord(ch) - 65)
            return str(val)
        two = self.s[self.i:self.i + 2]
        if two in PRIM:
            self.i += 2
            return PRIM[two]
        if c in PRIM and c not in "_":
            self.i += 1
            return PRIM[c]
        raise DemangleError("unknown type code %r at %d" % (c, self.i))


def demangle(mangled):
    """Return (demangled, kind). Raises DemangleError if not fully understood."""
    if not mangled.startswith(".?A") or len(mangled) < 5:
        raise DemangleError("missing .?A prefix")
    kind_c = mangled[3]
    if kind_c not in KIND:
        raise DemangleError("unknown type kind %r" % kind_c)
    p = Parser(mangled)
    p.i = 4
    if kind_c == "W" and p.peek() == "4":
        p.i += 1
    name = p.qname()
    if p.i != len(mangled):
        raise DemangleError("trailing text %r" % mangled[p.i:])
    return name, KIND[kind_c]
