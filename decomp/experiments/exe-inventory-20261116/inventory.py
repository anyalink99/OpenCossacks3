"""Read-only, approximate EXE inventory. No recovery credit or build inputs changed.

Physical byte accounting is exact; subsystem attribution is explicitly heuristic.
Only the standard library is required. See the adjacent README.md.
"""
from __future__ import annotations

import argparse
from collections import Counter, defaultdict
import csv
import hashlib
import json
from pathlib import Path
import re
import struct

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
KINDS = [
    'unmapped_file', 'pe_headers', 'resources', 'relocations', 'imports_exports',
    'data_sections', 'executable_unresolved', 'indexed_pascal', 'indexed_remaining',
    'proved_outside_index', 'vmt_metadata', 'delphi_string_candidates', 'zero_runs',
]
SYSTEMS = [
    'unknown', 'rtl_vcl', 'script_api', 'script_compiler', 'gameplay',
    'world_navigation', 'render_assets', 'persistence', 'network', 'audio',
    'game_ui_tools', 'math_containers', 'pe_services',
]
LABELS = dict(zip(SYSTEMS, [
    'Не определено', 'Delphi RTL/VCL и компоненты', 'Скриптовые API',
    'Скриптовый компилятор', 'Игровая логика, группы, камера',
    'Мир, рельеф, навигация', 'Рендер, модели, эффекты', 'Сериализация и архивы',
    'Сеть и Steam', 'Звук', 'Игровой UI и редакторы', 'Математика и контейнеры',
    'Служебные PE-области',
]))


def subsystem(unit: str) -> str:
    """Semantic grouping of explicit unit names, never anonymous _Unit numbers."""
    u = unit.lower()
    if not u or u.startswith('_unit'):
        return 'unknown'
    if u.startswith(('xdscript', 'xdmscript')):
        return 'script_api'
    if u.startswith(('ds', 'x64_')):
        return 'script_compiler'
    if u.startswith(('id', 'xlan', 'xinternet', 'xsteam', 'sckt', 'winsock')):
        return 'network'
    if any(s in u for s in ('sound', 'openal', 'fmod')):
        return 'audio'
    if u in {'oswapplicationfileio', 'oswfilestream', 'oswserializer', 'oswpersistentclasses',
             'oswpak', 'oswzipfile', 'zlib', 'zlibconst'} or u.startswith('xrecord'):
        return 'persistence'
    if u.startswith(('xgui', 'xgroupgui', 'xeditor', 'frm', 'xbutton', 'xcursor', 'xfont',
                     'xwidefont', 'xeditcontrol', 'xprogress', 'xgraphdebug', 'xperformance')) or u in {'oswgui', 'oswbitmapfont', 'oswwindowsfont'}:
        return 'game_ui_tools'
    if u.startswith(('xterrain', 'xheight', 'xpath', 'xtopology', 'xworld', 'xmap', 'xglobal',
                     'xcastle', 'xwall', 'xtile', 'xpattern', 'xcliff', 'xwaterfield',
                     'xtracknode', 'xgameobjectsgrid', 'xairegion',
                     'xcollision', 'xspacepartition', 'xcover')):
        return 'world_navigation'
    if u.startswith(('xgameobject', 'xgroup', 'xplayer', 'xrace', 'xtown', 'xbehaviour',
                     'xquery', 'xstate', 'xmovement', 'xcamera', 'xtrackpoint', 'xtrigger',
                     'xcmd', 'xscenario', 'xmanager', 'xobjectcollection')):
        return 'gameplay'
    if u.startswith(('oswgeometry', 'oswvector', 'oswcollection', 'oswgraph', 'oswutils',
                     'oswstrings', 'oswregexpr', 'xmath', 'xhash', 'xbits', 'xvector')):
        return 'math_containers'
    if u.startswith(('osw', 'xrender', 'xshader', 'xlight', 'xshadow', 'xsky', 'xcloud',
                     'xstar', 'xphdr', 'xlod', 'xbaseactor', 'xparticle', 'xtracer', 'xobjecteffect',
                     'xviewer', 'xviewfrustum', 'xanimation', 'xdecal', 'xmaterial',
                     'xresource', 'xmesh', 'xfow', 'xhorizon', 'xwater', 'xenvironment',
                     'xair', 'xhighlight', 'xvideo')) or u in {'jpeg', 'jconsts', 'filelwo', 'dds', 'tga'}:
        return 'render_assets'
    if u.startswith(('tnt', 'syn', 'fastmm')) or u in {
        'system','sysinit','sysutils','sysconst','rtlconsts','variants','varutils',
        'typinfo','classes','types','windows','messages','activex','math','strutils',
        'graphics','controls','forms','stdctrls','comctrls','extctrls','grids','menus',
        'dialogs','extdlgs','buttons','actnlist','stdactns','extactns','listactns',
        'imglist','registry','inifiles','syncobjs','contnrs','clipbrd','consts','themes',
        'uxtheme','commctrl','commdlg','comconst','comstrs','flatsb','multimon',
        'mask','maskutils','toolwin','helpintfs','winhelpviewer','appevnts',
        'oleconst','oleserver','wsdlintf','debug','dbgctrl','winmain'}:
        return 'rtl_vcl'
    return 'unknown'


def proof_group(sources: list[str]) -> str:
    """Fallback ONLY for already accepted intervals, not their neighbours."""
    names = sorted(s.split('/')[2] for s in sources if s.startswith('decomp/experiments/'))
    name = names[0] if names else '|'.join(sources)
    if name.startswith(('script-', 'fast-script-')): return 'script_api'
    batch = re.match(r'save-replay-(\d+)', name)
    if batch:
        n = int(batch[1])
        return 'world_navigation' if 20 <= n <= 35 else 'persistence'
    if 'camera-' in name or name == 'recovered/project.json:set11': return 'gameplay'
    if name.startswith(('object-graph-', 'archive-', 'sequential-')) or name == 'recovered/project.json:set40': return 'persistence'
    if name.startswith(('fast-engine-', 'group-', 'contact-', 'fast-track-')): return 'gameplay'
    if name.startswith(('terrain-', 'sector-', 'heightfield-')): return 'world_navigation'
    if name.startswith(('opengl-', 'asset-', 'scene-', 'environment-', 'model-', 'mesh-', '3ds-',
                        'render-', 'glscene-', 'water-', 'md2-', 'texture-', 'bitmap-',
                        'fast-effects-', 'fast-lens-', 'fast-behaviours-')): return 'render_assets'
    if name.startswith(('math-', 'geometry-', 'fast-library-')): return 'math_containers'
    if name.startswith(('network-',)): return 'network'
    if name.startswith(('audio-', 'fast-sound-')): return 'audio'
    if name.startswith(('gui-', 'native-tools-')): return 'game_ui_tools'
    if name.startswith(('synedit-', 'official-vcl-', 'fast-vcl-', 'fast-classes-',
                        'fast-synedit-', 'fast-rtl-', 'fast-sysutils-', 'fast-tnt-',
                        'fast-typinfo-', 'unicode-', 'ui-unicode-', 'ui-synedit-', 'regex-')): return 'rtl_vcl'
    return 'unknown'


def require(condition, message):
    if not condition: raise ValueError(message)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--exe', type=Path, default=ROOT/'decomp/game/cossacks.exe')
    parser.add_argument('--output', type=Path, default=HERE/'report')
    parser.add_argument('--ranges', action='store_true', help='Also export detailed physical spans CSV')
    args = parser.parse_args()
    inputs = {}
    def load(relative):
        data = (ROOT/relative).read_bytes()
        inputs[relative] = hashlib.sha256(data).hexdigest()
        return json.loads(data)
    ledger = load('recovery/accepted.json')
    index = load('decomp/reference/native_ranges.json')
    metadata = load('decomp/reference/delphi_metadata.json')
    links = load('decomp/reference/metadata_links.json')
    inventory = load('decomp/reference/pe_inventory.json')
    compiler_research = load('decomp/experiments/script-engine-20261025/fingerprint.json')
    blob = args.exe.read_bytes()
    digest = hashlib.sha256(blob).hexdigest()
    require(digest == ledger['binary_sha256'] == inventory['input_sha256'], 'Wrong EXE hash')
    require(inputs['decomp/reference/native_ranges.json'] == ledger['index_sha256'], 'Wrong index hash')
    require(all(x['input_sha256'] == digest for x in [metadata, links]), 'Wrong metadata image')
    require(compiler_research['binary_sha256'] == digest, 'Wrong compiler research image')
    inputs[Path(__file__).relative_to(ROOT).as_posix()] = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    u16 = lambda off: struct.unpack_from('<H', blob, off)[0]
    u32 = lambda off: struct.unpack_from('<I', blob, off)[0]
    require(blob[:2] == b'MZ', 'Not MZ')
    pe = u32(0x3c)
    require(blob[pe:pe+4] == b'PE\0\0' and u16(pe+24) == 0x10b, 'Not PE32')
    base, header_size = u32(pe+52), u32(pe+84)
    sections = []
    for n in range(u16(pe+6)):
        off = pe+24+u16(pe+20)+n*40
        vs, rva, size, raw = struct.unpack_from('<IIII', blob, off+8)
        sections.append(dict(name=blob[off:off+8].rstrip(b'\0').decode('ascii'),
            va=base+rva, virtual_size=vs, raw_size=size, raw_offset=raw,
            executable=bool(u32(off+36)&0x20000000)))
    require(len(blob) == inventory['size'], 'Wrong file size')
    expected_sections = {s['name']:s for s in inventory['sections']}
    for s in sections:
        exp = expected_sections[s['name']]
        require((s['va'],s['virtual_size'],s['raw_size']) == (exp['address'],exp['virtual_size'],exp['raw_size']), 'Section mismatch')
        require(hashlib.sha256(blob[s['raw_offset']:s['raw_offset']+s['raw_size']]).hexdigest() == exp['sha256'], 'Section hash mismatch')

    def offsets(a, b):
        if b <= a: return None
        for s in sections:
            if s['va'] <= a and b <= s['va']+s['raw_size']:
                return s['raw_offset']+a-s['va'], s['raw_offset']+b-s['va']
        return None
    def sec_at(a):
        return next((s for s in sections if s['va'] <= a < s['va']+s['raw_size']), None)

    size = len(blob)
    kind, system, confidence = bytearray(size), bytearray(size), bytearray(size)
    indexed, proved = bytearray(size), bytearray(size)
    # Confidence codes: 0 unknown; 1 address neighbourhood; 2 exact entry/proof hint;
    # 3 bounded metadata or physical PE service. These are not proof confidence scores.
    def paint(buf, a, b, value): buf[a:b] = bytes([value])*(b-a)
    paint(kind,0,header_size,KINDS.index('pe_headers'))
    paint(system,0,header_size,SYSTEMS.index('pe_services'))
    paint(confidence,0,header_size,3)
    owned = bytearray(size)
    paint(owned,0,header_size,1)
    for s in sections:
        a,b = s['raw_offset'],s['raw_offset']+s['raw_size']
        require(b <= size and not any(owned[a:b]), 'Overlapping/out-of-file raw section')
        paint(owned,a,b,1)
        category = 'executable_unresolved' if s['executable'] else {'.rsrc':'resources','.reloc':'relocations','.idata':'imports_exports','.edata':'imports_exports'}.get(s['name'],'data_sections')
        paint(kind,a,b,KINDS.index(category))
        if category in {'resources','relocations','imports_exports'}:
            paint(system,a,b,SYSTEMS.index('pe_services')); paint(confidence,a,b,3)
    for entry in index['ranges'].values():
        for c in entry['chunks']:
            mapped = offsets(c['start'],c['end'])
            require(mapped is not None,'Indexed interval is not file-backed')
            a,b = mapped
            require(not any(indexed[a:b]),'Overlapping index intervals')
            paint(indexed,a,b,1); paint(kind,a,b,KINDS.index('indexed_remaining'))
    for f in ledger['functions']:
        for lo,hi in f['ranges']:
            mapped = offsets(lo,hi)
            require(mapped is not None,'Proved interval is not file-backed')
            a,b = mapped
            paint(proved,a,b,1)
            for pos in range(a,b):
                kind[pos] = KINDS.index('indexed_pascal' if indexed[pos] else 'proved_outside_index')

    # IDR symbols are labels, NOT body boundaries. Use same-unit flanking labels
    # only as a low-confidence region hint, with no extrapolation at unit edges.
    map_data = (ROOT/'derived/cossacks_idr.map').read_bytes()
    inputs['derived/cossacks_idr.map'] = hashlib.sha256(map_data).hexdigest()
    labels = {}
    rejected_map = []
    for line in map_data.decode('utf-8',errors='replace').splitlines():
        match = re.match(r'\s+0001:([0-9A-Fa-f]{8})\s+(\S+)',line)
        if not match or '.' not in match[2]: continue
        a = base+0x1000+int(match[1],16)
        suffix = re.search(r'_([0-9A-Fa-f]{8})$',match[2])
        if suffix and int(suffix[1],16) != a:
            rejected_map.append(match[2]); continue
        if sec_at(a): labels[a] = match[2].split('.')[0]
    ordered = sorted(labels.items())
    for (a,unit),(b,next_unit) in zip(ordered,ordered[1:]):
        group = subsystem(unit)
        if unit != next_unit or group == 'unknown' or b-a > 65536: continue
        mapped = offsets(a,b)
        if not mapped or not sec_at(a)['executable']: continue
        x,y=mapped
        paint(system,x,y,SYSTEMS.index(group));paint(confidence,x,y,1)
    exact_units = {r['address']:r['candidate_units'] for r in links['entrypoints'] if offsets(r['address'],r['address']+1)}
    conflicts = []
    def group_at(va):
        candidates = {subsystem(u) for u in exact_units.get(va,[])}
        named = subsystem(labels.get(va,''))
        # RTTI often lists inheriting users of a shared implementation. Prefer a
        # named IDR implementation unit; keep divergent user hints as diagnostics.
        if named != 'unknown':
            if candidates-{'unknown',named}: conflicts.append(va)
            return named
        if len(candidates)>1: return 'unknown'
        return next(iter(candidates),'unknown')
    def assign_ranges(ranges, group):
        if group == 'unknown': return
        for lo,hi in ranges:
            mapped=offsets(lo,hi)
            if mapped:
                x,y=mapped;paint(system,x,y,SYSTEMS.index(group));paint(confidence,x,y,2)
    for va,entry in index['ranges'].items():
        assign_ranges([(c['start'],c['end']) for c in entry['chunks']],group_at(int(va)))
    for f in ledger['functions']:
        group = group_at(f['va'])
        if group == 'unknown': group = proof_group(f['proof_sources'])
        assign_ranges(f['ranges'],group)

    # This is an explicitly documented inspection window, NOT an ownership span.
    # Fill unknown attribution only, and keep it in the weakest evidence tier.
    window = [int(v,16) for v in compiler_research['inspection_window']]
    window_added=0
    mapped=offsets(*window)
    require(mapped is not None, 'Compiler inspection window not file-backed')
    for p in range(*mapped):
        if system[p]==0:
            system[p]=SYSTEMS.index('script_compiler');confidence[p]=1;window_added+=1

    # Only bound and validate small metadata records; never claim an entire RTTI
    # graph or VMT neighbourhood as data just because a pointer exists there.
    metadata_checks=Counter()
    def bounded_data(lo,hi,group):
        mapped=offsets(lo,hi)
        if not mapped:return
        a,b=mapped
        for p in range(a,b):
            if kind[p]==KINDS.index('executable_unresolved'):
                kind[p]=KINDS.index('vmt_metadata')
                if group != 'unknown':system[p]=SYSTEMS.index(group);confidence[p]=3
    for cls in metadata['classes']:
        vmt=cls['vmt']; header=cls['vmt_header']; group=subsystem(cls.get('unit') or '')
        at=offsets(vmt-76,vmt-72)
        if not at or u32(at[0])!=vmt:
            metadata_checks['vmt_rejected']+=1;continue
        require(header==vmt-76,'Unexpected Delphi VMT header layout')
        bounded_data(header,vmt,group);metadata_checks['vmt_headers']+=1
        for method in cls['virtual_methods']:
            slot=vmt+method['offset']; at=offsets(slot,slot+4)
            if at and u32(at[0])==method['address']:
                bounded_data(slot,slot+4,group);metadata_checks['vmt_slots']+=1
            else:metadata_checks['slot_rejected']+=1
        at=offsets(vmt-44,vmt-40)
        if at:
            nameva=u32(at[0]); nameat=offsets(nameva,nameva+1)
            if nameat:
                length=blob[nameat[0]]; dataat=offsets(nameva+1,nameva+1+length)
                if dataat and blob[dataat[0]:dataat[1]]==cls['name'].encode('ascii',errors='replace'):
                    bounded_data(nameva,nameva+length+1,group)
        rtti=cls.get('rtti') or 0; at=offsets(rtti,rtti+2)
        if at:
            length=blob[at[0]+1]; dataat=offsets(rtti+2,rtti+2+length)
            if dataat and blob[dataat[0]:dataat[1]]==cls['name'].encode('ascii',errors='replace'):
                bounded_data(rtti,rtti+length+2,group)

    # Static Delphi AnsiString candidates: refcount=-1, sane byte length, terminator,
    # printable payload. Heuristic only, deliberately exclude indexed/proved bytes.
    string_count=0
    for s in sections:
        if not s['executable']:continue
        lo,hi=s['raw_offset'],s['raw_offset']+s['raw_size']
        pos=lo
        while True:
            pos=blob.find(b'\xff\xff\xff\xff',pos,hi-8)
            if pos<0:break
            length=u32(pos+4)
            end=pos+8+length+1
            if 4<=length<=100000 and end<=hi and blob[end-1]==0:
                payload=blob[pos+8:end-1]
                printable=all(v in (9,10,13) or 32<=v<127 or v>=160 for v in payload)
                if printable and all(k==KINDS.index('executable_unresolved') for k in kind[pos:end]):
                    paint(kind,pos,end,KINDS.index('delphi_string_candidates'));string_count+=1
            pos+=1
        for m in re.finditer(b'\x00{16,}',blob[lo:hi]):
            a,b=lo+m.start(),lo+m.end()
            for p in range(a,b):
                if kind[p]==KINDS.index('executable_unresolved'):kind[p]=KINDS.index('zero_runs')

    totals=Counter(kind)
    require(sum(totals.values())==size,'Physical total mismatch')
    require(sum(indexed)==ledger['denominator']['indexed_bytes'],'Index total mismatch')
    require(totals[KINDS.index('indexed_pascal')]==ledger['source']['indexed_bytes'],'Indexed Pascal mismatch')
    require(sum(proved)==ledger['source']['full_proved_bytes'],'Full proof union mismatch')
    require(totals[KINDS.index('proved_outside_index')]==ledger['source']['outside_index_bytes'],'Outside proof mismatch')
    cross=Counter(zip(system,kind,confidence))
    systems=[]
    for n,key in enumerate(SYSTEMS):
        rows=[(k,c,v) for (s,k,c),v in cross.items() if s==n]
        systems.append(dict(system=key,label=LABELS[key],file_bytes=sum(v for k,c,v in rows),
            indexed_bytes=sum(v for k,c,v in rows if KINDS[k] in {'indexed_pascal','indexed_remaining'}),
            recovered_indexed_bytes=sum(v for k,c,v in rows if KINDS[k]=='indexed_pascal'),
            outside_index_bytes=sum(v for k,c,v in rows if KINDS[k] not in {'indexed_pascal','indexed_remaining'}),
            neighbourhood_only_bytes=sum(v for k,c,v in rows if c==1),
            entry_or_proof_hint_bytes=sum(v for k,c,v in rows if c==2),
            bounded_metadata_or_pe_bytes=sum(v for k,c,v in rows if c==3)))
    require(sum(r['indexed_bytes'] for r in systems)==sum(indexed),'System/index total mismatch')
    # Anonymous MAP units are useful next-audit targets, not identified subsystems.
    unit_rows=defaultdict(lambda:Counter(functions=0,indexed_bytes=0,recovered_indexed_bytes=0))
    for va,entry in index['ranges'].items():
        unit=labels.get(int(va),'no_exact_idr_label')
        row=unit_rows[unit];row['functions']+=1
        for c in entry['chunks']:
            a,b=offsets(c['start'],c['end']);row['indexed_bytes']+=b-a;row['recovered_indexed_bytes']+=sum(proved[a:b])
    report=dict(schema=1,actor='Niotid',status='preliminary_inventory_not_recovery_proof',
        binary_sha256=digest,file_bytes=size,input_sha256=inputs,sections=sections,
        memory_only_bytes=sum(max(0,s['virtual_size']-s['raw_size']) for s in sections),
        physical_bytes={KINDS[k]:v for k,v in sorted(totals.items())},systems=systems,
        metadata_checks=dict(metadata_checks),static_ansistring_candidates=string_count,
        idr_labels=len(labels),rejected_map_labels=rejected_map,
        research_window_hint=dict(system='script_compiler',va_range=window,bytes_added=window_added,
                                  basis='Documented inspection window, not proved ownership'),
        conflicting_subsystem_entries=sorted(set(conflicts)),
        method={'subsystems':'Approximate semantic unit grouping. Exact entry hints override same-unit IDR flanks (max 65536 bytes). Named IDR units take precedence over inherited RTTI user candidates. Accepted proof-batch fallback applies only to accepted ranges. The documented compiler inspection window fills unknown attribution at the weakest tier. No other neighbourhood extrapolation across unit boundaries. Unknown stays unknown.',
                'physical':'Nonoverlapping file partition: indexed/proved intervals take precedence over validated bounded VMT headers/slots/names, then static AnsiString candidates, then zero runs. Unresolved executable bytes can be code OR data.',
                'limitations':['IDR unit labels and semantic grouping are hints, not recovered original source boundaries.',
                    'No fresh disassembly, no code/data completeness claim, no denominator change.',
                    'Zero runs are not proven padding; static string candidates may be false positives.',
                    'Outside-index proved intervals may include owned tables and cleanup tails, not only instructions.',
                    'BSS/TLS memory-only bytes are excluded from the file pie. Subsystem sizes are not effort estimates.']})
    args.output.mkdir(parents=True,exist_ok=True)
    (args.output/'summary.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8',newline='\n')
    def write_csv(name, rows):
        with (args.output/name).open('w',encoding='utf-8-sig',newline='') as stream:
            w=csv.DictWriter(stream,fieldnames=list(rows[0]),lineterminator='\n');w.writeheader();w.writerows(rows)
    write_csv('systems.csv',systems)
    write_csv('units.csv',[dict(unit=k,**v) for k,v in sorted(unit_rows.items(),key=lambda pair:-pair[1]['indexed_bytes'])])
    physical_labels = dict(zip(KINDS,[
        'Неотнесённые байты файла','PE-заголовки','Ресурсы','Релокации','Импорт/экспорт',
        'Секции DATA/.rdata','Неопределённая смесь кода и данных в исполняемых секциях',
        'Доказанный Pascal внутри индекса','Остальной индекс','Доказанные интервалы вне индекса',
        'Проверенные фрагменты VMT/метаданных','Кандидаты на статические AnsiString',
        'Нулевые блоки: назначение не доказано']))
    lines=['# Снимок учёта EXE','',f'EXE SHA-256: `{digest}`.',
           f'Ledger SHA-256: `{inputs["recovery/accepted.json"]}`.',
           '', 'Получен `inventory.py`; методика — [README.md](../README.md).',
           '', '## Непересекающийся учёт файла', '', '| Область | Байты | % EXE |', '| --- | ---: | ---: |']
    for k,v in report['physical_bytes'].items():
        lines.append(f'| {physical_labels[k]} | {v:,} | {100*v/size:.3f}% |'.replace(',',' '))
    lines.extend([f'| **Всего** | **{size:,}** | **100%** |'.replace(',',' '),'',
        f'Отдельно: {report["memory_only_bytes"]:,} байт виртуального BSS/TLS, не занимающих места в файле.'.replace(',',' '),
        '', '## Предварительная принадлежность подсистемам', '',
        'Это приписанные байты, не полные размеры подсистем и не процент их готовности. Неизвестные байты могут относиться к любой строке.', '',
        '| Система | Весь файл, байт | В индексе | Вне индекса | Из всего: лишь региональная гипотеза |',
        '| --- | ---: | ---: | ---: | ---: |'])
    for r in sorted(systems,key=lambda r:-r['file_bytes']):
        lines.append(f'| {r["label"]} | {r["file_bytes"]:,} | {r["indexed_bytes"]:,} | {r["outside_index_bytes"]:,} | {r["neighbourhood_only_bytes"]:,} |'.replace(',',' '))
    lines.extend(['', '## Крупнейшие неименованные группы IDR', '',
        'Это адресные ярлыки исследовательской карты, а не установленные исходные модули.', '',
        '| Ярлык | Индексированные байты | Уже доказано из Pascal |', '| --- | ---: | ---: |'])
    anonymous=[(k,v) for k,v in unit_rows.items() if k.startswith('_Unit') or k=='no_exact_idr_label']
    for k,v in sorted(anonymous,key=lambda pair:-pair[1]['indexed_bytes'])[:15]:
        lines.append(f'| `{k}` | {v["indexed_bytes"]:,} | {v["recovered_indexed_bytes"]:,} |'.replace(',',' '))
    (args.output/'tables.md').write_text('\n'.join(lines)+'\n',encoding='utf-8',newline='\n')
    if args.ranges:
        with (args.output/'physical-ranges.csv').open('w',encoding='utf-8',newline='') as stream:
            w=csv.writer(stream);w.writerow(['file_start','file_end','bytes','kind','system','attribution_tier'])
            a=0
            for p in range(1,size+1):
                if p==size or (kind[p],system[p],confidence[p]) != (kind[a],system[a],confidence[a]):
                    w.writerow([hex(a),hex(p),p-a,KINDS[kind[a]],SYSTEMS[system[a]],confidence[a]]);a=p
    print(json.dumps({'file_bytes':size,'physical_bytes':report['physical_bytes'],
        'subsystem_unknown_bytes':systems[0]['file_bytes'],'output':str(args.output)},ensure_ascii=True,indent=2))


if __name__=='__main__':
    main()
