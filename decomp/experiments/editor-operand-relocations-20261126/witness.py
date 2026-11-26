"""Check the two compiler outputs and all selected linker fields against the shipped editor."""
import argparse
import json
import os
from pathlib import Path

from correspondence import Image,compare,decoder,require,sha256

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]


def main(editor_path):
    game=Image(ROOT/'decomp/game/cossacks.exe')
    editor=Image(editor_path)
    declarations=json.loads((HERE/'declarations.json').read_bytes())
    require(sha256(game.blob).hexdigest()==declarations['native_sha256'] and
            sha256(editor.blob).hexdigest()==declarations['editor_sha256'],'Different independently linked input')
    owners={r['va']:r for r in json.loads((ROOT/'decomp/reference/native_index_v2.json').read_bytes())['rows']}
    md=decoder()
    found=[]
    for row in declarations['procedures']:
        g,e,n=row['game'],row['editor'],row['size']
        owner=owners[g]
        require(owner['ownership_status']=='frozen_owner' and row['name'] in owner['names'] and
                any(r['start']==g and r['end']==g+n for r in owner['ranges']),'Different native procedure boundary')
        require(sha256(game.code(g,n)).hexdigest()==row['game_sha256'] and
                sha256(editor.code(e,n)).hexdigest()==row['editor_sha256'],'Changed counterpart procedure')
        inferred=compare(game,editor,g,e,n,md)
        require(inferred is not None and set(map(tuple,row['fields']))<=set(map(tuple,inferred)),
                'Operand correspondence or reachability differs')
        for ins,field,kind,section in row['fields']:
            site=g+ins+field
            found.append([game.fixups[site],g,ins,field])
    require(sorted(found)==json.loads((HERE/'placement.json').read_bytes()),'Relocation directory placement differs')
    print('Confirmed',len(found),'relocation fields against both shipped executables',flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--editor',type=Path,default=Path(os.environ.get('COSSACKS_EDITOR_EXE','C:/Program Files (x86)/Steam/steamapps/common/Cossacks 3/editor.exe')))
    main(parser.parse_args().editor)
