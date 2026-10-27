"""Install only complete proved source bodies; keep native boundaries intact."""
import copy,json
import build
from verify import link_proof

def main():
    native,index,manifest,pins=build.p.inputs()
    report=json.loads((build.EXP/'proof.json').read_bytes())
    if report['accepted_count']!=60:raise ValueError('Unexpected accepted scope')
    layer=copy.deepcopy(manifest['pascal'])
    layer.update(module='object-graph-01',origin='recovered_pascal',source_directory='pascal-castle-graph',
                 unit_directories=['pascal-map-io'],entry_point='GraphProbe.dpr',output_image='GraphProbe.dll',
                 sources=[{'path':path,'sha256':digest}for path,digest in sorted(report['sources'].items())],
                 functions=[],skipped=[],
                 claim='Complete source bodies only. Borrowed views, compiler-only native facades, callbacks, class VMTs and initialization are never installed or counted.')
    occupied=[(r['va'],r['va']+r['size'])for s in [manifest['pascal'],*manifest['pascal_layers']]if s.get('module')!='object-graph-01'for r in s['functions']]
    for row in report['functions']:
        if row['status']!='full_pascal_exact':raise ValueError('Unproved source body')
        if any(a<row['va']+row['size']and row['va']<b for a,b in occupied):raise ValueError('Accepted source overlap')
        layer['functions'].append({'name':row['name'],'map_symbol':row['map_symbol'],'unit':row['map_symbol'].split('.')[0],
            'va':row['va'],'size':row['size'],'indexed_bytes':row['indexed_bytes'],
            'file_offset':native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase),
            'baseline_sha256':row['native_sha256'],'instructions':len(row['instruction_sizes']),'link_proof':link_proof(row)})
    manifest['pascal_layers']=[s for s in manifest['pascal_layers']if s.get('module')!='object-graph-01']+[layer]
    (build.D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    print('Integrated',len(layer['functions']),'complete Pascal bodies')
if __name__=='__main__':main()
