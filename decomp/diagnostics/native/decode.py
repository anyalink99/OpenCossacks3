"""Convert owned native journal files into validated G0 packets and offline reports.

No DLL loading, ctypes, subprocesses, native execution, installed-script rereads,
or heuristics that promote a statement anchor to an exact fault instruction.
"""
import argparse
import base64
import copy
import hashlib
import json
from pathlib import Path
import struct
import sys
import zlib

sys.path.insert(0, str(Path(__file__).resolve().parents[3]))
from decomp.diagnostics.contracts import wire
from decomp.diagnostics.source.provenance import SourceMapBuilder
from decomp.diagnostics.code.map_builder import MapBuilder, GenerationRegistry
from decomp.diagnostics.capture.decode_core import REGISTER_OFFSETS
from decomp.diagnostics.resolve.resolver import resolve, text_report

HEADER = struct.Struct('<IIIIQII9I')
FAULT_SIZE = 17208
MAX_JOURNAL = 1024*1024*1024


def b64(data): return base64.b64encode(data).decode('ascii')
def words(data):
    wire.check(len(data)%4 == 0, 'Misaligned DWORD payload')
    return struct.unpack('<'+'I'*(len(data)//4), data)


def read_records(path):
    """Ignore only an incomplete final write; reject corrupt/interior records."""
    wire.check(path.stat().st_size <= MAX_JOURNAL+32*1024*1024, 'Journal exceeds native bound')
    result, warnings = [], []
    with path.open('rb') as stream:
        while True:
            raw = stream.read(HEADER.size)
            if not raw: break
            if len(raw) != HEADER.size:
                warnings.append('Incomplete final journal header'); break
            magic,size,kind,thread,seq,site,partial,*regs = HEADER.unpack(raw)
            wire.check(magic==0x314a3343 and HEADER.size+4<=size<=128*1024*1024, 'Bad native journal header')
            data=stream.read(size-HEADER.size)
            if len(data)!=size-HEADER.size:
                warnings.append('Incomplete final journal payload'); break
            wire.check(zlib.crc32(raw+data[:-4])==struct.unpack('<I',data[-4:])[0], 'Native journal checksum mismatch')
            data=data[:-4]
            blobs, at = {}, 0
            while at<len(data):
                wire.check(at+8<=len(data), 'Truncated blob header')
                tag,n=struct.unpack_from('<II',data,at); at+=8
                wire.check(tag not in blobs and at+n<=len(data), 'Duplicate/truncated native blob')
                blobs[tag]=data[at:at+n]; at+=n
            result.append(dict(kind=kind,thread=thread,sequence=seq,site=site,partial=partial,
                               regs=dict(zip(('edi','esi','ebp','saved_esp','ebx','edx','ecx','eax','flags'),regs)),blobs=blobs))
    result.sort(key=lambda r:r['sequence'])
    wire.check(len({r['sequence'] for r in result})==len(result), 'Repeated native journal sequence')
    return result,warnings


def read_faults(path):
    raw=path.read_bytes()
    wire.check(len(raw)==72+16*FAULT_SIZE, 'Native fault file size mismatch')
    magic,version,size,count,next_slot,dropped,failed,base,image_size,cp=struct.unpack_from('<10I',raw)
    wire.check((magic,version,size,count)==(0x31463343,1,FAULT_SIZE,16), 'Unsupported native fault ABI')
    info=dict(build_sha256=raw[40:72].hex(),image_base=base,image_size=image_size,code_page=cp,
              dropped=dropped,journal_failed=failed)
    faults=[]
    for n in range(16):
        start=72+n*FAULT_SIZE; committed,thread,seq=struct.unpack_from('<IIQ',raw,start)
        if committed in (0,0xffffffff): continue  # Empty or interrupted writer slot.
        wire.check(committed==1, 'Invalid fault commit marker')
        code,flags,address,nparams=struct.unpack_from('<4I',raw,start+16)
        wire.check(nparams<=15, 'Invalid exception parameter count')
        parameters=list(struct.unpack_from('<15I',raw,start+32))[:nparams]
        context_size,stack_addr,stack_size,partial=struct.unpack_from('<4I',raw,start+92)
        wire.check(context_size==716 and stack_size<=16384, 'Invalid native snapshot bounds')
        context=raw[start+108:start+824]
        context_flags=struct.unpack_from('<I',context)[0]
        wire.check(context_flags&0x10003==0x10003, 'Missing x86 control/integer CONTEXT')
        registers={name:struct.unpack_from('<I',context,offset)[0] for name,offset in REGISTER_OFFSETS.items()}
        wire.check(registers['esp']==stack_addr, 'Stack/CONTEXT mismatch')
        faults.append(dict(thread=thread,sequence=seq,code=code,flags=flags,address=address,parameters=parameters,
                           registers=registers,context=context,stack_address=stack_addr,
                           stack=raw[start+824:start+824+stack_size],partial=partial))
    wire.check(len({f['sequence'] for f in faults})==len(faults), 'Duplicate native fault sequence')
    return info,sorted(faults,key=lambda f:f['sequence'])


class Replay:
    def __init__(self, session, build, encoding='latin-1'):
        self.session,self.build,self.encoding=session,build,encoding
        self.registry=GenerationRegistry(session,build)
        self.loaded={}; self.contexts={}; self.streams={}; self.pending={}; self.encoders={}
        self.ready={}; self.owners={}; self.sources={}; self.generations={}; self.warnings=[]
        self.partial=False

    def context(self, row):
        stack=self.contexts.get(row['thread'],[])
        # Ignore stale frames left by exceptional unwinding. Stack grows downward.
        sp=row['regs']['saved_esp']+4
        while stack and sp>stack[-1]['stack']:
            stack.pop()
        return stack[-1] if stack else None

    def source(self, raw, map_id):
        candidates=[b for old,b in self.loaded.values() if old==raw]
        fingerprints={wire.canonical(b._packet()) for b in candidates}
        if candidates and len(fingerprints)==1:
            b=copy.deepcopy(candidates[0]); b.map_id=map_id; return b
        b=SourceMapBuilder(map_id,encoding=self.encoding)
        b.append('unknown-input',raw,precision='synthetic',reason='Compiler input has no unambiguous observed loader provenance',outcome='generated')
        return b

    def consume(self,row):
        if row['partial']:
            self.partial=True; self.warnings.append(f"Partial observer record at sequence {row['sequence']}; source claims disabled")
            return
        k,seq,blobs=row['kind'],row['sequence'],row['blobs']; w=words(blobs.get(2,b''))
        ctx=self.context(row)
        if k==10:
            wire.check(len(w)==2 and w[1]==7 and all(n in blobs for n in range(10,17)), 'Bad concat record')
            owner=w[0]; pieces=[blobs[n] for n in range(10,17)]
            old=self.loaded.get(owner)
            b=copy.deepcopy(old[1]) if old and old[0]==pieces[0] else SourceMapBuilder('loader',encoding=self.encoding)
            if not old or old[0]!=pieces[0]:
                b.append(f'prefix-{seq}',pieces[0],reason='Inline/transformed prefix has no physical file provenance',outcome='generated')
            prefix=b''.join(pieces[1:6]); b.append(f'marker-{seq}',prefix,reason='Observed loader-generated include marker',outcome='generated')
            path=pieces[3].decode(self.encoding,errors='replace')
            file_id=f'file-{seq}'
            b.add_file(file_id,path=path or '<empty-logical-path>',origin='observed loader bytes; physical mod/archive origin unproven',raw=pieces[6],encoding=self.encoding)
            if pieces[6]:
                b.append(f'file-{seq}',pieces[6],file_id=file_id,source_start=0,source_end=len(pieces[6]),precision='exact')
            else:
                b.append(f'file-{seq}',b'',reason='Empty read; missing vs empty file not distinguished',outcome='empty')
            merged=b''.join(pieces)
            wire.check(merged==b''.join(b.chunks),'Observed concat reconstruction mismatch')
            self.loaded[owner]=(merged,b)
        elif k==1:
            wire.check(len(w)==2 and 1 in blobs, 'Bad compile entry')
            stack=self.contexts.setdefault(row['thread'],[])
            while stack and stack[-1]['stack']<=w[0]: stack.pop()
            stack.append(dict(id=seq,stack=w[0],raw=blobs[1],source=self.source(blobs[1],f'compile-{seq}'),compiler=None))
        elif k==11:
            wire.check(len(w)==1,'Bad compile exit')
            stack=self.contexts.get(row['thread'],[])
            while stack and stack[-1]['stack']<=w[0]: stack.pop()
        elif k==13:
            wire.check(len(w)==2 and 1 in blobs, 'Bad tokenizer input')
            if ctx and ctx['raw']==blobs[1]: ctx['compiler']=w[0]
            elif ctx: ctx['compiler']=None
        elif k==12:
            wire.check(len(w)==1,'Bad stream reset')
            self.streams.pop(w[0],None); self.pending.pop(w[0],None); self.encoders.pop(w[0],None)
        elif k==2:
            wire.check(len(w)==6 and 1 in blobs, 'Bad source location')
            compiler,stream,position,line,column,skip=w
            origin=None
            if ctx and ctx['compiler']==compiler and position>0 and position<=len(ctx['raw']):
                b=ctx['source']; location=f'location-{seq}'
                # A parser statement point proves an anchor, not the exact faulting subexpression.
                token=blobs[1]
                width=len(token) if token and ctx['raw'][position-1:position-1+len(token)]==token else 1
                resolution=b.location(location,position-1,position-1+width,native_position1=position,raw_line=line,raw_column=column)
                if resolution['precision']!='unknown': origin=(ctx['id'],location)
            state=self.streams.setdefault(stream,dict(commands={},origin=None,buffer=0,count=0))
            state['origin']=origin
        elif k==4:
            wire.check(len(w)==4,'Bad flatten record')
            dest,index,source,source_index=w
            origin=self.streams.get(source,{}).get('commands',{}).get(source_index) if source else None
            self.pending[dest]=(index,origin)
        elif k==3:
            wire.check(len(w)==5 and len(blobs.get(1,b''))==57,'Bad command copy record')
            stream,index,buffer,count,pointer=w
            state=self.streams.setdefault(stream,dict(commands={},origin=None,buffer=0,count=0))
            if index>=count or count>0x1000000: return
            origin=state['origin']
            # Existing-command copies retain their previous origin; local freshly emitted commands use current parser point.
            for other in self.streams.values():
                delta=pointer-other['buffer']
                if other['buffer'] and 0<=delta<other['count']*57 and delta%57==0:
                    origin=other['commands'].get(delta//57); break
            override=self.pending.pop(stream,None)
            if override is not None: origin=override[1] if override[0]==index else None
            state.update(buffer=buffer,count=count); state['commands'][index]=origin
        elif k==5:
            wire.check(len(w)==6,'Bad encoder begin')
            stream,index,position,base,capacity,result=w
            if index==0: self.encoders[stream]=dict(ctx=ctx,items=[],pending=None,valid=bool(ctx and ctx['compiler']))
            enc=self.encoders.get(stream)
            if enc is not None:
                if enc['pending'] is not None or index!=len(enc['items']): enc['valid']=False
                enc['pending']=(index,position,self.streams.get(stream,{}).get('commands',{}).get(index))
        elif k==6:
            wire.check(len(w)==6,'Bad encoder end')
            stream,index,position,base,capacity,result=w; enc=self.encoders.get(stream)
            if enc and enc['pending']:
                before,start,origin=enc.pop('pending'); enc['pending']=None
                if before!=index or not result or position<start: enc['valid']=False
                enc['items'].append((start,position,origin))
        elif k==7:
            wire.check(len(w)==6,'Bad relocation record')
            stream,index,position,base,capacity,result=w; enc=self.encoders.pop(stream,None)
            if result and enc and enc['valid'] and enc['pending'] is None and len(blobs.get(1,b''))==position:
                self.ready[base]=dict(enc=enc,code=blobs[1],capacity=capacity)
        elif k==8:
            wire.check(len(w)==5,'Bad install entry')
            owner,old,size,new,capacity=w
            old_gen=self.owners.pop(owner,None)
            if old_gen:
                self.registry.retire(old_gen,seq); self.generations[old_gen]['retired_seq']=seq
        elif k==9:
            wire.check(len(w)==3,'Bad install completion')
            owner,base,capacity=w; ready=self.ready.pop(base,None)
            if not ready or self.partial or capacity!=ready['capacity']: return
            enc=ready['enc']; ctx=enc['ctx']
            builder=copy.deepcopy(ctx['source']); builder.map_id=f'map-{seq}'
            source=builder.seal(ctx['raw']); gen_id=f'generation-{seq}'
            mapper=MapBuilder(source,session_id=self.session,build_sha256=self.build,generation_id=gen_id,program_name=f'program@{owner:08x}')
            for index,(lo,hi,origin) in enumerate(enc['items']):
                name=str(index); location=origin[1] if origin and origin[0]==ctx['id'] else None
                mapper.origin(name,f'program@{owner:08x}',location,precision='anchor' if location else 'unknown',reason='Parser statement anchor; exact subexpression not proven' if location else 'Generated/copied command without proven source origin')
                mapper.append_final(name,origin_id=name)
            for index,(lo,hi,origin) in enumerate(enc['items']): mapper.record_encoding(str(index),lo,hi)
            gen=mapper.seal(ready['code'],base_address=base,allocation_size=capacity,registered_seq=seq)
            self.registry.register_source(source); self.registry.register(gen)
            self.sources[source['map_id']]=source; self.generations[gen_id]=gen; self.owners[owner]=gen_id
        else:
            wire.check(k==0, 'Unknown native observation kind')


def convert(folder, *, encoding='latin-1', expected_build=None):
    info,faults=read_faults(folder/'faults.bin')
    if expected_build is not None: wire.check(info['build_sha256']==expected_build,'Captured diagnostic EXE hash differs from build report')
    records,warnings=read_records(folder/'journal.bin')
    wire.check(not ({r['sequence'] for r in records}&{f['sequence'] for f in faults}), 'Fault/observer sequence collision')
    session='native-'+hashlib.sha256((folder/'faults.bin').read_bytes()).hexdigest()[:24]
    replay=Replay(session,info['build_sha256'],encoding)
    # Lost/partial native observations can invalidate origins and lifetime tracking globally.
    if info['journal_failed'] or warnings: replay.partial=True
    for row in records:
        replay.consume(row)
    reports=[]
    for f in faults:
        snapshot=replay.registry.snapshot(f['sequence'])
        if replay.partial: snapshot['generations']=[]; snapshot['source_maps']=[]
        event=dict(schema_version=1,kind='fault_event',session_id=session,build_sha256=info['build_sha256'],
            event_id=f"fault-{f['sequence']}",thread_id=f['thread'],sequence=f['sequence'],
            exception=dict(code=f['code'],flags=f['flags'],address=f['address'],parameters=f['parameters']),
            registers=f['registers'],context_b64=b64(f['context']),stack_address=f['stack_address'],stack_b64=b64(f['stack']),
            modules=[dict(module_id='game',path='cossacks-diagnostics.exe',sha256=info['build_sha256'],base_address=info['image_base'],image_size=info['image_size'])],
            generation_ids=[g['generation_id'] for g in snapshot['generations']],
            frames=[dict(pc=f['registers']['eip'],pc_kind='fault',method='context',generation_id=None,module_id=None)],
            last_observed=[],capture_status='partial',notes=[
                'Unclassified first-chance hardware exception; fatality not inferred',
                'Only main EXE module metadata captured; optimized stack/unwind and physical mod origin unproven',
                f"Display encoding selected by decoder: {encoding}; captured Windows ACP: {info['code_page']}",
                f"Fault slots dropped: {info['dropped']}; native capture partial: {f['partial']}",
                *warnings,*replay.warnings])
        wire.validate_fault(event)
        reports.append(dict(event=event,source_maps=snapshot['source_maps'],generations=snapshot['generations'],
                            resolution=resolve(event,snapshot['source_maps'],snapshot['generations'],walk_ebp=True)))
    return reports,dict(info=info,records=len(records),faults=len(faults),generations=len(replay.generations),warnings=warnings+replay.warnings,source_claims_disabled=replay.partial)


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('folder',type=Path);p.add_argument('--output',type=Path,required=True)
    p.add_argument('--encoding',default='latin-1',choices=['latin-1','cp1251','cp1252','utf-8','ascii'])
    p.add_argument('--build-report',type=Path)
    p.add_argument('--pascal-map',type=Path)
    a=p.parse_args(); build_report=json.loads(a.build_report.read_bytes()) if a.build_report else None
    expected=build_report['diagnostic_sha256'] if build_report else None
    reports,summary=convert(a.folder,encoding=a.encoding,expected_build=expected)
    if a.pascal_map:
        wire.check(build_report is not None,'Pascal line map requires --build-report')
        raw=a.pascal_map.read_bytes()
        wire.check(hashlib.sha256(raw).hexdigest()==build_report.get('pascal_map_sha256'),'Pascal map differs from build checkpoint')
        from decomp.diagnostics.native.pascal_map import annotate
        for report in reports: annotate(report['resolution'],json.loads(raw),build_report)
    a.output.mkdir(parents=True,exist_ok=False)
    (a.output/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8')
    for n,report in enumerate(reports):
        (a.output/f'fault-{n}.json').write_text(json.dumps(report,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
        text=text_report(report['resolution'])
        for frame in report['resolution']['frames']:
            if 'recovered_pascal' in frame:
                source=frame['recovered_pascal']
                text+=f"Recovered Pascal: {source['path']}:{source['line']} [{source['precision']}]\n  {json.dumps(source['excerpt'],ensure_ascii=False)}\n"
        (a.output/f'fault-{n}.txt').write_text(text,encoding='utf-8')
    print(json.dumps(summary))


if __name__=='__main__': main()
