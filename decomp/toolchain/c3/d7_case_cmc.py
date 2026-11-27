"""Version 1 guarded dense-case tables in bodies with `cmc` (and inline record copies): the record-copy case profile with
`cmc` admitted.

d7_case_record_copy admits the copy encodings in case bodies; a case body that converts a Boolean to a ByteBool
(`cmp b, 1; cmc; sbb eax, eax`) still fails with `case_opcode: cmc`. `cmc` complements the carry flag: no operands, no
memory, no control flow, no relocation. This module loads the SHA-pinned d7_case_link source, applies exactly the
edits of d7_case_record_copy, additionally admits the one-byte `cmc` (F5) beside the copies, and names the profile
`d7-guarded-dense-case-copy-cmc-v1`. Tables, guards, coverage, relocations, the strict proof and the replay are the
accepted code itself.
"""
import hashlib
import types

import d7_case_record_copy as COPY

PROFILE = 'd7-guarded-dense-case-copy-cmc-v1'
SOURCE, SOURCE_SHA256 = COPY.SOURCE, COPY.SOURCE_SHA256
EDITS = ((COPY.EDITS[0][0], COPY.EDITS[0][1].replace("'d7-guarded-dense-case-record-copy-v1'", repr(PROFILE))
          .replace("('movsb',b'\\xa4')])", "('movsb',b'\\xa4'),('cmc',b'\\xf5')])")),
         COPY.EDITS[1])


def _load():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'd7_case_link source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_case_cmc_impl')
    module.__file__ = str(SOURCE)
    exec(compile(text, str(SOURCE) + ' [copy+cmc]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE and ('cmc', b'\xf5') in module.COPY
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
