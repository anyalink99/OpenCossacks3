"""Install accepted camera source layers, with explicit complete body proofs."""
import argparse,copy,json,shutil,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,pascal_sets
from graph_link import bounded_body,code_symbols
from library_batch import map_entries
from address_link import prove_body,decode,readonly_literal
from recovery_seh import runtime_bindings

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--checkpoint',default='frame29');args=ap.parse_args()
    project=ROOT/'recovered';path=project/'project.json'
    native,index,manifest,pins=p.inputs()
    manifest['pascal_layers']=[s for s in manifest['pascal_layers']if s.get('camera_unit')!='CameraFrame']
    owned={r['va']for s in pascal_sets(manifest)for r in s['functions']}
    integrated=[]
    for folder,checkpoint,unit in [('camera-module-20261016',args.checkpoint,'CameraFrame')]:
        frozen=ROOT/'experiments'/folder/checkpoint;old=p.read(frozen/'report.json')
        assert old['pins']['binary_sha256']==pins['binary_sha256'] and old['pins']['index_sha256']==pins['index_sha256']
        assert old['source_sha256']==p.sha((frozen/(unit+'.pas')).read_bytes())
        label='pascal-camera-frame';directory=project/label;directory.mkdir(exist_ok=True)
        files=['CameraFrame.pas','CameraMotion.pas','CameraPresets.pas','Pilot.dpr']
        for name in files:shutil.copyfile(frozen/name,directory/name)
        # Freeze exact input bytes independently of platform Git line endings.
        (directory/'.gitattributes').write_text('* -text whitespace=blank-at-eol,-blank-at-eof,space-before-tab,cr-at-eol\n')
        settings=copy.deepcopy(manifest['pascal']);settings.update(source_directory=label,entry_point='Pilot.dpr',output_image='Pilot.dll',
          module='camera',camera_unit=unit,origin='recovered_pascal',functions=[],skipped=[],
          sources=[{'path':label+'/'+name,'sha256':p.sha((directory/name).read_bytes())}for name in files],
          claim='Recovered camera source; only accepted bodies installed, all placeholder/native helper bodies excluded')
        compiled=compile_pascal(project,settings);maps=(directory/'build/Pilot.map').read_text(encoding='utf-8')
        symbols={s['name']:s for s in code_symbols(maps,compiled,unit,allow_methods=True).values()}
        entries=map_entries(maps,compiled);bindings={int(k):v for k,v in old['bindings'].items()};runtime=runtime_bindings(maps,compiled,native)
        settings['camera_bindings']=[{'symbol':e['symbol'],'native_va':bindings[e['address']]}for e in entries if e['address']in bindings]
        settings['camera_interface_sha256']=p.sha((directory/(unit+'.pas')).read_text(encoding='utf-8').split('\nimplementation\n',1)[0].encode('utf-8'))
        if unit=='CameraPresets':settings['camera_managed_record_proof']=old['managed_record_proof']
        skipped=[]
        for row in old['functions']:
            va=row['va'];assert row['status'].endswith('_exact')
            if va in owned:skipped.append({'name':row['name'],'va':va,'reason':'Already installed by another source layer'});continue
            owned.add(va);sym=symbols[row['name']]
            code,_=bounded_body(compiled,sym['va'],sym['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
            size=row.get('declared_bytes',row.get('native_bytes'));original=p.image_bytes(native,va,size)
            literal_bindings={r['compiled']:r['native']for r in row.get('literal_proofs',[])}
            patches=prove_body(code,sym['va'],compiled,original,va,native,{**bindings,**literal_bindings},finally_handlers=tuple(runtime.values()))
            for patch in patches:
                if patch['compiled_target']in literal_bindings:
                    literal=readonly_literal(compiled,patch['compiled_target'],patch['access_width'])
                    assert literal is not None
                    patch['dependency']={'va':patch['compiled_target'],'size':len(literal),'sha256':p.sha(literal)}
            names=[e['symbol']for e in entries if e['address']==sym['va']and e['symbol'].startswith(unit+'.')]
            assert len(names)==1,(row['name'],names)
            proof={'schema':1,'compiled_va':sym['va'],'native_va':va,'size':size,
              'compiled_sha256':p.sha(code),'native_sha256':p.sha(original),'instruction_sizes':[i.size for i in decode(code,sym['va'])],
              'patches':patches,'compiled_finally_handlers':list(runtime)}
            item={'name':row['name'],'unit':unit,'map_symbol':names[0],'va':va,'size':size,
              'file_offset':native.get_offset_from_rva(va-native.OPTIONAL_HEADER.ImageBase),'baseline_sha256':p.sha(original),
              'instructions':len(decode(code,sym['va'])),'link_proof':proof,
              'indexed_bytes':row['indexed_bytes']}
            settings['functions'].append(item)
        settings['skipped']=skipped;manifest['pascal_layers'].append(settings)
        integrated.append({'unit':unit,'bodies':len(settings['functions']),'full_bytes':sum(r['size']for r in settings['functions']),
          'indexed_bytes':sum(r['indexed_bytes']for r in settings['functions']),'skipped':skipped})
    path.write_bytes((json.dumps(manifest,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
    report={'pins_before':pins,'manifest_after_sha256':p.sha(path.read_bytes()),'layers':integrated,
      'integrated_indexed_bytes':sum(r['indexed_bytes']for r in integrated),'claim':'Integration of the exact frame recovery checkpoint; union ledger determines new credit. Compiler placeholders are never installed.'}
    (OUT/'frame-final-integration-report.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
if __name__=='__main__':main()
