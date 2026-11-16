"""Reuse frozen locale contracts and independently owned theme factory/typed data."""
from pathlib import Path
import re,importlib.util,bisect
from address_link import image_bytes,relocation_types,sha

def pin(c,n,names,index,prior,entries,txt):
 exp=Path(__file__).resolve().parent;d=exp.parents[1];bindings={};terms=[];spans=[]
 p=d/'experiments/fast-rtl-123/typed_locale.py';sp=importlib.util.spec_from_file_location('_vcl124_locale123',p);helper=importlib.util.module_from_spec(sp);sp.loader.exec_module(helper)
 spans,ev=helper.pin(c,n,names,index,prior,(d/'recovered/pascal-fast-sysutils-106/SysUtils.pas').read_text(encoding='latin1'),(d/'experiments/fast-rtl-123/native-identities.map').read_text(),d/'experiments/fast-vcl-117/proof.json');terms.extend(ev)
 def cells(pe,value):return [at for at,k in relocation_types(pe).items()if k==3 and not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and int.from_bytes(image_bytes(pe,at,4),'little')==value]
 for row in spans:
  cc,nc=cells(c,row['rebuilt']),cells(n,row['native']);assert len(cc)==len(nc)==1;bindings[cc[0]]=nc[0];terms.append(dict(kind='named_typed_global_import_cell',symbol=row['symbol'],compiled_cell=cc[0],native_cell=nc[0],compiled_data=row['rebuilt'],native_data=row['native'],width=row['size'],source_credit=0))
 source=(d/'recovered/pascal-vcl-121/ComCtrls.pas').read_text(encoding='latin1')
 assert re.search(r'TToolButtonState\s*=\s*\(tbsChecked, tbsPressed, tbsEnabled, tbsHidden,\s*tbsIndeterminate, tbsWrap, tbsEllipses, tbsMarked\);',source)
 assert re.search(r'ButtonStates:\s*array\[TToolButtonState\] of Word\s*=\s*\(TBSTATE_CHECKED,\s*TBSTATE_PRESSED, TBSTATE_ENABLED, TBSTATE_HIDDEN, TBSTATE_INDETERMINATE,\s*TBSTATE_WRAP, TBSTATE_ELLIPSES, TBSTATE_MARKED\);',source)
 expected=b''.join(x.to_bytes(2,'little')for x in [1,2,4,8,16,32,64,128]);ca=names['ComCtrls.ButtonStates'];assert image_bytes(c,ca,16)==expected;hits=[]
 for sec in n.sections:
  data=sec.get_data();pos=data.find(expected)
  while pos>=0:hits.append(n.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+pos);pos=data.find(expected,pos+1)
 assert len(hits)==1;na=hits[0]
 for pe,at in [(c,ca),(n,na)]:
  assert not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000
  assert not any(at<=a<at+16 for a in relocation_types(pe))
 spans.append(dict(rebuilt=ca,native=na,size=16));terms.append(dict(kind='unique_complete_typed_constant',symbol='ComCtrls.ButtonStates',type='array[TToolButtonState]of Word',size=16,compiled_va=ca,native_va=na,bytes=expected.hex(),source_credit=0))
 # The independently named complete lazy-factory body owns its one nil cell.
 # Its class variable initially contains the independently named/width-checked VMT.
 source=(exp/'Themes.pas').read_text(encoding='latin1');idr=(exp/'native-idr-evidence.map').read_text()
 assert re.search(r'Themes.ThemeServices_00460B9C\b',idr)
 assert 'ThemeServicesClass: TThemeServicesClass = TThemeServices;' in source and 'InternalServices: TThemeServices;'in source
 assert re.search(r'function ThemeServices: TThemeServices;\s*begin\s*if InternalServices = nil then\s*InternalServices := ThemeServicesClass.Create;\s*Result := InternalServices;\s*end;',source)
 cv,nv=prior.class_identity(c,n,'TThemeServices');assert prior.ptr(c,cv-40)==prior.ptr(n,nv-40)==112
 co,no=names['Themes.ThemeServices'],0x460b9c;starts=sorted({q['address']for q in entries if q['segment']==1});cu=starts[bisect.bisect_right(starts,co)];nu=max(q['end']for q in index['ranges'][str(no)]['chunks']);code,cg=prior.managed.bounded(c,co,cu,names['System.@HandleFinally']);raw,ng=prior.managed.bounded(n,no,nu,0x404d1c)
 def factory(pe,at,raw,vmt):
  assert len(raw)==30 and raw[:2]==b'\x83\x3d'and raw[6:12]==bytes.fromhex('00750fb201a1')and raw[16:20]==bytes.fromhex('ff5004a3')and raw[24]==0xa1 and raw[29]==0xc3
  rs=relocation_types(pe);assert all(rs.get(at+k)==3 for k in [2,12,20,25]);cell=int.from_bytes(raw[2:6],'little');cls=int.from_bytes(raw[12:16],'little');assert int.from_bytes(raw[20:24],'little')==int.from_bytes(raw[25:29],'little')==cell
  assert rs.get(cls)==3 and prior.ptr(pe,cls)==vmt
  sec=pe.get_section_by_rva(cell-pe.OPTIONAL_HEADER.ImageBase);offset=cell-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
  assert sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000 and 0<=offset and offset+4<=sec.Misc_VirtualSize
  if offset<sec.SizeOfRawData:assert image_bytes(pe,cell,4)==bytes(4)
  return cell,cls
 cc,cl=factory(c,co,code,cv);nc,nl=factory(n,no,raw,nv);assert cc==names['Themes.InternalServices']and cl==names['Themes.ThemeServicesClass'];bindings[cc]=nc;bindings[cl]=nl
 terms.append(dict(kind='retained_named_lazy_theme_factory_owner',native_owner=no,compiled_owner=co,native_size=len(raw),native_sha256=sha(raw),native_bytes=raw.hex(),compiled_bytes=code.hex(),native_cfg=ng,compiled_cfg=cg,class_name='TThemeServices',instance_size=112,virtual_constructor_slot=4,compiled_vmt=cv,native_vmt=nv,compiled_instance_cell=cc,native_instance_cell=nc,compiled_class_cell=cl,native_class_cell=nl,source_credit=0,source_data_installed=False))
 return bindings,terms,spans
