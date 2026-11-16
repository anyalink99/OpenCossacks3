"""Fresh strict proof + D7 MAP line ranges for the accepted diagnostic Pascal module."""
import base64
import hashlib
import importlib.util
import json
from pathlib import Path
import re

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]


def create():
    path=ROOT/'decomp/experiments/script-diagnostics-20261116/build.py'
    spec=importlib.util.spec_from_file_location('_native_pascal_map',path)
    b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
    report,c,n,index,names,bindings,out,cfg=b.run()
    frozen=json.loads((path.parent/'proof.json').read_bytes())
    expected={r['symbol']:r for r in frozen['functions']}
    for row in report['functions']:
        old=expected[row['symbol']]
        assert all(row[key]==old[key] for key in ('va','size','native','code','compiled_sha256','native_sha256','instruction_sizes'))
    assert report['sources']==frozen['sources']
    text=(out/b.UNIT/'build/ScriptDiagnosticsProbe.map').read_text()
    lines={}; source=None
    for line in text.splitlines():
        header=re.fullmatch(r'Line numbers for (\w+)\(([^)]+)\) segment \.text',line.strip())
        if header:
            source=header[2]; lines[source]=[];continue
        if source:
            for number,segment,offset in re.findall(r'(\d+)\s+([0-9A-F]{4}):([0-9A-F]{8})',line):
                assert int(segment,16)==1
                address=c.OPTIONAL_HEADER.ImageBase+c.sections[0].VirtualAddress+int(offset,16)
                lines[source].append((address,int(number)))
            if line and not line[0].isspace(): source=None
    files={}; functions=[]
    for row in report['functions']:
        file=row['symbol'].split('.')[0]+'.pas'
        raw=(ROOT/'decomp/recovered'/b.UNIT/file).read_bytes()
        assert hashlib.sha256(raw).hexdigest()==report['sources'][file]
        files[file]=dict(path='decomp/recovered/'+b.UNIT+'/'+file,sha256=report['sources'][file],content_b64=base64.b64encode(raw).decode(),encoding='utf-8')
        start,end=row['compiled_va'],row['compiled_va']+row['size']
        candidates=sorted(set((a,line) for a,line in lines.get(file,[]) if start<=a<end))
        assert len({a for a,_ in candidates})==len(candidates), 'Ambiguous compiler line address'
        instruction_offsets={i.address-start for i in b.decode(bytes.fromhex(row['code']),start)}
        spans=[]
        for j,(address,line) in enumerate(candidates):
            assert address-start in instruction_offsets
            upper=candidates[j+1][0] if j+1<len(candidates) else end
            assert 1<=line<=len(raw.decode('utf-8').splitlines())
            spans.append(dict(start=row['va']+address-start,end=row['va']+upper-start,line=line))
        functions.append(dict(symbol=row['symbol'],file=file,start=row['va'],end=row['va']+row['size'],native_sha256=row['native_sha256'],native=row['native'],instruction_offsets=sorted(instruction_offsets),spans=spans))
    result=dict(schema=1,baseline_sha256=hashlib.sha256((ROOT/'decomp/game/cossacks.exe').read_bytes()).hexdigest(),
                proof_path=path.parent.relative_to(ROOT).as_posix()+'/proof.json',proof_sha256=hashlib.sha256((path.parent/'proof.json').read_bytes()).hexdigest(),
                map_sha256=hashlib.sha256(text.encode()).hexdigest(),files=files,functions=functions,native_execution=False,
                claim='Compiler line assignments for 26 already accepted full Pascal bodies; no new source credit; not original developer line numbers')
    destination=ROOT/'.local/diagnostics-native/pascal-lines.json'
    destination.parent.mkdir(parents=True,exist_ok=True)
    destination.write_bytes((json.dumps(result,indent=2)+'\n').encode('utf-8'))
    print(json.dumps(dict(functions=len(functions),line_spans=sum(len(f['spans']) for f in functions),native_execution=False)))


def annotate(report, packet, build_report):
    """Supplement D's module/RVA result; never override script resolution."""
    assert packet['schema']==1 and packet['baseline_sha256']==build_report['baseline_sha256']
    assert report['build_sha256']==build_report['diagnostic_sha256']
    exclusions=[(r['va'],r['va']+r['size']) for r in build_report['sites'] if r['size']]
    for frame in report['frames']:
        if frame.get('module_id')!='game' or frame.get('pc_kind')!='fault' or frame.get('method')!='context':continue
        pc=frame['pc']
        if any(lo<=pc<hi for lo,hi in exclusions):continue
        candidates=[f for f in packet['functions'] if f['start']<=pc<f['end']]
        if len(candidates)!=1:continue
        function=candidates[0]
        raw=bytes.fromhex(function['native'])
        assert hashlib.sha256(raw).hexdigest()==function['native_sha256']
        if pc-function['start'] not in function['instruction_offsets']:continue
        entries=[s for s in function['spans'] if s['start']<=pc<s['end']]
        if len(entries)!=1:continue
        source=packet['files'][function['file']];raw=base64.b64decode(source['content_b64'],validate=True)
        assert hashlib.sha256(raw).hexdigest()==source['sha256']
        line=entries[0]['line']
        frame['recovered_pascal']=dict(path=source['path'],line=line,excerpt=raw.decode(source['encoding']).splitlines()[line-1],symbol=function['symbol'],source_sha256=source['sha256'],precision='compiler-line',reason='Line of recovered Pascal assigned by D7 MAP after full exact body proof; not an original developer line number')
    return report


if __name__=='__main__':create()
