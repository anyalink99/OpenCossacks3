"""Version 1 bounds of BASM bodies (built-in assembler in Pascal units, source since 2026-11-28, PROGRESS.md): the
frozen regex-62 walk with the btr bounds edits, the assembler's instruction set, string instructions and tail jumps
admitted.

Hand-written Delphi assembler (the RTL's asm branches, FastMM/FastCode, GLScene vector code) uses instructions the
Pascal code generator never emits: MMX/SSE/SSE2/3DNow data moves and arithmetic, string instructions with rep
prefixes, locked read-modify-write, bit scans and rotates, cpuid/rdtsc, flag/register block pushes and a few x87
control instructions; it also ends routines with a direct tail `jmp` into another routine. This module loads the
frozen source (SHA-256 checked), applies exactly the edits of d7_btr_bounds and:

* adds that instruction set to EXTRA. None of them transfers control except `loop`/`jecxz`, which are ordinary
  conditional jumps and are walked as such; their memory operands are ordinary address fields of the byte proof;
* treats string instructions (movs/stos/lods/scas/cmps, any rep prefix) like the already admitted `rep movsd`: their
  implicit es:[edi] is the flat data segment, not an FS/GS reference; an explicit FS or GS prefix stays refused;
* admits a direct `jmp` to a target outside the body (a tail call). Its rel32 is an ordinary branch field that the
  strict proof binds to the same native routine like the target of a `call`; address_link.closed_cfg already treats
  external direct branches as explicit native dependencies.

The profile is `d7-basm-bounds-v1`. Every other requirement and the byte proof are the frozen code; only the bounds
step uses it, installed rows replay as ordinary bodies.
"""
import hashlib
import types

import d7_btr_bounds as BTR

PROFILE = 'd7-basm-bounds-v1'
ERRORS = ('regex62_opcode', 'regex62_external_jump', 'regex62_unregistered_segment')
SOURCE, SOURCE_SHA256 = BTR.SOURCE, BTR.SOURCE_SHA256
_STRING = ('movsb', 'movsw', 'movsd', 'stosb', 'stosw', 'stosd', 'lodsb', 'lodsw', 'lodsd',
           'scasb', 'scasw', 'scasd', 'cmpsb', 'cmpsw', 'cmpsd')
_PLAIN = (
    'movq', 'movd', 'movss', 'movdqa', 'movdqu', 'movaps', 'movups', 'movapd', 'movupd', 'movntdq', 'movntps', 'movnti',
    'movntq', 'lddqu', 'movhps', 'movlps', 'movhlps', 'movlhps', 'punpckhdq', 'punpckldq', 'punpcklbw', 'punpckhbw',
    'punpcklwd', 'punpckhwd', 'punpcklqdq', 'punpckhqdq', 'packuswb', 'packsswb', 'packssdw', 'pcmpeqb', 'pcmpeqw',
    'pcmpeqd', 'pcmpgtb', 'pcmpgtw', 'pcmpgtd', 'pmovmskb', 'pshufd', 'pshuflw', 'pshufhw', 'pshufw', 'paddb', 'paddw',
    'paddd', 'paddq', 'psubb', 'psubw', 'psubd', 'psubq', 'pand', 'pandn', 'por', 'pxor', 'psllq', 'psrlq', 'psllw',
    'psrlw', 'pslld', 'psrld', 'psraw', 'psrad', 'pmullw', 'pmulhw', 'pmaddwd', 'andps', 'andnps', 'orps', 'xorps',
    'addps', 'subps', 'mulps', 'divps', 'sqrtps', 'maxps', 'minps', 'addss', 'subss', 'mulss', 'divss', 'sqrtss',
    'shufps', 'unpcklps', 'unpckhps', 'cvtsi2ss', 'cvttss2si', 'cvtss2sd', 'cvtsd2ss', 'cvtsi2sd', 'cvttsd2si',
    'comiss', 'ucomiss', 'pfmul', 'pfadd', 'pfsub', 'pfsubr', 'pfacc', 'pfrsqrt', 'pfrsqit1', 'pfrcp', 'pfrcpit1',
    'pfrcpit2', 'pfmax', 'pfmin', 'pfcmpeq', 'pfcmpge', 'pfcmpgt', 'pi2fd', 'pf2id', 'pswapd', 'pmulhrw', 'femms',
    'emms', 'prefetch', 'prefetchw', 'prefetchnta', 'prefetcht0', 'prefetcht1', 'prefetcht2', 'sfence', 'lfence',
    'mfence', 'cmpxchg', 'xadd', 'bsf', 'bsr', 'bswap', 'rol', 'ror', 'rcl', 'rcr', 'shld', 'shrd', 'cpuid', 'rdtsc',
    'pushal', 'popal', 'pushfd', 'popfd', 'cld', 'std', 'clc', 'stc', 'fnclex', 'fninit', 'fbstp', 'fbld', 'fclex',
    'finit', 'fldenv', 'fnstenv', 'fstenv', 'frstor', 'fnsave', 'loop', 'jecxz')
_LOCKED = tuple('lock ' + m for m in ('cmpxchg', 'inc', 'dec', 'xadd', 'add', 'sub', 'or', 'and', 'xchg'))
_REP = tuple(p + ' ' + m for p in ('rep', 'repe', 'repne') for m in _STRING)
BASM = frozenset(_STRING + _PLAIN + _LOCKED + _REP)
EDITS = tuple((o, n.replace("'d7-large-body-btr-bounds-v1'", repr(PROFILE))) for o, n in BTR.EDITS[:-1]) + (
    (BTR.EDITS[-1][0], "EXTRA = frozenset({'bt', 'bts', 'cmc', 'btr'}) | BASM_EXTRA"),
    ("        copy = (q.mnemonic, bytes(q.bytes)) in [('movsd', b'\\xa5'), ('rep movsd', b'\\xf3\\xa5'), ('movsb', b'\\xa4')]\n",
     "        copy = (q.mnemonic, bytes(q.bytes)) in [('movsd', b'\\xa5'), ('rep movsd', b'\\xf3\\xa5'), ('movsb', b'\\xa4')] or "
     "(q.mnemonic.split()[-1] in BASM_STRING and not set(bytes(q.bytes)[:4]) & {0x64, 0x65})\n"),
    ("                elif jump: require(q.mnemonic == 'jmp' and at in handlers and target == handler, 'external_jump')\n",
     "                elif jump: require(q.mnemonic == 'jmp' and (at not in handlers or target == handler), 'external_jump')\n"))


def _load():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'frozen regex-62 source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_basm_bounds_impl')
    module.__file__ = str(SOURCE)
    module.BASM_EXTRA, module.BASM_STRING = BASM, frozenset(_STRING)
    exec(compile(text, str(SOURCE) + ' [basm bounds]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = None


def bounded(pe, start, upper, handler):
    global _impl
    if _impl is None:
        _impl = _load()
    return _impl.bounded(pe, start, upper, handler)
