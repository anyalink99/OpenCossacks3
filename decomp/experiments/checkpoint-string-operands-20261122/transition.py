"""Admit the exact additive library-string migration at this checkpoint."""
import importlib.util
from pathlib import Path
from types import FunctionType


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = 'ca8c18683de2e66a1cc7f10915c4c9e55a048c5e'
BEFORE = '6167e30692d72089bd8bcda3f53fbaf440609f611e0dfd04d0a214a2d441b53b'
AFTER = 'a5b7c9e20d16328bab4954569f91032f8a96b1219df37431ffe7374182731ee0'
DATA_KEYS = {'source_strings', 'source_string_proof', 'source_operand_fields', 'source_operand_proof'}

spec = importlib.util.spec_from_file_location('_previous_data_transition', HERE.parent / 'checkpoint-data-20261122/transition.py')
previous = importlib.util.module_from_spec(spec)
spec.loader.exec_module(previous)
digest = previous.digest


def verify_chunks(before, after):
    if digest(before) != BEFORE or digest(after) != AFTER:
        raise ValueError('Unreviewed string producer transition')
    for old, new in zip(before, after, strict=True):
        if ({k: v for k, v in old.items() if k not in DATA_KEYS} !=
                {k: v for k, v in new.items() if k not in DATA_KEYS}):
            raise ValueError('Changed original assembly input or placement')
        if any(field not in new.get('source_strings', ()) for field in old.get('source_strings', ())):
            raise ValueError('Removed a historical source string')


def extend_metadata(original):
    def metadata(old_project, project, old_ledger, ledger):
        if old_project.get('chunks') != project.get('chunks'):
            verify_chunks(old_project['chunks'], project['chunks'])
            old_project = dict(old_project, chunks=project['chunks'])
        return original(old_project, project, old_ledger, ledger)
    return metadata


challenge = FunctionType(previous.challenge.__code__,
                         dict(previous.challenge.__globals__, BASE=BASE, verify_chunks=verify_chunks))
