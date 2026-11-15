"""Reuse exact recovered TObject.GetInterface via its original register ABI; no duplicate credit."""
from pathlib import Path
import json,re,uuid
from address_link import image_bytes,readonly_literal

def pin(c,n,names,entries,D):
 proof=json.loads((D/'experiments/fast-rtl-128/proof.json').read_bytes());row,=proof['functions']
 assert row['symbol']=='NativeInterfaces128.RecoveredGetInterface'and row['va']==0x404628 and row['size']==158
 assert image_bytes(n,row['va'],row['size']).hex()==row['native']
 source=(D/'recovered/pascal-fast-rtl-128/NativeInterfaces128.pas').read_text()
 declaration='function RecoveredGetInterface(AObject: TObject; const IID: TGUID; out Obj): Boolean;'
 assert declaration in source
 original=(D/'experiments/fast-rtl-128/original-runtime-source.txt').read_text(encoding='latin1')
 assert 'function TObject.GetInterface(const IID: TGUID; out Obj): Boolean;'in original
 # Both interfaces use EAX object, EDX const GUID address, ECX output address,
 # Boolean in AL. The explicit-object wrapper's complete native body is installed.
 at=names['System.TObject.GetInterface'];bindings={at:row['va']}
 report=[dict(kind='accepted_Pascal_original_method_ABI_alias',compiled_symbol='System.TObject.GetInterface',proof_symbol=row['symbol'],compiled_va=at,native_va=row['va'],proof_file='decomp/experiments/fast-rtl-128/proof.json',registers=dict(EAX='TObject',EDX='const TGUID address',ECX='out interface address',AL='Boolean result'),source_credit=0)]
 declaration=(Path(__file__).resolve().parent/'original-interface-source.txt').read_text(encoding='latin1')
 m=re.search(r"IInterface\s*=\s*interface\s*\[\s*'\{([0-9A-F-]{36})\}'",declaration,re.I);assert m
 value=uuid.UUID(m[1]).bytes_le
 # The readonly GUID precedes the concrete Supports overload that passes it.
 candidates={q['address']-16 for q in entries if q['symbol']=='SysUtils.Supports'and readonly_literal(c,q['address']-16,16)==value}
 assert len(candidates)==1;ca=candidates.pop();na=0x412bd4
 assert readonly_literal(n,na,16)==value
 bindings[ca]=na;report.append(dict(kind='source_declared_readonly_IInterface_GUID',compiled_va=ca,native_va=na,uuid=m[1],bytes=value.hex(),width=16,source_credit=0))
 return bindings,report
