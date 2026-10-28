"""Install the three complete proved bodies; preserve all retained boundaries."""
import copy,json
import build
from verify import link_proof

def main():
    native,index,manifest,pins=build.p.inputs()
    report=json.loads((build.EXP/'proof.json').read_bytes())
    assert report['accepted_count']==3
    layer=copy.deepcopy(manifest['pascal'])
    layer.update(module='object-graph-07',origin='recovered_pascal',source_directory='pascal-osw-indices',unit_directories=['pascal-osw-graph','pascal-osw-search'],entry_point='IndicesProbe.dpr',output_image='IndicesProbe.dll',sources=[{'path':path,'sha256':digest}for path,digest in sorted(report['sources'].items())],functions=[],skipped=[],claim='Complete source bodies only. Borrowed method views, native facades, fixture callbacks, VMTs and initialization are never installed or counted.')
    occupied=[(r['va'],r['va']+r['size'])for s in [manifest['pascal'],*manifest['pascal_layers']]if s.get('module')!='object-graph-07'for r in s['functions']]
    for row in report['functions']:
        assert row['status']=='full_pascal_exact'
        assert not any(a<row['va']+row['size']and row['va']<b for a,b in occupied)
        layer['functions'].append({'name':row['name'],'map_symbol':row['map_symbol'],'unit':row['map_symbol'].split('.')[0],'va':row['va'],'size':row['size'],'indexed_bytes':row['indexed_bytes'],'file_offset':native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase),'baseline_sha256':row['native_sha256'],'instructions':len(row['instruction_sizes']),'link_proof':link_proof(row)})
    manifest['pascal_layers']=[s for s in manifest['pascal_layers']if s.get('module')!='object-graph-07']+[layer]
    (build.D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    print('Integrated',len(layer['functions']),'complete Pascal bodies')
if __name__=='__main__':main()
