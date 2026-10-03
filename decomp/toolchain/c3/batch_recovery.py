"""Resumable batch integration, explicit failures, and verified address linking.

The first backend consumes the existing recovered Pascal workbench. It does
not claim to generate arbitrary high-level source or execute behavioral tests.
"""
import argparse
from collections import Counter
from contextlib import contextmanager
import json
import os
from pathlib import Path
import shutil
import time
import uuid

from address_link import (LinkFailure, decode, image_bytes, load_pe, prove_body,
                          sha, replay_link)
from fixed_image import (ROOT, TARGET, compile_pascal, digest, exported_body,
                         inside, write_json)


def section_fingerprint(pe):
    # DCC32 creates resource metadata that depends on compilation location.
    # Link identities depend on all *other* sections, including relocations,
    # exports, imports, managed constants, and globals; none may drift.
    return [(s.Name.hex(), s.VirtualAddress, s.Misc_VirtualSize, sha(s.get_data()))
            for s in pe.sections if s.Name.rstrip(b'\0') != b'.rsrc']


def checkpoint(path, value):
    temporary = path.with_name(path.name + '.tmp')
    write_json(temporary, value)
    os.replace(temporary, path)


@contextmanager
def job_lock(project, filename='batch.lock'):
    path = project / filename
    stream = path.open('a+b')
    try:
        if os.name == 'nt':
            import msvcrt
            stream.seek(0)
            if not stream.read(1):
                stream.write(b'0')
                stream.flush()
            stream.seek(0)
            try:
                msvcrt.locking(stream.fileno(), msvcrt.LK_NBLCK, 1)
            except OSError as error:
                raise RuntimeError('Another batch owns this project') from error
        else:
            import fcntl
            fcntl.flock(stream.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        yield
    finally:
        stream.close()


def initialize(source, destination):
    if source.resolve() == destination.resolve() or source.resolve() in destination.resolve().parents:
        raise ValueError('Batch destination must not be inside its source')
    if destination.exists() and any(destination.iterdir()):
        raise ValueError('Batch destination is not empty; source edits are preserved')
    # Never change the tracked working baseline in order to experiment.
    shutil.copytree(source, destination, dirs_exist_ok=True,
                    ignore=shutil.ignore_patterns('__pycache__', 'batch.lock'))
    print('Isolated batch project: ' + str(destination), flush=True)


def select_span(index, row):
    va, size = row['address'], row['comparison']['original_bytes']
    chunks = index['ranges'].get(str(va), {}).get('chunks', [])
    if chunks != [{'start': va, 'end': va + size}]:
        raise LinkFailure('native_ownership_not_one_complete_span', hex(va))
    return va, size


def fresh_sources(session):
    for row in session['source_inputs']:
        path = inside(ROOT, row['path'].replace('\\', '/'))
        normalized = path.read_text(encoding='utf-8').replace('\r\n', '\n')
        if sha(normalized.encode('utf-8')) != row['normalized_source_sha256']:
            raise ValueError('Matching source changed; run decomp.py match: ' + row['path'])


def summarize(rows):
    accepted = [r for r in rows if r['status'] in ('literal_exact', 'address_resolved_exact')]
    return {'candidates': len(rows), 'accepted_bodies': len(accepted),
            'accepted_native_bytes': sum(r['size'] for r in accepted),
            'literal_exact_bodies': sum(r['status'] == 'literal_exact' for r in accepted),
            'address_resolved_exact_bodies': sum(r['status'] == 'address_resolved_exact' for r in accepted),
            'blocked_reasons': dict(Counter(r['reason'] for r in rows if r['status'] == 'blocked')),
            'scope': 'Existing recovered source candidates, NOT all game functions'}


def run_batch(project, session_path, index_path, binary, workbench, limit=None, retry=False):
    started, attempt = time.monotonic(), uuid.uuid4().hex
    with job_lock(project):
        manifest_path = project / 'project.json'
        manifest = json.loads(manifest_path.read_text(encoding='utf-8'))
        if manifest['original_sha256'] != TARGET:
            raise ValueError('Batch requires the pinned Cossacks build')
        session_bytes, index_bytes, native_data = (p.read_bytes() for p in (session_path, index_path, binary))
        session, index = json.loads(session_bytes), json.loads(index_bytes)
        if session['reference_sha256'] != TARGET or index['snapshot']['sha256'] != TARGET or sha(native_data) != TARGET:
            raise ValueError('Batch inputs belong to a different reference')
        fresh_sources(session)
        original_build = workbench.read_bytes()
        if sha(original_build) != session['rebuilt_sha256']:
            raise ValueError('Workbench changed since the matching session')
        settings = manifest['pascal']
        # Baseline source pins are mandatory here: intentional edits need a new
        # candidate/matching session, not reuse of old exact status.
        for row in settings['sources']:
            if sha(inside(project, row['path']).read_bytes()) != row['sha256']:
                raise ValueError('Batch source differs from its baseline: ' + row['path'])
        journal = project / 'build/batch-events.jsonl'
        def event(kind, **values):
            record = {'attempt': attempt, 'time_unix': time.time(), 'event': kind, **values}
            with journal.open('a', encoding='utf-8') as stream:
                stream.write(json.dumps(record, ensure_ascii=False) + '\n')
        event('started')
        report_path = project / 'build/batch-report.json'
        # A failed new compilation must not leave an apparently fresh success.
        checkpoint(report_path, {'attempt': attempt, 'status': 'compiling', 'runtime_tested': False})
        try:
            compiled = compile_pascal(project, settings)
        except (OSError, RuntimeError, ValueError) as error:
            event('compile_failed', detail=str(error))
            checkpoint(report_path, {'attempt': attempt, 'status': 'compile_failed', 'detail': str(error),
                                     'runtime_tested': False})
            raise
        original_pe, native = load_pe(original_build), load_pe(native_data)
        if section_fingerprint(original_pe) != section_fingerprint(compiled):
            checkpoint(report_path, {'attempt': attempt, 'status': 'binding_layout_changed',
                                     'runtime_tested': False})
            raise ValueError('Fresh compilation changed address-binding sections; refresh matching evidence')
        key = sha(json.dumps({'session': sha(session_bytes), 'index': sha(index_bytes),
                              'compiled_sections': section_fingerprint(compiled),
                              'sources': settings['sources'], 'proof_schema': 1,
                              'implementation': sha(Path(__file__).read_bytes() +
                                                    (ROOT/'toolchain/c3/address_link.py').read_bytes())},
                             sort_keys=True).encode())
        state_path = project / 'build/batch-state.json'
        previous = json.loads(state_path.read_text(encoding='utf-8')) if state_path.exists() else {}
        cached = previous.get('rows', {}) if previous.get('input_key') == key and not retry else {}
        bindings = {}
        for row in session['linked_addresses']:
            if row['rebuilt'] in bindings and bindings[row['rebuilt']] != row['native']:
                raise ValueError('Ambiguous symbol binding')
            bindings[row['rebuilt']] = row['native']
        catalog = json.loads((ROOT/'reference/library_matches.json').read_text(encoding='utf-8'))
        if catalog['input_sha256'] != TARGET:
            raise ValueError('Runtime identity catalog belongs to another EXE')
        handlers = {int(r['address'], 16) for r in catalog['identities'] + catalog['matches']
                    if r['symbol'].lower() == 'system.@handlefinally'}
        if len(handlers) != 1:
            raise ValueError('A unique Delphi HandleFinally identity is required')
        compiled_handlers = [a for a, b in bindings.items() if b in handlers]
        state = {'schema': 1, 'input_key': key, 'rows': dict(cached)}
        rows, functions, occupied, reused = [], [], [], 0
        candidates = session['functions'] if limit is None else session['functions'][:limit]
        for candidate in candidates:
            name, address = candidate['comparison']['name'], candidate['address']
            identifier = '%08x:%s:%s' % (address, candidate['unit'], name)
            saved = cached.get(identifier)
            if saved:
                if saved['status'] != 'blocked':
                    va,size=select_span(index,candidate)
                    if saved['va']!=va or saved['size']!=size or saved['name']!=name:
                        raise ValueError('Cached candidate ownership changed')
                    proof=saved['link_proof']
                    code=image_bytes(compiled,proof['compiled_va'],size)
                    if replay_link(code,proof['compiled_va'],compiled,va,proof)!=image_bytes(native,va,size):
                        raise ValueError('Cached proof does not reproduce the native body')
                row = saved
                reused += 1
            else:
                row = {'id': identifier, 'name': name, 'unit': candidate['unit'], 'va': address}
                try:
                    if not candidate['comparison']['exact']:
                        raise LinkFailure('matching_session_not_exact')
                    va, size = select_span(index, candidate)
                    try:
                        target = exported_body(compiled, name)
                    except ValueError:
                        matches = [a for a, b in bindings.items() if b == va]
                        if len(matches) != 1:
                            raise LinkFailure('unexported_body_identity_ambiguous')
                        target = matches[0]
                    code = image_bytes(compiled, target, size)
                    native_code = image_bytes(native, va, size)
                    patches = prove_body(code, target, compiled, native_code, va, native, bindings,
                                         session.get('linked_spans', []), handlers)
                    proof = {'schema': 1, 'compiled_va': target, 'native_va': va, 'size': size,
                             'compiled_sha256': sha(code), 'native_sha256': sha(native_code),
                             'instruction_sizes': [i.size for i in decode(code, target)], 'patches': patches,
                             'binding_session_sha256': sha(session_bytes),
                             'compiled_finally_handlers': compiled_handlers}
                    row.update(status='literal_exact' if code == native_code and not patches else
                               'address_resolved_exact', size=size,
                               file_offset=native.get_offset_from_rva(va - native.OPTIONAL_HEADER.ImageBase),
                               baseline_sha256=sha(native_code), instructions=len(proof['instruction_sizes']),
                               link_proof=proof)
                except (LinkFailure, ValueError) as error:
                    row.update(status='blocked', reason=getattr(error, 'reason', 'unsupported_export'), detail=str(error))
                state['rows'][identifier] = row
                checkpoint(state_path, state)
                event('candidate', id=identifier, status=row['status'], reason=row.get('reason'))
            rows.append(row)
            if row['status'] != 'blocked':
                if any(row['va'] < end and row['va'] + row['size'] > start for start, end in occupied):
                    raise ValueError('Accepted native body spans overlap')
                occupied.append((row['va'], row['va'] + row['size']))
                functions.append({k: row[k] for k in ('name', 'unit', 'va', 'size', 'file_offset',
                                                     'baseline_sha256', 'instructions', 'link_proof')})
        report = {'schema': 1, 'attempt': attempt, 'status': 'verified_candidates', 'input_key': key,
                  'seconds': round(time.monotonic() - started, 3), 'reused_candidates': reused,
                  'summary': summarize(rows), 'rows': rows, 'runtime_tested': False,
                  'claim': 'Fresh Pascal bodies with checked native references; callees may remain native'}
        # Truncated diagnostic batches must not silently remove existing bodies.
        if limit is None:
            settings['functions'] = functions
            settings['skipped'] = [{k: r[k] for k in ('name', 'reason', 'detail')} for r in rows if r['status'] == 'blocked']
            settings['claim'] = report['claim']
            manifest['batch_input_key'] = key
            checkpoint(manifest_path, manifest)
        checkpoint(report_path, report)
        event('finished', summary=report['summary'])
        print(json.dumps({k: report[k] for k in ('status', 'seconds', 'reused_candidates', 'summary')},
                         ensure_ascii=False, indent=2), flush=True)
        return report


def main(args=None):
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    init = commands.add_parser('init')
    init.add_argument('--source', type=Path, default=ROOT / 'mixed')
    init.add_argument('--project', type=Path, default=ROOT / '.local/automation')
    run = commands.add_parser('run')
    run.add_argument('--project', type=Path, default=ROOT / '.local/automation')
    run.add_argument('--session', type=Path, default=ROOT / '.local/match/session.json')
    run.add_argument('--index', type=Path, default=ROOT / 'reference/native_ranges.json')
    run.add_argument('--binary', type=Path, default=ROOT / 'game/cossacks.exe')
    run.add_argument('--workbench', type=Path, default=ROOT / '.local/build/project/Cossacks.exe')
    run.add_argument('--limit', type=int)
    run.add_argument('--retry', action='store_true')
    options = parser.parse_args(args)
    if options.command == 'init':
        initialize(options.source.resolve(), options.project.resolve())
    else:
        if options.limit is not None and options.limit < 1:
            parser.error('--limit must be positive')
        run_batch(options.project.resolve(), options.session.resolve(), options.index.resolve(),
                  options.binary.resolve(), options.workbench.resolve(), options.limit, options.retry)


if __name__ == '__main__':
    main()
