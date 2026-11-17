"""Read-only joins over saved recovery evidence; never a proof or a reservation."""
import datetime as dt
import hashlib
import json
from pathlib import Path
import re
import subprocess

from native_index import load_index

META = 'decomp/reference/delphi_metadata.json'
FINGERPRINTS = 'decomp/reference/compiler_fingerprints.json'
LIBRARIES = 'decomp/reference/library_matches.json'
LEDGER = 'recovery/accepted.json'


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def address(value):
    return value if isinstance(value, int) else int(value, 16)


def intervals(rows):
    result = []
    for row in rows:
        a, b = (row['start'], row['end']) if isinstance(row, dict) else row
        if not isinstance(a, int) or not isinstance(b, int) or not 0 <= a < b:
            raise ValueError('Invalid evidence interval')
        result.append([a, b])
    return result


def relative_file(root, name):
    p = Path(name)
    if p.is_absolute() or '..' in p.parts or ':' in name or '\\' in name:
        raise ValueError('Evidence paths must be repository-relative')
    result = (root / p).resolve()
    result.relative_to(root)
    return result


def safe_label(value):
    # Historical proof labels can contain machine paths. Do not propagate them.
    if re.search(r'[A-Za-z]:[\\/]|^[/\\]|[\w.+-]+@[\w.-]+', value):
        return 'external-label-sha256:' + digest(value.encode())
    return value


def git_blob(root, ref, path):
    """Read an immutable local remote-tracking snapshot; never fetch or mutate."""
    rev = subprocess.run(['git', 'rev-parse', '--verify', ref], cwd=root, capture_output=True)
    if rev.returncode:
        return None
    commit = rev.stdout.decode().strip()
    data = subprocess.run(['git', 'show', f'{commit}:{path}'], cwd=root, capture_output=True)
    return (commit, data.stdout) if data.returncode == 0 else None


class Packet:
    def __init__(self, root, remote='origin', main='main'):
        self.root = Path(root).resolve()
        self.inputs, self.gaps = [], []
        # Reuse the catalog's complete pinned-input check; stale ownership is fatal.
        self.index = load_index(self.root)
        self.target = self.index['input_sha256']['decomp/game/cossacks.exe']
        self.index_hash = self.index['input_sha256']['decomp/reference/native_ranges.json']
        self.read('decomp/reference/native_index_v2.json')
        self.rows = {r['va']: r for r in self.index['rows']}
        self.local = self.read(LEDGER, ledger=True)
        self.metadata = self.read(META, binary=True) or {}
        self.fingerprints = self.read(FINGERPRINTS, binary=True) or {}
        self.libraries = self.read(LIBRARIES, binary=True) or {}
        self.upstream = self.remote(ref=f'refs/remotes/{remote}/{main}', path=LEDGER, ledger=True)
        self.claims = self.remote(ref=f'refs/remotes/{remote}/recovery-coordination', path='claims.json')
        self.observed = dt.datetime.now(dt.timezone.utc).isoformat()
        self.facts = {}
        for i, row in enumerate(self.metadata.get('entrypoints', [])):
            if row['address']:
                self.facts.setdefault(row['address'], []).append(dict(
                    record=f'/entrypoints/{i}', **{k: row.get(k) for k in ('kind', 'name', 'unit')}))
        self.classes = {c['vmt']: c for c in self.metadata.get('classes', [])}
        self.attempts = {}
        self.journals = {}
        self.pascal_paths = None

    def read(self, name, binary=False, ledger=False, json_lines=False):
        path = relative_file(self.root, name)
        item = dict(path=name, status='unavailable')
        self.inputs.append(item)
        try:
            raw = path.read_bytes()
        except FileNotFoundError:
            self.gaps.append(dict(source=name, reason='missing'))
            return None
        item['sha256'] = digest(raw)
        try:
            value = [json.loads(line) for line in raw.decode('utf-8').splitlines()] if json_lines else json.loads(raw)
        except (ValueError, UnicodeError):
            item['status'] = 'invalid'
            self.gaps.append(dict(source=name, reason='invalid JSON'))
            return None
        if binary or ledger:
            declared = value.get('binary_sha256' if ledger else 'input_sha256')
            if declared != self.target or (ledger and value.get('index_sha256') != self.index_hash):
                item['status'] = 'identity_mismatch'
                self.gaps.append(dict(source=name, reason='native image or index identity mismatch; records excluded'))
                return None
        item['status'] = 'available'
        return value

    def remote(self, ref, path, ledger=False):
        source = f'{ref}:{path}'
        record = dict(source=source, status='unavailable', freshness='last-fetched; fetch time unknown')
        self.inputs.append(record)
        result = git_blob(self.root, ref, path)
        if result is None:
            self.gaps.append(dict(source=source, reason='no readable local remote-tracking snapshot'))
            return None
        revision, raw = result
        record.update(revision=revision, sha256=digest(raw))
        try:
            value = json.loads(raw)
        except ValueError:
            record['status'] = 'invalid'
            return None
        if ledger and (value.get('binary_sha256') != self.target or value.get('index_sha256') != self.index_hash):
            record['status'] = 'identity_mismatch'
            self.gaps.append(dict(source=source, reason='native identity mismatch; records excluded'))
            return None
        record['status'] = 'available'
        return value

    def add_attempts(self, reports=(), journals=()):
        for name in reports:
            data = self.read(name)
            if data is None:
                continue
            pins = data.get('pins', {})
            native = data.get('input_sha256', data.get('binary_sha256', pins.get('binary_sha256')))
            if native != self.target:
                self.gaps.append(dict(source=name, reason='attempt target missing or different; records excluded'))
                continue
            rows = data.get('deferred', [])
            pointer = '/deferred'
            if isinstance(rows, dict):
                rows = rows.get('deferred', [])
                pointer += '/deferred'
            if not isinstance(rows, list):
                self.gaps.append(dict(source=name, reason='unsupported deferred-record shape'))
                continue
            for i, row in enumerate(rows):
                if not isinstance(row, dict) or 'va' not in row:
                    continue
                entry = dict(source=name, record=f'{pointer}/{i}', status='historical_observation',
                             producer_inputs_revalidated=False,
                             declared_source_hashes=data.get('sources'), recorded_pins=pins,
                             **{k: row[k] for k in ('symbol', 'error', 'reason', 'needed', 'compiled_size', 'native_size') if k in row})
                self.attempts.setdefault(address(row['va']), []).append(entry)
        for name in journals:
            rows = self.read(name, json_lines=True)
            for i, row in enumerate(rows or []):
                checks = []
                for path, expected in row.get('evidence', {}).items():
                    try:
                        actual = digest(relative_file(self.root, path).read_bytes())
                        status = 'unchanged' if actual == expected else 'changed'
                    except (ValueError, OSError):
                        status = 'unavailable'
                    checks.append(dict(path=safe_label(path), expected_sha256=expected, status=status))
                if 'va' in row:
                    self.journals.setdefault(address(row['va']), []).append(dict(
                        source=name, record=f'line:{i+1}', reason=row.get('reason'), needed=row.get('needed'),
                        evidence=checks, target_identity='not recorded by legacy journal',
                        note='Changed evidence is not automatic permission to retry.'))

    def add_archives(self, names=()):
        if not names:return
        from recovery_attempt import read_attempt
        for name in names:
            archive=read_attempt(self.root,name)
            self.inputs.append(dict(path=name,sha256=digest(relative_file(self.root,name).read_bytes()),status='available'))
            native=[i for i in archive['inputs'] if i['role']=='native_image' and i.get('sha256')==self.target]
            if len(native)!=1:
                self.gaps.append(dict(source=name,reason='captured native identity missing or different; attempt excluded'))
                continue
            found=False
            for item in archive['outputs']:
                if item['role']!='report' or item.get('freshness')!='created_or_changed_during_invocation':continue
                data=json.loads(relative_file(self.root,item['archive_path']).read_bytes())
                declared=data.get('pins',{}).get('binary_sha256') if isinstance(data,dict) else None
                if declared and declared!=self.target:
                    self.gaps.append(dict(source=name,reason='captured report native identity contradicts capture; report excluded'))
                    continue
                rows,prefix=(data,'') if isinstance(data,list) else (data.get('deferred',[]),'/deferred')
                if isinstance(rows,dict):rows,prefix=rows.get('deferred',[]),prefix+'/deferred'
                if not isinstance(rows,list):raise ValueError('Unsupported captured failure records')
                for i,row in enumerate(rows):
                    if not isinstance(row,dict) or 'va' not in row:continue
                    pointer=f'{prefix}/{i}'
                    found=True
                    self.attempts.setdefault(address(row['va']),[]).append(dict(
                        source=name,report=item['archive_path'],report_sha256=item['sha256'],record=pointer,
                        status='captured_failure_record',process_exit=archive['exit_code'],
                        capture_status=archive['capture_status'],capture_gaps=archive['gaps'],
                        producer_inputs_revalidated=False,
                        **{k:row[k] for k in ('symbol','error','reason','needed','compiled_size','native_size') if k in row}))
            if not found:self.gaps.append(dict(source=name,reason='no fresh per-body failure records; process exit is not a body verdict'))
            for gap in archive['gaps']:self.gaps.append(dict(source=name,reason=gap))

    def source_candidates(self, units):
        if self.pascal_paths is None:
            r = subprocess.run(['git', 'ls-files', '-z', '--', 'decomp/reference/delphi7', 'decomp/recovered'],
                               cwd=self.root, capture_output=True)
            self.pascal_paths = [p for p in r.stdout.decode('utf-8').split('\0') if p.lower().endswith('.pas')] if r.returncode == 0 else []
            if r.returncode:
                self.gaps.append(dict(source='tracked Pascal source inventory', reason='unavailable'))
        candidates = [p for p in self.pascal_paths if Path(p).stem.casefold() in {u.casefold() for u in units}]
        result = []
        for name in candidates[:20]:
            try:
                raw = relative_file(self.root, name).read_bytes()
                result.append(dict(path=name, sha256=digest(raw), relation='unit-basename candidate only'))
            except (OSError, ValueError):
                self.gaps.append(dict(source=name, reason='source candidate unavailable'))
        return dict(matched=len(candidates), shown=len(result), rows=result,
                    limitations='No native linkage, declaration match, revision equivalence, adaptations or license conclusion inferred.')

    @staticmethod
    def accepted_at(ledger, va, ranges):
        if ledger is None:
            return dict(status='unavailable', entries=[])
        matches = [r for r in ledger['functions'] if r['va'] == va or any(
            a < d and c < b for a, b in ranges for c, d in r['ranges'])]
        return dict(status='observed', entries=[dict(va=r['va'], ranges=r['ranges'],
                    exact_entry=r['va'] == va,
                    installed=any(s.startswith('recovered/project.json:') for s in r['proof_sources']),
                    installation_evidence='ledger proof_sources; current manifest not independently checked',
                    proof_sources=[safe_label(s) for s in r['proof_sources']]) for r in matches])

    def form_bindings(self, va):
        result = []
        for fi, form in enumerate(self.metadata.get('forms', [])):
            roots = [c for c in self.classes.values() if c['name'] == form['tree']['class']]
            def walk(node, pointer):
                for pi, prop in enumerate(node.get('properties', [])):
                    if not prop['name'].startswith('On'):
                        continue
                    match = re.fullmatch(r'String\((\[[0-9, ]*\])\)', prop.get('value_debug', ''))
                    try:
                        handler = bytes(json.loads(match[1])).decode('ascii') if match else None
                    except (ValueError, UnicodeError):
                        handler = None
                    if not handler or not re.fullmatch(r'[A-Za-z_][A-Za-z_0-9]*', handler):
                        continue
                    for root in roots:
                        current, seen = root, set()
                        while current and current['vmt'] not in seen:
                            seen.add(current['vmt'])
                            methods = [m for m in current.get('methods', []) if m['name'] == handler]
                            if methods:
                                if any(m['address'] == va for m in methods):
                                    result.append(dict(form=form['resource'], component=node['name'], event=prop['name'],
                                        handler=handler, declaring_class=current['name'], inherited=current != root,
                                        source=META, record=f'{pointer}/properties/{pi}',
                                        interpretation='candidate static wiring decoded from saved debug representation'))
                                break  # A derived name shadows its ancestor.
                            current = self.classes.get(current.get('parent'))
                for ci, child in enumerate(node.get('children', [])):
                    walk(child, f'{pointer}/children/{ci}')
            walk(form['tree'], f'/forms/{fi}/tree')
        return result

    def candidate(self, va):
        row = self.rows.get(va)
        ranges = intervals(row.get('ranges', [])) if row else []
        proposed = intervals(row.get('candidate_ranges', [])) if row else []
        overlap_scope = ranges or proposed or [[va, va+1]]
        facts = self.facts.get(va, [])
        units = sorted({f['unit'] for f in facts if f.get('unit')})
        names = sorted(set((row['names'] if row else []) + [f['name'] for f in facts if f.get('name')]))
        idr = []
        for vi, version in enumerate(self.fingerprints.get('versions', [])):
            for mi, match in enumerate(version['matches']):
                if va in match['addresses']:
                    idr.append(dict(version=version['version'], database_sha256=version['database_sha256'],
                        symbol=match['symbol'], size=match['size'], source=FINGERPRINTS,
                        record=f'/versions/{vi}/matches/{mi}', interpretation='masked signature candidate'))
                    units.append(match['symbol'].split('.')[0])
        library = [dict(source=LIBRARIES, record=f'/matches/{i}', **r) for i, r in enumerate(self.libraries.get('matches', []))
                   if address(r['address']) == va]
        units = sorted(set(units) | {r['unit'] for r in library if r.get('unit')})
        local = self.accepted_at(self.local, va, overlap_scope)
        remote = self.accepted_at(self.upstream, va, overlap_scope)
        claims = []
        for claim in (self.claims or {}).get('claims', []):
            if claim['status'] not in ('active', 'publishing') or claim.get('binary_sha256') != self.target:
                continue
            for target in claim['targets']:
                if target['va'] == va or any(a < d and c < b for a, b in overlap_scope for c, d in target['ranges']):
                    claims.append(dict(id=claim['id'], status=claim['status'], renewed_at=claim.get('renewed_at'),
                                       target=target, overlap_basis='established' if ranges else 'candidate or entry only'))
                    break
        next_facts = []
        if remote['entries']:
            next_facts.append('Reuse remote accepted implementation; inspect installation and overlaps.')
        elif local['entries']:
            next_facts.append('Inspect existing local accepted proof and installation before considering new work.')
        if claims:
            next_facts.append('Respect observed active claim; refresh coordination before scheduling.')
        if self.upstream is None or self.claims is None:
            next_facts.append('Remote acceptance or claim state unavailable; synchronize before selecting work.')
        if not ranges:
            next_facts.append('Establish complete native ownership; candidate ranges and metadata names are insufficient.')
        previous = self.attempts.get(va, []) + self.journals.get(va, [])
        for p in previous:
            if p.get('needed'):
                next_facts.append('Inspect recorded missing fact: '+p['needed'])
        if not next_facts:
            next_facts.append('Inspect ABI and source context, then refresh coordination; no attempt is authorized by this report.')
        return dict(identity=dict(binary_sha256=self.target, module='cossacks.exe', address_kind='VA', va=va,
                                  image_base=self.metadata.get('image_base'), file_offset=None),
            native=row, names=names, metadata=dict(source=META, facts=facts, candidate_units=sorted(set(units)),
                shared_or_ambiguous=len(set(units)) > 1, compiler=self.metadata.get('compiler'),
                limitations='Hints only; published metadata does not establish full ABI or body boundaries.'),
            local_acceptance=local, remote_acceptance=remote,
            claims=dict(status='observed' if self.claims is not None else 'unavailable', entries=claims),
            library_evidence=dict(idr=idr, stock_dcu=library, source_credit=0),
            source_candidates=self.source_candidates(units), previous_attempts=previous,
            forms=self.form_bindings(va),
            name_preview=dict(labels=names, applied=False, existing_annotations='not inspected',
                              policy='Preserve aliases and manual names; preview only.'),
            unresolved=['Full ABI, actual source/DCU resolution and compiler context are not established by this packet.',
                        'Property debug representations are not typed DFM evidence; dynamic event assignment is not observed.'],
            next_facts=list(dict.fromkeys(next_facts)))

    def query(self, va=None, name=None, limit=10):
        if (va is None) == (name is None):
            raise ValueError('Select exactly one VA or name')
        if va is not None:
            selected = [va]
        else:
            selected = sorted({v for v, row in self.rows.items() if any(name.casefold() in n.casefold() for n in row['names'])}
                              | {v for v, rows in self.facts.items() if any(name.casefold() in (r.get('name') or '').casefold() for r in rows)}
                              | {v for version in self.fingerprints.get('versions', []) for r in version['matches']
                                 if name.casefold() in r['symbol'].casefold() for v in r['addresses'] if v}
                              | {address(r['address']) for r in self.libraries.get('matches', [])
                                 if name.casefold() in r['symbol'].casefold()})
        shown = selected[:limit] if limit else selected
        records = [self.candidate(v) for v in shown]
        return dict(schema=1, source_credit=0, observed_at=self.observed,
                    query=dict(va=va, name=name, matched=len(selected), shown=len(records), ambiguous=len(selected)>1),
                    records=records, inputs=self.inputs, gaps=self.gaps,
                    scope='Saved evidence only. No fetch, compiler, disassembler, claim, proof or annotation mutation. Remote refs are last-fetched observations, not live reservations.')


def summary_text(packet, evidence_path=None):
    """Bound routine reading while retaining counts, uncertainty and full-detail routes."""
    def short(value,limit=160):
        text=' '.join(str(value).split())
        return text if len(text)<=limit else text[:limit-3]+'...'
    query=packet['query']
    lines=[f"Candidates: {query['shown']}/{query['matched']}; ambiguous query: {query['ambiguous']}; source credit: 0",
           'Saved observations only; refresh coordination before selection. Installation is ledger-derived.',
           'Full ABI/compiler context remains unresolved; metadata and form bindings are candidate evidence.']
    for i,row in enumerate(packet['records']):
        va=row['identity']['va'];native=row['native'] or {}
        # Prefer readable symbols without dropping or resolving competing aliases.
        names=sorted(row['names'],key=lambda name: ('.vmt[' in name.casefold(), name.casefold()))
        units=row['metadata']['candidate_units']
        def extent(label, values):
            spans=intervals(values)
            # Count the union, so overlapping observations cannot inflate bytes.
            merged=[]
            for a,b in sorted(spans):
                if merged and a<=merged[-1][1]:merged[-1][1]=max(b,merged[-1][1])
                else:merged.append([a,b])
            shown=', '.join(f'[0x{a:08X},0x{b:08X})' for a,b in spans[:3]) or 'none'
            more=f'; {len(spans)-3} more in detail' if len(spans)>3 else ''
            return f"  {label}: {shown}; bytes={sum(b-a for a,b in merged)}{more}"
        def accepted(label):
            value=row[label+'_acceptance'];entries=value['entries']
            if value['status']=='unavailable':return 'unavailable'
            exact=[e for e in entries if e['exact_entry']]
            return f"exact={len(exact)}, installed={sum(e['installed'] for e in exact)}, overlapping-other={len(entries)-len(exact)}"
        claims=row['claims']
        lines.extend([f"\n0x{va:08X} {short(', '.join(names[:2]))} (names={len(names)})",
            f"  Ownership: {native.get('ownership_status','unknown')}; established intervals={len(native.get('ranges',[]))}; candidate intervals={len(native.get('candidate_ranges',[]))}",
            '  Accepted local: '+accepted('local')+'; remote: '+accepted('remote'),
            f"  Claims: {claims['status']}, overlaps={len(claims['entries'])}; units={len(units)}, ambiguous={row['metadata']['shared_or_ambiguous']}; form hints={len(row['forms'])}",
            f"  Previous attempts: {len(row['previous_attempts'])}; source candidates={row['source_candidates']['matched']}"])
        lines.append(extent('Established',native.get('ranges',[])))
        lines.append(extent('Proposed (not owned)',native.get('candidate_ranges',[])))
        boundary=native.get('evidence',{}).get('boundary',{})
        if boundary.get('reason'):
            lines.append('  Boundary reason: '+short(boundary['reason'],512))
        sources=row['source_candidates']
        for source in sources['rows'][:2]:
            lines.append('  Source candidate (not a native match): '+short(safe_label(source['path']),240))
        if sources['matched']>min(2,len(sources['rows'])):
            lines.append('  Additional/unavailable source candidates: see detail; no candidate selected.')
        # Merge only identical observations; retain exact/overlap and local/remote provenance.
        proofs={}
        for label in ('local','remote'):
            for entry in row[label+'_acceptance']['entries']:
                key=(entry['va'],entry['exact_entry'],entry['installed'],tuple(entry['proof_sources']))
                proofs.setdefault(key,[]).append(label)
        for (owner,exact,installed,refs),labels in list(proofs.items())[:2]:
            relation='exact' if exact else 'overlapping owner'
            lines.append(f"  Proof ({'+'.join(labels)}, {relation} 0x{owner:08X}, installed={installed}):")
            ordinary=[r for r in refs if not r.startswith('recovered/project.json:')]
            bindings=[r for r in refs if r.startswith('recovered/project.json:')]
            for ref in ordinary[:2]+bindings[:2]:lines.append('    '+short(safe_label(ref),240))
            if len(ordinary)>2 or len(bindings)>2:lines.append('    Additional proof/installation references in detail.')
        if len(proofs)>2:lines.append('  Additional accepted owners in detail; overlaps are not exact acceptance.')
        for old in row['previous_attempts'][:2]:
            lines.append('    '+short(old.get('error',old.get('reason','saved observation')))+'; '+short(old['source']))
        if len(row['previous_attempts'])>2:lines.append('    More attempts in full evidence.')
        for fact in row['next_facts'][:2]:lines.append('  Next fact: '+short(fact))
        if len(row['next_facts'])>2:lines.append(f"  Additional next facts: {len(row['next_facts'])-2}; see full evidence.")
        lines.append('  Detail: '+(f'{evidence_path}#/records/{i}' if evidence_path else f'catalog --evidence --va 0x{va:08X} --format json (retain supplied attempt options)'))
    lines.append(f"\nEvidence input gaps: {len(packet['gaps'])}; not a count of unresolved proof obligations.")
    for gap in packet['gaps'][:3]:lines.append('  '+short(gap['reason'])+'; '+short(gap['source']))
    if len(packet['gaps'])>3:lines.append('  Additional gaps retained in full evidence; summary is incomplete.')
    if evidence_path:lines.append('Full snapshot: '+evidence_path)
    else:lines.append('Use --save-evidence .local/NAME.json to retain this exact full snapshot; --format json displays it.')
    return '\n'.join(lines)
