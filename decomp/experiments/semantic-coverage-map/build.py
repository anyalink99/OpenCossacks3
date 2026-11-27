"""Generate an offline semantic coverage report from one local recovery checkout."""
import argparse
import bisect
import csv
import hashlib
import importlib.util
import json
import re
import struct
import subprocess
import sys
import tempfile
from collections import Counter, defaultdict
from pathlib import Path
from preview import CATEGORY_NAMES, preview

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = ROOT / 'decomp/experiments'
SCHEMA = {
    'api': ('Engine API', '#19796e'),
    'unknown': ('Неизвестная область', '#6b7280'),
    'data': ('Данные', '#7963ad'),
    'strings': ('Данные · кандидаты в строки', '#a790c4'),
    'pe_services': ('Структуры PE и ресурсы', '#8b654d'),
    'rtl_vcl': ('Библиотеки Delphi и компоненты', '#36639b'),
    'script_compiler': ('Компилятор и среда скриптов', '#436d77'),
    'script_tools': ('Инструменты и инфраструктура скриптов', '#497780'),
    'world_navigation': ('Мир, рельеф и навигация', '#53823a'),
    'gameplay': ('Игровая логика и группы', '#bc5b35'),
    'castle': ('Замки · генерация и пресеты', '#a96b2a'),
    'ai_region': ('ИИ · регионы', '#995778'),
    'camera': ('Камера и траектории камеры', '#56759a'),
    'render_assets': ('Рендер, модели и эффекты', '#386ea0'),
    'game_ui_tools': ('Игровой интерфейс и редакторы', '#996639'),
    'network': ('Сеть и Steam', '#456e84'),
    'audio': ('Звук', '#93537a'),
    'persistence': ('Сериализация и архивы', '#876942'),
    'math_containers': ('Математика и контейнеры', '#576c94'),
}
IDR_CLASS_CATEGORIES = {
    'TDSCompiler': 'script_compiler', 'TDSManager': 'script_compiler',
    'TDSTypeString': 'script_compiler', 'TX64_Commands': 'script_compiler',
    'TXPHDR': 'render_assets', 'TXPHDRItem': 'render_assets', 'TXPHDRCollection': 'render_assets',
    'TXWaterItem': 'render_assets', 'TXWaterManager': 'render_assets', 'TXWaterCollection': 'render_assets',
    'TXMapGenerator': 'world_navigation', 'TXTopology': 'world_navigation',
    'TXTerrainDataLite': 'world_navigation', 'TXGameObjectsGrid': 'world_navigation',
    'TXGameManager': 'gameplay', 'TXScenario': 'gameplay', 'TXScenarioList': 'gameplay',
    'TXEditManager': 'game_ui_tools',
    'TSynEditKbdHandler': 'rtl_vcl', 'TSynWordWrapPlugin': 'rtl_vcl',
    'TOSWZipWriter': 'persistence', 'TXLan': 'network',
}


def read(path):
    return json.loads(path.read_bytes())


def api_bindings(sections, blob):
    names, evidence = defaultdict(set), defaultdict(set)
    registrars = set()
    for path in ['script-api-58/registry.json', 'script-registry-71/registry.json',
                 'script-gameplay-59/registrations.json']:
        for row in read(EXP / path):
            va = row['va']
            registrars.add(va)
            names[va].add(row.get('symbol') or row['name'])
            evidence[va].add(path)
            for r in row.get('operations', row.get('records', [])):
                if r.get('kind', 'function') != 'function':
                    continue
                target = r.get('target') or r['native_callback']
                names[target].add((r.get('declaration') or bytes.fromhex(r['declaration_hex']).decode('cp1251')).strip())
                evidence[target].add(path)
    for row in read(ROOT / 'derived/named_functions.json')['functions']:
        if (row['plate'] or '').startswith('DWS-native:'):
            va = int(row['addr'], 16)
            names[va].add(row['plate'].split(':', 1)[1].strip())
            evidence[va].add('derived/named_functions.json')
    # The signature must be a complete Delphi AnsiString and the target must be
    # an executable address. Apply the signature only to the registered entry.
    pattern = re.compile(rb'\xb9(.{4})\xba(.{4})\x8b\xc3(?:\x8b\x30\xff\x56|\x8b\x18\xff\x53)\x30', re.S)
    sites = defaultdict(list)
    literals = set()
    for sec in sections:
        if not sec['executable']:
            continue
        start = sec['raw_offset']
        end = start + sec['raw_size']
        for m in pattern.finditer(blob, start, end):
            target, literal = (int.from_bytes(x, 'little') for x in m.groups())
            if not any(s['executable'] and s['va'] <= target < s['va'] + min(s['raw_size'], s['virtual_size']) for s in sections):
                continue
            for s in sections:
                off = literal - s['va'] + s['raw_offset']
                if not s['raw_offset'] + 8 <= off < s['raw_offset'] + s['raw_size']:
                    continue
                refs, length = struct.unpack_from('<iI', blob, off - 8)
                if refs != -1 or off + length >= s['raw_offset'] + s['raw_size'] or blob[off+length]:
                    continue
                decl = blob[off:off+length].decode('cp1251', errors='replace').strip()
                if re.match(r'^(function|procedure)\s+[\w]+', decl, re.I):
                    names[target].add(decl)
                    evidence[target].add('EXE: registration / literal / callback')
                    sites[target].append(m.start() - start + sec['va'])
                    literals.add((literal-8,literal+length+1))
                break
    # Two additional bounded routines contain only registration statements and
    # calls to known registrars. Check every statement before naming the body.
    all_sites = {v for group in sites.values() for v in group}
    index = read(ROOT/'decomp/reference/native_ranges.json')['ranges']
    for va in (0x6eb640, 0x706880):
        parts = index[str(va)]['chunks']
        if len(parts) != 1 or parts[0]['start'] != va:
            raise ValueError('Registrar bounds changed')
        sec = next(s for s in sections if s['va'] <= va < s['va']+s['raw_size'])
        off = va-sec['va']+sec['raw_offset']
        body = blob[off:off+parts[0]['end']-va]
        if not body.startswith(bytes.fromhex('53 56 8b d8')):
            raise ValueError('Registrar prolog changed')
        pos = 4
        while va+pos in all_sites:
            pos += 17
        while body[pos:pos+3] == bytes.fromhex('8b c3 e8'):
            target = va+pos+7+struct.unpack_from('<i',body,pos+3)[0]
            if target not in registrars:
                raise ValueError('Unknown registrar callee')
            pos += 7
        if pos == 4 or body[pos:] not in (bytes.fromhex('5e 5b c3'),bytes.fromhex('b0 01 5e 5b c3')):
            raise ValueError('Incomplete registrar recognition')
        names[va].add('XDScriptDebug' if va==0x6eb640 else 'XDMScript')
        registrars.add(va)
        evidence[va].add('EXE: complete registration body and bounded calls')
    return names, evidence, registrars, sites, sorted(literals)


def classify_unit(unit, prior):
    u = unit.lower()
    if u.startswith('xcastle'):
        return 'castle'
    if u == 'xairegion':
        return 'ai_region'
    if u in {'xairegionviewer', 'xminimap', 'xselectionbrush', 'xarmiesviewer'}:
        return 'game_ui_tools'
    if u == 'xstretchbrush':
        return 'gameplay'
    if u in {'xcamera', 'xcameratrack'}:
        return 'camera'
    key = prior.subsystem(unit)
    return 'script_tools' if key == 'script_api' else key


def semantic_owners(owners, api, registrars, prior, supplemental):
    idr = {}
    for line in (ROOT / 'derived/cossacks_idr.map').read_text(encoding='utf-8', errors='replace').splitlines():
        m = re.match(r'\s+0001:([0-9A-Fa-f]+)\s+(\S+)', line)
        if m and '.' in m[2]:
            va = 0x401000 + int(m[1], 16)
            suffix = re.search(r'_([0-9A-Fa-f]{8})$', m[2])
            if not suffix or int(suffix[1], 16) == va:
                idr[va] = m[2].split('.')
    metadata = {r['address']: r['candidate_units'] for r in read(ROOT / 'decomp/reference/metadata_links.json')['entrypoints']}
    installed = {o['va']: o for o in owners if o.get('name') and 'va' in o}
    records = []
    bounded = set()
    for r in read(ROOT / 'decomp/reference/native_index_v2.json')['rows']:
        if r['ownership_status'] not in ('accepted_owner', 'frozen_owner'):
            continue
        va = r['va']
        bounded.add(va)
        o = installed.get(va, {})
        name = o.get('name') or next(iter(r['names']), '')
        parts = idr.get(va, [''])
        unit = parts[0]
        key = classify_unit(unit, prior)
        basis = 'IDR: ' + unit
        if va in api:
            key = 'api'
            basis = 'регистратор' if va in registrars else 'обработчик'
            name = sorted(api[va])[0]
        elif key == 'unknown':
            units = metadata.get(va, [])
            groups = {classify_unit(u, prior) for u in units}
            if len(groups) == 1 and 'unknown' not in groups:
                key = groups.pop()
                basis = 'RTTI: ' + ', '.join(units)
            elif o.get('source_directory'):
                directory = o['source_directory']
                for prefix, target in (
                    ('pascal-castle-', 'castle'), ('pascal-camera', 'camera'),
                    ('pascal-route-', 'world_navigation'), ('pascal-topology-', 'world_navigation'),
                    ('pascal-terrain-', 'world_navigation'), ('pascal-heightfield-', 'world_navigation'),
                    ('pascal-ds-', 'script_compiler'), ('pascal-tx64-', 'script_compiler'),
                    ('pascal-vcl-', 'rtl_vcl'), ('pascal-official-vcl-', 'rtl_vcl'),
                    ('pascal-synedit', 'rtl_vcl'), ('pascal-rtl-', 'rtl_vcl'),
                    ('pascal-action-', 'rtl_vcl'), ('pascal-glscene-', 'render_assets')):
                    if directory.startswith(prefix):
                        key, basis = target, 'исходник: ' + directory
                        break
            if (key == 'unknown' and not units and re.fullmatch(r'_Unit\d+', unit)
                    and len(parts) >= 3 and parts[1] in IDR_CLASS_CATEGORIES):
                key = IDR_CLASS_CATEGORIES[parts[1]]
                basis = 'IDR: ' + unit + '.' + parts[1]
        for p in r['ranges']:
            records.append((p['start'], p['end'], key, basis, va, name))
    catalog_ranges = defaultdict(list)
    for lo, hi, _, _, owner, _ in records:
        catalog_ranges[owner].append((lo, hi))
    for record in supplemental:
        lo, hi, _, _, owner, _ = record
        if any(start <= lo < hi <= end for start, end in catalog_ranges[owner]):
            continue
        bounded.add(owner)
        records.append(record)
    records.sort()
    for left, right in zip(records, records[1:]):
        if left[1] > right[0]:
            raise ValueError(f'Overlapping catalog ownership: {left[0]:#x} and {right[0]:#x}')
    return records, bounded


def opengl_names(blob, image_sha256):
    report = read(EXP / 'native-index-completion-20261116/regions/report.json')
    if report['input_sha256']['decomp/game/cossacks.exe'] != image_sha256:
        raise ValueError('OpenGL name evidence is for a different EXE')
    names = []
    for row in report['regions']:
        if row['kind'] != 'opengl_symbol_name' or row['status'] != 'evidenced':
            continue
        lo, hi, name = row['file_start'], row['file_end'], row['evidence']['name']
        if (not 0 <= lo < hi <= len(blob) or (names and names[-1][1] > lo)
                or blob[lo:hi] != name.encode('ascii') + b'\0'):
            raise ValueError(f'Invalid OpenGL name interval at file offset {lo:#x}')
        names.append((lo, hi, name))
    return names


def terrain_borders_body(blob, summary):
    report = read(HERE / 'terrain-borders-native.json')
    lo, hi = report['file_range']
    start, end = report['va_range']
    if (report['input_sha256']['decomp/game/cossacks.exe'] != summary['binary_sha256']
            or not 0 <= lo < hi <= len(blob) or hi - lo != end - start
            or hashlib.sha256(blob[lo:hi]).hexdigest() != report['sha256']
            or not any(s['raw_offset'] <= lo < hi <= s['raw_offset'] + s['raw_size']
                       and start == s['va'] + lo - s['raw_offset'] for s in summary['sections'])):
        raise ValueError('Invalid native TXTerrainBorders evidence for this image')
    return report


def batch_records(blob, summary):
    report = read(HERE / 'unknown-batch-native.json')
    if report['input_sha256']['decomp/game/cossacks.exe'] != summary['binary_sha256']:
        raise ValueError('Unknown batch evidence is for a different EXE')
    code = next(s for s in summary['sections'] if s['name'] == 'CODE')
    start, end = code['raw_offset'], code['raw_offset'] + code['raw_size']
    bodies = []
    for lo, hi, offset, digest, category, name in report['code']:
        finish = offset + hi - lo
        if (not start <= offset < finish <= end
                or lo != code['va'] + offset - start or category not in SCHEMA or category == 'unknown'
                or hashlib.sha256(blob[offset:finish]).hexdigest() != digest):
            raise ValueError(f'Invalid native batch body at {lo:#x}')
        bodies.append((lo, hi, category, 'VMT + CFG: ' + name, lo, name))
    data = []
    for lo, hi, name in report['data']:
        if not start <= lo < hi <= end:
            raise ValueError(f'Invalid RTTI evidence at file offset {lo:#x}')
        data.append((lo, hi, name, 'Delphi 7 RTTI', 'delphi_rtti_record', 'data'))
    return bodies, data


def residual_records(blob, summary, filename):
    report = read(HERE / filename)
    if report['input_sha256']['decomp/game/cossacks.exe'] != summary['binary_sha256']:
        raise ValueError('Residual evidence is for a different EXE')
    section = next(s for s in summary['sections'] if s['name'] == 'CODE')
    start, end = section['raw_offset'], section['raw_offset'] + section['raw_size']
    bodies = []
    for lo, hi, offset, digest, category, name, evidence, *owner in report['code']:
        finish = offset + hi - lo
        if (not start <= offset < finish <= end or lo != section['va'] + offset - start
                or category not in SCHEMA or category in {'unknown', 'api'}
                or len(owner) > 1 or (owner and not section['va'] <= owner[0] <= lo)
                or hashlib.sha256(blob[offset:finish]).hexdigest() != digest):
            raise ValueError(f'Invalid residual body at {lo:#x}')
        bodies.append((lo, hi, category, 'Native CFG: ' + evidence, owner[0] if owner else lo, name))
    owners = {}
    for va, category, basis in report['owners']:
        if va in owners or category not in SCHEMA or category in {'unknown', 'api'}:
            raise ValueError(f'Invalid residual body attribution at {va:#x}')
        owners[va] = (category, basis)
    data = []
    for lo, hi, category, name, kind in report['data']:
        if (not 0 <= lo < hi <= len(blob) or category not in SCHEMA
                or category in {'unknown', 'api'}):
            raise ValueError(f'Invalid residual data evidence at file offset {lo:#x}')
        data.append((lo, hi, name, 'Native layout: ' + name, kind, category))
    padding_label = report.get('padding_basis', '')
    padding_basis = 'Native layout: ' + padding_label if padding_label else 'Four-byte function alignment'
    for lo, hi in report['padding']:
        if not start <= lo < hi <= end or not 1 <= hi - lo <= 3:
            raise ValueError(f'Invalid alignment evidence at file offset {lo:#x}')
        data.append((lo, hi, padding_label, padding_basis, 'alignment_padding', 'data'))
    return bodies, owners, data


def progress_metrics(source):
    """Metrics 1-4 of the progress page from the committed manifest and ledger at HEAD.

    Uses the same collector as docs/recovery-progress-history/daily.csv, so the page and
    the daily history cannot disagree; the installed total must equal this map's source.
    """
    spec = importlib.util.spec_from_file_location('_coverage_history_collect',
                                                  ROOT / 'docs/recovery-progress-history/collect.py')
    collect = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(collect)
    head = subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip()
    snap = collect.History(head).snapshot(head)
    if snap['source_bytes'] != source:
        raise ValueError('Progress metrics differ from the coverage map source bytes')
    ledger = collect.git_json(head, collect.LEDGER)['source']
    return dict(exe=snap['exe_bytes'], source=snap['source_bytes'], code=snap['code_bytes'], data=snap['source_data_bytes'],
                ledger_bodies=ledger['unique_bodies'], ledger_bytes=ledger['full_proved_bytes'],
                ledger_indexed=ledger['indexed_bytes'], ledger_outside=ledger['outside_index_bytes'],
                template=snap['exe_bytes'] - snap['source_bytes'], index=snap['historical_index_bytes'],
                installed_indexed=snap['installed_indexed_bytes'])


def produce(physical, output, snapshot=None, *, include_batch=True, include_residual=True,
            include_followup=True, include_bounded=True, include_open=True,
            include_refinement=True, include_open_refinement=True):
    summary, owners = (read(physical / n) for n in ('summary.json', 'owners.json'))
    for path, digest in summary['input_sha256'].items():
        if hashlib.sha256((ROOT / path).read_bytes()).hexdigest() != digest:
            raise ValueError(f'Stale physical inventory: {path}')
    spec = importlib.util.spec_from_file_location('prior', EXP / 'exe-inventory-20261116/inventory.py')
    prior = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(prior)
    # The map covers the primary binary: the official DRM-free release, the Steam image without its SteamStub `.bind`
    # section (drm-free-reference-20261127). Its bytes are the inventory's bytes before the wrapper, at the same
    # offsets; the wrapper's rows are left out (they must be unowned: `.bind` is not part of the game).
    target = json.loads((EXP/'drm-free-reference-20261127/target.json').read_bytes())
    summary = dict(summary, file_bytes=target['primary']['size'],
                   sections=[s for s in summary['sections'] if s['name'] != target['wrapper_section']])
    sections = summary['sections']
    blob = (ROOT/'decomp/game/cossacks.exe').read_bytes()
    api, evidence, registrars, sites, literals = api_bindings(sections, blob)
    literal_starts = [a for a,_ in literals]
    observed_data = [(lo, hi, name, 'opengl32.dll!wglGetProcAddress', 'opengl_symbol_name', 'data')
                     for lo, hi, name in opengl_names(blob, summary['binary_sha256'])]
    terrain = terrain_borders_body(blob, summary)
    lo, hi = terrain['va_range']
    name = terrain['symbol']
    supplemental = [(lo, hi, 'world_navigation', 'VMT + CFG: ' + name, lo, name)]
    owner_categories = {}
    if include_batch:
        more_bodies, more_data = batch_records(blob, summary)
        supplemental.extend(more_bodies)
        observed_data.extend(more_data)
        for enabled, filename in (
                (include_residual, 'residual-native.json'),
                (include_followup, 'residual-followup-native.json'),
                (include_bounded, 'residual-bounded-native.json'),
                (include_open, 'residual-open-native.json'),
                (include_refinement, 'residual-refinement-native.json'),
                (include_open_refinement, 'residual-open-refinement-native.json')):
            if not enabled:
                break
            more_bodies, more_owners, more_data = residual_records(blob, summary, filename)
            if owner_categories.keys() & more_owners.keys():
                raise ValueError('Overlapping owner attributions between residual audits')
            owner_categories.update(more_owners)
            supplemental.extend(more_bodies)
            observed_data.extend(more_data)
    observed_data.sort()
    if any(a[1] > b[0] for a, b in zip(observed_data, observed_data[1:])):
        raise ValueError('Overlapping semantic data evidence')
    data_starts = [record[0] for record in observed_data]
    records, bounded = semantic_owners(owners, api, registrars, prior, supplemental)
    starts = [r[0] for r in records]
    totals = defaultdict(Counter)
    api_bytes = Counter()
    bins = defaultdict(Counter)
    recovered_by_category = defaultdict(Counter)
    kinds_by_category = defaultdict(lambda: defaultdict(set))
    size = summary['file_bytes']
    bucket = 16384
    cursor = 0
    physical_data = {'vmt_metadata', 'data_sections'}
    with (physical/'physical-ranges.csv').open(encoding='utf-8') as src, (output/'ranges.csv').open('w', encoding='utf-8-sig', newline='') as dst:
        writer = csv.writer(dst)
        writer.writerow(['file_start','file_end','bytes','VA','section','category','basis','source_bytes','physical_kind','availability','hint','tier','owner_VA','symbol'])
        for r in csv.DictReader(src):
            low, high = int(r['file_start'],16), int(r['file_end'],16)
            if low >= size:
                if r['source_availability'] != 'no_accepted_pascal' or r['section'] != target['wrapper_section']:
                    raise ValueError('Owned or non-wrapper bytes after the primary binary')
                continue
            if cursor != low or high <= low or high > size:
                raise ValueError('Physical gap/overlap')
            base = int(r['va_start'],16) if r['va_start'] else None
            while cursor < high:
                va = None if base is None else base + cursor-low
                end, owner, name = high, None, ''
                key, basis = 'unknown', 'нет установленного назначения'
                if va is not None:
                    i = bisect.bisect_right(starts,va)-1
                    if i >= 0 and va < records[i][1]:
                        _, stop, key, basis, owner, name = records[i]
                        end = min(end,cursor+stop-va)
                    elif i+1 < len(starts):
                        end = min(end,cursor+starts[i+1]-va)
                kind, status = r['physical_kind'], r['source_availability']
                segment_kind = kind
                if basis.startswith('VMT + CFG: ') and kind == 'executable_unresolved':
                    segment_kind = 'vmt_cfg_body'
                elif basis.startswith('Native CFG: ') and kind == 'executable_unresolved':
                    segment_kind = 'native_cfg_body'
                signature = False
                if va is not None:
                    i = bisect.bisect_right(literal_starts,va)-1
                    if i >= 0 and va < literals[i][1]:
                        signature = True
                        end = min(end,cursor+literals[i][1]-va)
                    elif i+1 < len(literals):
                        end = min(end,cursor+literals[i+1][0]-va)
                if signature:
                    if owner is not None:
                        raise ValueError('API declaration overlaps a function')
                    key, basis = 'data', 'Engine API: строка декларации из вызова регистрации'
                    segment_kind = 'api_declaration'
                elif status == 'source_owned_data' or kind in physical_data:
                    key, basis = 'data', kind
                    if status == 'source_owned_data':
                        item = owners[int(r['owner_id'])]
                        basis = item.get('source', 'source-data.json')
                        name = item.get('symbol', name)
                elif kind == 'delphi_string_candidates':
                    key, basis = 'strings', 'заголовок, длина, содержимое и терминатор AnsiString'
                elif kind in {'pe_headers','imports_exports','resources','relocations'}:
                    key, basis = 'pe_services', kind
                elif key == 'unknown':
                    if owner is not None and r['attribution_tier']=='2' and r['system_hint'] not in {'script_api','unknown'}:
                        key, basis = r['system_hint'], 'подсказка описи по функции или принятой партии'
                    else:
                        basis = 'нет установленного назначения'
                    if key == 'unknown' and owner in owner_categories:
                        key, basis = owner_categories[owner]
                        if r['section'] == '.bind':
                            segment_kind = 'pe_wrapper_bootstrap'
                    if owner is None and kind in {'executable_unresolved', 'zero_runs'}:
                        i = bisect.bisect_right(data_starts, cursor) - 1
                        if i >= 0 and cursor < observed_data[i][1]:
                            _, stop, name, basis, segment_kind, key = observed_data[i]
                            end = min(end, stop)
                        elif i + 1 < len(data_starts):
                            end = min(end, data_starts[i + 1])
                length = end-cursor
                credit = length if status in {'installed_pascal','source_owned_data'} else 0
                totals[key]['bytes'] += length
                totals[key]['source'] += credit
                if key == 'api':
                    api_bytes[owner] += length
                writer.writerow([hex(cursor),hex(end),length,hex(va) if va is not None else '',r['section'],SCHEMA[key][0],
                                 basis,credit,kind,status,r['system_hint'],r['attribution_tier'],hex(owner) if owner else '',name])
                for b in range(cursor//bucket,(end-1)//bucket+1):
                    span = min(end,(b+1)*bucket)-max(cursor,b*bucket)
                    bins[b][key] += span
                    kinds_by_category[b][key].add(segment_kind)
                    if credit:
                        recovered_by_category[b][key] += span
                cursor = end
    if cursor != size or sum(t['source'] for t in totals.values()) != summary['primary_metric']['numerator']:
        raise ValueError('Coverage reconciliation failed')
    bin_source = [sum(recovered_by_category[b].values()) for b in bins]
    if sum(bin_source) != summary['primary_metric']['numerator']:
        raise ValueError('Address map source coverage mismatch')
    with (output/'engine-api.csv').open('w',encoding='utf-8-sig',newline='') as f:
        w = csv.writer(f)
        w.writerow(['VA','role','mapped_bytes','signatures_or_names','evidence','registration_sites_VA'])
        for va in sorted(api):
            w.writerow([hex(va),'регистратор' if va in registrars else 'обработчик',api_bytes[va],
                        ' | '.join(sorted(api[va])),' | '.join(sorted(evidence[va])), ' '.join(map(hex,sites[va]))])
    if any(api_bytes[va] == 0 for va in api.keys() & bounded):
        raise ValueError('Missing known API body')
    mem = [[s['name'],s['va']+s['raw_size'],s['virtual_size']-s['raw_size']] for s in sections if s['virtual_size']>s['raw_size']]
    if sum(m[2] for m in mem)!=summary['memory_only_bytes'] or sum(sum(b.values()) for b in bins.values())!=size:
        raise ValueError('Address map reconciliation failed')
    rows = [[k,*SCHEMA[k],v['bytes'],v['source']] for k,v in sorted(totals.items(),key=lambda x:-x[1]['bytes'])]
    report = dict(revision=subprocess.check_output(['git','rev-parse','--short=12','HEAD'],cwd=ROOT,text=True).strip(),
                  file=size,source=summary['primary_metric']['numerator'],ledger_sha256=summary['input_sha256']['recovery/accepted.json'],
                  rows=rows,memory=mem,bucket=bucket,bins=list(bins.values()),callbacks=len(api)-len(registrars),registrars=len(registrars),
                  entry_points=len(bounded),bin_source=bin_source,
                  bin_details=[{k:dict(source=recovered_by_category[b][k], kinds=sorted(kinds_by_category[b][k]))
                                for k in bins[b]} for b in bins],
                  unbounded=len(api.keys()-bounded),scan_sites=sum(map(len,sites.values())),
                  metrics=progress_metrics(summary['primary_metric']['numerator']))
    (output/'summary.json').write_text(json.dumps(report,ensure_ascii=False),encoding='utf-8')
    template = (HERE/'map.html').read_text(encoding='utf-8')
    template = template.replace('/*CATEGORY_NAMES*/null', json.dumps(CATEGORY_NAMES).replace('<', r'\u003c'))
    # Keep data inside the script element even if a future label contains markup.
    def page(data, csv_links):
        encoded = json.dumps(data,ensure_ascii=False).replace('<', r'\u003c')
        return template.replace('/*REPORT*/null',encoded).replace('<!-- LOCAL_CSV_LINKS -->',csv_links)
    links = ('<p class="links"><a href="ranges.csv">Все интервалы CSV</a> · '
             '<a href="engine-api.csv">Обработчики и регистраторы CSV</a></p>')
    (output/'map.html').write_text(page(report,links),encoding='utf-8',newline='\n')
    picture = preview(report)
    (output/'preview.svg').write_bytes(picture)
    if snapshot:
        # The tracked page cannot contain the hash of its own commit.
        stable = {key: value for key,value in report.items() if key != 'revision'}
        snapshot.write_text(page(stable,''),encoding='utf-8',newline='\n')
        if snapshot.parent.resolve() != output.resolve():
            (snapshot.parent/'preview.svg').write_bytes(picture)
    print(json.dumps({k:v for k,v in report.items() if k not in {'bins','bin_source','bin_details','rows'}},ensure_ascii=True))


def build_history(output, accepted_base=None):
    scripts = ROOT / 'docs/recovery-progress-history'
    history = output / 'history'
    history.mkdir(exist_ok=True)
    csv_path = history / 'daily.csv'
    options = ['--accepted-base', accepted_base] if accepted_base else []
    subprocess.run([sys.executable, str(scripts / 'collect.py'), '--coverage-map',
                    str(output / 'summary.json'), '--output', str(csv_path), *options], cwd=ROOT, check=True)
    subprocess.run([sys.executable, str(scripts / 'plot.py'), '--input', str(csv_path),
                    '--output', str(history / 'progress.svg')], cwd=ROOT, check=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('output',type=Path)
    parser.add_argument('--physical',type=Path,help='Existing current physical inventory')
    parser.add_argument('--snapshot',type=Path,help='Also write a standalone HTML map with aggregate data only')
    parser.add_argument('--accepted-base', help='Accepted Git revision for daily coverage reuse')
    parser.add_argument('--omit-native-batch', action='store_true', help='Recreate the input map for the native batch audit')
    parser.add_argument('--omit-residual-audit', action='store_true', help='Recreate the input map for the residual audit')
    parser.add_argument('--omit-residual-followup', action='store_true', help='Recreate the input map for the follow-up audit')
    parser.add_argument('--omit-bounded-audit', action='store_true', help='Recreate the input map for bounded attribution')
    parser.add_argument('--omit-open-audit', action='store_true', help='Recreate the input map for open CODE attribution')
    parser.add_argument('--omit-refinement-audit', action='store_true', help='Recreate the input map for bounded refinement')
    parser.add_argument('--omit-open-refinement', action='store_true', help='Recreate the input map for open refinement')
    args = parser.parse_args()
    args.output.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp:
        physical = args.physical or Path(tmp)
        if not args.physical:
            subprocess.run([sys.executable,str(EXP/'native-index-audit-20261116/physical/inventory.py'),'--output',tmp],check=True)
        produce(physical,args.output,args.snapshot,include_batch=not args.omit_native_batch,
                include_residual=not args.omit_residual_audit,
                include_followup=not args.omit_residual_followup,
                include_bounded=not args.omit_bounded_audit,
                include_open=not args.omit_open_audit, include_refinement=not args.omit_refinement_audit,
                include_open_refinement=not args.omit_open_refinement)
    build_history(args.output.resolve(), args.accepted_base)
