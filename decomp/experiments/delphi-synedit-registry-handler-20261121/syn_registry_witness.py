"""Validate the TSynPasSyn lexical caller chain and both retained helper bodies."""
from bisect import bisect_right
import re
from address_link import address_fields, decode, prove_body, replay_link, relocation_types
from runtime_slots import call, slot


PREFIX = 'synhighlighterpas.'
ROLE = 'readdelphisetting'
PARENT = 'readdelphisettings'
ROOT = 'tsynpassyn.useusersettings'
CHILDREN = (('readdelphi2or3', 0x8BFD7C, 190, 82), ('readdelphi4ormore', 0x8BFE74, 140, 99))
PARENT_CALLS = (292, 315, 335, 355, 374, 394, 413, 433)



def registry_source_index(batch, path):
    index = batch.source_index(path)
    lines = path.read_text(encoding='latin1').splitlines(keepends=True)
    for name in (ROOT, PARENT, ROLE, *(q[0] for q in CHILDREN)):
        row, = index[1][name]
        ending = re.compile(r'\s*end;\s*\{\s*' + re.escape(name) + r'\s*\}\s*$', re.I)
        end, = (i for i in range(row['first_line'], row['end_line'])
                if ending.fullmatch(lines[i - 1]))
        block = ''.join(lines[row['first_line'] - 1:end]).strip()
        tokens = re.sub(r"'(?:[^'\n]|'')+'", "'literal'", block)
        clean = batch.COMMENT.sub('', tokens)
        declaration, body = batch.declaration_text(clean)
        if declaration != row['declaration']:
            raise ValueError(f'Different registry declaration {name}')
        row.update(end_line=end + 1, body=clean[body:])
    return index


def recover(v, helper, compiler, native, mapped, idr, starts, src, lines, source_owner, source_index,
            body, peer, finally_bound, compiled_runtimes, native_runtimes):
    require = helper.require
    compiled_va, native_va = body['compiled_va'], body['va']
    names = {label: next(iter(mapped[1, PREFIX + label])) for label in (ROOT, PARENT, ROLE, *(q[0] for q in CHILDREN))}
    expected_native = {0x8BFF40, 0x8BFFEC, 0x8C039C, *(x[1] for x in CHILDREN)}
    require(native_va == 0x8BFF40 and names[ROLE] == compiled_va and
            all(idr[PREFIX + f'sub_{a:08x}'] == {a} for a in expected_native), 'Different native registry family extents')
    classes = v.s.class_identity(compiler, native, 'TSynPasSyn')
    roots = names[ROOT], 0x8C039C
    images = compiler, native
    for pe, table, root in zip(images, classes, roots):
        require(relocation_types(pe).get(table + 140) == 3 and slot(pe, table + 140) == root,
                'Different TSynPasSyn virtual UseUserSettings slot')
    parents = names[PARENT], 0x8BFFEC
    for pe, root, parent, target in zip(images, roots, parents, (compiled_va, native_va)):
        require(call(pe, root + 10) == parent and
                all(call(pe, parent + offset) == target for offset in PARENT_CALLS),
                'Different registry setting lexical call chain')
    index = source_index(src)
    root_decl = source_owner(index, lines, PREFIX + ROOT, roots[0], 19)
    parent_decl = source_owner(index, lines, PREFIX + PARENT, parents[0], 794)
    require(parent_decl['parent'] == root_decl['declaration'] and
            body['source']['parent'] == parent_decl['declaration'], 'Different exact nested Pascal declarations')
    receipts = {}
    primary_decl = body['source']['declaration']
    for label, va, size, offset in CHILDREN:
        ca = names[label]
        require([call(pe, at + offset) for pe, at in zip(images, (compiled_va, native_va))] == [ca, va],
                'Different local registry helper call sites')
        typed = source_owner(index, lines, PREFIX + label, ca, size)
        require(typed['parent'] == primary_decl, 'Different local registry helper signature owner')
        code, graph = finally_bound.bounded(compiler, ca, ca + size, compiled_runtimes['finally'])
        raw, native_graph = finally_bound.bounded(native, va, starts[bisect_right(starts, va)], native_runtimes['finally'])
        require(len(code) == len(raw) == size, 'Different complete registry helper size')
        ins = decode(code, ca)
        cf = address_fields(ins, ca, compiler)
        nf = address_fields(decode(raw, va), va, native)
        binds = {}
        witnesses = {}
        for a, b in zip(cf, nf):
            if va <= b.target < va + size:
                continue
            support = peer(a, b)
            if support:
                require(binds.setdefault(a.target, b.target) == b.target, 'Different helper address identity')
                witnesses[a.target] = support
        patches = prove_body(code, ca, compiler, raw, va, native, binds, finally_handlers=(native_runtimes['finally'],))
        proof = dict(schema=1, native_va=va, compiled_va=ca, size=size, compiled_sha256=v.sha(code),
                     native_sha256=v.sha(raw), instruction_sizes=[q.size for q in ins], patches=patches,
                     compiled_finally_handlers=[compiled_runtimes['finally']])
        require(replay_link(code, ca, compiler, va, proof) == raw, 'Different complete registry helper replay')
        receipts[ca, va] = dict(kind='paired_exact_lexical_native_callee', operand=offset + 1,
                                source=typed, graph=graph, native_graph=native_graph, proof=proof, bindings=witnesses)
    owner = dict(kind='paired_VMT_and_lexical_CALL_chain', class_name='TSynPasSyn', vmt_slot=140,
                 vmt=classes, ancestor_roots=roots, ancestor_source=root_decl, ancestor_offset=10,
                 parent_roots=parents, parent_source=parent_decl, parent_offsets=PARENT_CALLS)
    return receipts, owner
