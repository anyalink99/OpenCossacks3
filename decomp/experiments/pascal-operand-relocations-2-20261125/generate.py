"""Freeze the second operand selection and compose it onto the .reloc chunk row."""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import compose as c


def main():
    project = c.ROOT / 'decomp/recovered/project.json'
    manifest = json.loads(project.read_bytes())
    ledger = json.loads((c.ROOT / 'recovery/accepted.json').read_bytes())
    native = (c.ROOT / 'decomp/game/cossacks.exe').read_bytes()
    ops = c.operands()
    old = {row[0] for row in json.loads((c.ROOT / c.OPS / 'selection.json').read_bytes())}
    rows = [row for row in ops.generate(manifest, ledger, native) if row[0] not in old]
    chunk, = [r for r in manifest['chunks'] if r['source'] == c.OLD_ASM]
    require_prior = c.row_hash(chunk)
    rec = c.ROOT / 'decomp/recovered'
    text = (rec / c.OLD_ASM).read_bytes().decode('ascii').replace('\r\n', '\n')
    # Candidate data words from a physical inventory of the tree (see verify.py / README).
    data_rows = sorted(json.loads(Path(sys.argv[1]).read_bytes()))
    data_rows = [r for r in data_rows if r[0] not in {row[0] for row in rows}]
    # Optional: absolute fixup sites of the installed C layers (c_layers.py), [output, site].
    c_rows = sorted(json.loads(Path(sys.argv[2]).read_bytes())) if len(sys.argv) > 2 else []
    taken = {row[0] for row in rows} | {row[0] for row in data_rows}
    c_rows = [r for r in c_rows if r[0] not in taken]
    new = c.compose(text, chunk['file_offset'], rows, data_rows + c_rows).encode('ascii')
    (rec / c.NEW_ASM).write_bytes(new)
    proof = ops.source_fields(manifest, ledger, rows)
    proof.update(module=c.MODULE, prior_row_sha256=require_prior, old_source_sha256=chunk['source_sha256'],
                 new_source_sha256=c.digest(new), chunk_file_offset=chunk['file_offset'])
    (c.ROOT / c.BASE / 'selection.json').write_bytes(ops.encoded(rows))
    (c.ROOT / c.BASE / 'data-selection.json').write_bytes(ops.encoded(data_rows))
    proof.update(data_words=len(data_rows), data_selection_sha256=c.digest(ops.encoded(data_rows)))
    (c.ROOT / c.BASE / 'c-selection.json').write_bytes(ops.encoded(c_rows))
    proof.update(c_words=len(c_rows), c_selection_sha256=c.digest(ops.encoded(c_rows)))
    (c.ROOT / c.BASE / 'proof.json').write_bytes((json.dumps(proof, indent=1, sort_keys=True) + '\n').encode())
    chunk.update(source=c.NEW_ASM, source_sha256=c.digest(new))
    chunk[c.TAG] = c.MODULE
    project.write_bytes(json.dumps(manifest, ensure_ascii=False, indent=2).encode('utf-8') + b'\n')
    print(len(rows), 'code words', proof['functions'], 'functions;', len(data_rows), 'data words;', len(c_rows), 'C words;', (len(rows)+len(data_rows)+len(c_rows))*2, 'bytes')


if __name__ == '__main__':
    main()
