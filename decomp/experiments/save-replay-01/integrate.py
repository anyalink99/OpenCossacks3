"""Install only the complete proved whitelist; retain all other native code."""
import copy,json,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p

def main():
    native,index,manifest,pins=p.inputs()
    report=json.loads((EXP/'proof.json').read_bytes())
    if report['selected_count']!=66:raise ValueError('Batch scope changed')
    directory=D/'recovered/pascal-save-replay'
    layer=copy.deepcopy(manifest['pascal'])
    layer.update(module='save-replay-01',origin='recovered_pascal',source_directory='pascal-save-replay',
                 entry_point='APIProbe.dpr',output_image='APIProbe.dll',functions=[],skipped=[],
                 claim='Full Pascal bodies with explicit native call contracts; compiler facades, class VMTs, deferred functions and fixture code are never installed.')
    layer['sources']=[{'path':'pascal-save-replay/'+name,'sha256':p.sha((directory/name).read_bytes())}
                      for name in ['APIProbe.dpr','C3ReplayAPI.pas','C3ReplayNative.pas','C3ReplayPackages.pas']]
    occupied={r['va']for s in [manifest['pascal'],*manifest['pascal_layers']]for r in s['functions']if s.get('module')!='save-replay-01'}
    for row in report['functions']:
        if row['status']!='full_pascal_exact':
            layer['skipped'].append({'va':row['va'],'name':row['name'],'reason':row['reason']})
            continue
        if row['va']in occupied:raise ValueError('Accepted source overlap')
        proof={k:row[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}
        proof.update(schema=1,native_va=row['va'])
        if 'cfg_profile'in row:
            proof.update(cfg_profile=row['cfg_profile'],compiled_runtimes=row['compiled_runtimes'],native_runtimes=row['native_runtimes'],runtime_native_spans=row['runtime_native_spans'])
        indexed=sum(max(0,min(row['va']+row['size'],c['end'])-max(row['va'],c['start']))for c in index['ranges'][str(row['va'])]['chunks'])
        layer['functions'].append({'name':row['name'],'map_symbol':row['map_symbol'],'unit':row['map_symbol'].split('.')[0],
          'va':row['va'],'size':row['size'],'indexed_bytes':indexed,'file_offset':native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase),
          'baseline_sha256':row['native_sha256'],'instructions':len(row['instruction_sizes']),'link_proof':proof})
    if len(layer['functions'])!=report['accepted_count']:raise ValueError('Accepted whitelist differs')
    manifest['pascal_layers']=[s for s in manifest['pascal_layers']if s.get('module')!='save-replay-01']+[layer]
    (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    (D.parent/'.local/save-replay-layer.json').write_bytes((json.dumps(layer,indent=2)+'\n').encode())
    print('Integrated',len(layer['functions']),'complete Pascal bodies')
if __name__=='__main__':main()
