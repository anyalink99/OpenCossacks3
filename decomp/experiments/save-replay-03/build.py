import copy,json,shutil,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];root=D.parent;sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols
from rtl_catalog import canonical
sys.path.insert(0,str(D/'experiments/save-replay-02'))
from finally_bounds import bounded

def run():
    n,index,manifest,pins=p.inputs();s=copy.deepcopy(manifest['pascal'])
    for k in ['compiler','library_directory']:s[k]=str((D/'recovered'/s[k]).resolve())
    for k in ['libraries','compiler_support']:
     for r in s.get(k,[]):r['path']=str((D/'recovered'/r['path']).resolve())
    s.update(source_directory='src',entry_point='LoaderProbe.dpr',output_image='LoaderProbe.dll')
    out=Path(tempfile.mkdtemp(prefix='c3load-'));(out/'src').mkdir()
    for dr in ['pascal-map-loader','pascal-map-io','pascal-save-replay']:
     for f in (D/'recovered'/dr).iterdir():
      if f.suffix in ['.pas','.dpr','.inc']:shutil.copy2(f,out/'src'/f.name)
    try:c=compile_pascal(out,s)
    except Exception as e:print(str(e));print(out);raise
    text=(out/'src/build/LoaderProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda r:r['segment'],reverse=True)}
    bs=json.loads((D/'experiments/save-replay-02/bindings.json').read_bytes());bs.update(json.loads((D/'experiments/save-replay-03/bindings.json').read_bytes()))
    bs.update({'StrUtils.PosEx':0x414a6c,'System.@AStrCmp':0x40397c,'System.@PStrNCpy':0x4038dc,'SysUtils.StrToIntDef':0x40c9b4,'System.@FillChar':0x4039ec,'Classes.TCollection.GetCount':0x425ddc,'Classes.TList.Clear':0x425d38})
    bindings={names[k]:v for k,v in bs.items()if k in names}
    cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
    for r in cat['matches']+cat['identities']:
     if canonical(r['symbol']) in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
    # constants and stock helper bindings are validated by final proof.
    at=names['C3MapLoadNative.TLoadProject.LoadMapStream'];syms=code_symbols(text,c,'C3MapLoadNative',allow_methods=True)
    runtime=next(a for a,b in bindings.items()if b==0x404d1c)
    code,graph=bounded(c,at,syms[at]['upper_bound'],runtime,4)
    original=p.image_bytes(n,0x714940,5317)
    try:patches=p.prove_body(code,at,c,original,0x714940,n,bindings,finally_handlers=(0x404d1c,));status='proved'
    except ValueError as e:patches=[];status=str(e)

    row=dict(name='LoadMapStream',map_symbol='C3MapLoadNative.TLoadProject.LoadMapStream',va=0x714940,
     compiled_va=at,size=len(code),native_size=len(original),status=status,compiled_sha256=p.sha(code),native_sha256=p.sha(original),
     compiled_code=code.hex(),native_code=original.hex(),instruction_sizes=[i.size for i in p.decode(code,at)],
     compiled_finally_handlers=[runtime],patches=patches,graph=graph,map_bounds=syms[at],
     native_chunks=index['ranges'][str(0x714940)]['chunks'])
    native_code,native_graph=bounded(n,0x714940,min(int(k) for k in index['ranges'] if int(k)>0x714940),0x404d1c,4)
    assert native_code==original
    row['native_graph']=native_graph
    print(status,len(code),'expected 5317',flush=True)
    return dict(functions=[row],pins={k:v for k,v in pins.items()if k!='manifest_sha256'},bindings=bs),c,n,index,names,bindings,out,s,entries

if __name__=="__main__":run()
